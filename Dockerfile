# 1. Menggunakan nginx:alpine sebagai base image
FROM nginx:alpine

# 2. Mendefinisikan ARG untuk setiap placeholder
ARG KAMPUS_PLACEHOLDER
ARG JURUSAN_PLACEHOLDER
ARG SEMESTER_PLACEHOLDER

# 3. Menyalin nginx config, semua file HTML, dan entrypoint.sh ke dalam image
# Konfigurasi Nginx kustom disalin ke direktori konfigurasi default Nginx
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Semua file HTML (beserta CSS jika ada di folder yang sama) disalin ke direktori publik Nginx
COPY html/ /usr/share/nginx/html/

# Menyalin entrypoint.sh ke root direktori (/)
COPY entrypoint.sh /entrypoint.sh

# Memberikan hak akses eksekusi agar script bisa dijalankan
RUN chmod +x /entrypoint.sh

# 4. Menjalankan RUN sed -i untuk mengganti placeholder (Digabung menggunakan && dalam 1 layer)
# Kita menggunakan tanda kutip ganda (" ") agar variabel ARG bisa dibaca oleh shell
RUN sed -i "s/KAMPUS_PLACEHOLDER/${KAMPUS_PLACEHOLDER}/g" /usr/share/nginx/html/*.html && \
    sed -i "s/JURUSAN_PLACEHOLDER/${JURUSAN_PLACEHOLDER}/g" /usr/share/nginx/html/*.html && \
    sed -i "s/SEMESTER_PLACEHOLDER/${SEMESTER_PLACEHOLDER}/g" /usr/share/nginx/html/*.html

# 5. Menggunakan ENTRYPOINT untuk menjalankan entrypoint.sh saat container start
ENTRYPOINT ["/entrypoint.sh"]

# Command default untuk menjalankan Nginx (akan diteruskan ke exec "$@" di dalam entrypoint.sh)
CMD ["nginx", "-g", "daemon off;"]
