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
