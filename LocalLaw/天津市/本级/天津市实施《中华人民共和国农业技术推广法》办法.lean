import Std

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2016-12-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国农业技术推广法》办法»

/- 原文
第十四条　各级国家农业技术推广机构的岗位设置应当以专业技术岗位为主。市国家农业技术推广机构的专业技术岗位不得低于机构岗位总量的百分之八十，区国家农业技术推广机构的专业技术岗位不得低于机构岗位总量的百分之八十五，乡镇国家农业技术推广机构的岗位应当全部为专业技术岗位。
各级国家农业技术推广机构应当根据农业生产实际需要配备相关专业人员，并保持各专业人员的合理比例。
-/

/- 国家农业技术推广机构专业技术岗位比例。市级不少于八成，区级不少于百分之八十五，乡镇全部为专业技术岗位。 -/
inductive ExtensionLevel where
  | municipal
  | district
  | township

def professionalPositionThreshold (level : ExtensionLevel) (professional total : Nat) : Prop :=
  match level with
  | .municipal => 80 * total ≤ 100 * professional
  | .district => 85 * total ≤ 100 * professional
  | .township => professional = total

theorem districtThresholdImpliesMunicipalThreshold (professional total : Nat)
    (district : professionalPositionThreshold .district professional total) :
    professionalPositionThreshold .municipal professional total := by
  unfold professionalPositionThreshold at district ⊢
  omega

example : professionalPositionThreshold .district 17 20 := by
  unfold professionalPositionThreshold
  decide

example : ¬ professionalPositionThreshold .district 16 20 := by
  unfold professionalPositionThreshold
  decide

example : ¬ professionalPositionThreshold .township 19 20 := by
  unfold professionalPositionThreshold
  decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国农业技术推广法》办法»
