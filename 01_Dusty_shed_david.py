import numpy as np
import pandas as pd

data = np.loadtxt("input/01_input", dtype=int)
data = np.loadtxt("private/01_input", dtype=int)

values, count = np.unique(data, return_counts=True)

recs = np.rec.fromarrays([values, count], names="value,count")

order = np.argsort(recs["count"])[::-1] 
np.prod(recs[order[:3]]["value"])

order = np.argsort(recs["count"])
np.prod(recs[order[:3]]["value"])