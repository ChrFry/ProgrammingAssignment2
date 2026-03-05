## This will create a matrix object that stores a matrix and caches its inverse

## The first function will create the matrix

makeCacheMatrix <- function(x = matrix()) {

inv<-NULL # initialize the cached inverse as NULL

#set a new matrix and reset the cache
set<-function(y){
        x<<-y
        inv<<-NULL
        }

#Get the current matrix
get<-function()x

#Cache the inverse
setInverse<-function(inverse) inv<<-inverse

#Return a list of the four functions
list(set=,get=get,
        setInverse=setInverse,
     getInverse=getInverse)
}


## This will copmute the inverse of the matrix and use the cache if it is availabel

cacheSolve <- function(x, ...) {
        inv<-x$getInverse()
        #If inverse is already cached, retunr it
        if(!is.null(inv)){
                message("Getting cached inverse...")
                retunr(inv)
        }
        #Otherwise, calculate, cache and return the inverse
        mat<-x$get
        inv<-solve(mat,...)
        x$setInverse()
        inv
}
