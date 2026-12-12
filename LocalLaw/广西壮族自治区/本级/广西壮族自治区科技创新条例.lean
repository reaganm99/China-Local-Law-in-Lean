import Std

/- 《广西壮族自治区科技创新条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科技创新条例»

/- 原文
第五十四条　县级以上人民政府应当支持企业与科学技术研究开发机构、高等院校合作建设科技成果转化中试研究基地，建立完善中试研究服务体系，加强科技成果中试、工程化和产业化开发应用，加快科技成果转化为现实生产力。
对评估优秀的自治区级科技成果转化中试研究基地，自治区人民政府有关部门给予不低于五十万元的运行经费支持。
-/

/- 自治区级科技成果转化中试研究基地的运行经费支持。自治区级基地评估优秀时，自治区人民政府有关部门给予至少五十万元运行经费。金额单位为元。 -/
def pilotBaseFundingMeetsMinimum (regionalBase excellentEvaluation : Bool) (fundingYuan : Nat) : Prop :=
  regionalBase = true → excellentEvaluation = true → 500000 ≤ fundingYuan

theorem excellent_pilot_base_minimum (fundingYuan : Nat) (belowMinimum : fundingYuan < 500000) :
    ¬ pilotBaseFundingMeetsMinimum true true fundingYuan := by
  intro meetsMinimum
  exact Nat.not_le_of_gt belowMinimum (meetsMinimum rfl rfl)

example : pilotBaseFundingMeetsMinimum true true 500000 := by
  unfold pilotBaseFundingMeetsMinimum
  decide

example : ¬ pilotBaseFundingMeetsMinimum true true 499999 := by
  exact excellent_pilot_base_minimum 499999 (by decide)

/- 原文
第八十四条　县级以上人民政府科技、财政等部门应当简化科技创新项目申报和过程管理，精简项目申报要求，推行"里程碑式"考核，减少项目实施周期内各类评估、检查、抽查等活动。对同一项目同一年度的监督、检查、绩效评价等结果互通互认。
-/

/- 科技创新项目的监督、检查、绩效评价等结果。同一项目同一年度的相关结果互通互认，项目及年度需同时相同。 -/
def projectResultsRequireMutualRecognition (firstProject secondProject firstYear secondYear : Nat) : Bool :=
  (firstProject == secondProject) && (firstYear == secondYear)

theorem same_project_different_year (project firstYear secondYear : Nat)
    (differentYears : firstYear ≠ secondYear) :
    projectResultsRequireMutualRecognition project project firstYear secondYear = false := by
  simp [projectResultsRequireMutualRecognition, differentYears]

example : projectResultsRequireMutualRecognition 31 31 2026 2026 = true := by decide
example : projectResultsRequireMutualRecognition 31 31 2025 2026 = false := by decide
example : projectResultsRequireMutualRecognition 31 32 2026 2026 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科技创新条例»
