`define DATA_WIDTH 32
`define DEPTH 64
`define ADDR_WIDTH $clog2(`DEPTH)

//declaring wr_en as enum variable for easy readability whether tx is write or read
typedef enum bit {
	READ_TX   = 1'b0,
	WRITE_TX  = 1'b1
} wr_en_type;


class common;
  static int num_tx=512;
  static int num_matches;
  static int num_mismatches;
endclass

