import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第三条（节选）　本条例所称的龙峡山是指位于市中心城区，东至友谊大道、南至龙峡山路、西至龙峡山路西延长线、北至沿山路的围合区域。
定义的属类与限定语核对
-/
def check_775a4520fdea_3 : Rule :=
  ⟨"龙峡山", "位于市中心城区，东至友谊大道、南至龙峡山路、西至龙峡山路西延长线、北至沿山路", "围合区域", []⟩
theorem rule_775a4520fdea_3 (e : Evidence) :
    review check_775a4520fdea_3 e = .matched ↔ fits check_775a4520fdea_3 e :=
  matched_iff check_775a4520fdea_3 e
example : tests check_775a4520fdea_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
