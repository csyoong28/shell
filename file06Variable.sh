#!/bin/sh

### local variable
echo "show local variable"
calculateSum(){
  sum=50  # local variable
  echo "Sum inside function: $sum"
}

echo "Sum outside function: $sum"  # will not display anything
calculateSum


##### Global variable
echo ""
echo "show global variable"
total=100

# Function accessing global variable
showTotal() {
  echo "Total inside function: $total"
}

# Accessing global variable outside function
echo "Total outside function: $total"

# Call the function
showTotal

### export 
echo ""
echo "show export"
# Export to make it available to child script  
export total  
  
# Run child script  
sh file07Child.sh