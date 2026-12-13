import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十四条（节选）　宗教团体、宗教院校和宗教活动场所开展信教公民的培训，举办、联合举办或者与其他组织合作举办具有一定规模或者具有较大影响力的研讨会、讲坛、论坛等活动，应当在拟举办日的十日前报告县（市、区）宗教事务部门，
在字限定与同案行为核对
-/
def check_35d9f85b351c_34 : Rule :=
  ⟨"宗教团体、宗教院校和宗教活动场所开展信教公民的培训，举办、联合举办或者与其他组织合作举办具有一定规模或者具有较大影响力的研讨会、讲坛、论坛等活动，", false, .setting, "拟举办日的十日前", "报告", "县（市、区）宗教事务部门"⟩
theorem rule_35d9f85b351c_34 (e : Evidence) :
    review check_35d9f85b351c_34 e = .matched ↔ confirmed check_35d9f85b351c_34 e :=
  matched_iff check_35d9f85b351c_34 e
example : tests check_35d9f85b351c_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十四条（节选）　以招标、拍卖方式出让海域使用权的，编制招标、拍卖方案的自然资源行政主管部门应当对拟出让使用权的海域进行评估，
对字限定与同案行为核对
-/
def check_4a1e892b9c1c_24 : Rule :=
  ⟨"以招标、拍卖方式出让海域使用权的，编制招标、拍卖方案的自然资源行政主管部门", false, .regarding, "拟出让使用权的海域", "进行", "评估"⟩
theorem rule_4a1e892b9c1c_24 (e : Evidence) :
    review check_4a1e892b9c1c_24 e = .matched ↔ confirmed check_4a1e892b9c1c_24 e :=
  matched_iff check_4a1e892b9c1c_24 e
example : tests check_4a1e892b9c1c_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
