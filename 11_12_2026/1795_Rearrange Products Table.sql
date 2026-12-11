--1795. Rearrange Products Table
select * from products
UNPIVOT (
    price FOR store IN (
        store1 as 'store1',
        store2 as 'store2',
        store3 as 'store3'))
--unpivot nullarý iþleme almaz
--burada case sensitivity sorunu oldu alias kullandým