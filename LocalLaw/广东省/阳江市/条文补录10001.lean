import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第二十五条（节选）　农业生产者在农业生产活动中应当根据农业农村主管部门的引导，开展绿色生产，防治扬尘污染。
义务限定核对·依据或标准
-/
def check_d72094e7abe1_25 : Rule :=
  ⟨"农业生产者在农业生产活动中应当", .basis, "根据农业农村主管部门的引导，开展绿色生产，防治扬尘污染"⟩
theorem rule_d72094e7abe1_25 (e : Evidence) :
    (review check_d72094e7abe1_25 e = .matched ↔
      e.scope check_d72094e7abe1_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_d72094e7abe1_25.conduct = .yes ∧ e.qualification check_d72094e7abe1_25.aspect check_d72094e7abe1_25.conduct = .yes) ∧
    (review check_d72094e7abe1_25 e = .wrongQualification ↔
      e.scope check_d72094e7abe1_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_d72094e7abe1_25.conduct = .yes ∧ e.qualification check_d72094e7abe1_25.aspect check_d72094e7abe1_25.conduct = .no) :=
  outcomes check_d72094e7abe1_25 e
example : tests check_d72094e7abe1_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
