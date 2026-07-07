/*
package lib;

import javax.persistence.Entity;
import javax.persistence.Table;
import javax.persistence.Column;
import javax.persistence.Id;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import java.sql.Date;

@Entity
@Table(name = "MEMBERS")
public class Members {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private int id;

    @Column(name = "FNAME", nullable = false)
    private String firstName;

    @Column(name = "LNAME", nullable = false)
    private String lastName;

    @Column(name = "EMAILID", nullable = false, unique = true)
    private String emailId;

    @Column(name = "CONTACTNO", nullable = false)
    private String contactNo;

    @Column(name = "TENURE", nullable = false)
    private int tenure;

    @Column(name = "FEES", nullable = false)
    private double fees;

    @Column(name = "PAYMENTSTATUS", nullable = false)
    private String paymentStatus;

    @Column(name = "DATEREG", nullable = false)
    private Date dateReg;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmailId() { return emailId; }
    public void setEmailId(String emailId) { this.emailId = emailId; }

    public String getContactNo() { return contactNo; }
    public void setContactNo(String contactNo) { this.contactNo = contactNo; }

    public int getTenure() { return tenure; }
    public void setTenure(int tenure) { this.tenure = tenure; }

    public double getFees() { return fees; }
    public void setFees(double fees) { this.fees = fees; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public Date getDateReg() { return dateReg; }
    public void setDateReg(Date dateReg) { this.dateReg = dateReg; }
}


*/


package lib;

import javax.persistence.Entity;
import javax.persistence.Table;
import javax.persistence.Column;
import javax.persistence.Id;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import java.sql.Date;

@Entity
@Table(name = "MEMBERS")
public class Members {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private int id;

    @Column(name = "FNAME", nullable = false)
    private String firstName;

    @Column(name = "LNAME", nullable = false)
    private String lastName;

    @Column(name = "EMAILID", nullable = false, unique = true)
    private String emailId;

    @Column(name = "CONTACTNO", nullable = false)
    private String contactNo;

    @Column(name = "TENURE", nullable = false)
    private int tenure;

    @Column(name = "FEES", nullable = false)
    private double fees;

    @Column(name = "PAYMENTSTATUS", nullable = false)
    private String paymentStatus;

    @Column(name = "DATEREG", nullable = false)
    private Date dateReg;

    @Column(name = "TERMINATION_DT")
    private Date terminationDate;

    @Column(name = "REFUND_AMT")
    private double refundAmt;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmailId() { return emailId; }
    public void setEmailId(String emailId) { this.emailId = emailId; }

    public String getContactNo() { return contactNo; }
    public void setContactNo(String contactNo) { this.contactNo = contactNo; }

    public int getTenure() { return tenure; }
    public void setTenure(int tenure) { this.tenure = tenure; }

    public double getFees() { return fees; }
    public void setFees(double fees) { this.fees = fees; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public Date getDateReg() { return dateReg; }
    public void setDateReg(Date dateReg) { this.dateReg = dateReg; }

    public Date getTerminationDate() { return terminationDate; }
    public void setTerminationDate(Date terminationDate) { this.terminationDate = terminationDate; }

    public double getRefundAmt() { return refundAmt; }
    public void setRefundAmt(double refundAmt) { this.refundAmt = refundAmt; }
}
