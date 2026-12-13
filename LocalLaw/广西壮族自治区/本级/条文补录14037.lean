import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第五十二条（节选）　本条例所称不良行为，是指《中华人民共和国预防未成年人犯罪法》第二十八条规定的行为。
定义的属类与限定语核对
-/
def check_7fb4ee274020_52 : Rule :=
  ⟨"不良行为", "《中华人民共和国预防未成年人犯罪法》第二十八条规定", "行为", []⟩
theorem rule_7fb4ee274020_52 (e : Evidence) :
    review check_7fb4ee274020_52 e = .matched ↔ fits check_7fb4ee274020_52 e :=
  matched_iff check_7fb4ee274020_52 e
example : tests check_7fb4ee274020_52 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
