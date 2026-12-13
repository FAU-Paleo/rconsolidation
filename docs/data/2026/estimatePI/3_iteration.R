# Script #4: Plain for loops
# coordinates
xmin <- -1
xmax <- 1
ymin <- -1
ymax <- 1

# the number of points that I need
n <- 1e6

system.time({
# the number of points inside the circle
nInside <- 0

#
for(i in 1:n){
  # generate a single point
  x <- runif(n=1, min=xmin, max=xmax)
  y <- runif(n=1, min=ymin, max=ymax)
  # if inside we can add 1
  if(x^2 + y^2 <= 1){
    nInside <- nInside + 1
  }
}

})

# our estimate
piEstimate <- nInside/n * 4
piEstimate

# This is typically much slower in R (other languages it might be just fine!)
# But this can run forever!
