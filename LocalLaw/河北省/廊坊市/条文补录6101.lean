import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十条（节选）　农村公路建设、管理、养护和运营的资金来源包括：（一）国家补助的专项资金；（二）成品油价格及税费改革后中央财政转移支付资金；
列举前两项归类核对
-/
def check_3fee6be7c462_40 : Rule :=
  ⟨"农村公路建设、管理、养护和运营的资金来源包括", .member, "国家补助的专项资金", "成品油价格及税费改革后中央财政转移支付资金"⟩
theorem rule_3fee6be7c462_40 (e : Evidence) (i : Position) :
    review check_3fee6be7c462_40 e i = .listed ↔
    e.applies check_3fee6be7c462_40 i (words check_3fee6be7c462_40 i) = .yes ∧
    e.fact check_3fee6be7c462_40 i (words check_3fee6be7c462_40 i) = .yes :=
  positive_iff check_3fee6be7c462_40 e i
example : tests check_3fee6be7c462_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十一条（节选）　志愿者享有以下权利：（一）自愿加入或者退出志愿服务组织；（二）根据本人的意愿、时间选择参加志愿服务项目；
列举前两项归类核对
-/
def check_17ad3fe628fc_11 : Rule :=
  ⟨"志愿者享有以下权利", .member, "自愿加入或者退出志愿服务组织", "根据本人的意愿、时间选择参加志愿服务项目"⟩
theorem rule_17ad3fe628fc_11 (e : Evidence) (i : Position) :
    review check_17ad3fe628fc_11 e i = .listed ↔
    e.applies check_17ad3fe628fc_11 i (words check_17ad3fe628fc_11 i) = .yes ∧
    e.fact check_17ad3fe628fc_11 i (words check_17ad3fe628fc_11 i) = .yes :=
  positive_iff check_17ad3fe628fc_11 e i
example : tests check_17ad3fe628fc_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
