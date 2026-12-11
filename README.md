# ece-128-final-project
ECE 128 Final Project. Accumulator for 2 by 2 matrix multiplication

### Instructions
Before simulating, first one must edit the ROM file to contain the right matrix values. The first four addresses are for the first matrix in row-column order, and next four addresses are for the second matrix also in row-column order. After that is finished, the testbench file, top_tb.v is already set up to compute the four values for the resulting matrix in row-column order. However, if one would like to change the addresses each element of the resulting matrix is stored to, all that needs to be done is changing the adr_ram variable in top_tb.v to the desired RAM address from 0-7.  All that's left to do is make sure that top_tb.v is set as the top simulation source, and then run the simulation on Vivado.
