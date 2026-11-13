# World APN list
PRODUCT_PACKAGES += \
    apns-conf.xml

# MOUKLIS_APP_PRUNE_P1: exclude Contacts, Dialer, messaging UI only.
# Keep ContactsProvider, Telecom, TeleService, MmsService and all platform services.
# Bliss Packages
PRODUCT_PACKAGES += \
    Aperture \
    BlissUpdater \
    BlissSystemUI \
    DeskClock \
    Email \
    Etar \
    ExactCalculator \
    Exchange2 \
    GameSpace \
    Jelly \
    LatinIME \
    OmniJaws \
    ParallelSpace \
    Profiles \
    Recorder \
    Seedvault \
    ThemesStub \
    WallpaperPicker2 \
    BOSWallpapers \
    WeatherIcons

# Config
PRODUCT_PACKAGES += \
    SimpleDeviceConfig

# SystemUI
PRODUCT_DEXPREOPT_SPEED_APPS += \
    SystemUI

# Extra tools in bliss
PRODUCT_PACKAGES += \
    7z \
    awk \
    bash \
    bzip2 \
    curl \
    getcap \
    htop \
    lib7z \
    nano \
    pigz \
    setcap \
    unrar \
    vim \
    zip

# Openssh
PRODUCT_PACKAGES += \
    scp \
    sftp \
    ssh \
    sshd \
    sshd_config \
    ssh-keygen \
    start-ssh

# rsync
PRODUCT_PACKAGES += \
    rsync

# These packages are excluded from user builds
PRODUCT_PACKAGES_DEBUG += \
    procmem

# Telephony packages
PRODUCT_PACKAGES += \
    Stk

# Themes
PRODUCT_PACKAGES += \
    ThemePicker

# Live Wallpapers
PRODUCT_PACKAGES += \
    LiveWallpapers \
    LiveWallpapersPicker \
    VisualizationWallpapers \
    librs_jni

# Face Unlock
TARGET_FACE_UNLOCK_SUPPORTED ?= true
ifeq ($(TARGET_FACE_UNLOCK_SUPPORTED),true)
PRODUCT_PACKAGES += \
    FaceUnlockService
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.face_unlock_service.enabled=$(TARGET_FACE_UNLOCK_SUPPORTED)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.biometrics.face.xml
endif

# TouchGestures
PRODUCT_PACKAGES += \
    TouchGestures

# MOUKLIS_PLATFORM_APPS_RC1: platform-signed Mouklis Studio and Writer.
PRODUCT_PACKAGES += \
    MouklisStudio \
    MouklisWriter

# MOUKLIS_BROWSER_V2_PLATFORM_RC1: package the browser V2 as a platform-signed regular system app.
PRODUCT_PACKAGES += \
    MouklisBrowserV2
