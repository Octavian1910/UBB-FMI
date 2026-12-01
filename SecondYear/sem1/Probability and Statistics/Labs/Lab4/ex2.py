
from scipy.stats import hypergeom, geom


# Probabilitatea de castig a unui bilet
p = 1 - hypergeom.cdf(2, 49, 6, 6)

print("Probabilitatea de castig:", p)


# i)
N = 1000

x = geom.rvs(p, size=N) - 1

print("Numarul biletelor necastigatoare:")
print(x)


# ii)
# Probabilitatea experimentala
p_exp = sum(x >= 10) / N

print("Probabilitatea experimentala:", p_exp)


# Probabilitatea teoretica
p_teoretic = (1 - p) ** 10

print("Probabilitatea teoretica:", p_teoretic)
