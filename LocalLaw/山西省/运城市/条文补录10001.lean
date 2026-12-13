import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十五条（节选）　表决稿应当在交付全体会议表决前印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_5da7cfe53458_55 : Rule :=
  ⟨"表决稿应当", .occasion, "在交付全体会议表决前印发常务委员会组成人员"⟩
theorem rule_5da7cfe53458_55 (e : Evidence) :
    (review check_5da7cfe53458_55 e = .matched ↔
      e.scope check_5da7cfe53458_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_5da7cfe53458_55.conduct = .yes ∧ e.qualification check_5da7cfe53458_55.aspect check_5da7cfe53458_55.conduct = .yes) ∧
    (review check_5da7cfe53458_55 e = .wrongQualification ↔
      e.scope check_5da7cfe53458_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_5da7cfe53458_55.conduct = .yes ∧ e.qualification check_5da7cfe53458_55.aspect check_5da7cfe53458_55.conduct = .no) :=
  outcomes check_5da7cfe53458_55 e
example : tests check_5da7cfe53458_55 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第八条（节选）　国家工作人员、人大代表、政协委员、先进模范人物、社会公众人物、教育工作者等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_731e89f3927c_8 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、先进模范人物、社会公众人物、教育工作者等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_731e89f3927c_8 (e : Evidence) :
    (review check_731e89f3927c_8 e = .matched ↔
      e.scope check_731e89f3927c_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_731e89f3927c_8.conduct = .yes ∧ e.qualification check_731e89f3927c_8.aspect check_731e89f3927c_8.conduct = .yes) ∧
    (review check_731e89f3927c_8 e = .wrongQualification ↔
      e.scope check_731e89f3927c_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_731e89f3927c_8.conduct = .yes ∧ e.qualification check_731e89f3927c_8.aspect check_731e89f3927c_8.conduct = .no) :=
  outcomes check_731e89f3927c_8 e
example : tests check_731e89f3927c_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
