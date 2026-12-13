import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十六条（节选）　森林采伐迹地应当在采伐的当年或者次年完成更新造林任务。
义务限定核对·时间地点或场合
-/
def check_b8d03d69c54a_16 : Rule :=
  ⟨"森林采伐迹地应当", .occasion, "在采伐的当年或者次年完成更新造林任务"⟩
theorem rule_b8d03d69c54a_16 (e : Evidence) :
    (review check_b8d03d69c54a_16 e = .matched ↔
      e.scope check_b8d03d69c54a_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8d03d69c54a_16.conduct = .yes ∧ e.qualification check_b8d03d69c54a_16.aspect check_b8d03d69c54a_16.conduct = .yes) ∧
    (review check_b8d03d69c54a_16 e = .wrongQualification ↔
      e.scope check_b8d03d69c54a_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8d03d69c54a_16.conduct = .yes ∧ e.qualification check_b8d03d69c54a_16.aspect check_b8d03d69c54a_16.conduct = .no) :=
  outcomes check_b8d03d69c54a_16 e
example : tests check_b8d03d69c54a_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
