package exple1.dao;

import java.io.Serializable;
import java.sql.Timestamp;

public class LotteryWinner implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int id;
    private String nom;
    private double montant;
    private Timestamp dateGain;
    
    public LotteryWinner() {}
    
    public LotteryWinner(String nom, double montant) {
        this.nom = nom;
        this.montant = montant;
    }
    
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNom() {
        return nom;
    }
    
    public void setNom(String nom) {
        this.nom = nom;
    }
    
    public double getMontant() {
        return montant;
    }
    
    public void setMontant(double montant) {
        this.montant = montant;
    }
    
    public Timestamp getDateGain() {
        return dateGain;
    }
    
    public void setDateGain(Timestamp dateGain) {
        this.dateGain = dateGain;
    }
}
