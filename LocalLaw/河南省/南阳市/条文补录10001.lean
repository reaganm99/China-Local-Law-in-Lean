import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第六条（节选）　国家公职人员、社会公众人物应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_8f3d0a0a6e65_6 : Rule :=
  ⟨"国家公职人员、社会公众人物应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_8f3d0a0a6e65_6 (e : Evidence) :
    (review check_8f3d0a0a6e65_6 e = .matched ↔
      e.scope check_8f3d0a0a6e65_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_8f3d0a0a6e65_6.conduct = .yes ∧ e.qualification check_8f3d0a0a6e65_6.aspect check_8f3d0a0a6e65_6.conduct = .yes) ∧
    (review check_8f3d0a0a6e65_6 e = .wrongQualification ↔
      e.scope check_8f3d0a0a6e65_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_8f3d0a0a6e65_6.conduct = .yes ∧ e.qualification check_8f3d0a0a6e65_6.aspect check_8f3d0a0a6e65_6.conduct = .no) :=
  outcomes check_8f3d0a0a6e65_6 e
example : tests check_8f3d0a0a6e65_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
