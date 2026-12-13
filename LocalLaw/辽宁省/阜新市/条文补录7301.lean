import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第三条（节选）　本条例所称温泉水资源，是指受地质作用形成、蕴藏在地壳内部从地下自然溢出或人工采集、温度25℃以上并且含有对人体有益元素的地热水资源。
定义的属类与限定语核对
-/
def check_690f2cf3bbcb_3 : Rule :=
  ⟨"温泉水资源", "受地质作用形成、蕴藏在地壳内部从地下自然溢出或人工采集、温度25℃以上并且含有对人体有益元素", "地热水资源", []⟩
theorem rule_690f2cf3bbcb_3 (e : Evidence) :
    review check_690f2cf3bbcb_3 e = .matched ↔ fits check_690f2cf3bbcb_3 e :=
  matched_iff check_690f2cf3bbcb_3 e
example : tests check_690f2cf3bbcb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
