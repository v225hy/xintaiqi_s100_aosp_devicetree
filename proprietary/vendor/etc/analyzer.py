#!/usr/bin/env python
# -*- coding:utf-8 -*-
'''
Copyright (C) 2019 Unisoc
Created on Jan 18, 2016
2016.03.11 -- add ytag parser
2019.01.05 -- add .ylog parser
'''

from ctypes import *
import sys
import zlib
import os
import traceback
import os
import re
import sys
import optparse
import shutil
import struct
import errno

logpath = ''
id_token_len = 1
ylog_logdict = {}
ylog_ycmddict = {}
ylog_fd_dict = {}
ylog_id_dict = {}
android_logdict = {
    'M': 'android_main.log',
    'S': 'android_system.log',
    'R': 'android_radio.log',
    'E': 'android_events.log',
    'C': 'android_crash.log',
}
split_size = 1024 * 1024 * 250

class FileHeader(Structure):
    _fields_ = [('m', c_int),
                ('r', c_char * 64),
                ('v', c_int),
                ('re', c_char * 24), ]


class BlockHeader(Structure):
    _fields_ = [('m', c_int),
                ('seq', c_uint),
                ('l', c_int),
                ('z', c_int),
                ('t', c_char)]


class FileTail(Structure):
    _fields_ = [('m', c_int),
                ('seq', c_uint),
                ('l', c_int),
                ('v', c_int),
                ('r', c_char * 64),
                ('re', c_char * 24), ]


def get_next_filename(oldfilename, index):
    return "{id}-{name}".format(id=index, name=oldfilename)


def split_andorid_log(ylog, infiles, logdict_para):
    android_fddict = {}
    android_iddict = {}
    keys = list(logdict_para.keys())
    last_token = ''
    analyzer_relative_path_dir = ylogparser_relative_path + ylog;
    for key in keys:
        android_iddict[key] = 0
        filename = get_next_filename(logdict_para[key], android_iddict[key])
        android_fddict[key] = mopen(os.path.join(analyzer_relative_path_dir, filename), 'wb')


    count = -1
    androidlog=infiles
    while True:
        count = count + 1
        filename=os.path.join(analyzer_relative_path_dir, get_next_filename(androidlog, count))
        f = None
        if os.path.isfile(filename):
            f=mopen(filename, 'rb')
        if f is not None:
            for line_bin in f.readlines():
                line = line_bin.decode(errors='ignore')
                if line[0:id_token_len] in keys:
                    tok = line[0:id_token_len]
                    android_fddict[tok].write(line_bin)
                    last_token = tok
                    if android_fddict[tok].tell() > split_size:
                        android_iddict[tok] = android_iddict[tok] + 1
                        filename = get_next_filename(logdict_para[tok], android_iddict[tok])
                        android_fddict[tok].close()
                        android_fddict[tok] = mopen(os.path.join(analyzer_relative_path_dir, filename), 'wb')
                else:
                    if len(last_token) > 0:
                        android_fddict[last_token].write(line_bin)
            f.close()
        else:
            break


    for key in keys:
        android_fddict[key].close()


