import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十条（节选）　建设工程招标应当由招标人负责。
义务限定核对·实施方
-/
def check_ec59706402f5_10 : Rule :=
  ⟨"建设工程招标应当", .executor, "由招标人负责"⟩
theorem rule_ec59706402f5_10 (e : Evidence) :
    (review check_ec59706402f5_10 e = .matched ↔
      e.scope check_ec59706402f5_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ec59706402f5_10.conduct = .yes ∧ e.qualification check_ec59706402f5_10.aspect check_ec59706402f5_10.conduct = .yes) ∧
    (review check_ec59706402f5_10 e = .wrongQualification ↔
      e.scope check_ec59706402f5_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ec59706402f5_10.conduct = .yes ∧ e.qualification check_ec59706402f5_10.aspect check_ec59706402f5_10.conduct = .no) :=
  outcomes check_ec59706402f5_10 e
example : tests check_ec59706402f5_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
