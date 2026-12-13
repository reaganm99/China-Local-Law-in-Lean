import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十条（节选）　新建、改建、扩建公园应当符合公园建设与保护专项规划等相关规划。
义务限定核对·依据或标准
-/
def check_ef5102b19337_10 : Rule :=
  ⟨"新建、改建、扩建公园应当", .basis, "符合公园建设与保护专项规划等相关规划"⟩
theorem rule_ef5102b19337_10 (e : Evidence) :
    (review check_ef5102b19337_10 e = .matched ↔
      e.scope check_ef5102b19337_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef5102b19337_10.conduct = .yes ∧ e.qualification check_ef5102b19337_10.aspect check_ef5102b19337_10.conduct = .yes) ∧
    (review check_ef5102b19337_10 e = .wrongQualification ↔
      e.scope check_ef5102b19337_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef5102b19337_10.conduct = .yes ∧ e.qualification check_ef5102b19337_10.aspect check_ef5102b19337_10.conduct = .no) :=
  outcomes check_ef5102b19337_10 e
example : tests check_ef5102b19337_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
