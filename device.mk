#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
PRODUCT_SHIPPING_API_LEVEL := 28

# Health
# android.hardware.health@2.0-impl is a static library in Android 9 (linked into
# the service), so only the service module is installable.
PRODUCT_PACKAGES += \
    android.hardware.health@2.0-service

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

# Product characteristics
PRODUCT_CHARACTERISTICS := watch

# Rootdir
PRODUCT_PACKAGES += \
    log_to_csv.sh \
    loading.sh \
    para.sh \
    total.sh \

PRODUCT_PACKAGES += \
    fstab.enableswap \
    fstab.uws6152_1h10_go \
    init.common.rc \
    init.ram.rc \
    init.storage.rc \
    init.uws6152_1h10_go.rc \
    init.uws6152_1h10_go.usb.rc \
    init.recovery.uws6152_1h10_go.rc \
    ueventd.rc \
    ueventd.uws6152_1h10_go.rc \

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit the proprietary files
$(call inherit-product, vendor/sprd/uws6152_1h10_go/uws6152_1h10_go-vendor.mk)

# Vendor properties (converted from vendor.prop for LineageOS 16.0)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.audio.offload_wakelock=0 \
    persist.bluetooth.a2dp_offload.cap=sbc \
    persist.bluetooth.a2dp_offload.disabled=true \
    persist.bluetooth.a2dp_offload.switch=false \
    ro.bluetooth.a2dp_offload.supported=true \
    camera.disable_zsl_mode=1 \
    ro.opengles.version=196610 \
    drm.service.enabled=true \
    persist.radio.multisim.config=ssss \
    persist.vendor.radio.modem.capability=TL_LF_W_G,TL_LF_W_G \
    persist.vendor.radio.modem.config=TL_LF_W_G,TL_LF_W_G \
    persist.vendor.radio.modem.workmode=3,3 \
    persist.vendor.radio.phone_count=1 \
    dalvik.vm.boot-dex2oat-threads=4 \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.heapgrowthlimit=128m \
    dalvik.vm.heapsize=256m \
    dalvik.vm.image-dex2oat-threads=4 \
    dw.jcvideo.support=1 \
    dw.netease.support=1 \
    dw.netease.type=4 \
    dw.open.market=true \
    dw.openmarket.id.length=15 \
    log.tag.stats_log=I \
    persist.netmon.linger=10000 \
    persist.sys.apr.autoupload=1 \
    persist.sys.apr.enabled=0 \
    persist.sys.apr.exceptionnode=0 \
    persist.sys.apr.intervaltime=1 \
    persist.sys.apr.lifetime=0 \
    persist.sys.apr.reload=0 \
    persist.sys.apr.reportlevel=2 \
    persist.sys.apr.rlchanged=800 \
    persist.sys.apr.testgroup=CSSLAB \
    persist.sys.apr.timechanged=180 \
    persist.sys.ateinfo.4g=true \
    persist.sys.camera_switch=true \
    persist.sys.country=CN \
    persist.sys.dw.3d_hall.switch=true \
    persist.sys.dw.aikey_custom=true \
    persist.sys.dw.appcfg.aa=1 \
    persist.sys.dw.appcfg.al=0 \
    persist.sys.dw.appcfg.alc=2 \
    persist.sys.dw.appcfg.bo=1 \
    persist.sys.dw.appcfg.boi=1 \
    persist.sys.dw.appcfg.bp=1 \
    persist.sys.dw.appcfg.bpi=1 \
    persist.sys.dw.appcfg.cal=0 \
    persist.sys.dw.appcfg.cam=0 \
    persist.sys.dw.appcfg.chd=1 \
    persist.sys.dw.appcfg.cn=1 \
    persist.sys.dw.appcfg.dkr=0 \
    persist.sys.dw.appcfg.dp=0 \
    persist.sys.dw.appcfg.fd=1 \
    persist.sys.dw.appcfg.fda=0 \
    persist.sys.dw.appcfg.fds=0 \
    persist.sys.dw.appcfg.fs=3 \
    persist.sys.dw.appcfg.ft=1 \
    persist.sys.dw.appcfg.hkr=0 \
    persist.sys.dw.appcfg.hmr=0 \
    persist.sys.dw.appcfg.ht=1 \
    persist.sys.dw.appcfg.lb=1 \
    persist.sys.dw.appcfg.lcd=480X480 \
    persist.sys.dw.appcfg.lpa=1 \
    persist.sys.dw.appcfg.mdr=0 \
    persist.sys.dw.appcfg.mf=0 \
    persist.sys.dw.appcfg.omp=0 \
    persist.sys.dw.appcfg.pb=1 \
    persist.sys.dw.appcfg.pf=1 \
    persist.sys.dw.appcfg.pho=0 \
    persist.sys.dw.appcfg.pi=1 \
    persist.sys.dw.appcfg.po=1 \
    persist.sys.dw.appcfg.rb=1 \
    persist.sys.dw.appcfg.rc=1 \
    persist.sys.dw.appcfg.rm=0 \
    persist.sys.dw.appcfg.rma=0 \
    persist.sys.dw.appcfg.rtr=0 \
    persist.sys.dw.appcfg.sh=1 \
    persist.sys.dw.appcfg.slp=0 \
    persist.sys.dw.appcfg.sms=0 \
    persist.sys.dw.appcfg.smss=1 \
    persist.sys.dw.appcfg.soa=1 \
    persist.sys.dw.appcfg.sos=1 \
    persist.sys.dw.appcfg.spr=0 \
    persist.sys.dw.appcfg.str=0 \
    persist.sys.dw.appcfg.tm=0 \
    persist.sys.dw.appcfg.tpf=1 \
    persist.sys.dw.appcfg.up=2 \
    persist.sys.dw.appcfg.vh=4 \
    persist.sys.dw.appcfg.waa=0 \
    persist.sys.dw.appcfg.wh=2 \
    persist.sys.dw.appcfg.wt=0 \
    persist.sys.dw.appcfg.wur=0 \
    persist.sys.dw.appcfg.xy=0 \
    persist.sys.dw.appcfg.ydy=0 \
    persist.sys.dw.back.appmanager=true \
    persist.sys.dw.comm_pass=false \
    persist.sys.dw.desk_mode=true \
    persist.sys.dw.drive.hall.switch=true \
    persist.sys.dw.enable.navition=true \
    persist.sys.dw.facelock=true \
    persist.sys.dw.fastcharging=true \
    persist.sys.dw.finger_pinch=true \
    persist.sys.dw.flip.camera=true \
    persist.sys.dw.gitbase=6b5009c8f2c6d5a8fe5ed13c7a4dfafb01822055 \
    persist.sys.dw.gitbranch=FW13FBA_V35_XTQ_S100_J0_GB_CN_ZX_W4.0T_4.4V_256X24B \
    persist.sys.dw.gitcmversion=138817ce46c7217bd2d7877d351d15a0d6b80ce6 \
    persist.sys.dw.gittime=2026-01-15 \
    persist.sys.dw.gitversion=v1.0.2237.260119.2610afc \
    persist.sys.dw.hall.camera=true \
    persist.sys.dw.hearttest=true \
    persist.sys.dw.hide.powersavemode.prompt=true \
    persist.sys.dw.hide.statusbar=true \
    persist.sys.dw.ios.launcher=true \
    persist.sys.dw.model=S100 \
    persist.sys.dw.model.custom=S100 \
    persist.sys.dw.mutitouch=true \
    persist.sys.dw.os.version=V1.0.1 \
    persist.sys.dw.palmar_pressure=true \
    persist.sys.dw.server=false \
    persist.sys.dw.sim_unbind=true \
    persist.sys.dw.smart_island=1 \
    persist.sys.dw.sqscreen.zoom=true \
    persist.sys.dw.suspension_touch=true \
    persist.sys.dw.weg_mp=true \
    persist.sys.dw.wrist_lift=true \
    persist.sys.dw_hfp_unknown=0 \
    persist.sys.dynamic_qrcode=true \
    persist.sys.heartbeat.enable=1 \
    persist.sys.language=zh \
    persist.sys.message_swtich=1 \
    persist.sys.nosleep_app=true \
    persist.sys.pq.enabled=0 \
    persist.sys.prefork=true \
    persist.sys.startingwindow=false \
    persist.sys.support.vt=false \
    persist.sys.ultra_save=true \
    persist.sys.vilte.socket=ap \
    persist.vendor.aprservice.enabled=0 \
    persist.vendor.bsservice.enable=1 \
    persist.vendor.cam.ai.scence.enable=true \
    persist.vendor.cam.api.version=0 \
    persist.vendor.cam.ba.blur.version=6 \
    persist.vendor.cam.cnr.mode=1 \
    persist.vendor.cam.facebeauty.corp=2 \
    persist.vendor.cam.faceid.version=1 \
    persist.vendor.cam.fr.blur.version=1 \
    persist.vendor.media.audio.dspreset=1 \
    persist.vendor.modem.l.enable=1 \
    persist.vendor.modem.log_dest=0 \
    persist.vendor.modem.nvp=l_ \
    persist.vendor.sys.isfirstboot=1 \
    persist.vendor.sys.modem.diag=none \
    persist.vendor.sys.modem.save_dump=0 \
    persist.vendor.sys.modemreset=1 \
    persist.vendor.sys.volte.enable=true \
    persist.vendor.sys.wcnreset=1 \
    persist.vendor.wcn.log_dest=0 \
    pm.dexopt.downgrade_after_inactive_days=10 \
    pm.dexopt.shared=quicken \
    ro.appconfig.support=true \
    ro.bt.bdaddr_path=/data/vendor/bluetooth/btmac.txt \
    ro.bt.customize.name=S100 \
    ro.config.alarm_alert=Oxygen.ogg \
    ro.config.default_message=Argon.ogg \
    ro.config.default_message0=Argon.ogg \
    ro.config.default_message1=Highwire.ogg \
    ro.config.hw.ai_support=true \
    ro.config.low_ram=true \
    ro.config.notification_sound=pixiedust.ogg \
    ro.config.ringtone=Ring_Synth_04.ogg \
    ro.config.ringtone0=Ring_Synth_04.ogg \
    ro.config.ringtone1=Ring_Synth_02.ogg \
    ro.crypto.volume.filenames_mode=aes-256-cts \
    ro.dalvik.vm.native.bridge=0 \
    ro.dw.bt_no_confirm=1 \
    ro.dw.divoiot.server=true \
    ro.dw.island_fakeqq=true \
    ro.dw.weather.support=0 \
    ro.dwiot_encrypt_flag=1 \
    ro.enabled.input=sogou \
    ro.hardware.keystore=sprdtrusty \
    ro.kidwx.support=1 \
    ro.lmk.critical_upgrade=true \
    ro.lmk.downgrade_pressure=60 \
    ro.lmk.kill_heaviest_task=false \
    ro.lmk.upgrade_pressure=40 \
    ro.logd.size.stats=64K \
    ro.product.channel=xiaonuomi \
    ro.product.dwmodel=S100 \
    ro.product.locale.language=zh \
    ro.product.region=CN \
    ro.ql.support=0 \
    ro.sprd.displayenhance=false \
    ro.sprd.nightdisplay.enhance=false \
    ro.statsd.enable=false \
    ro.storage.flash_type=2 \
    ro.vendor.ag.log=/dev/audio_dsp_log \
    ro.vendor.ag.mem=/dev/audio_dsp_mem \
    ro.vendor.ag.pcm=/dev/audio_dsp_pcm \
    ro.vendor.camera.otpdata_size=784 \
    ro.vendor.engpc.pppd.support=1 \
    ro.vendor.gnsschip=marlin3lite \
    ro.vendor.ifaa.device=0x08 \
    ro.vendor.keybox.id.value=SPRD \
    ro.vendor.modem.assert=/dev/spipe_lte2 \
    ro.vendor.modem.dev=/proc/cptl/ \
    ro.vendor.modem.diag=/dev/sdiag_lte \
    ro.vendor.modem.eth=seth_lte \
    ro.vendor.modem.fixnv_size=0x100000 \
    ro.vendor.modem.gnss.diag=/dev/slog_gnss \
    ro.vendor.modem.log=/dev/slog_lte \
    ro.vendor.modem.loop=/dev/spipe_lte0 \
    ro.vendor.modem.nv=/dev/spipe_lte1 \
    ro.vendor.modem.runnv_size=0x120000 \
    ro.vendor.modem.snd=1 \
    ro.vendor.modem.support=1 \
    ro.vendor.modem.tty=/dev/stty_lte \
    ro.vendor.modem.wcn.count=1 \
    ro.vendor.modem.wcn.diag=/dev/slog_wcn0 \
    ro.vendor.modem.wcn.enable=1 \
    ro.vendor.modem.wcn.id=1 \
    ro.vendor.otpdata.partitionpath=/mnt/vendor/productinfo \
    ro.vendor.product.partitionpath=/dev/block/platform/soc/soc:ap-apb/71400000.sdio/by-name/ \
    ro.vendor.radio.modemtype=l \
    ro.vendor.sf.lcd_height=32 \
    ro.vendor.sf.lcd_width=24 \
    ro.vendor.sp.log=/dev/slog_pm \
    ro.vendor.wcn.gpschip=marlin3 \
    ro.vendor.wcn.hardware.etcpath=/vendor/etc \
    ro.vendor.wcn.hardware.product=marlin3_lite \
    service.wait_for_bootanim=1 \
    sys.usb.controller=musb-hdrc.0.auto \
    ro.carrier=oversea
