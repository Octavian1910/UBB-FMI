from scipy.stats import bernoulli, binom
from matplotlib.pyplot import bar, show, hist, grid, legend, xticks


# a)
def deplasare(n, p):
    pozitie = 0
    pozitii = [0]

    X = bernoulli.rvs(p, size=n)

    for x in X:
        y = 2 * x - 1
        pozitie += int(y)
        pozitii.append(pozitie)

    return pozitii


print(deplasare(5, 0.6))


# b)
n = 6
p = 0.6

pozitii_finale = []

for i in range(1000):
    pozitii = deplasare(n, p)
    pozitii_finale.append(pozitii[-1])

bin_edges = [k - 1 for k in range(-n, n + 2, 2)]

hist(pozitii_finale, bins=bin_edges, rwidth=0.9)
xticks(range(-n, n + 1, 2))
grid()
show()

# c)
def deplasare_cerc(nr_pasi, p, n):
    pozitie = 0
    pozitii = [0]

    X = bernoulli.rvs(p, size=nr_pasi)

    for x in X:
        y = 2 * x - 1
        pozitie = (pozitie + y) % n
        pozitii.append(pozitie)

    return pozitii


nr_pasi = 10
p = 0.6
n = 5


pozitii_finale = []

for i in range(1000):
    pozitii = deplasare_cerc(nr_pasi, p, n)
    pozitii_finale.append(pozitii[-1])


prob_teoretice = [0] * n

for k in range(nr_pasi + 1):
    pozitie = (2 * k - nr_pasi) % n
    prob = binom.pmf(k, nr_pasi, p)
    prob_teoretice[pozitie] += prob


bin_edges = [k - 0.5 for k in range(n + 1)]

hist(pozitii_finale, bins=bin_edges, density=True, rwidth=0.9)


bar(range(n), prob_teoretice, width=0.4, color = 'red')

xticks(range(n))
grid()
legend(["Experimental", "Teoretic"])
show()