package lib;

import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value = "org.hibernate.jpamodelgen.JPAMetaModelEntityProcessor")
@StaticMetamodel(Books.class)
public abstract class Books_ {

	public static volatile SingularAttribute<Books, Integer> quantity;
	public static volatile SingularAttribute<Books, String> authorName;
	public static volatile SingularAttribute<Books, Double> price;
	public static volatile SingularAttribute<Books, String> bookName;
	public static volatile SingularAttribute<Books, Integer> bookId;

}

