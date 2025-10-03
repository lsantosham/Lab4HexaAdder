module sevenseg(
    input  logic [3:0] data,
    output logic [6:0] segments );
    // segments[6] = g, segments[0] = a

    assign segments[6] = (~|data)                                
                       | (&{~data[3:1], data[0]})                
                       | (&{~data[3], data[2:0]});             

    assign segments[5] = (&{~data[3:1], data[0]})                
                       | (&{~data[3:2], data[1], ~data[0]})      
                       | (&{~data[3:2], data[1:0]})              
                       | (&{~data[3], data[2:0]})                
                       | (&{data[3:2], ~data[1], data[0]})
							  | (&{data[3:2], ~data[1:0]});      

    assign segments[4] = (&{~data[3:1], data[0]})
                       | (&{~data[3:2], data[1:0]})
                       | (&{~data[3], data[2], ~data[1:0]})
                       | (&{~data[3], data[2], ~data[1], data[0]})
                       | (&{~data[3], data[2:0]})
                       | (&{data[3], ~data[2:1], data[0]});

    assign segments[3] = (&{~data[3:1], data[0]})
                       | (&{~data[3], data[2], ~data[1:0]})
                       | (&{~data[3], data[2:0]})
							  | (&{data[3], ~data[2:1], data[0]})
							  | (&{data[3], ~data[2], data[1], ~data[0]}) 
							  | (&data);
	
	assign segments[2]  = (&{~data[3:2],data[1],~data[0]})
							  | (&{data[3:1], ~data[0]})
							  | (&data)
							  | (&{data[3:2], ~data[1:0]});
	
	assign segments[1]  = (&{~data[3], data[2], ~data[1], data[0]})
							  | (&{~data[3], data[2:1], ~data[0]})
							  | (&{data[3],~data[2], data[1:0]})
							  | (&{data[3:1], ~data[0]})
							  | (&data)
							  | (&{data[3:2], ~data[1:0]});
							  
	assign segments[0]  = (&{~data[3:1],data[0]})
							  | (&{~data[3], data[2], ~data[1:0]})
							  | (&{data[3], ~data[2], data[1:0]})
							  | (&{data[3:2], ~data[1], data[0]})
							  | (&{data[3:2], ~data[1:0]});
endmodule