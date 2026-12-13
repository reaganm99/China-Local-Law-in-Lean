import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第四十一条（节选）　本条例所称城市绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_599dd72c644a_41 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_599dd72c644a_41 (e : Evidence) :
    review check_599dd72c644a_41 e = .matched ↔ fits check_599dd72c644a_41 e :=
  matched_iff check_599dd72c644a_41 e
example : tests check_599dd72c644a_41 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十七条（节选）　本条例所称牡丹生产经营主体，是指从事牡丹及其制品的种植、生产、加工、销售、研发等活动的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_9b63ffe859fa_47 : Rule :=
  ⟨"牡丹生产经营主体", "从事牡丹及其制品的种植、生产、加工、销售、研发等活动", "自然人", ["法人", "非法人组织"]⟩
theorem rule_9b63ffe859fa_47 (e : Evidence) :
    review check_9b63ffe859fa_47 e = .matched ↔ fits check_9b63ffe859fa_47 e :=
  matched_iff check_9b63ffe859fa_47 e
example : tests check_9b63ffe859fa_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

end LocalLaw.Supplement
