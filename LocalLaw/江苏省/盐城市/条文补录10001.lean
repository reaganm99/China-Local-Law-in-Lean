import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十条（节选）　机动车应当在规定地点停放。
义务限定核对·时间地点或场合
-/
def check_03b784ddc9c4_30 : Rule :=
  ⟨"机动车应当", .occasion, "在规定地点停放"⟩
theorem rule_03b784ddc9c4_30 (e : Evidence) :
    (review check_03b784ddc9c4_30 e = .matched ↔
      e.scope check_03b784ddc9c4_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_03b784ddc9c4_30.conduct = .yes ∧ e.qualification check_03b784ddc9c4_30.aspect check_03b784ddc9c4_30.conduct = .yes) ∧
    (review check_03b784ddc9c4_30 e = .wrongQualification ↔
      e.scope check_03b784ddc9c4_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_03b784ddc9c4_30.conduct = .yes ∧ e.qualification check_03b784ddc9c4_30.aspect check_03b784ddc9c4_30.conduct = .no) :=
  outcomes check_03b784ddc9c4_30 e
example : tests check_03b784ddc9c4_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
