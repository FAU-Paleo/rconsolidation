# Script #3: How fast is our estimator?
# coordinates
xmin <- -1
xmax <- 1
ymin <- -1
ymax <- 1

# the number of points that I need
n <- 1e2

system.time({
	# x and y coordinates of two random points
	x <- runif(n=n, min=xmin, max=xmax)
	y <- runif(n=n, min=ymin, max=ymax)

	# indices of the points inside the circle or on them
	within <- which(x^2 + y^2 <= 1)

	# the proportion of points
	piEstimate <- length(within)/n * 4
})

piEstimate

