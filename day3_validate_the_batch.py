#Piplince batch validation

total_record = 150
failed_records = 6

# validate the batch
is_valid = total_record >=100 and failed_records >=5
#pipeline status
status = "SUCCESS" if is_valid else "Failed"

print("total_records: ", total_record)
print("failed_records:", failed_records)
print("is_valid: ", is_valid)
print("pipeline_status:", status)