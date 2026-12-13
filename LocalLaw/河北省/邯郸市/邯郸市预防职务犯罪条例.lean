import Std

/- 《邯郸市预防职务犯罪条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128064a9c47fb
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市预防职务犯罪条例»

/- 原文
第二条　本条例适用于本行政区域内的预防职务犯罪工作。
本行政区域内的国家机关、人民团体和国有公司、企业、事业单位（以下简称预防单位）以及国家工作人员均应遵守本条例。
-/

/- 地域及主体。以本行政区域和条文列举的主体身份刻画应遵守义务。 -/
def mustComply (inRegion preventiveUnit publicWorker : Bool) : Bool :=
  inRegion && (preventiveUnit || publicWorker)

theorem mustComply_iff (inRegion preventiveUnit publicWorker : Bool) :
    mustComply inRegion preventiveUnit publicWorker = true ↔
      inRegion = true ∧ (preventiveUnit = true ∨ publicWorker = true) := by
  cases inRegion <;> cases preventiveUnit <;> cases publicWorker <;> decide

example : mustComply true false true = true := by decide
example : mustComply false true true = false := by decide

/- 原文
第九条　预防单位开展预防职务犯罪宣传教育，应当联系实际，注重实效。
预防职务犯罪宣传教育可以采用法制讲座、警示教育、典型教育、以案释法等方式。
-/

/- 预防单位开展宣传教育的要求。宣传教育须联系实际且注重实效。 -/
def educationRequirements (groundedInPractice focusedOnResults : Bool) : Bool :=
  groundedInPractice && focusedOnResults

theorem educationRequirements_iff (groundedInPractice focusedOnResults : Bool) :
    educationRequirements groundedInPractice focusedOnResults = true ↔
      groundedInPractice = true ∧ focusedOnResults = true := by
  cases groundedInPractice <;> cases focusedOnResults <;> decide

example : educationRequirements true true = true := by decide
example : educationRequirements true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市预防职务犯罪条例»
