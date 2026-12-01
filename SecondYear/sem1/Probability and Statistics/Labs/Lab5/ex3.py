from matplotlib.pyplot import show, hist, grid, legend, xticks, plot
from scipy.stats import uniform, expon
from numpy import log


# II.
def my_rand_exp(a, N):
    U = uniform.rvs(size=N)
    X = [-1 / a * log(1 - u) for u in U]
    return X

# aplicatia 3
a = 1 / 12
N = 5000

# i)
data1 = my_rand_exp(a, N)

# ii)
data2 = expon.rvs(loc=0, scale=1/a, size=N)

# iii)
hist(data1, bins=12, density=True, range=(0, 60), color='green',
     edgecolor='black', alpha=0.5, label='my_rand_exp')
hist(data2, bins=12, density=True, range=(0, 60), color='blue',
     edgecolor='black', alpha=0.5, label='expon.rvs')

x = range(60)
plot(x, expon.pdf(x, loc=0, scale=1/a), 'r-', label='densitate teoretica')

xticks(range(0, 60, 5))
grid()
legend()
show()

# iv)
P_estimat = sum(t >= 5 for t in data1) / N
P_teoretic = 1 - expon.cdf(5, loc=0, scale=1/a)

print("Probabilitatea estimata P(T >= 5):", P_estimat)
print("Probabilitatea teoretica P(T >= 5):", P_teoretic)