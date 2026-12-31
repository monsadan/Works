/* Multiplier and two-sided coverage of the t interval as written in HW4 vs the 95% one */
data multipliers;
  do n = 10, 15, 30, 100;
    t_as_written = tinv(0.95, n-1);
    t_95         = tinv(0.975, n-1);
    z            = 1.96;
    cover_as_written = 1 - 2*(1 - probt(t_as_written, n-1));
    cover_95         = 1 - 2*(1 - probt(t_95, n-1));
    output;
  end;
run;

proc print data=multipliers noobs;
  format t_as_written t_95 z 6.3 cover_as_written cover_95 6.3;
run;
