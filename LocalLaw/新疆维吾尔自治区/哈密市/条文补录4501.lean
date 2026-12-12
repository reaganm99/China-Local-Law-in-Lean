import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十三条（节选）　区（县）发展和改革部门应当根据供热成本、国民经济和社会发展要求及社会承受能力制定或者调整供热价格，举行听证会，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_6b3f4aedbbce_23 : Rule := ⟨"区（县）发展和改革部门应当根据供热成本、国民经济和社会发展要求及社会承受能力制定或者调整供热价格，举行听证会，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_6b3f4aedbbce_23 (e : Evidence) : review check_6b3f4aedbbce_23 e = .met ↔ inOrder check_6b3f4aedbbce_23 e :=
  ordered_iff check_6b3f4aedbbce_23 e
example : tests check_6b3f4aedbbce_23 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十三条（节选）　市、区（县）住房和城乡建设部门应当根据城市更新专项规划，结合本辖区实际和城市更新项目库情况，制定城市更新年度计划，确定城市更新具体项目、范围、安置计划、经费安排和更新方式等，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_cf8fad24ff9a_13 : Rule := ⟨"市、区（县）住房和城乡建设部门应当根据城市更新专项规划，结合本辖区实际和城市更新项目库情况，制定城市更新年度计划，确定城市更新具体项目、范围、安置计划、经费安排和更新方式等，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_cf8fad24ff9a_13 (e : Evidence) : review check_cf8fad24ff9a_13 e = .met ↔ inOrder check_cf8fad24ff9a_13 e :=
  ordered_iff check_cf8fad24ff9a_13 e
example : tests check_cf8fad24ff9a_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
