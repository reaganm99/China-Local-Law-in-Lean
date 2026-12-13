import Std

/- 《贺州市停车场建设和管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例»

/- 原文
第二十五条　由政府投资建设的公共停车场，按照公共资源市场配置的有关规定确定经营管理主体；由社会资本投资建设的公共停车场，按照“谁投资、谁建设、谁经营、谁受益”的原则确定经营管理主体。
-/

/- 公共停车场经营管理主体。政府投资依公共资源市场配置规定确定主体，社会资本投资依投资、建设、经营、受益主体一致原则确定。 -/
def article25SelectionConforms (governmentFunded allocatedUnderRules
    investorBuilds investorOperates investorBenefits : Bool) : Bool :=
  if governmentFunded then allocatedUnderRules
  else investorBuilds && investorOperates && investorBenefits

theorem article25_socialCapitalRequiresOperatorAndBeneficiary
    (allocated builds operates benefits : Bool)
    (h : article25SelectionConforms false allocated builds operates benefits = true) :
    operates = true ∧ benefits = true := by
  cases builds <;> cases operates <;> cases benefits <;>
    simp_all [article25SelectionConforms]

example : article25SelectionConforms true true false false false = true := by decide
example : article25SelectionConforms true false true true true = false := by decide
example : article25SelectionConforms false false true true true = true := by decide
example : article25SelectionConforms false true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例»
