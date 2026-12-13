import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第四十六条（节选）　本条例所称城市绿线，是指城市规划区范围内各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_4ab6886f219c_46 : Rule :=
  ⟨"城市绿线", "城市规划区范围内各类绿地范围", "控制线", []⟩
theorem rule_4ab6886f219c_46 (e : Evidence) :
    review check_4ab6886f219c_46 e = .matched ↔ fits check_4ab6886f219c_46 e :=
  matched_iff check_4ab6886f219c_46 e
example : tests check_4ab6886f219c_46 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
