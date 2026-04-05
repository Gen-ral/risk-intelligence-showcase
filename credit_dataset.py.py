import pandas as pd
import matplotlib.pyplot as plt
df=pd.read_csv('german_sql.csv')
df.head()
df.info()
df.describe()

df.drop(columns=['row_num','MyUnknownColumn'],inplace=True, errors='Ignore')
df.rename(columns={'Credit amount' : 'Credit_Amount',
                    'Credit duration' : 'Credit_Duration',
                        'Checking account' : 'Checking_Account'
                    }, inplace=True)

df.isnull().sum()
risk_distribution = df['risk_category'].value_counts(normalize=True)
avg_credit_amount = df.groupby('risk_category')['Credit_Amount'].mean()
avg_duration = df.groupby('risk_category')['duration_years'].mean()
job_risk= pd.crosstab(df['Job'], df['risk_category'])
housing_risk= pd.crosstab(df['Housing'], df['risk_category'])
purpose_risk= pd.crosstab(df['Purpose'], df['risk_category'])
print("Risk Category Distribution:\n", risk_distribution)
print("\nAverage Credit Amount by Risk Category:\n", avg_credit_amount)
print("\nAverage Duration (Years) by Risk Category:\n", avg_duration)
print("\nJob Type by Risk Category:\n", job_risk)   
print("\nHousing Situation by Risk Category:\n", housing_risk)  
print("\nPurpose of Loan by Risk Category:\n", purpose_risk)        
df['age_group']= pd.cut(df['Age'], bins=[18, 30, 50, 100], 
                        labels=['Young', 'Middle-aged', 'Senior'])
df['loan_size']= pd.cut(df['Credit_Amount'], bins=[0, 2000, 5000, 20000],
                        labels=['Small', 'Medium', 'Large'])
df['risk_category'].value_counts().plot(kind='bar')
plt.title('Distribution of Risk Categories')
plt.xlabel('Risk Category')
plt.ylabel('Number of Customers')
plt.show()
pd.crosstab(df['Job'], df['risk_category']).plot(kind='bar', stacked=True)
plt.title('Risk Category by Number of Jobs')
plt.xlabel('Number of Jobs')  
plt.ylabel('Number of Customers')
plt.show()  

df.to_csv("german_python.csv", index=False)
