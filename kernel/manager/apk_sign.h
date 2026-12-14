#ifndef __KSU_H_APK_V2_SIGN
#define __KSU_H_APK_V2_SIGN

/* Shared maximum for APK v2 certificate verification and dynamic-manager registration. */
#define KSU_APK_CERT_MAX_SIZE 8192U

bool is_manager_apk(char *path);
int get_pkg_from_apk_dir_path(char *pkg, const char *path);
bool ksu_check_apk_signature(char *path, unsigned int size, const char *hash);

#endif
