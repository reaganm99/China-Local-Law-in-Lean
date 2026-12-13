import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第八条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般应当在会议举行的十五日前将地方性法规草案发给代表。
义务限定核对·时间地点或场合
-/
def check_11f709295a9f_8 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般应当", .occasion, "在会议举行的十五日前将地方性法规草案发给代表"⟩
theorem rule_11f709295a9f_8 (e : Evidence) :
    (review check_11f709295a9f_8 e = .matched ↔
      e.scope check_11f709295a9f_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_11f709295a9f_8.conduct = .yes ∧ e.qualification check_11f709295a9f_8.aspect check_11f709295a9f_8.conduct = .yes) ∧
    (review check_11f709295a9f_8 e = .wrongQualification ↔
      e.scope check_11f709295a9f_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_11f709295a9f_8.conduct = .yes ∧ e.qualification check_11f709295a9f_8.aspect check_11f709295a9f_8.conduct = .no) :=
  outcomes check_11f709295a9f_8 e
example : tests check_11f709295a9f_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
