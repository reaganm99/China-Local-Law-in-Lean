import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第三十二条（节选）　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制海绵城市雨水径流，具有渗透、滞留、蓄存、净化、利用、有序排放功能的设施。
定义的属类与限定语核对
-/
def check_e478f5c14a75_32 : Rule :=
  ⟨"海绵城市设施", "采用自然或者人工模拟自然生态系统控制海绵城市雨水径流，具有渗透、滞留、蓄存、净化、利用、有序排放功能", "设施", []⟩
theorem rule_e478f5c14a75_32 (e : Evidence) :
    review check_e478f5c14a75_32 e = .matched ↔ fits check_e478f5c14a75_32 e :=
  matched_iff check_e478f5c14a75_32 e
example : tests check_e478f5c14a75_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
