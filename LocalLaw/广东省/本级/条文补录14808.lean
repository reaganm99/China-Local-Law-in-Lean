import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第五十六条（节选）　县级以上人民政府应当为符合经济适用住房购买条件、公共租赁住房保障条件的城镇残疾人家庭，
为字限定与同案行为核对
-/
def check_effc2d126e0f_56 : Rule :=
  ⟨"县级以上人民政府", false, .forParty, "符合经济适用住房", "购买", "条件、公共租赁住房保障条件的城镇残疾人家庭"⟩
theorem rule_effc2d126e0f_56 (e : Evidence) :
    review check_effc2d126e0f_56 e = .matched ↔ confirmed check_effc2d126e0f_56 e :=
  matched_iff check_effc2d126e0f_56 e
example : tests check_effc2d126e0f_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十一条（节选）　残疾人的合法权益受到侵害的，本人及其亲属或者监护人可以向有关部门和残疾人组织投诉，
向字限定与同案行为核对
-/
def check_effc2d126e0f_71 : Rule :=
  ⟨"残疾人的合法权益受到侵害的，本人及其亲属或者监护人", true, .toward, "有关部门和残疾人组织", "投诉", ""⟩
theorem rule_effc2d126e0f_71 (e : Evidence) :
    review check_effc2d126e0f_71 e = .matched ↔ confirmed check_effc2d126e0f_71 e :=
  matched_iff check_effc2d126e0f_71 e
example : tests check_effc2d126e0f_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第十一条（节选）　使用国家规划确定用于养殖业的全民所有的水域、滩涂从事养殖生产的单位和个人，应当向水域、滩涂所在地县级以上人民政府渔业行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_47305c5ca850_11 : Rule :=
  ⟨"使用国家规划确定用于养殖业的全民所有的水域、滩涂从事养殖生产的单位和个人，", false, .toward, "水域、滩涂所在地县级以上人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_47305c5ca850_11 (e : Evidence) :
    review check_47305c5ca850_11 e = .matched ↔ confirmed check_47305c5ca850_11 e :=
  matched_iff check_47305c5ca850_11 e
example : tests check_47305c5ca850_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十六条（节选）　县级以上人民政府渔业行政主管部门批准发放的捕捞许可证，应当与上级下达的捕捞限额指标相适应。
与字限定与同案行为核对
-/
def check_47305c5ca850_26 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门批准发放的捕捞许可证，", false, .withParty, "上级下达的捕捞限额指标", "相适应", ""⟩
theorem rule_47305c5ca850_26 (e : Evidence) :
    review check_47305c5ca850_26 e = .matched ↔ confirmed check_47305c5ca850_26 e :=
  matched_iff check_47305c5ca850_26 e
example : tests check_47305c5ca850_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
