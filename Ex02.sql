USE RikkeiClinicDB;
drop procedure addinventory ;
delimiter //
create procedure addinventory (in p_item_id int, in p_quantity int )
begin
if p_quantity > 0 then 
	update inventory
	set stock_quantity = stock_quantity + p_quantity
	where item_id = p_item_id;
    select 'Cap nhat thanh cong';
else 
	select 'cap nhat khong thanh cong';
end if;
end //
delimiter ;

call addinventory(10, 500); 
--  phần mềm chưa có cơ chế chặn lỗi, giới hạn của kiểu int
-- bao gồm cả số âm nên n hập và là hợp lệ khi tính ra số lượng tồn kho
-- vô tình gây lỗi gây mất hàng trong kho của hệ thống


select * from inventory;