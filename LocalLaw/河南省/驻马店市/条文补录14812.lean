import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十八条（节选）　单位或者个人造成城市照明设施损坏的,应当采取安全措施，并立即报告养护、维修单位,由养护、维修单位负责修复，修复费用由责任人承担。
义务限定核对·行为方式
-/
def check_6bfc63f50cca_38 : Rule :=
  ⟨"单位或者个人造成城市照明设施损坏的,应当", .means, "采取安全措施，并立即报告养护、维修单位,由养护、维修单位负责修复，修复费用由责任人承担"⟩
theorem rule_6bfc63f50cca_38 (e : Evidence) :
    (review check_6bfc63f50cca_38 e = .matched ↔
      e.scope check_6bfc63f50cca_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_6bfc63f50cca_38.conduct = .yes ∧ e.qualification check_6bfc63f50cca_38.aspect check_6bfc63f50cca_38.conduct = .yes) ∧
    (review check_6bfc63f50cca_38 e = .wrongQualification ↔
      e.scope check_6bfc63f50cca_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_6bfc63f50cca_38.conduct = .yes ∧ e.qualification check_6bfc63f50cca_38.aspect check_6bfc63f50cca_38.conduct = .no) :=
  outcomes check_6bfc63f50cca_38 e
example : tests check_6bfc63f50cca_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
