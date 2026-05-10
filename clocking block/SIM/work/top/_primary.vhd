library verilog;
use verilog.vl_types.all;
entity top is
    generic(
        cycle           : integer := 10
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of cycle : constant is 1;
end top;
