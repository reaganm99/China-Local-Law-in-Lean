import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第二条（节选）　本条例所称灌区，是指本市行政区域内北抵阴山山脉的狼山及乌拉山，南至黄河，东与包头市为邻，西与乌兰布和沙漠相接的引黄灌溉区域。
定义的属类与限定语核对
-/
def check_846b11b91c01_2 : Rule :=
  ⟨"灌区", "本市行政区域内北抵阴山山脉的狼山及乌拉山，南至黄河，东与包头市为邻，西与乌兰布和沙漠相接", "引黄灌溉区域", []⟩
theorem rule_846b11b91c01_2 (e : Evidence) :
    review check_846b11b91c01_2 e = .matched ↔ fits check_846b11b91c01_2 e :=
  matched_iff check_846b11b91c01_2 e
example : tests check_846b11b91c01_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
