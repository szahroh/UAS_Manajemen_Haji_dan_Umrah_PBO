package model;

public class UmrohRegistration {
    private int id; // Tambahkan ini
    private String nama;
    private String email;
    private String noHP;
    private String jenisKelamin;
    private String tanggalKeberangkatan;
    private String alamat;
    private int serviceId;

    
    public UmrohRegistration() {}
    
    
    public UmrohRegistration(int id, String nama, String email, String noHP, 
                            String jenisKelamin, String tanggalKeberangkatan, 
                            String alamat, int serviceId) {
        this.id = id;
        this.nama = nama;
        this.email = email;
        this.noHP = noHP;
        this.jenisKelamin = jenisKelamin;
        this.tanggalKeberangkatan = tanggalKeberangkatan;
        this.alamat = alamat;
        this.serviceId = serviceId;
    }

   
    public int getId() { return id; }
    
    
    public void setId(int id) { this.id = id; }

   
    public String getNama() { return nama; }
    public void setNama(String nama) { this.nama = nama; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getNoHP() { return noHP; }
    public void setNoHP(String noHP) { this.noHP = noHP; }

    public String getJenisKelamin() { return jenisKelamin; }
    public void setJenisKelamin(String jenisKelamin) { this.jenisKelamin = jenisKelamin; }

    public String getTanggalKeberangkatan() { return tanggalKeberangkatan; }
    public void setTanggalKeberangkatan(String tanggalKeberangkatan) {
        this.tanggalKeberangkatan = tanggalKeberangkatan;
    }

    public String getAlamat() { return alamat; }
    public void setAlamat(String alamat) { this.alamat = alamat; }

    public int getServiceId() { return serviceId; }
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
}