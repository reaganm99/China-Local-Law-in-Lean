import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第五条（节选）　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，
将字限定与同案行为核对
-/
def check_1fd4b000f950_5 : Rule :=
  ⟨"县级以上人民政府", false, .object, "红十字事业", "纳入", "国民经济和社会发展规划"⟩
theorem rule_1fd4b000f950_5 (e : Evidence) :
    review check_1fd4b000f950_5 e = .matched ↔ confirmed check_1fd4b000f950_5 e :=
  matched_iff check_1fd4b000f950_5 e
example : tests check_1fd4b000f950_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
