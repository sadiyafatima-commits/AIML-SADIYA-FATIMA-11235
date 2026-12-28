# Bayesian Network

P_B = 0.01
P_E = 0.02

P_A_BE = 0.95
P_A_BnE = 0.94
P_A_nBE = 0.29
P_A_nBnE = 0.001

P_J_A = 0.90
P_J_nA = 0.05

P_M_A = 0.70
P_M_nA = 0.01

# Calculate joint probability
def joint(B, E, A, J, M):
    p_b = P_B if B else 1 - P_B
    p_e = P_E if E else 1 - P_E

    if B and E:
        p_a = P_A_BE
    elif B:
        p_a = P_A_BnE
    elif E:
        p_a = P_A_nBE
    else:
        p_a = P_A_nBnE

    p_j = P_J_A if A else P_J_nA
    p_m = P_M_A if A else P_M_nA

    return p_b * p_e * p_a * p_j * p_m

# Probability of John and Mary calling
total = 0
burglary = 0

for B in [True, False]:
    for E in [True, False]:
        for A in [True, False]:
            p = joint(B, E, A, True, True)
            total += p

            if B:
                burglary += p

print("P(Burglary | John and Mary call):")
print(burglary / total)