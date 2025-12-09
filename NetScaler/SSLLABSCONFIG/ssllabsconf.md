# TLS Best Practices
## Basic Steps - CLI

### Create Create a custom cipher group that prefers ECDHE and ECDSA cipher suites
```
add ssl cipher SSL_Labs_Cipher_Group_Q1_2025   
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.3-AES256-GCM-SHA384 
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.3-AES128-GCM-SHA256 
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.3-CHACHA20-POLY1305-SHA256 
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.2-ECDHE-ECDSA-AES256-GCM-SHA384 
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.2-ECDHE-ECDSA-AES128-GCM-SHA256 
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.2-ECDHE-RSA-AES256-GCM-SHA384 
```
### Enable SSL Profiles
```
set ssl parameter -defaultProfile ENABLED 
```
### Create an SSL Profile 
```
add ssl profile SSL_Labs_Profile_Q1_2025 -tls1 DISABLED -tls11 DISABLED -tls12 ENABLED -tls13 ENABLED -ocspStapling ENABLED -denySSLReneg NONSECURE -HSTS ENABLE -maxage 157680000 -dh ENABLED 
```
### Unbind the default cipher group from the SSL Profile and bind the custom group 
```
unbind ssl profile SSL_Labs_Profile_Q1_2025 -cipherName DEFAULT 
bind ssl profile SSL_Labs_Profile_Q1_2025 -cipherName SSL_Labs_Cipher_Group_Q1_2025 
```
### Throttle SSL Renegotiations
```
#### set ssl profile SSL_Labs_Profile_Q1_2025 -maxrenegRate 100 
```
### Bind Trusted Curves 
```
unbind ssl profile SSL_Labs_Profile_Q1_2025 -eccCurveName ALL 
bind ssl profile ns_default_ssl_profile_frontend -eccCurveName X_25519_MLKEM768
bind ssl profile SSL_Labs_Profile_Q1_2025 -eccCurveName X_25519 
bind ssl profile SSL_Labs_Profile_Q1_2025 -eccCurveName P_256 
bind ssl profile SSL_Labs_Profile_Q1_2025 -eccCurveName P_384  
bind ssl profile SSL_Labs_Profile_Q1_2025 -eccCurveName P_521 
```
### Bind the SSL Profile to the SSL virtual server 
```
set ssl vserver "Ex-vServer" -sslProfile SSL_Labs_Profile_Q1_2025 
```


## If Diffie-Hellman keys are required (not normally needed in modern ciphers)
### Create and bind a DH key to the SSL Profile (CLI) 
```
create ssl dhparam DH_Key_Name_Here.key 2048 -gen 5
set ssl profile SSL_Labs_Profile_Q1_2025 -dh ENABLED -dhFile DH_Key_Name_Here.key 
```
### Bind a DHE cipher suite to the cipher group that we created earlier 
```
bind ssl cipher SSL_Labs_Cipher_Group_Q1_2025 -cipherName TLS1.2-DHE-RSA-AES256-GCM-SHA384
```
### SSL Profile Hardening
```
set ssl parameter -denySSLReneg NONSECURE -defaultProfile ENABLED
```
