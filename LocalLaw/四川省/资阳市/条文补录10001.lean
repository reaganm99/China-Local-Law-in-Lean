import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十五条（节选）　村级河湖长应当在上级河湖长的统一组织下，参与跨区域的河湖联合巡查、信息共享等工作。
义务限定核对·时间地点或场合
-/
def check_5ac08cec1af6_15 : Rule :=
  ⟨"村级河湖长应当", .occasion, "在上级河湖长的统一组织下，参与跨区域的河湖联合巡查、信息共享等工作"⟩
theorem rule_5ac08cec1af6_15 (e : Evidence) :
    (review check_5ac08cec1af6_15 e = .matched ↔
      e.scope check_5ac08cec1af6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac08cec1af6_15.conduct = .yes ∧ e.qualification check_5ac08cec1af6_15.aspect check_5ac08cec1af6_15.conduct = .yes) ∧
    (review check_5ac08cec1af6_15 e = .wrongQualification ↔
      e.scope check_5ac08cec1af6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac08cec1af6_15.conduct = .yes ∧ e.qualification check_5ac08cec1af6_15.aspect check_5ac08cec1af6_15.conduct = .no) :=
  outcomes check_5ac08cec1af6_15 e
example : tests check_5ac08cec1af6_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
