import Std

/- 《武汉市法律援助条例》
武汉市人民代表大会常务委员会 · 索引公布日 2021-02-25，施行日 2021-02-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市法律援助条例»

/- 原文
第九条　公民经济困难的标准，按照家庭人均月收入不超过市人民政府规定最低生活保障标准的1.5倍确定。
因遭受家庭暴力、虐待、遗弃主张民事权益，申请法律援助的，其经济困难的标准可以按照申请人个人月收入不超过市人民政府规定最低生活保障标准的1.5倍确定。
-/

/- 法律援助经济困难阈值和例外口径。普通按家庭人均月收入不超过低保标准一点五倍，条列家庭侵害民事权益申请可以按个人收入口径 -/
def legalAidIncomeEligible (coveredFamilyRightsClaim usePersonalBasis : Bool)
    (monthlyPerCapita personalMonthly subsistenceStandard : Nat) : Bool :=
  let applicableIncome := if coveredFamilyRightsClaim && usePersonalBasis then personalMonthly else monthlyPerCapita
  decide (2 * applicableIncome ≤ 3 * subsistenceStandard)

theorem legalAidIncomeCutoff :
    legalAidIncomeEligible false false 1500 0 1000 = true ∧
    legalAidIncomeEligible false false 1501 0 1000 = false := by decide

example : legalAidIncomeEligible true true 1800 1400 1000 = true := by decide
example : legalAidIncomeEligible false true 1800 1400 1000 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市法律援助条例»
