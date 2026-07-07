package lib;

import java.sql.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value = "org.hibernate.jpamodelgen.JPAMetaModelEntityProcessor")
@StaticMetamodel(Bookizon_Members.class)
public abstract class Bookizon_Members_ {

	public static volatile SingularAttribute<Bookizon_Members, String> firstName;
	public static volatile SingularAttribute<Bookizon_Members, String> lastName;
	public static volatile SingularAttribute<Bookizon_Members, Integer> tenurePd;
	public static volatile SingularAttribute<Bookizon_Members, Double> annualCharge;
	public static volatile SingularAttribute<Bookizon_Members, Date> terminationDt;
	public static volatile SingularAttribute<Bookizon_Members, Date> dateOfReg;
	public static volatile SingularAttribute<Bookizon_Members, String> email;
	public static volatile SingularAttribute<Bookizon_Members, Integer> memberId;
	public static volatile SingularAttribute<Bookizon_Members, String> contactNo;
	public static volatile SingularAttribute<Bookizon_Members, Double> refundAmt;

}

