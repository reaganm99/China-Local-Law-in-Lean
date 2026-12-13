import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十四条（节选）　新建小区时应当按照国家标准或者相关要求，在公共服务设施布局中统筹建设邮件和快递收投服务场所或者智能收投设施。
义务限定核对·依据或标准
-/
def check_9f4dbcbcf9e2_34 : Rule :=
  ⟨"新建小区时应当", .basis, "按照国家标准或者相关要求，在公共服务设施布局中统筹建设邮件和快递收投服务场所或者智能收投设施"⟩
theorem rule_9f4dbcbcf9e2_34 (e : Evidence) :
    (review check_9f4dbcbcf9e2_34 e = .matched ↔
      e.scope check_9f4dbcbcf9e2_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_9f4dbcbcf9e2_34.conduct = .yes ∧ e.qualification check_9f4dbcbcf9e2_34.aspect check_9f4dbcbcf9e2_34.conduct = .yes) ∧
    (review check_9f4dbcbcf9e2_34 e = .wrongQualification ↔
      e.scope check_9f4dbcbcf9e2_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_9f4dbcbcf9e2_34.conduct = .yes ∧ e.qualification check_9f4dbcbcf9e2_34.aspect check_9f4dbcbcf9e2_34.conduct = .no) :=
  outcomes check_9f4dbcbcf9e2_34 e
example : tests check_9f4dbcbcf9e2_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
