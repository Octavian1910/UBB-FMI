from scipy.stats import uniform, geom
from matplotlib.pyplot import bar, show, hist, grid, legend, xticks

# i)
p = 0.1
N = 5000

# ii)
U = uniform.rvs(size=N)
X = []

for i in range(N):
    k = 0
    s = 0
    while U[i] > s + geom.pmf(k + 1, p):
        s += geom.pmf(k + 1, p)
        k += 1
    X.append(k)

# iii)
bin_edges = [k - 0.5 for k in range(22)]

hist(X, bins=bin_edges, weights=[1/N]*N, rwidth=0.9, color='green',
     edgecolor='black', alpha=0.5, label='frecvente relative')

distribution = dict([(k, geom.pmf(k + 1, p)) for k in range(21)])

bar(list(distribution.keys()), list(distribution.values()), width=0.5,
    color='red', edgecolor='black', alpha=0.6, label='probabilitati')

xticks(range(21))
grid()
legend(loc='upper right')
show()
