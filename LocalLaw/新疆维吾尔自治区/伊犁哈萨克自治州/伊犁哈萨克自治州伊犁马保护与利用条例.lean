import Std

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2024-08-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例»

/- 原文
第五条　伊犁哈萨克自治州人民政府（以下简称自治州人民政府），塔城、阿勒泰地区行政公署（以下简称地区行政公署），伊犁马优势产区县（市）人民政府（以下简称优势产区县（市）人民政府）统筹伊犁马保护与利用，组织编制伊犁马产业发展专项规划，纳入国民经济和社会发展规划，将伊犁马保护与利用经费列入本级财政预算。
-/

/- 规划与预算。有关政府和地区行政公署应编制产业专项规划、纳入国民经济和社会发展规划，并将相关经费列入本级财政预算。 -/
def Article5PlanningBudget (responsible prepared integrated budgeted : Bool) : Bool :=
  !responsible || (prepared && integrated && budgeted)

theorem article5_budgetRequired (prepared integrated : Bool) :
    Article5PlanningBudget true prepared integrated false = false := by
  cases prepared <;> cases integrated <;> rfl

example : Article5PlanningBudget true true true true = true := by decide
example : Article5PlanningBudget true true false true = false := by decide

/- 原文
第二十二条　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当制定优惠政策，在资金安排、人才引进、项目扶持、土地使用、品牌宣传等方面给予支持。
鼓励金融、保险机构提供支持伊犁马产业发展的信贷和保险产品。
-/

/- 产业优惠政策。有关政府和地区行政公署应制定优惠政策并给予资金、人才、项目、用地及品牌宣传等支持。 -/
def Article22Support
    (responsible policy funds talent projects land publicity : Bool) : Bool :=
  !responsible || (policy && funds && talent && projects && land && publicity)

theorem article22_policyRequired (funds talent projects land publicity : Bool)
    (h : Article22Support true false funds talent projects land publicity = true) :
    False := by
  simp [Article22Support] at h

example : Article22Support true true true true true true true = true := by decide
example : Article22Support true true true true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例»
