import Std

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市建设工程抗震设防要求和地震安全性评价管理条例»

/- 原文
第一条　为了加强对建设工程抗震设防要求和地震安全性评价的监督管理，防御和减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》等法律法规，结合本市实际，制定本条例。
-/

/- 建设工程抗震设防要求和地震安全性评价的监督管理目的。建设工程抗震设防要求和地震安全性评价的监督管理目的以原文明示的两项条件合取判定。 -/
def seismicOversightCoverage (fortificationRequirements safetyEvaluation : Bool) : Bool :=
  fortificationRequirements && safetyEvaluation

theorem seismicOversightCoverageCharacterization (fortificationRequirements safetyEvaluation : Bool) :
    seismicOversightCoverage fortificationRequirements safetyEvaluation = true ↔ fortificationRequirements = true ∧ safetyEvaluation = true := by
  cases fortificationRequirements <;> cases safetyEvaluation <;> decide

example : seismicOversightCoverage true true = true := by decide
example : seismicOversightCoverage true false = false := by decide

/- 原文
第五条　建设工程的抗震设防要求，由市、县地震工作主管部门按照下列规定确认：
（一）进行地震安全性评价建设工程的抗震设防要求，按照第三方技术审查机构审定的地震安全性评价结果确认；
（二）除本条例规定以外的一般建设工程按照经审定的地震小区划图确认抗震设防要求；未制定地震小区划图的，按照国家颁布的地震动参数区划图确认抗震设防要求；
（三）没有纳入地震安全性评价范围的学校、医院等人员密集场所的建设工程，应当在地震动参数区划图的基础上提高一档确定抗震设防要求。
-/

/- 未纳入地震安全性评价的人员密集场所项目以地震动参数区划图提高一档。未纳入地震安全性评价的人员密集场所项目以地震动参数区划图提高一档按原文规定的数值、条件或责任类型判定。 -/
def crowdedSiteGrade (crowdedOutsideEvaluation : Bool) (mappedGrade : Nat) : Nat :=
  if crowdedOutsideEvaluation then mappedGrade + 1 else mappedGrade

theorem crowdedSiteGradeRule (grade : Nat) : crowdedSiteGrade true grade = grade + 1 := by
  rfl

example : crowdedSiteGrade true 6 = 7 := by decide
example : crowdedSiteGrade false 6 = 6 := by decide

end LocalLaw.«青海省».«西宁市».«西宁市建设工程抗震设防要求和地震安全性评价管理条例»
