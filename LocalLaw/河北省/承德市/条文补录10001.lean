import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十八条（节选）　市、县、乡三级林长、河湖长应当根据需要适时组织召开林长、河湖长会议，研究解决林长制、河湖长制工作重大问题，协调解决林草、河湖管理保护的重点难点问题。
义务限定核对·依据或标准
-/
def check_b1d9a93b99b6_18 : Rule :=
  ⟨"市、县、乡三级林长、河湖长应当", .basis, "根据需要适时组织召开林长、河湖长会议，研究解决林长制、河湖长制工作重大问题，协调解决林草、河湖管理保护的重点难点问题"⟩
theorem rule_b1d9a93b99b6_18 (e : Evidence) :
    (review check_b1d9a93b99b6_18 e = .matched ↔
      e.scope check_b1d9a93b99b6_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1d9a93b99b6_18.conduct = .yes ∧ e.qualification check_b1d9a93b99b6_18.aspect check_b1d9a93b99b6_18.conduct = .yes) ∧
    (review check_b1d9a93b99b6_18 e = .wrongQualification ↔
      e.scope check_b1d9a93b99b6_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1d9a93b99b6_18.conduct = .yes ∧ e.qualification check_b1d9a93b99b6_18.aspect check_b1d9a93b99b6_18.conduct = .no) :=
  outcomes check_b1d9a93b99b6_18 e
example : tests check_b1d9a93b99b6_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
