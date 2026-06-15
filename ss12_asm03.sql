-- function cập nhật tồn kho
create or replace function update_stock()
returns trigger
as $$
begin
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;

    return new;
end;
$$ language plpgsql;

-- trigger giảm tồn kho sau khi bán
create trigger trg_update_stock
after insert
on sales
for each row
execute function update_stock();

-- thêm đơn hàng
insert into sales(product_id, quantity)
values (1, 2);

-- kiểm tra tồn kho
select * from products;