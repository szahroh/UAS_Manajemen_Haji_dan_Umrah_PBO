package model;

public class ManasikRegistration {

    private int id; // 
    private String nama;
    private String email;
    private String noHp;
    private String pilihanManasik;
    private int serviceId;

   
    public int getId() { return id; }
    
   
    public void setId(int id) { this.id = id; }

    public String getNama() { return nama; }
    public void setNama(String nama) { this.nama = nama; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getNoHp() { return noHp; }
    public void setNoHp(String noHp) { this.noHp = noHp; }

    public String getPilihanManasik() { return pilihanManasik; }
    public void setPilihanManasik(String pilihanManasik) {
        this.pilihanManasik = pilihanManasik;
    }

    public int getServiceId() { return serviceId; }
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
}