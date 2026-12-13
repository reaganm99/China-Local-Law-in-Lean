import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十八条（节选）　向常务委员会提出地方性法规案，一般应当在常务委员会会议举行的十五个工作日前提出。
义务限定核对·时间地点或场合
-/
def check_7ec78885903d_38 : Rule :=
  ⟨"向常务委员会提出地方性法规案，一般应当", .occasion, "在常务委员会会议举行的十五个工作日前提出"⟩
theorem rule_7ec78885903d_38 (e : Evidence) :
    (review check_7ec78885903d_38 e = .matched ↔
      e.scope check_7ec78885903d_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ec78885903d_38.conduct = .yes ∧ e.qualification check_7ec78885903d_38.aspect check_7ec78885903d_38.conduct = .yes) ∧
    (review check_7ec78885903d_38 e = .wrongQualification ↔
      e.scope check_7ec78885903d_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ec78885903d_38.conduct = .yes ∧ e.qualification check_7ec78885903d_38.aspect check_7ec78885903d_38.conduct = .no) :=
  outcomes check_7ec78885903d_38 e
example : tests check_7ec78885903d_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
