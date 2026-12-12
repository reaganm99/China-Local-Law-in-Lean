import Std

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2004-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国矿山安全法》办法»

/- 原文
第三十一条　矿山企业按以下比例从上年度矿产品销售额中提取安全技术措施专项费用：
（一）煤矿企业不低于百分之二点五；
（二）其他矿山企业不低于百分之一点五。
安全技术措施专项费用全部用于改善矿山安全生产条件、矿山安全的宣传教育和奖励，不得挪作他用。
-/

/- 矿山企业专项费用提取比例。以千分数表示提取比例，只核对煤矿和其他矿山各自的最低标准。 -/
def fundRateSufficient (coalMine : Bool) (perMille : Nat) : Prop :=
  (if coalMine then 25 else 15) ≤ perMille

theorem between_thresholds_only_other_mines (rate : Nat)
    (minimum : 15 ≤ rate) (belowCoal : rate < 25) :
    fundRateSufficient false rate ∧ ¬ fundRateSufficient true rate :=
  ⟨minimum, Nat.not_le_of_lt belowCoal⟩

example : fundRateSufficient true 25 := by unfold fundRateSufficient; decide
example : ¬ fundRateSufficient false 14 := by unfold fundRateSufficient; decide

/- 原文
第三十三条　矿山安全监督员应当从具有助理工程师以上职称，熟悉矿山安全技术知识，有能力从事矿山安全监督工作的矿山专业人员中选任。
矿山安全监督员由各级安全生产监督管理部门提名，省安全生产监督管理部门审核合格后任命，发给《矿山安全监督员证》，并报国务院安全生产监督管理部门备案。
-/

/- 矿山安全监督员选任资格。核对矿山专业人员身份、职称、技术知识和监督工作能力。 -/
def supervisorEligible (miningProfessional titleSufficient knowsTechnology ableToSupervise : Bool) : Prop :=
  miningProfessional = true ∧ titleSufficient = true ∧
    knowsTechnology = true ∧ ableToSupervise = true

theorem eligible_supervisor_has_required_qualifications
    (professional title knowledge ability : Bool)
    (eligible : supervisorEligible professional title knowledge ability) :
    title = true ∧ knowledge = true ∧ ability = true :=
  eligible.2

example : supervisorEligible true true true true := by unfold supervisorEligible; decide
example : ¬ supervisorEligible true true false true := by unfold supervisorEligible; decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国矿山安全法》办法»
