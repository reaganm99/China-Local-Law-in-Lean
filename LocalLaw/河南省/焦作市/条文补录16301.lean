import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十二条（节选）　公园管理机构应当履行下列职责：（一）建立健全公园管理制度，建立档案并妥善保存;（二）执行安全管理制度，落实安全管理措施；
按引导语核对前两项义务
-/
def check_d5c8356ed507_22 : Rule :=
  ⟨"公园管理机构应当履行下列职责", .must, "建立健全公园管理制度，建立档案并妥善保存", "执行安全管理制度，落实安全管理措施"⟩
theorem rule_d5c8356ed507_22 (e : Evidence) (i : Position) :
    review check_d5c8356ed507_22 e i = .fulfilled ↔
    e.applies check_d5c8356ed507_22 i (words check_d5c8356ed507_22 i) = .yes ∧
    e.fact check_d5c8356ed507_22 i (words check_d5c8356ed507_22 i) = .yes :=
  positive_iff check_d5c8356ed507_22 e i
example : tests check_d5c8356ed507_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十二条（节选）　公园内禁止下列行为：（一）采挖植物及果实、攀折花木、损毁草坪，翻越围墙、栏杆、绿篱等；（二）捕捉、伤害动物，擅自放生动物等；
按引导语核对前两项禁止事项
-/
def check_d5c8356ed507_32 : Rule :=
  ⟨"公园内禁止下列行为", .ban, "采挖植物及果实、攀折花木、损毁草坪，翻越围墙、栏杆、绿篱等", "捕捉、伤害动物，擅自放生动物等"⟩
theorem rule_d5c8356ed507_32 (e : Evidence) (i : Position) :
    review check_d5c8356ed507_32 e i = .prohibited ↔
    e.applies check_d5c8356ed507_32 i (words check_d5c8356ed507_32 i) = .yes ∧
    e.fact check_d5c8356ed507_32 i (words check_d5c8356ed507_32 i) = .yes :=
  positive_iff check_d5c8356ed507_32 e i
example : tests check_d5c8356ed507_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
