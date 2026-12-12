import Std

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d25fa611c0
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国红十字会法》条例»

/- 原文
第三条　本省境内的中华人民共和国公民，承认中国红十字会章程并缴纳会费的，可以自愿加入红十字会。 \
-/

/- 红十字会个人入会资格。本省境内的中国公民承认中国红十字会章程并缴纳会费，可以自愿入会。 -/
def membershipEligible (inProvince chineseCitizen acceptsCharter paidDues : Bool) : Bool :=
  inProvince && chineseCitizen && (acceptsCharter && paidDues)

theorem membership_requires_charter_and_dues {inProvince chineseCitizen acceptsCharter paidDues : Bool}
    (eligible : membershipEligible inProvince chineseCitizen acceptsCharter paidDues = true) :
    acceptsCharter = true ∧ paidDues = true := by
  simp [membershipEligible] at eligible
  exact eligible.2

example : membershipEligible true true true true = true := rfl
example : membershipEligible true true true false = false := rfl

/- 原文
第十一条　地方各级红十字会兴办与其宗旨相符的社会福利事业，人民政府及有关部门应当给予扶持。\
前款规定的社会福利事业单位，按照国家税法的有关规定，可享受减、免税待遇。\
-/

/- 红十字会兴办社会福利事业的扶持和税收待遇。地方红十字会兴办与宗旨相符的社会福利事业应获政府及有关部门扶持，相关事业单位的减免税待遇依国家税法。 -/
def eligibleForWelfareSupport (localRedCrossProject alignedWithMission : Bool) : Bool :=
  localRedCrossProject && alignedWithMission

def eligibleForWelfareTaxRelief (localRedCrossProject alignedWithMission meetsNationalTaxLaw : Bool) : Bool :=
  eligibleForWelfareSupport localRedCrossProject alignedWithMission && meetsNationalTaxLaw

theorem support_does_not_remove_tax_requirements {localRedCrossProject alignedWithMission : Bool}
    (supported : eligibleForWelfareSupport localRedCrossProject alignedWithMission = true) :
    eligibleForWelfareTaxRelief localRedCrossProject alignedWithMission false = false := by
  simp [eligibleForWelfareTaxRelief, supported]

example : eligibleForWelfareTaxRelief true true true = true := rfl
example : eligibleForWelfareTaxRelief true true false = false := rfl

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国红十字会法》条例»
