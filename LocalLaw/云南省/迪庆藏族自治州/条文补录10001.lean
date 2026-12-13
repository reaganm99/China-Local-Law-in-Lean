import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十八条（节选）　常务委员会决定提请自治州人民代表大会审议的法规案，一般应当在会议举行的1个月前将法规草案发给代表。
义务限定核对·时间地点或场合
-/
def check_301026d082de_18 : Rule :=
  ⟨"常务委员会决定提请自治州人民代表大会审议的法规案，一般应当", .occasion, "在会议举行的1个月前将法规草案发给代表"⟩
theorem rule_301026d082de_18 (e : Evidence) :
    (review check_301026d082de_18 e = .matched ↔
      e.scope check_301026d082de_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_301026d082de_18.conduct = .yes ∧ e.qualification check_301026d082de_18.aspect check_301026d082de_18.conduct = .yes) ∧
    (review check_301026d082de_18 e = .wrongQualification ↔
      e.scope check_301026d082de_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_301026d082de_18.conduct = .yes ∧ e.qualification check_301026d082de_18.aspect check_301026d082de_18.conduct = .no) :=
  outcomes check_301026d082de_18 e
example : tests check_301026d082de_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
