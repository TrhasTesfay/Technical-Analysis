crossover <- function(arr1, arr2){

  if(length(arr1) != length(arr2)){
    stop("Arrays must be same length")
  }

  signals <- rep("None", length(arr1))

  for(i in 2:length(arr1)){

    if(arr1[i] > arr2[i] &&
       arr1[i-1] <= arr2[i-1]){

      signals[i] <- "Up"

    } else if(arr1[i] < arr2[i] &&
              arr1[i-1] >= arr2[i-1]){

      signals[i] <- "Down"
    }
  }

  return(signals)
}
