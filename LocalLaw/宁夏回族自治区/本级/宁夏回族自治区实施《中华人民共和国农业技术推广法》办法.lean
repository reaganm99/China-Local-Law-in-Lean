import Std

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2021-11-30
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国农业技术推广法》办法»

/- 原文
第二十三条　农业技术推广专项资金，实行项目管理，专款专用，任何单位和个人不得截留、挪用。
-/

/- 农业技术推广专项资金管理。专项资金实行项目管理和专款专用，不得截留或挪用。 -/
def earmarkedFundsComply (byProject earmarked withheld diverted : Bool) : Bool :=
  byProject && earmarked && !withheld && !diverted

theorem withholding_or_diversion_fails (earmarked withheld diverted : Bool)
    (h : withheld = true ∨ diverted = true) :
    earmarkedFundsComply true earmarked withheld diverted = false := by
  rcases h with h | h <;> simp [earmarkedFundsComply, h]

example : earmarkedFundsComply true true false false = true := by decide
example : earmarkedFundsComply true true false true = false := by decide

/- 原文
第二十八条　自治区、设区的市、县（市、区）农业技术推广机构的人员编制，由同级机构编制管理部门按国家和自治区有关规定测算确定。
乡（镇）农业技术推广机构的人员编制，由县（市、区）机构编制管理部门按国家和自治区有关规定测算后确定，其缺额可以通过招聘等方式补充。
-/

/- 农业技术推广机构人员编制的测算确定。自治区、设区的市、县级机构由同级机构编制管理部门测算确定，乡镇机构由县级机构编制管理部门测算确定，均适用国家和自治区有关规定。 -/
inductive StaffingTier where
  | region | city | county | township
  deriving DecidableEq

def staffingAuthority : StaffingTier → StaffingTier
  | .township => .county
  | tier => tier

def staffingDeterminationComplies (institution determiningBody : StaffingTier)
    (calculatedUnderRules : Bool) : Bool :=
  decide (determiningBody = staffingAuthority institution) && calculatedUnderRules

theorem township_cannot_set_own_staffing (calculatedUnderRules : Bool) :
    staffingDeterminationComplies .township .township calculatedUnderRules = false := by
  simp [staffingDeterminationComplies, staffingAuthority]

example : staffingDeterminationComplies .township .county true = true := by decide
example : staffingDeterminationComplies .county .city true = false := by decide
example : staffingDeterminationComplies .city .city false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国农业技术推广法》办法»
