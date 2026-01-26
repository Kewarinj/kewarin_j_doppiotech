*** Variables ***
&{markets_locator}
...    tbl_cryto=xpath=//table[@class="hidden md:table bg-color_semantic_background_color_950 w-full"]
...    lbl_cryto_row=xpath=//table[contains(@class,"table")]//tr
...    lbl_cryto_name=xpath=//table[contains(@class,"table")]//tr[***replace***]/td[1]
...    lbl_cryto_price=xpath=//table[contains(@class,"table")]//tr[***replace***]/td[2]