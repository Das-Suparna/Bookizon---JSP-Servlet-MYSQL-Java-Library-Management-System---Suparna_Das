package library;

import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value = "org.hibernate.jpamodelgen.JPAMetaModelEntityProcessor")
@StaticMetamodel(Book.class)
public abstract class Book_ {

	public static volatile SingularAttribute<Book, Integer> quantity;
	public static volatile SingularAttribute<Book, String> authorName;
	public static volatile SingularAttribute<Book, Double> price;
	public static volatile SingularAttribute<Book, String> bookName;
	public static volatile SingularAttribute<Book, Long> bookId;

}

