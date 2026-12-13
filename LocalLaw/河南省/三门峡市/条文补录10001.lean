import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十八条（节选）　传统村落保护范围内传统建筑的维护和修缮应当遵循修旧如旧的原则。
义务限定核对·依据或标准
-/
def check_f9f1e2a64f0d_18 : Rule :=
  ⟨"传统村落保护范围内传统建筑的维护和修缮应当", .basis, "遵循修旧如旧的原则"⟩
theorem rule_f9f1e2a64f0d_18 (e : Evidence) :
    (review check_f9f1e2a64f0d_18 e = .matched ↔
      e.scope check_f9f1e2a64f0d_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9f1e2a64f0d_18.conduct = .yes ∧ e.qualification check_f9f1e2a64f0d_18.aspect check_f9f1e2a64f0d_18.conduct = .yes) ∧
    (review check_f9f1e2a64f0d_18 e = .wrongQualification ↔
      e.scope check_f9f1e2a64f0d_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9f1e2a64f0d_18.conduct = .yes ∧ e.qualification check_f9f1e2a64f0d_18.aspect check_f9f1e2a64f0d_18.conduct = .no) :=
  outcomes check_f9f1e2a64f0d_18 e
example : tests check_f9f1e2a64f0d_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
