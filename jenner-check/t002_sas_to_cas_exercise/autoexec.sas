/* cap input rows for the captured run */
options obs=100;

/* sample customer_info rows standing in for the author's library */
libname mysas base "./";
data mysas.customer_info;
   length Customer_Name $ 24 City $ 16 Postal_Code $ 8 State_Province $ 4
          Customer_Group $ 40 Continent $ 12;
   input Customer_Name & $ City $ Postal_Code $ State_Province $ quantity
         Order_Date : date9. Customer_BirthDate : date9. Cost
         Customer_Group & $ Continent $;
   format Order_Date Customer_BirthDate date9.;
datalines;
Ada Okafor  Lagos  100001  LA  1  05MAR2020  12JUL1985  120.50  Orion Club Gold members  Africa
Kofi Mensah  Accra  233001  GA  3  17JUN2021  03FEB1979  80.00  Internet/Catalog Customers  Africa
Lena Berg  Oslo  0150  OS  2  22SEP2019  30NOV1990  200.25  Orion Club members  Europe
Tomas Novak  Prague  11000  PR  4  01JAN2022  14APR1982  45.10  Orion Club Gold members  Europe
Mei Chen  Taipei  100  TP  5  09AUG2020  21MAY1995  310.00  Internet/Catalog Customers  Asia
Sara Haddad  Cairo  11511  CA  1  11NOV2021  08SEP1988  99.99  Orion Club Gold members  Africa
Omar Said  Cairo  11511  CA  2  12DEC2021  19JAN1991  150.00  Orion Club members  Africa
Ravi Rao  Pune  411001  MH  3  04APR2018  02JUN1977  72.30  Internet/Catalog Customers  Asia
;
run;
