import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十五条（节选）　常务委员会依托多方资源优势，根据实际需要建立立法咨询专家库，发挥立法咨询专家专业特长，提高地方性法规制定质量。
所据情况和办理记录
-/
def check_979ba8366144_55 : Rule :=
  ⟨"常务委员会依托多方资源优势，", .circumstance, "根据实际需要", "建立立法咨询专家库，发挥立法咨询专家专业特长，提高地方性法规制定质量"⟩
theorem rule_979ba8366144_55 (e : Evidence) :
    review check_979ba8366144_55 e = .recorded ↔ e.scope check_979ba8366144_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_979ba8366144_55 e = .yes ∧ e.record check_979ba8366144_55.action = .yes ∧
      e.follows check_979ba8366144_55.basis check_979ba8366144_55.action = .yes :=
  recorded_iff check_979ba8366144_55 e
example : tests check_979ba8366144_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第五条（节选）　镇人民政府（街道办事处）组织群众做好湿地保护相关工作，加强湿地保护宣传教育和科学知识普及工作，根据本区域内湿地保护需要配合有关部门开展湿地巡护工作。
所据情况和办理记录
-/
def check_bfc91567ae57_5 : Rule :=
  ⟨"镇人民政府（街道办事处）组织群众做好湿地保护相关工作，加强湿地保护宣传教育和科学知识普及工作，", .circumstance, "根据本区域内湿地保护需要", "配合有关部门开展湿地巡护工作"⟩
theorem rule_bfc91567ae57_5 (e : Evidence) :
    review check_bfc91567ae57_5 e = .recorded ↔ e.scope check_bfc91567ae57_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bfc91567ae57_5 e = .yes ∧ e.record check_bfc91567ae57_5.action = .yes ∧
      e.follows check_bfc91567ae57_5.basis check_bfc91567ae57_5.action = .yes :=
  recorded_iff check_bfc91567ae57_5 e
example : tests check_bfc91567ae57_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