def unzip_yzip_file(yzip, subdir):
    global debugmode
    first_block_handled = False
    g = None
    try:
        logfile = yzip + ".tmp"
        if debugmode:
            print (logfile)
            print (yzip)
        if not os.path.isfile(yzip):
            print ("open yzip err")
            return
        if debugmode:
            g = open(logfile, "wb")
        z = zlib.decompressobj()
        with open(yzip, 'rb') as file:
            result = []
            x = FileHeader()
            while file.readinto(x) == sizeof(x):
                if x.m != 0x2E2E:
                    if debugmode:
                        print ('format error')
                    pass
                else:
                    pass
                break;
            block = BlockHeader()
            bc = 1
            offset = 0;
            bsize = sizeof(BlockHeader)
            rbsize = file.readinto(block)
            got_file_tail = False
            while rbsize == bsize:
                bc = bc + 1
                if block.m != 0x5A5A:
                    if block.m == 0xB5B5:
                        if debugmode:
                            print ('get Tail')
                        got_file_tail = True
                        file.read(sizeof(FileTail) - sizeof(BlockHeader))
                    else:
                        if block.m == 0x2E2E:
                            if debugmode:
                                print ('get Head')
                            file.read(sizeof(FileHeader) - sizeof(BlockHeader))
                        else:
                            if debugmode:
                                print ('\nblock format error')
                                print (block.m)
                                print (block.seq)
                                print (offset)
                                file.seek(-1 * (sizeof(BlockHeader) - 1), 1)
                            pass
                else:
                    if debugmode:
                        print ('\n')
                        print (block.seq)
                        # print (offset)
                        # print (block.l)
                        print (block.t)
                        print (block.z)
                    bbuf = file.read(block.l)
                    ignoreWrite = False
                    if first_block_handled:
                        if esmode:
                            if block.t != '\x00':
                                keyi = ord(block.t)
                                logname = ylog_logdict[keyi]
                                if logname.find('phoneinfo') == -1:
                                    ignoreWrite = True

                    if not ignoreWrite:
                        if block.z == 1:
                            try:
                                got = zlib.decompress(bbuf)
                            except:
                                pass
                        else:
                            got = bbuf
                        # print got
                        if first_block_handled == False:
                            first_block_handled = True
                            # print got
                            build_ylog_dic(got, yzip, subdir)
                        else:
                            if block.t != '\x00':
                                keyi = ord(block.t)
                                if debugmode:
                                    print ('w:', block.t, keyi, ylog_fd_dict[keyi], ylog_logdict[keyi])
                                if keyi != 0:
                                    if ylog_ycmddict[keyi] == 0:
                                        got2=got.decode(errors='ignore')
                                        if got2.find('YZIPC') !=-1and got2.find('CPIZY') !=-1:
                                            ylog_ycmddict[keyi]=1
                                            #print ('find yc file',ylog_fd_dict[keyi])

                                    ylog_fd_dict[keyi].write(got)
                                    if ylog_fd_dict[keyi].tell() > split_size:
                                        if ylog_id_dict[keyi] != -1:
                                            ylog_id_dict[keyi] = ylog_id_dict[keyi] + 1
                                            filename = get_next_filename(ylog_logdict[keyi], ylog_id_dict[keyi])
                                            ylog_fd_dict[keyi].close()
                                            ylog_fd_dict[keyi] = mopen(os.path.join(subdir, filename), 'wb')

                                else:
                                    if debugmode:
                                        print ('keyerr:',keyi,got)
                        if debugmode:
                            g.write(got)
                    else:
                        if debugmode:
                            print ('ignoreWrite ', ylog_logdict[keyi])

                offset = file.tell()
                rbsize = file.readinto(block)
            if got_file_tail:
                if debugmode:
                    print ('\nfile ended!')
                pass
            if debugmode:
                print ('\nno more data !')
    except:
        traceback.print_exc()
        pass
    if g is not  None:
        g.close()

    keys = list(ylog_fd_dict.keys())
    for key in keys:
        if ylog_fd_dict[key] is not None:
            ylog_fd_dict[key].close()


def build_ylog_dic(metainfo, yzip, subdir):
    ylog_logdict.clear()
    ylog_ycmddict.clear()
    if debugmode:
        print (ylog_logdict)
        print ('meta:', metainfo)
    meta = metainfo.decode("utf-8")
    start = meta.find("TAGS:")
    line = meta[start:]
    if line[0:5] == "TAGS:":
        if debugmode:
            print (line)
        line.strip()
        tags = [x for x in line[5:256].split(';') if x.strip()]
        if debugmode:
            print (tags)
        for onetag in tags:

            key = onetag[0:onetag.find(":")]
            value = onetag[onetag.find(":") + 1:]
            keyi = ord(key)
            if debugmode:
                print (key, '==', keyi)

            ylog_logdict.update({keyi: value})
            ylog_ycmddict.update({keyi: 0})
            if debugmode:
                print ("new logdict added:", key, '=', ylog_logdict)

    if debugmode:
        print ('all logdict:', ylog_logdict.keys())
    keys = list(ylog_logdict.keys())
    last_token = ''
    for key in keys:
        ylog_id_dict[key] = 0
        if ylog_logdict[key].find('.log') == -1:
            ylog_id_dict[key] = -1
        filename = ylog_logdict[key]
        if ylog_id_dict[key] != -1:
            filename = get_next_filename(filename, ylog_id_dict[key])

        ylog_fd_dict[key] = mopen(os.path.join(subdir, filename), 'wb')

        if debugmode:
            print ("new fd dict:", key, '=', ylog_fd_dict[key])


