module digitaltube_convert (
    input [3:0] number,
    output [7:0] control_out
);

assign control_out[0] = !(number[3] | ((number[2]|(!number[0]|number[1]))&(!number[2]|(number[0]|number[1]))));
assign control_out[1] = !(number[3] | (((number[1]|!number[0])&(!number[1]|number[0])) | !number[2]));
assign control_out[2] = !(number[3] | (number[2] | (number[0]|!number[1])));
assign control_out[3] = !(number[3] | ((number[2] | (!number[0]|number[1]))&(!number[2]|((number[1]|number[0])&(!number[1]|!number[0])))));
assign control_out[4] = !((number[3] | ((number[2]|!number[0])&(!number[2]|(number[1]&!number[0])))) & (!number[3]|!number[0]));
assign control_out[5] = !(number[3] | ((number[2]|!(number[0]|number[1]))&(!number[2]|(!number[0]|!number[1]))));
assign control_out[6] = !(number[3] | ((number[2]|number[1])&(!number[2]|(!number[0]|!number[1]))));
assign control_out[7] = !(1'b0);

endmodule;