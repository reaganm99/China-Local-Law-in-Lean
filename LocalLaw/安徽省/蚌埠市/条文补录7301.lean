import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第四十条（节选）　本条例所称重修剪，是指为消除树木对环境的不利影响而进行的超出常规修剪技术规范要求的重度修剪行为。
定义的属类与限定语核对
-/
def check_28538618fb8a_40 : Rule :=
  ⟨"重修剪", "为消除树木对环境的不利影响而进行的超出常规修剪技术规范要求", "重度修剪行为", []⟩
theorem rule_28538618fb8a_40 (e : Evidence) :
    review check_28538618fb8a_40 e = .matched ↔ fits check_28538618fb8a_40 e :=
  matched_iff check_28538618fb8a_40 e
example : tests check_28538618fb8a_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
