import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十一条（节选）　并入集中供热管网的建筑，建设单位或者房屋产权人，应当向所在辖区供热经营企业申请办理入网手续。
向字限定与同案行为核对
-/
def check_8899824e13c3_21 : Rule :=
  ⟨"并入集中供热管网的建筑，建设单位或者房屋产权人，", false, .toward, "所在辖区供热经营企业", "申请办理", "入网手续"⟩
theorem rule_8899824e13c3_21 (e : Evidence) :
    review check_8899824e13c3_21 e = .matched ↔ confirmed check_8899824e13c3_21 e :=
  matched_iff check_8899824e13c3_21 e
example : tests check_8899824e13c3_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
