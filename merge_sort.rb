# Sort an array with merge sort
def merge_sort(arr)
  return arr if arr.length <= 1

  # Split array in 2 and merge it afterwards
  mid = arr.length / 2 - 1
  arr_left = merge_sort(arr[0..mid])
  arr_right = merge_sort(arr[(mid + 1)..-1])
  
  merge(arr_left, arr_right)
end

# Merge two sorted arrays
def merge(arr_low, arr_high)
  i = 0
  j = 0
  merged_arr = []

  # Merge two arrays by iteration using indexes i and j
  while i < arr_low.length || j < arr_high.length
    if j >= arr_high.length || (i < arr_low.length && (arr_low[i] < arr_high[j]))
      merged_arr << arr_low[i]
      i += 1
    elsif i >= arr_low.length || (j < arr_high.length && (arr_low[i] > arr_high[j]))
      merged_arr << arr_high[j]
      j += 1
    else # arr_low[i] == arr_high[j]
      merged_arr << arr_low[i]
      i += 1
    end
  end

  merged_arr
end

arr_fib = [3, 2, 1, 13, 8, 5, 0, 1]
arr_2 = [105, 79, 100, 110]

p merge_sort(arr_fib)
p merge_sort(arr_2)