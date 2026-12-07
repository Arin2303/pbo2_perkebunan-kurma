/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package konfigdb;

import java.sql.*;
import javax.swing.JOptionPane;
    
/**
 *
 * @author User
 */
public class crud {
    
    public Connection koneksiDB;
    private String username="root";
    private String password="";
    private String jdbcurl="jdbc:mysql://localhost:3306/perkebunan_kurma?useSSL=false&allowPublicKeyRetrieval=true";
    public crud(){
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.koneksiDB= DriverManager.getConnection(jdbcurl,username,password);
            System.out.print("database terkoneksi");
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Koneksi ke database perkebunan_kurma gagal.\n"
                    + "Pastikan MySQL Laragon sudah berjalan dan perkebunan_kurma.sql sudah di-import.\n\n"
                    + e.getMessage());
        }
    }
    
    // cek apakah sebuah id ada di tabel induk (tabel dan kolom berasal dari kode, bukan input pengguna)
    private boolean idAda(String tabel, String kolom, String nilai) throws SQLException {
        PreparedStatement cari=koneksiDB.prepareStatement("select 1 from "+tabel+" where "+kolom+"=?");
        cari.setString(1, nilai);
        ResultSet data=cari.executeQuery();
        return data.next();
    }
    
    // cek id investor dan id kavling sudah terdaftar di tabel induknya
    private boolean cekRelasi(String idInvestor, String idKavling) throws SQLException {
        if (!idAda("investor", "id_investor", idInvestor)) {
            JOptionPane.showMessageDialog(null, "ID Investor "+idInvestor+" tidak ditemukan di tabel investor");
            return false;
        }
        if (!idAda("kavling", "id_kavling", idKavling)) {
            JOptionPane.showMessageDialog(null, "ID Kavling "+idKavling+" tidak ditemukan di tabel kavling");
            return false;
        }
        return true;
    }
    
    private boolean cekKoneksi(){
        if (koneksiDB==null) {
            JOptionPane.showMessageDialog(null, "Tidak ada koneksi ke database");
            return false;
        }
        return true;
    }
    
    // id_k_tanaman AUTO_INCREMENT, jadi tidak ikut di-insert
    public boolean simpanTanaman(String status, String gambar,
            String idInvestor, String idKavling){
        
        if (!cekKoneksi()) return false;
        try {
            if (!cekRelasi(idInvestor, idKavling)) return false;
            String sqlSimpan="insert into k_tanaman (status, gambar, id_investor, id_kavling)"
                    + " values (?, ?, ?, ?)";
            PreparedStatement ps=koneksiDB.prepareStatement(sqlSimpan);
            ps.setString(1, status);
            ps.setString(2, gambar);
            ps.setString(3, idInvestor);
            ps.setString(4, idKavling);
            ps.executeUpdate();
            JOptionPane.showMessageDialog(null, "data berhasil disimpan");
            return true;
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Gagal menyimpan data: "+e.getMessage());
            return false;
        }
    }
    
    public boolean hapusTanaman(int id){
        if (!cekKoneksi()) return false;
        try {
            String sqlHapus="delete from k_tanaman where id_k_tanaman=?";
            PreparedStatement ps=koneksiDB.prepareStatement(sqlHapus);
            ps.setInt(1, id);
            int hasil=ps.executeUpdate();
            if (hasil==0) {
                JOptionPane.showMessageDialog(null, "data dengan ID "+id+" tidak ditemukan");
                return false;
            }
            JOptionPane.showMessageDialog(null, "data berhasil di hapus");
            return true;
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Gagal menghapus data: "+e.getMessage());
            return false;
        }
    }
    
    public boolean ubahTanaman(int id, String status, String gambar,
            String idInvestor, String idKavling){
        
        if (!cekKoneksi()) return false;
        try {
            if (!cekRelasi(idInvestor, idKavling)) return false;
            String sqlUbah="update k_tanaman set status=?, gambar=?, id_investor=?, id_kavling=? where id_k_tanaman=?";
            PreparedStatement ps=koneksiDB.prepareStatement(sqlUbah);
            ps.setString(1, status);
            ps.setString(2, gambar);
            ps.setString(3, idInvestor);
            ps.setString(4, idKavling);
            ps.setInt(5, id);
            int hasil=ps.executeUpdate();
            if (hasil==0) {
                JOptionPane.showMessageDialog(null, "data dengan ID "+id+" tidak ditemukan");
                return false;
            }
            JOptionPane.showMessageDialog(null, "data berhasil diubah");
            return true;
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Gagal mengubah data: "+e.getMessage());
            return false;
        }
    }
}
