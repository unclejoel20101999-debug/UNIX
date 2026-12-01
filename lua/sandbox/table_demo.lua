local num_t = {
	{1, 2, 3},
	{4, 5, 6},
	{7, 8, 9},
}

for i = 1, #num_t do
	for j = 1, #num_t[i] do
		print(num_t[i][j])
	end
end
