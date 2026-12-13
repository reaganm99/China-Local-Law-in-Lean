import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十四条（节选）　签订旅游合同时，旅行社应当向旅游者告知和解释旅游文明行为规范。
义务限定核对·接收方
-/
def check_bae0ef3174bd_14 : Rule :=
  ⟨"签订旅游合同时，旅行社应当", .recipient, "向旅游者告知和解释旅游文明行为规范"⟩
theorem rule_bae0ef3174bd_14 (e : Evidence) :
    (review check_bae0ef3174bd_14 e = .matched ↔
      e.scope check_bae0ef3174bd_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_bae0ef3174bd_14.conduct = .yes ∧ e.qualification check_bae0ef3174bd_14.aspect check_bae0ef3174bd_14.conduct = .yes) ∧
    (review check_bae0ef3174bd_14 e = .wrongQualification ↔
      e.scope check_bae0ef3174bd_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_bae0ef3174bd_14.conduct = .yes ∧ e.qualification check_bae0ef3174bd_14.aspect check_bae0ef3174bd_14.conduct = .no) :=
  outcomes check_bae0ef3174bd_14 e
example : tests check_bae0ef3174bd_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
