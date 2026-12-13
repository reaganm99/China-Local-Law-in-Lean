import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十九条（节选）　公园管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：（一）在公园主要出入口的显著位置设置公园简介、游园示意图、游园须知、公园管理机构名称和投诉、举报电话，在主要路口设置指示标牌；（二）各类标志标牌设置应当符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰，对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌；
按引导语核对前两项的归属
-/
def check_ef5102b19337_29 : Rule :=
  ⟨"公园管理机构应当规范服务行为，为游人提供方便、舒适的游园服务", .member, "在公园主要出入口的显著位置设置公园简介、游园示意图、游园须知、公园管理机构名称和投诉、举报电话，在主要路口设置指示标牌", "各类标志标牌设置应当符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰，对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌"⟩
theorem rule_ef5102b19337_29 (e : Evidence) (i : Position) :
    review check_ef5102b19337_29 e i = .listed ↔
    e.applies check_ef5102b19337_29 i (words check_ef5102b19337_29 i) = .yes ∧
    e.fact check_ef5102b19337_29 i (words check_ef5102b19337_29 i) = .yes :=
  positive_iff check_ef5102b19337_29 e i
example : tests check_ef5102b19337_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二十七条（节选）　物业服务人应当按照物业服务合同的约定和法律法规的规定提供物业服务，并且遵守下列服务规范：（一）提供物业服务符合国家和本省、市规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_fe565ba2ea69_27 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定和法律法规的规定提供物业服务，并且遵守下列服务规范", .member, "提供物业服务符合国家和本省、市规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_fe565ba2ea69_27 (e : Evidence) (i : Position) :
    review check_fe565ba2ea69_27 e i = .listed ↔
    e.applies check_fe565ba2ea69_27 i (words check_fe565ba2ea69_27 i) = .yes ∧
    e.fact check_fe565ba2ea69_27 i (words check_fe565ba2ea69_27 i) = .yes :=
  positive_iff check_fe565ba2ea69_27 e i
example : tests check_fe565ba2ea69_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
