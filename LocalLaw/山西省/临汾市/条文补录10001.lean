import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十八条（节选）　表决稿应当在交付全体会议表决前一天印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_832ca0ef4d41_58 : Rule :=
  ⟨"表决稿应当", .occasion, "在交付全体会议表决前一天印发常务委员会组成人员"⟩
theorem rule_832ca0ef4d41_58 (e : Evidence) :
    (review check_832ca0ef4d41_58 e = .matched ↔
      e.scope check_832ca0ef4d41_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_832ca0ef4d41_58.conduct = .yes ∧ e.qualification check_832ca0ef4d41_58.aspect check_832ca0ef4d41_58.conduct = .yes) ∧
    (review check_832ca0ef4d41_58 e = .wrongQualification ↔
      e.scope check_832ca0ef4d41_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_832ca0ef4d41_58.conduct = .yes ∧ e.qualification check_832ca0ef4d41_58.aspect check_832ca0ef4d41_58.conduct = .no) :=
  outcomes check_832ca0ef4d41_58 e
example : tests check_832ca0ef4d41_58 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十九条（节选）　划定禁燃区和禁煤区应当坚持保障民生原则，在划定前对当地居民的生活需要进行评估论证。
义务限定核对·原则要求
-/
def check_d442be7e0010_19 : Rule :=
  ⟨"划定禁燃区和禁煤区应当", .principle, "坚持保障民生原则，在划定前对当地居民的生活需要进行评估论证"⟩
theorem rule_d442be7e0010_19 (e : Evidence) :
    (review check_d442be7e0010_19 e = .matched ↔
      e.scope check_d442be7e0010_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d442be7e0010_19.conduct = .yes ∧ e.qualification check_d442be7e0010_19.aspect check_d442be7e0010_19.conduct = .yes) ∧
    (review check_d442be7e0010_19 e = .wrongQualification ↔
      e.scope check_d442be7e0010_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d442be7e0010_19.conduct = .yes ∧ e.qualification check_d442be7e0010_19.aspect check_d442be7e0010_19.conduct = .no) :=
  outcomes check_d442be7e0010_19 e
example : tests check_d442be7e0010_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
