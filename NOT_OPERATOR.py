total_records = 105
batch_size = 10

full_batches = total_records // batch_size
remaining_records = total_records % batch_size

print("Full batches:", full_batches)
print("Remaining records:", remaining_records)