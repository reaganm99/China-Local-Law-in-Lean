import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十条（节选）　工业园区应当对废渣、废水等尾矿库、蒸发池的建设地点以及矿渣、泥灰堆放地点，加强监督管理，防止造成地下水环境污染。
义务限定核对·所涉对象
-/
def check_e74a124d20f1_20 : Rule :=
  ⟨"工业园区应当", .target, "对废渣、废水等尾矿库、蒸发池的建设地点以及矿渣、泥灰堆放地点，加强监督管理，防止造成地下水环境污染"⟩
theorem rule_e74a124d20f1_20 (e : Evidence) :
    (review check_e74a124d20f1_20 e = .matched ↔
      e.scope check_e74a124d20f1_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_e74a124d20f1_20.conduct = .yes ∧ e.qualification check_e74a124d20f1_20.aspect check_e74a124d20f1_20.conduct = .yes) ∧
    (review check_e74a124d20f1_20 e = .wrongQualification ↔
      e.scope check_e74a124d20f1_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_e74a124d20f1_20.conduct = .yes ∧ e.qualification check_e74a124d20f1_20.aspect check_e74a124d20f1_20.conduct = .no) :=
  outcomes check_e74a124d20f1_20 e
example : tests check_e74a124d20f1_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
