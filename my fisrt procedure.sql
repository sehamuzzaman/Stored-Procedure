 SELECT*FROM SALES;
 SELECT*FROM PRODUCT;


 CREATE OR REPLACE PROCEDURE Pr_buy_products()
 language plpgsql
 as $$

 declare  v_product_code  varchar(20);
          v_price         float;
 begin
      select product_code,price
	  into v_product_code,v_price
	  from product
	  where product_name='i-phone 14 pro max';


insert into sales(order_id,order_date,product_code,quantity_ordered,sale_price)
values ( 4,current_date,v_product_code ,1,(v_price*1) );
 
 update product
 set quantity_remaining =(quantity_remaining-1)
    ,quantity_sold=(quantity_sold+1)
	where product_code=v_product_code;

	raise notice 'product sold!';


 end;

 $$
 call pr_buy_products () ;