import Std

/- 《合肥市燃气管理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市燃气管理条例»

/- 原文
第六条　燃气经营企业、用气单位主要负责人是本单位燃气安全第一责任人，对本单位的燃气安全工作全面负责；其他负责人对职责范围内的安全生产工作负责。
-/

/- 燃气经营企业、用气单位内的职责划分。主要负责人为第一责任人并全面负责，其他负责人按职责范围负责。 -/
inductive ResponsibleRole where
  | principal | other

def hasFirstResponsibility : ResponsibleRole → Bool
  | .principal => true
  | .other => false

def hasUnitGasSafetyResponsibility : ResponsibleRole → Bool → Bool
  | .principal, _ => true
  | .other, inAssignedScope => inAssignedScope

theorem principalHasUnitWideResponsibility (inAssignedScope : Bool) :
    hasFirstResponsibility .principal = true ∧
      hasUnitGasSafetyResponsibility .principal inAssignedScope = true :=
  ⟨rfl, rfl⟩

example : hasUnitGasSafetyResponsibility .other true = true := rfl
example : hasUnitGasSafetyResponsibility .other false = false := rfl
example : hasFirstResponsibility .other = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市燃气管理条例»
