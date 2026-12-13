import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十三条（节选）　对于无法明确责任主体的工业固体废物，由市、县（市、区）人民政府按照属地原则指定开发区（园区）管理机构、乡（镇）人民政府或者街道办事处负责组织处理，费用由市、县（市、区）财政予以保障。
明示办理依据和办理记录
-/
def check_eae65785ef36_23 : Rule :=
  ⟨"对于无法明确责任主体的工业固体废物，由市、县（市、区）人民政府", .standard, "按照属地原则", "指定开发区（园区）管理机构、乡（镇）人民政府或者街道办事处负责组织处理，费用由市、县（市、区）财政予以保障"⟩
theorem rule_eae65785ef36_23 (e : Evidence) :
    review check_eae65785ef36_23 e = .recorded ↔ e.scope check_eae65785ef36_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eae65785ef36_23 e = .yes ∧ e.record check_eae65785ef36_23.action = .yes ∧
      e.follows check_eae65785ef36_23.basis check_eae65785ef36_23.action = .yes :=
  recorded_iff check_eae65785ef36_23 e
example : tests check_eae65785ef36_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
