import Std

/- 《天津市预防和治理校园欺凌若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2018-11-21，施行日 2018-11-21
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
-/

namespace LocalLaw.«天津市».«本级».«天津市预防和治理校园欺凌若干规定»

/- 原文
第八条　公安机关负责校园周边的治安管理，加强对学校周边的治安巡逻，在治安状况复杂的学校周边设置报警点或者治安岗亭；在中小学校上学和放学时段，安排警力维护学校周边治安秩序；及时制止、处理涉及校园欺凌的违法犯罪行为。
-/

/- 公安机关处理校园欺凌违法行为。公安机关负责学校周边治安并及时制止处理涉及校园欺凌的违法犯罪行为 -/
def schoolBullyingPoliceResponsibility (publicSecurityAuthority schoolVicinityOrder unlawfulCampusBullying : Bool) : Bool :=
  publicSecurityAuthority && (schoolVicinityOrder || unlawfulCampusBullying)

theorem schoolBullyingPoliceResponsibilityBoundary :
    schoolBullyingPoliceResponsibility true true true = true ∧ schoolBullyingPoliceResponsibility false true true = false := by decide

example : schoolBullyingPoliceResponsibility true true true = true := by decide
example : schoolBullyingPoliceResponsibility false true true = false := by decide

/- 原文
第三十八条　对预防和治理校园欺凌职责落实不到位、造成校园欺凌问题突出的地区和单位，按照国家和本市社会治安综合治理领导责任制等有关规定，进行责任督导和追究。
-/

/- 地区和单位的职责督导追究条件。职责落实不到位且造成校园欺凌问题突出的，按国家和本市有关规定予以督导和追责 -/
def bullyingGovernanceAccountability (districtOrUnit deficientPreventionOrGovernance significantBullyingProblem : Bool) : Bool :=
  districtOrUnit && deficientPreventionOrGovernance && significantBullyingProblem

theorem bullyingGovernanceAccountabilityBoundary :
    bullyingGovernanceAccountability true true true = true ∧ bullyingGovernanceAccountability true true false = false := by decide

example : bullyingGovernanceAccountability true true true = true := by decide
example : bullyingGovernanceAccountability true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市预防和治理校园欺凌若干规定»
