## Creating the matrix object that stores a matrix and caches the inverse

## Write a short comment describing this function

makeCacheMatrix <- function(x = matrix()) {
        inv<-NULL #initialise the cached inverse as NULL

        #Set a new matrix and reset the cache
        set<-function(y){
                x<<-y
                inv<<-NULL
                }

        #Get the current marix
        get<-function() x

        #Cache the inverse
        setInverse<-function(inverse)inv<<inverse

        #Retrieve the cached inverse
        getInverse<-function()inv

        #Return a list of four functions
        list(set=set,get=get,
             setInverse=setInverse,
             getInverse=getInverse)
}


## This will compute the inverse of the matrix created above, using the cache if available

cacheSolve <- function(x, ...) {
        inv<-x$getInverse()

        #If the inverse is already cached, return it
        if(!is.null(inv)){
                message("Getting cached inverse...")
                retunr(inv)
                }

        #Otherwise, calculate, cache, and return inverse
        mat<-x$get()
        inv<-solve(mat,...)
        x$setInverse(inv)
        inv
}
