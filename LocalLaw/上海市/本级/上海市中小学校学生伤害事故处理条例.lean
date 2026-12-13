import Std

/- 《上海市中小学校学生伤害事故处理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
-/

namespace LocalLaw.«上海市».«上海市中小学校学生伤害事故处理条例»

/- 原文
第十九条　因学生伤害事故造成死亡的，死亡学生的父母或者其他监护人除可以按照本条例第十七条的规定要求赔偿外，还可以要求赔偿下列费用：
丧葬费，指处理死亡学生丧葬事宜所需的必要费用。丧葬费按照本市上一年度职工月平均工资标准，以六个月总额计算。
死亡赔偿金。按照本市上一年度城镇居民人均可支配收入标准，按二十年计算。
-/

/- 学生伤害事故致死后的丧葬费与死亡赔偿金。以上一年度本市职工月平均工资计算六个月丧葬费，以上一年度本市城镇居民人均可支配收入计算二十年死亡赔偿金。金额单位保持一致。 -/
def deathExpenses (monthlyWage annualIncome : Nat) : Nat × Nat :=
  (monthlyWage * 6, annualIncome * 20)

theorem deathExpensesTotal (monthlyWage annualIncome : Nat) :
    (deathExpenses monthlyWage annualIncome).1 +
      (deathExpenses monthlyWage annualIncome).2 =
      monthlyWage * 6 + annualIncome * 20 := rfl

example : deathExpenses 10 100 = (60, 2000) := by decide
example : deathExpenses 10 100 ≠ (120, 1000) := by decide

end LocalLaw.«上海市».«上海市中小学校学生伤害事故处理条例»


/- 《上海市中小学校学生伤害事故处理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
-/

namespace LocalLaw.«上海市».«本级».«上海市中小学校学生伤害事故处理条例».Extra11

/- 原文
第十一条　学生伤害事故的责任人依照《中华人民共和国民法典》等法律的相关规定，承担相应责任。
-/

/- 全文。学生伤害事故责任人依法承担责任。 -/
def studentInjuryLiability11 (studentInjury responsiblePerson lawEstablishesLiability : Bool) : Bool := studentInjury && responsiblePerson && lawEstablishesLiability
theorem studentInjuryLiability11Positive : studentInjuryLiability11 true true true = true := rfl
example : studentInjuryLiability11 true true true = true := rfl
example : studentInjuryLiability11 true true false = false := rfl

/- 原文
第十八条　因学生伤害事故造成残疾的，受伤害学生除可以按照本条例第十七条的规定要求赔偿外，还可以要求赔偿下列费用：
残疾生活辅助具费，指受伤害学生因残疾需要配置（含更换）补偿功能器具所需的费用。残疾生活辅助具费按照普通适用器具的合理费用计算，伤情有特殊需要的，可以参照辅助器具配制机构的意见确定相应的合理费用标准。
残疾赔偿金。根据受伤害学生的伤残等级，按照本市上一年度城镇居民人均可支配收入标准，自定残之日起按二十年计算。
-/

/- 全文。学生因事故致残另可要求合理辅助器具费和残疾赔偿金。赔偿金以本市上一年度城镇居民人均可支配收入为基数，自定残日起按二十年及伤残等级计算。 -/
def assistiveSupportClaim18 (studentInjury resultedInDisability ordinaryAidReasonable specializedCostReasonable : Bool) : Bool :=
  studentInjury && resultedInDisability && (ordinaryAidReasonable || specializedCostReasonable)

def disabilityIncomeBase18 (studentInjury resultedInDisability : Bool) (priorAnnualUrbanIncome : Nat) : Option Nat :=
  if studentInjury && resultedInDisability then some (20 * priorAnnualUrbanIncome) else none

theorem disabilityCompensationBase18 : disabilityIncomeBase18 true true 100 = some 2000 := by decide
example : disabilityIncomeBase18 true false 100 = none := rfl
example : assistiveSupportClaim18 true true false true = true := rfl
example : assistiveSupportClaim18 true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市中小学校学生伤害事故处理条例».Extra11
