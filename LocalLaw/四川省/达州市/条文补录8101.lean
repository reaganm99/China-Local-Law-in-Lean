import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十二条（节选）　市、县级人民政府有关部门（单位）应当为市场主体提供办事节点、证照临期、风险预警等方面的提醒服务，
为字限定与同案行为核对
-/
def check_3940ffaaecd4_22 : Rule :=
  ⟨"市、县级人民政府有关部门（单位）", false, .forParty, "市场主体", "提供", "办事节点、证照临期、风险预警等方面的提醒服务"⟩
theorem rule_3940ffaaecd4_22 (e : Evidence) :
    review check_3940ffaaecd4_22 e = .matched ↔ confirmed check_3940ffaaecd4_22 e :=
  matched_iff check_3940ffaaecd4_22 e
example : tests check_3940ffaaecd4_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十一条（节选）　市、县级人民政府文化体育和旅游部门应当与保护管理责任人签订保护协议，
与字限定与同案行为核对
-/
def check_79bd50ab3973_21 : Rule :=
  ⟨"市、县级人民政府文化体育和旅游部门", false, .withParty, "保护管理责任人", "签订", "保护协议"⟩
theorem rule_79bd50ab3973_21 (e : Evidence) :
    review check_79bd50ab3973_21 e = .matched ↔ confirmed check_79bd50ab3973_21 e :=
  matched_iff check_79bd50ab3973_21 e
example : tests check_79bd50ab3973_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
