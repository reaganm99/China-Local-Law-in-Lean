import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十二条（节选）　行驶过程中应当采取覆盖、密闭或者其他措施防止物料遗撒。
义务限定核对·行为方式
-/
def check_3b38080ff161_42 : Rule :=
  ⟨"行驶过程中应当", .means, "采取覆盖、密闭或者其他措施防止物料遗撒"⟩
theorem rule_3b38080ff161_42 (e : Evidence) :
    (review check_3b38080ff161_42 e = .matched ↔
      e.scope check_3b38080ff161_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b38080ff161_42.conduct = .yes ∧ e.qualification check_3b38080ff161_42.aspect check_3b38080ff161_42.conduct = .yes) ∧
    (review check_3b38080ff161_42 e = .wrongQualification ↔
      e.scope check_3b38080ff161_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b38080ff161_42.conduct = .yes ∧ e.qualification check_3b38080ff161_42.aspect check_3b38080ff161_42.conduct = .no) :=
  outcomes check_3b38080ff161_42 e
example : tests check_3b38080ff161_42 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
