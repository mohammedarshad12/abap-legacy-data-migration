CLASS zcl_emp_migration_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_emp_migration_test IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    TYPES:
      BEGIN OF ty_old_emp,
        id    TYPE i,
        fname TYPE string,
        lname TYPE string,
        sal   TYPE p LENGTH 8 DECIMALS 2,
      END OF ty_old_emp.

    TYPES tt_old_emp TYPE STANDARD TABLE OF ty_old_emp
                     WITH EMPTY KEY.

    TYPES:
      BEGIN OF ty_new_emp,
        employee_id    TYPE i,
        first_name     TYPE string,
        last_name      TYPE string,
        monthly_salary TYPE p LENGTH 8 DECIMALS 2,
        currency       TYPE c LENGTH 3,
      END OF ty_new_emp.

    TYPES tt_new_emp TYPE STANDARD TABLE OF ty_new_emp
                     WITH EMPTY KEY.

    DATA:
      lt_old TYPE tt_old_emp,
      lt_new TYPE tt_new_emp.

       lt_old = VALUE #(

      ( id = 101 fname = 'John' lname = 'Smith' sal = '5000' )

      ( id = 102 fname = 'Mary' lname = 'Jane' sal = '7000' )

      ( id = 103 fname = 'Tom' lname = 'Lee' sal = '-1000' )

    ).

        lt_new = VALUE #( ( employee_id = 0   currency    = 'USD')
                               ).
             DELETE lt_old WHERE sal < 0.

      lt_new = CORRESPONDING #(
      BASE ( lt_new )

      lt_old

      MAPPING

        employee_id    = id
        first_name     = fname
        last_name      = lname
        monthly_salary = sal

    ).

        LOOP AT lt_new INTO DATA(ls_new).

      out->write(

        |ID: { ls_new-employee_id } |
        && |Name: { ls_new-first_name } { ls_new-last_name } |
        && |Salary: { ls_new-monthly_salary } |
        && |Currency: { ls_new-currency }|

      ).

    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
