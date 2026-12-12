import Std

/- 《上海市科学技术进步条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-05-10，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
-/

namespace LocalLaw.«上海市».«上海市科学技术进步条例»

/- 原文
第三十六条　本市建立以政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科学技术经费投入体系。
市、区人民政府应当逐步加大财政科技投入，并采取措施引导、鼓励各类科技创新主体增加对科学技术研究开发经费的投入。全社会科学技术研究开发经费应当占本市国内生产总值的百分之四以上。
-/

/- 第三十六条第二款的全社会科学技术研究开发经费占比。全社会科学技术研究开发经费占本市国内生产总值的比例应达到百分之四，经费与总值采用相同单位。 -/
def meetsResearchSpendingMinimum (spending gdp : Nat) : Bool :=
  decide (0 < gdp) && decide (4 * gdp ≤ 100 * spending)

theorem exactlyFourPercentMeetsMinimum (spending gdp : Nat)
    (hPositive : 0 < gdp) (hExact : 100 * spending = 4 * gdp) :
    meetsResearchSpendingMinimum spending gdp = true := by
  simp [meetsResearchSpendingMinimum, hPositive, hExact]

example : meetsResearchSpendingMinimum 40 1000 = true := by decide
example : meetsResearchSpendingMinimum 39 1000 = false := by decide
example : meetsResearchSpendingMinimum 0 0 = false := by decide

end LocalLaw.«上海市».«上海市科学技术进步条例»
