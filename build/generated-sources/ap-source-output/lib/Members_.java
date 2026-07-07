package lib;

import java.sql.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value = "org.hibernate.jpamodelgen.JPAMetaModelEntityProcessor")
@StaticMetamodel(Members.class)
public abstract class Members_ {

	public static volatile SingularAttribute<Members, Date> terminationDate;
	public static volatile SingularAttribute<Members, String> firstName;
	public static volatile SingularAttribute<Members, String> lastName;
	public static volatile SingularAttribute<Members, Date> dateReg;
	public static volatile SingularAttribute<Members, Double> fees;
	public static volatile SingularAttribute<Members, String> emailId;
	public static volatile SingularAttribute<Members, Integer> id;
	public static volatile SingularAttribute<Members, Integer> tenure;
	public static volatile SingularAttribute<Members, String> paymentStatus;
	public static volatile SingularAttribute<Members, String> contactNo;
	public static volatile SingularAttribute<Members, Double> refundAmt;

}

