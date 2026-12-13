import Std

/- 《长春市地震安全性评价管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-06-08，施行日 2023-06-08
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
-/

namespace LocalLaw.«吉林省».«长春市».«长春市地震安全性评价管理条例»

/- 原文
第一条　为加强对地震安全性评价的管理，防御与减轻地震灾害，保护人民生命和财产安全，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。防御与减轻地震灾害、保护人民生命和财产安全均是条例所列立法目的。 -/
def seismicAssessmentPurposeRule (mitigatesEarthquakeDisasters protectsLivesAndProperty : Bool) : Bool :=
  mitigatesEarthquakeDisasters && protectsLivesAndProperty

theorem seismicAssessmentPurpose (mitigatesEarthquakeDisasters : Bool) :
    seismicAssessmentPurposeRule mitigatesEarthquakeDisasters false = false := by
  simp [seismicAssessmentPurposeRule]

example : seismicAssessmentPurposeRule true true = true := by decide
example : seismicAssessmentPurposeRule true false = false := by decide
example : seismicAssessmentPurposeRule false true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市地震安全性评价管理条例»
