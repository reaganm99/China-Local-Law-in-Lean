import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十一条（节选）　鼓励和支持民营资本依法参与国有企业混合所有制改革，除国家规定应当由国有资本控股的领域外，允许民营资本控股。
义务限定核对·实施方
-/
def check_ff4d8589746a_11 : Rule :=
  ⟨"鼓励和支持民营资本依法参与国有企业混合所有制改革，除国家规定应当", .executor, "由国有资本控股的领域外，允许民营资本控股"⟩
theorem rule_ff4d8589746a_11 (e : Evidence) :
    (review check_ff4d8589746a_11 e = .matched ↔
      e.scope check_ff4d8589746a_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff4d8589746a_11.conduct = .yes ∧ e.qualification check_ff4d8589746a_11.aspect check_ff4d8589746a_11.conduct = .yes) ∧
    (review check_ff4d8589746a_11 e = .wrongQualification ↔
      e.scope check_ff4d8589746a_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff4d8589746a_11.conduct = .yes ∧ e.qualification check_ff4d8589746a_11.aspect check_ff4d8589746a_11.conduct = .no) :=
  outcomes check_ff4d8589746a_11 e
example : tests check_ff4d8589746a_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
