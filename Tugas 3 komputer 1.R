getwd()
setwd("C:/R")
getwd()

# TUGAS 3 KOMPUTER 1. 40
#Nama   : Roy Andayana
#NIM    : 054713381
#UPBJJ  : UT-BANDUNG

# SOAL NO 1.
# Buatlah kurval normal dengan nilai -4<x<4, panjang 500, keterangan sumbu (x,y) = (x, density) dan garis sumbu x di tandai dengan warna hijau. 
# Lampirkan perintah dan output R
# JAWABAN
# Membuat data dari distribusi normal standar

x<-seq(-4,4, length=500)
y<-dnorm(x)
plot(x, dnorm(x), xlab=x, ylab="density", main= "KURVA NORMAL", col="red", lwd =1)
abline(h=0, col="green", lwd=3)

#Soal No. 2
#Tuliskan perintah untuk membangkitkan data binomial dengan jumlah observasi (n)=30, 
#banyaknya percobaan (size) sebesar 10 dan peluang sukses sebesar 0,25, 
#kemudian simpan hasilnya dalam matriks data_binomial, dengan jumlah kolom 5.
#(Lampirkan output R)

#jawaban
a<-rbinom(30, size=10, prob=0.25)

data_binomial<- matrix(a,ncol=5 )
data_binomial

#3.	Gunakan  "for" untuk menghitung penjumlahan bilangan 1-10, nilai dari penjumlahan = -110. 
#(lampirkan perintah dan output R)

#jawaban

sum=0
for (i in 1:10)
{
sum=sum+i
b= -2*sum}
b

