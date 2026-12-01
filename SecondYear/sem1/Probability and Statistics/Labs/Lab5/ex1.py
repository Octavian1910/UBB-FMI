from scipy.stats import uniform
from random import choices
from matplotlib.pyplot import bar, show, hist, grid, legend, xticks, yticks


def my_rand_vals(x, p, N):
    U = uniform.rvs(size=N)
    X = []

    for i in range(N):
        k = 0 #bucata curenta
        s = 0 #de unde incepe bucata curenta
        while U[i] > s + p[k]: #daca a depasit bucata curenta mergem mai departe
            s += p[k]
            k += 1
        X.append(x[k])

    return X


x = [1, 2, 3, 4]
bile = [2, 3, 4, 1]
nr_total_bile = sum(bile)
p = [b / nr_total_bile for b in bile]

N = 5000

# i)
data1 = choices(x, weights=p, k=N)

# ii)
data2 = my_rand_vals(x, p, N)

# histograme
bin_edges = [k - 0.5 for k in range(1, 6)]

hist(data1, bins=bin_edges, density=True, rwidth=0.9, color='green',
     edgecolor='black', alpha=0.5, label='choices')
hist(data2, bins=bin_edges, density=True, rwidth=0.5, color='red',
     edgecolor='black', alpha=0.5, label='my_rand_vals')

xticks([1, 2, 3, 4])
grid()
legend()
show()