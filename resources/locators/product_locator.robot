*** Variables ***
&{product_page}    
...    Product_need=product-result-title
...    Product_in_product_page=(//p[contains(text(),"XIAOMI")])[1]
...    Product_in_productdetail_page=//h1[contains(text(),"XIAOMI")]
...    ClosePopUpProduct=//img[@alt="close"]