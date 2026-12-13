import Std

/-
《北京市实施《中华人民共和国农业技术推广法》办法》 · 1995年6月8日通过
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
-/

namespace LocalLaw.«北京市».«农业技术推广»

/- 原文
第九条
农业技术推广机构的人员应当以专业技术人员为主，专业技术人员的比例应当占编制人员总数的百分之八十以上。

乡、镇以上农业技术推广机构中的专业技术人员，应当具有中等以上有关专业学历。
-/

-- 限于已有正数人员编制的乡、镇以上农业技术推广机构。专业和学历条件由调用方核实。
@[reducible]
def staffingMeetsArticle (total technical : Nat) (allHaveRelevantEducation : Bool) : Prop :=
  0 < total ∧ technical ≤ total ∧ 4 * total ≤ 5 * technical ∧
    allHaveRelevantEducation = true

theorem fourFifthsWithRequiredEducation (technical : Nat) (education : Bool) :
    staffingMeetsArticle 100 technical education ↔
      80 ≤ technical ∧ technical ≤ 100 ∧ education = true := by
  constructor
  · rintro ⟨_, capacity, ratio, qualified⟩
    exact ⟨by omega, capacity, qualified⟩
  · rintro ⟨minimum, capacity, qualified⟩
    exact ⟨by decide, capacity, by omega, qualified⟩

example : staffingMeetsArticle 100 80 true := by decide
example : ¬ staffingMeetsArticle 100 79 true := by decide
example : ¬ staffingMeetsArticle 100 80 false := by decide

/- 原文
第十三条
各级农业技术推广机构应当制定农业技术推广项目计划，经同级农业技术推广行政部门批准后实施。重点农业技术推广项目应当列入同级人民政府科技发展计划，并下达实施。

列入计划的农业技术推广项目所需经费，在农业技术推广资金或者科技经费中列支。
-/

-- 仅判断第一款的实施程序。批准、列入计划和下达实施均按原文规定的机关和顺序判定。
@[reducible]
def implementationProcedureMet (key priorApproval listed dispatched : Bool) : Prop :=
  priorApproval = true ∧ (key = true → listed = true ∧ dispatched = true)

theorem keyProjectRequiresBothPlans (approved listed dispatched : Bool) :
    implementationProcedureMet true approved listed dispatched ↔
      approved = true ∧ listed = true ∧ dispatched = true := by
  simp [implementationProcedureMet]

example : implementationProcedureMet true true true true := by decide
example : ¬ implementationProcedureMet true true true false := by decide
example : implementationProcedureMet false true false false := by decide
example : ¬ implementationProcedureMet false false true true := by decide

end LocalLaw.«北京市».«农业技术推广»


/- 《北京市实施《中华人民共和国农业技术推广法》办法》
北京市人民代表大会常务委员会 · 国家库快照版本 2c90e5b96214c50101648841c2856b8e
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国农业技术推广法》办法».Extra7

/- 原文
第七条　乡、镇以上（含乡、镇）农业技术推广机构为国家事业单位。
下级农业技术推广机构受上级农业技术推广机构的业务指导。
-/

/- 乡镇以上的机构属性与业务指导。乡镇以上含本级农业技术推广机构属国家事业单位，下级接受上级业务指导 -/
def agriculturalExtensionPublicInstitution (agriculturalExtensionBody townshipOrHigher publicInstitution : Bool) : Bool :=
  agriculturalExtensionBody && townshipOrHigher && publicInstitution

theorem agriculturalExtensionPublicInstitutionBoundary :
    agriculturalExtensionPublicInstitution true true true = true ∧ agriculturalExtensionPublicInstitution true true false = false := by decide

example : agriculturalExtensionPublicInstitution true true true = true := by decide
example : agriculturalExtensionPublicInstitution true true false = false := by decide

/- 原文
第三十条　本办法自1995年8月l日起施行。
-/

/- 施行日。原文作“1995年8月l日”，日数待核。仅确定年月，由外部提供核实后的日数（1至31）和有效日期。正反例使用假设日，不主张原文为某个具体日。 -/
def agriculturalExtensionMeasureEffective (verifiedDay : Option Nat) (date : Nat) : Option Bool :=
  match verifiedDay with
  | none => none
  | some day =>
    if 1 ≤ day ∧ day ≤ 31 then some (decide (19950800 + day ≤ date)) else none

theorem agriculturalExtensionMeasureEffectiveBoundary (day : Nat) (h : 1 ≤ day ∧ day ≤ 31) :
    agriculturalExtensionMeasureEffective (some day) (19950800 + day) = some true := by
  simp [agriculturalExtensionMeasureEffective, h]

example : agriculturalExtensionMeasureEffective none 19950801 = none := by decide
example : agriculturalExtensionMeasureEffective (some 12) 19950812 = some true := by decide
example : agriculturalExtensionMeasureEffective (some 12) 19950811 = some false := by decide
example : agriculturalExtensionMeasureEffective (some 32) 19950901 = none := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国农业技术推广法》办法».Extra7
