# Script #2: First estimates
# coordinates
xmin <- -1
xmax <- 1
ymin <- -1
ymax <- 1

# create an empty plot
plot(NULL, xlim=c(xmin, xmax), ylim=c(ymin, ymax),xlab="x", ylab="y", xaxs="i", yaxs="i")
abline(h=0)
abline(v=0)

# Theoretical, clean circle
degrees <-seq(0, 360, 1)
radians <- degrees/180*pi
polygon(cos(radians), sin(radians), col="#FF000044")

# the number of points that I need
n <- 1e4

# x and y ccordinates of two random points
x <- runif(n=n, min=xmin, max=xmax)
y <- runif(n=n, min=ymin, max=ymax)
points(x,y)


# indices of the points inside the circle or on them
within <- which(x^2 + y^2 <= 1)

points(x[within], y[within], pch=16)

# the proportion of points
length(within)/n * 4


# If you need to iterate this, you can use a prompt:
# I have this chunk of code, could you parallelize it to 4 cores?

# This is an R-friendly, vectorized implementation. It is in general fast,
# but cannot be scaled infinitely becasue of memory limitations.
# try n <- 1e12, and you will get an error for sure!
