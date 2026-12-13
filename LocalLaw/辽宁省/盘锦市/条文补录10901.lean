import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第五条（节选）　市、县（区）住房和城乡建设行政主管部门按照有关规定负责建设、勘察、设计、施工、监理、工程质量检测、预拌混凝土生产等与工程有关单位和人员不良行为记录的采集、审核、认定和发布工作。
明示办理依据和办理记录
-/
def check_8dc7d9afe504_5 : Rule :=
  ⟨"市、县（区）住房和城乡建设行政主管部门", .standard, "按照有关规定", "负责建设、勘察、设计、施工、监理、工程质量检测、预拌混凝土生产等与工程有关单位和人员不良行为记录的采集、审核、认定和发布工作"⟩
theorem rule_8dc7d9afe504_5 (e : Evidence) :
    review check_8dc7d9afe504_5 e = .recorded ↔ e.scope check_8dc7d9afe504_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8dc7d9afe504_5 e = .yes ∧ e.record check_8dc7d9afe504_5.action = .yes ∧
      e.follows check_8dc7d9afe504_5.basis check_8dc7d9afe504_5.action = .yes :=
  recorded_iff check_8dc7d9afe504_5 e
example : tests check_8dc7d9afe504_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
