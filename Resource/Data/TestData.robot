*** Variables ***
${URL_1}    https://www.lotuss.com/
${URL_2}    https://www.cardx.co.th/
${index}    0
${categoty}=    //*[@id="category-level1-menu-link-${index}"]
${Product_1}    (//p[contains(text(),"XIAOMI")])[1]
${Product_2}    //h1[contains(text(),"XIAOMI")]