def split_ylog(ylogfiles):
    for file in ylogfiles:
        subdir = file.replace('.ylog','')
        psubdir=subdir
        subdir='.'+ os.sep+subdir
        print('extracting  '+file+' to '+psubdir+ os.sep)

        if os.path.exists(subdir):
            shutil.rmtree(subdir)
        try:
            os.mkdir(subdir)
        except:
            if debugmode:
                traceback.print_exc()
            pass

        unzip_yzip_file(file, subdir)

        try:
            split_andorid_log(subdir, "android.log", android_logdict);
            handle_yzip_cmd(subdir)
        except:
            if debugmode:
                traceback.print_exc()
            pass


        allfiles = os.listdir(subdir)
        for file in allfiles:
            #ffile = subdir + os.sep +
            ffile = os.path.join(subdir, file)
            if not os.path.isdir(ffile):
                s = os.path.getsize(ffile)
                if 0 == s:
                    os.remove(ffile)
        continue


# Python version check
ver = sys.version_info
if ver[0] == 3:
    mopen = open;
else:
    def mopen(file, mode='rb', buffering=-1, encoding=None, errors=None, newline=None, closefd=True, opener=None):
        return open(file, mode)

debugmode = False
esmode = False


def handle_yzip_cmd(subdir):
    keys = list(ylog_logdict.keys())
    for key in keys:
        if ylog_ycmddict[key]!=1:
            continue
        filename = ylog_logdict[key]
        infilename=os.path.join(subdir, '0-'+filename)

        infile = mopen(infilename, 'rb')
        outfile =None
        for line_bin in infile.readlines():
            line_bin2 = line_bin.decode(errors='ignore')
            start=line_bin2.find('YZIPC02')
            if start!=-1:
                end=line_bin2.find('20CPIZY')
                outfilename=subdir+os.sep+line_bin[start + 7:end].decode(errors='ignore')
                if outfile is not  None:
                    outfile.write(line_bin[0:start])
                    outfile.close();
                if not os.path.exists(os.path.dirname(outfilename)):
                    try:
                        os.makedirs(os.path.dirname(outfilename))
                    except OSError as exc:
                        if exc.errno != errno.EEXIST:
                            raise
                outfile = mopen(outfilename, 'wb')
                outfile.write(line_bin[end+7:])
            else:
                if outfile is not None:
                    outfile.write(line_bin)
        infile.close()
        outfile.close();


def main():
    global ylogparser_relative_path
    global debugmode
    global esmode

    os.chdir(os.path.dirname(os.path.abspath(sys.argv[0])))
    ylogparser_relative_path = '.' + os.sep
    parser = optparse.OptionParser()
    parser.add_option('-d', dest='debug', default=False, action='store_true', help='output some debug info')
    parser.add_option('-e', dest='es', default=False, action='store_true', help='parse log for ES')
    options, args = parser.parse_args()

    if options.debug:
        debugmode = True

    if options.es:
        esmode = True

    if not args:
        allfiles = os.listdir(os.path.join(ylogparser_relative_path, logpath))
        if debugmode:
            print (allfiles)
        pat = re.compile('.*\.?[0-9]+$')
        ylog_files = [f for f in allfiles if f.find(".ylog", len(f) - 5) > 1]
    else:
        ylog_files = args;

    if debugmode:
        print(ylog_files)
    split_ylog(ylog_files)

    print("extract done")

if __name__ == '__main__':
    main()
