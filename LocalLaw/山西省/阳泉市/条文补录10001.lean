import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第十五条（节选）　住宅专项维修资金专户应当按照建筑区划以幢为单位设账，按照房屋户门号设个人分户账。
义务限定核对·依据或标准
-/
def check_28d1f0f418bf_15 : Rule :=
  ⟨"住宅专项维修资金专户应当", .basis, "按照建筑区划以幢为单位设账，按照房屋户门号设个人分户账"⟩
theorem rule_28d1f0f418bf_15 (e : Evidence) :
    (review check_28d1f0f418bf_15 e = .matched ↔
      e.scope check_28d1f0f418bf_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_28d1f0f418bf_15.conduct = .yes ∧ e.qualification check_28d1f0f418bf_15.aspect check_28d1f0f418bf_15.conduct = .yes) ∧
    (review check_28d1f0f418bf_15 e = .wrongQualification ↔
      e.scope check_28d1f0f418bf_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_28d1f0f418bf_15.conduct = .yes ∧ e.qualification check_28d1f0f418bf_15.aspect check_28d1f0f418bf_15.conduct = .no) :=
  outcomes check_28d1f0f418bf_15 e
example : tests check_28d1f0f418bf_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
