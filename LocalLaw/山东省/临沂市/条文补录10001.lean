import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第八条（节选）　规定本市特别重大事项的地方性法规,应当由市人民代表大会通过。
义务限定核对·实施方
-/
def check_a839ff582847_8 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规,应当", .executor, "由市人民代表大会通过"⟩
theorem rule_a839ff582847_8 (e : Evidence) :
    (review check_a839ff582847_8 e = .matched ↔
      e.scope check_a839ff582847_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a839ff582847_8.conduct = .yes ∧ e.qualification check_a839ff582847_8.aspect check_a839ff582847_8.conduct = .yes) ∧
    (review check_a839ff582847_8 e = .wrongQualification ↔
      e.scope check_a839ff582847_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a839ff582847_8.conduct = .yes ∧ e.qualification check_a839ff582847_8.aspect check_a839ff582847_8.conduct = .no) :=
  outcomes check_a839ff582847_8 e
example : tests check_a839ff582847_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
