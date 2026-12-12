import Std

/- 《浙江省绿色建筑条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
-/

namespace LocalLaw.«浙江省».«本级».«浙江省绿色建筑条例»

/- 原文
第七条　国土空间规划确定的城镇建设用地范围内新建民用建筑（农民自建住宅除外），应当按照一星级以上绿色建筑强制性标准进行建设。其中，国家机关办公建筑和政府投资或者以政府投资为主的其他公共建筑，应当按照二星级以上绿色建筑强制性标准进行建设；鼓励其他公共建筑和居住建筑按照二星级以上绿色建筑的技术要求进行建设。
-/

/- 新建民用建筑的强制性星级。在国土空间规划确定的城镇建设用地内，农民自建住宅除外。国家机关办公建筑和政府投资或以政府投资为主的其他公共建筑最低二星，其他符合条件的新建民用建筑最低一星。 -/
def minimumGreenStars (urbanLand newCivil selfBuiltFarmHome stateOffice
    governmentFundedPublic : Bool) : Option Nat :=
  if urbanLand && newCivil && !selfBuiltFarmHome then
    some (if stateOffice || governmentFundedPublic then 2 else 1)
  else none

theorem minimumStars_specialPublic (office funded : Bool)
    (h : office || funded = true) :
    minimumGreenStars true true false office funded = some 2 := by
  cases office <;> cases funded <;> simp_all [minimumGreenStars]

example : minimumGreenStars true true false false true = some 2 := by decide
example : minimumGreenStars true true false false false = some 1 := by decide
example : minimumGreenStars true true true false false = none := by decide

/- 原文
第十八条　本章第八条至第十七条的规定，适用于国土空间规划确定的城镇建设用地范围内的新建民用建筑（农民自建住宅除外）。
国土空间规划确定的城镇建设用地范围内既有民用建筑（农民自建住宅除外）扩建的，应当执行本章第七条、第十一条至第十七条的规定。
国土空间规划确定的城镇建设用地范围内既有民用建筑（农民自建住宅除外）改建需要整体拆除围护结构的，应当按照一星级以上绿色建筑强制性标准进行改建，并执行本章第十一条至第十七条的规定。
-/

/- 既有民用建筑改建的适用条件。国土空间规划确定的城镇建设用地范围内的既有民用建筑改建，如需整体拆除围护结构且不属于农民自建住宅，最低执行一星级强制性标准，并执行第十一条至第十七条。 -/
def retrofitMeetsArticle18 (urbanLand existingCivilAlteration selfBuiltFarmHome
    envelopeFullyRemoved oneStarStandard articles11To17 : Bool) : Bool :=
  !(urbanLand && existingCivilAlteration && !selfBuiltFarmHome &&
    envelopeFullyRemoved) || (oneStarStandard && articles11To17)

theorem retrofitCompliance_requiresBoth (stars procedures : Bool) :
    retrofitMeetsArticle18 true true false true stars procedures = true ↔
      stars = true ∧ procedures = true := by
  simp [retrofitMeetsArticle18]

example : retrofitMeetsArticle18 true true false true true true = true := by decide
example : retrofitMeetsArticle18 true true false true true false = false := by decide
example : retrofitMeetsArticle18 true true false false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省绿色建筑条例»
