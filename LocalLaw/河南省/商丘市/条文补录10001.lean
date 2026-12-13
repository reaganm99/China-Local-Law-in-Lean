import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十二条（节选）　在归德府古城内进行建设活动，开工前应当由文物主管部门对动土范围进行文物调查、勘探。
义务限定核对·实施方
-/
def check_a385226236e7_12 : Rule :=
  ⟨"在归德府古城内进行建设活动，开工前应当", .executor, "由文物主管部门对动土范围进行文物调查、勘探"⟩
theorem rule_a385226236e7_12 (e : Evidence) :
    (review check_a385226236e7_12 e = .matched ↔
      e.scope check_a385226236e7_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_a385226236e7_12.conduct = .yes ∧ e.qualification check_a385226236e7_12.aspect check_a385226236e7_12.conduct = .yes) ∧
    (review check_a385226236e7_12 e = .wrongQualification ↔
      e.scope check_a385226236e7_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_a385226236e7_12.conduct = .yes ∧ e.qualification check_a385226236e7_12.aspect check_a385226236e7_12.conduct = .no) :=
  outcomes check_a385226236e7_12 e
example : tests check_a385226236e7_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
