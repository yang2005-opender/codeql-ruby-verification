require 'openssl'
require 'digest'

# 1. 对称加密 - AES-CBC（带 Padding）
def aes_cbc_encrypt(plaintext, key, iv)
  cipher = OpenSSL::Cipher.new('AES-128-CBC')
  cipher.encrypt
  cipher.key = key
  cipher.iv = iv
  cipher.update(plaintext) + cipher.final
end

# 2. 对称加密 - AES-GCM（认证加密 / 无 Padding）
def aes_gcm_encrypt(plaintext, key, iv)
  cipher = OpenSSL::Cipher.new('AES-256-GCM')
  cipher.encrypt
  cipher.key = key
  cipher.iv = iv
  cipher.update(plaintext) + cipher.final
end

# 3. 弱哈希算法 - MD5
def md5_digest(data)
  Digest::MD5.hexdigest(data)
end

# 4. 弱哈希算法 - SHA1
def sha1_digest(data)
  Digest::SHA1.hexdigest(data)
end

# 5. 非对称加密 - RSA 生成密钥对与加密
def rsa_encrypt(data)
  key = OpenSSL::PKey::RSA.new(2048)
  key.public_encrypt(data)
end
