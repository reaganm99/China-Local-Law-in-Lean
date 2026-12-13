import Std

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2024-06-20，施行日 2024-06-20
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市人民代表大会代表建议、批评、意见办理规则»

/- 原文
第二条　代表建议办理工作要以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，完整准确全面贯彻新时代党的治疆方略，牢牢扭住新疆工作总目标，充分发挥人民代表大会制度优势，发展全过程人民民主，着力推动解决人民群众最关心最直接最现实的利益问题。
-/

/- 办理工作的三项统一原则。代表建议办理坚持党的领导、人民当家作主、依法治国有机统一。 -/
def unifiesHandlingPrinciples (partyLeadership : Bool) (publicParticipation : Bool) (ruleOfLaw : Bool) : Bool :=
  partyLeadership && publicParticipation && ruleOfLaw

theorem unifiesHandlingPrinciplesCase : unifiesHandlingPrinciples true true true = true := by decide

example : unifiesHandlingPrinciples true true true = true := by decide
example : unifiesHandlingPrinciples true false true = false := by decide

/- 原文
第十五条　承办单位应当区别不同情况，将办理代表建议结果答复代表：
（一）所提问题已经解决或在本年度内能够基本解决的应当明确答复代表并尽快解决；所提意见和建议已经采纳或部分采纳的，应当将采纳的情况答复代表；所提问题已有规定的，应当明确说明有关情况；
（二）所提问题已经列入工作计划，承办单位已制定措施逐步加以解决，自交办之日起三年内能够基本解决的，应当将方案和解决时限明确答复代表；
（三）所提问题暂时难以解决，但是对加强和改进工作具有参考价值，拟在工作和研究中参考的，应当将有关情况和理由答复代表；所提问题因法律和政策的规定或者目前条件限制确实无法解决的，应当明确答复代表，并向代表说明情况，做好解释工作，取得代表的理解和支持。
-/

/- 列入计划且三年内可基本解决时的答复。列入计划、已制定逐步解决措施且自交办日起三年内可基本解决的，应答复方案及解决时限。 -/
def mustReplyWithPlanAndDeadline (includedInPlan : Bool) (measuresPrepared : Bool) (withinThreeYears : Bool) : Bool :=
  includedInPlan && measuresPrepared && withinThreeYears

theorem mustReplyWithPlanAndDeadlineCase : mustReplyWithPlanAndDeadline true true true = true := by decide

example : mustReplyWithPlanAndDeadline true true true = true := by decide
example : mustReplyWithPlanAndDeadline true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市人民代表大会代表建议、批评、意见办理规则»
