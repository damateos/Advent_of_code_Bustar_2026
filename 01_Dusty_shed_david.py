import numpy as np
import pandas as pd

def dusty_shed(file: str, n_items: int = 3, desc: bool = True) -> int:
    order_direction = 1 if desc else -1
    data = np.loadtxt(file, dtype=int)

    values, count = np.unique(data, return_counts=True)
    recs = np.rec.fromarrays([values, count], names="value,count")

        
    order = np.argsort(recs["count"])[::order_direction] 
    result = np.prod(recs[order[:n_items]]["value"])
    return result
