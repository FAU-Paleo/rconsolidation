# Script number one: Proof of concept - estimating the area of a square based on random points

# create an empty plot
plot(NULL, xlim=c(0, 2), ylim=c(0, 2),xlab="x", ylab="y", xaxs="i", yaxs="i")
abline(h=1)
abline(v=1)

# the number of points that I need
n <- 10000

# x and y ccordinates of two random points
x <- runif(n=n, min=0, max=2)
y <- runif(n=n, min=0, max=2)
points(x,y)
rect(xleft=0, xright=1, ybottom=0, ytop=1, col="#FF000044")

# indices of the points inside the rectangle
within <- which(x<1 & y<1)

points(x[within], y[within], pch=16)

# the proportion of points - should get close to 0.25 as n increases
length(within)/n
  
