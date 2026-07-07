package lib;

import javax.persistence.Entity;
import javax.persistence.Table;
import javax.persistence.Column;
import javax.persistence.Id;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import java.sql.Date;

@Entity
@Table(name = "BOOKIZON_MEMBER")
public class Bookizon_Members {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MEMBER_ID")
    private int memberId;

    @Column(name = "FNAME", nullable = false)
    private String firstName;

    @Column(name = "LNAME", nullable = false)
    private String lastName;

    @Column(name = "EMAIL", nullable = false, unique = true)
    private String email;

    @Column(name = "CONTACT_NO", nullable = false)
    private String contactNo;

    @Column(name = "DATE_OF_REG", nullable = false)
    private Date dateOfReg;

    @Column(name = "TENURE_PD", nullable = false)
    private int tenurePd;

    @Column(name = "ANNUAL_CHARGE", nullable = false)
    private double annualCharge;

    @Column(name = "TERMINATION_DT")
    private Date terminationDt;

    @Column(name = "REFUND_AMT")
    private double refundAmt;

    // Getters and Setters
    public int getMemberId() { return memberId; }
    public void setMemberId(int memberId) { this.memberId = memberId; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getContactNo() { return contactNo; }
    public void setContactNo(String contactNo) { this.contactNo = contactNo; }

    public Date getDateOfReg() { return dateOfReg; }
    public void setDateOfReg(Date dateOfReg) { this.dateOfReg = dateOfReg; }

    public int getTenurePd() { return tenurePd; }
    public void setTenurePd(int tenurePd) { this.tenurePd = tenurePd; }

    public double getAnnualCharge() { return annualCharge; }
    public void setAnnualCharge(double annualCharge) { this.annualCharge = annualCharge; }

    public Date getTerminationDt() { return terminationDt; }
    public void setTerminationDt(Date terminationDt) { this.terminationDt = terminationDt; }

    public double getRefundAmt() { return refundAmt; }
    public void setRefundAmt(double refundAmt) { this.refundAmt = refundAmt; }
}
