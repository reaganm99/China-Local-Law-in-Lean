import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十九条（节选）　为了公共利益需要承担运输任务发生的费用或者致使车辆发生损毁的，由实施统一调度的人民政府给予补偿。
办理事项与权限核对
-/
def check_8dfa612722eb_19 : Rule :=
  ⟨"为了公共利益需要承担运输任务发生的费用或者致使车辆发生损毁的，", "实施统一调度的人民政府", none, "给予补偿", false⟩
theorem rule_8dfa612722eb_19 (e : Evidence) :
    review check_8dfa612722eb_19 e = seen check_8dfa612722eb_19 ↔
    e.scope check_8dfa612722eb_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8dfa612722eb_19.principal = .yes ∧ e.competent check_8dfa612722eb_19.principal check_8dfa612722eb_19.act = .yes ∧
    partnerStatus check_8dfa612722eb_19 e = .yes ∧ e.recorded check_8dfa612722eb_19.act = .yes :=
  seen_iff check_8dfa612722eb_19 e
example : tests check_8dfa612722eb_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第四条（节选）　基层群众性自治组织指导业主委员会、物业服务人、业主通过制定管理规约等多种形式，约定本物业管理区域内噪声污染防治的要求，由业主和物业服务人共同遵守。
办理事项与权限核对
-/
def check_c2cb99ba4d3c_4 : Rule :=
  ⟨"基层群众性自治组织指导业主委员会、物业服务人、业主通过制定管理规约等多种形式，约定本物业管理区域内噪声污染防治的要求，", "业主和物业服务人", none, "共同遵守", false⟩
theorem rule_c2cb99ba4d3c_4 (e : Evidence) :
    review check_c2cb99ba4d3c_4 e = seen check_c2cb99ba4d3c_4 ↔
    e.scope check_c2cb99ba4d3c_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c2cb99ba4d3c_4.principal = .yes ∧ e.competent check_c2cb99ba4d3c_4.principal check_c2cb99ba4d3c_4.act = .yes ∧
    partnerStatus check_c2cb99ba4d3c_4 e = .yes ∧ e.recorded check_c2cb99ba4d3c_4.act = .yes :=
  seen_iff check_c2cb99ba4d3c_4 e
example : tests check_c2cb99ba4d3c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十七条（节选）　业主未交存专项维修资金和余额不足时，发生维修相关费用的，由维修所涉及的业主按照专有部分建筑面积的比例分摊。
办理事项与权限核对
-/
def check_0e50ab69a8e7_57 : Rule :=
  ⟨"业主未交存专项维修资金和余额不足时，发生维修相关费用的，", "维修所涉及的业主", none, "按照专有部分建筑面积的比例分摊", false⟩
theorem rule_0e50ab69a8e7_57 (e : Evidence) :
    review check_0e50ab69a8e7_57 e = seen check_0e50ab69a8e7_57 ↔
    e.scope check_0e50ab69a8e7_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e50ab69a8e7_57.principal = .yes ∧ e.competent check_0e50ab69a8e7_57.principal check_0e50ab69a8e7_57.act = .yes ∧
    partnerStatus check_0e50ab69a8e7_57 e = .yes ∧ e.recorded check_0e50ab69a8e7_57.act = .yes :=
  seen_iff check_0e50ab69a8e7_57 e
example : tests check_0e50ab69a8e7_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
