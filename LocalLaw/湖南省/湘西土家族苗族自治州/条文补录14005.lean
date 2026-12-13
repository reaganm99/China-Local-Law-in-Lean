import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第五条（节选）　乡镇人民政府具体负责辖区内农村村民住房建设的管理监督和服务工作，根据法律法规授权以及有关主管部门的委托，实施有关行政审批和综合执法。
授权范围和办理记录
-/
def check_26d9d4c6c0ea_5 : Rule :=
  ⟨"乡镇人民政府具体负责辖区内农村村民住房建设的管理监督和服务工作，", .authorization, "根据法律法规授权以及有关主管部门的委托", "实施有关行政审批和综合执法"⟩
theorem rule_26d9d4c6c0ea_5 (e : Evidence) :
    review check_26d9d4c6c0ea_5 e = .recorded ↔ e.scope check_26d9d4c6c0ea_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_26d9d4c6c0ea_5 e = .yes ∧ e.record check_26d9d4c6c0ea_5.action = .yes ∧
      e.follows check_26d9d4c6c0ea_5.basis check_26d9d4c6c0ea_5.action = .yes :=
  recorded_iff check_26d9d4c6c0ea_5 e
example : tests check_26d9d4c6c0ea_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
