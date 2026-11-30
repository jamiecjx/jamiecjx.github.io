using LinearAlgebra, Plots

# Histogramming the Gaussian Orthogonal Ensemble

n=1000
A = randn(n, n)
X = (A + A')/(√(2n))

xv = -2:0.01:2
histogram(eigvals(X), bins=50, normalize=:pdf, label="Eigenvalues of GOE", alpha=0.5)
f_semi(x) = √(4-x^2)/(2π)
plot!(xv, f_semi.(xv), label="Semicircle density", linewidth=5, ylims=(0,0.4))