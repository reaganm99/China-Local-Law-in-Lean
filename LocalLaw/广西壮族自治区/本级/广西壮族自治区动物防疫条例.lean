import Std

/- 《广西壮族自治区动物防疫条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区动物防疫条例»

/- 原文
第六条　县级以上人民政府应当按照国家有关规定将动物疫病监测、检测、预防、控制、净化、消灭，动物和动物产品检疫，病死动物和病害动物产品的无害化处理，村级动物防疫等工作所需经费纳入本级预算。
县级以上人民政府应当建立健全动物防疫物资储备制度，储备动物疫情应急处置所需的防疫物资，保障动物防疫工作需要。
-/

/- 第一款，经费预算。县级以上政府按国家规定将列明工作所需经费纳入本级预算。 -/
def budgetComplies (countyOrAbove listedExpense included : Bool) : Prop :=
  countyOrAbove = true → listedExpense = true → included = true

theorem budgetInclusionRequired {countyOrAbove listedExpense included : Bool}
    (h : budgetComplies countyOrAbove listedExpense included)
    (level : countyOrAbove = true) (expense : listedExpense = true) :
    included = true := h level expense

example : budgetComplies true true true := by unfold budgetComplies; decide
example : ¬ budgetComplies true true false := by unfold budgetComplies; decide
example : budgetComplies false true false := by unfold budgetComplies; decide

/- 原文
第九条　各级人民政府可以按照有关规定，通过政府购买服务方式，开展动物防疫工作。
支持相关科研院校和其他企事业单位、社会组织以及具备条件的个人等通过承接政府购买服务等方式提供动物防疫社会化服务。
支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。
-/

/- 第一款，政府购买服务。各级人民政府可以按照有关规定，通过购买服务开展所述工作。 -/
def purchaseAllowed (government followsRules : Bool) : Bool :=
  government && followsRules

theorem purchaseNeedsBothConditions (government followsRules : Bool) :
    purchaseAllowed government followsRules = true ↔
      government = true ∧ followsRules = true := by
  cases government <;> cases followsRules <;> decide

example : purchaseAllowed true true = true := by decide
example : purchaseAllowed true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区动物防疫条例»
