import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第三十一条（节选）　禁止从事下列危及城镇排水与污水处理设施安全的活动：（一）擅自损毁、填埋、自接、改接城镇排水与污水处理设施；（二）盗窃城镇排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_923ae85274b8_31 : Rule :=
  ⟨"禁止从事下列危及城镇排水与污水处理设施安全的活动", .ban, "擅自损毁、填埋、自接、改接城镇排水与污水处理设施", "盗窃城镇排水与污水处理设施"⟩
theorem rule_923ae85274b8_31 (e : Evidence) (i : Position) :
    review check_923ae85274b8_31 e i = .prohibited ↔
    e.applies check_923ae85274b8_31 i (words check_923ae85274b8_31 i) = .yes ∧
    e.fact check_923ae85274b8_31 i (words check_923ae85274b8_31 i) = .yes :=
  positive_iff check_923ae85274b8_31 e i
example : tests check_923ae85274b8_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十四条（节选）　文明出行，遵守下列规定：（一）按照交通信号灯、交通标志、交通标线或者交通警察的指挥通行；（二）驾驶机动车辆按照规定使用灯光和喇叭，礼让行人，低速通过积水路段，不得随意变道、抢道、追逐；
按引导语核对前两项的归属
-/
def check_70d7f58dc077_14 : Rule :=
  ⟨"文明出行，遵守下列规定", .member, "按照交通信号灯、交通标志、交通标线或者交通警察的指挥通行", "驾驶机动车辆按照规定使用灯光和喇叭，礼让行人，低速通过积水路段，不得随意变道、抢道、追逐"⟩
theorem rule_70d7f58dc077_14 (e : Evidence) (i : Position) :
    review check_70d7f58dc077_14 e i = .listed ↔
    e.applies check_70d7f58dc077_14 i (words check_70d7f58dc077_14 i) = .yes ∧
    e.fact check_70d7f58dc077_14 i (words check_70d7f58dc077_14 i) = .yes :=
  positive_iff check_70d7f58dc077_14 e i
example : tests check_70d7f58dc077_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十五条（节选）　建设文明社区，遵守下列规定：（一）进行房屋装修，开展家庭聚会、文化娱乐、体育锻炼等活动时，遵守噪声污染防治的规定；（二）社区公共区域不得私搭乱建、乱围乱堆；
按引导语核对前两项的归属
-/
def check_70d7f58dc077_15 : Rule :=
  ⟨"建设文明社区，遵守下列规定", .member, "进行房屋装修，开展家庭聚会、文化娱乐、体育锻炼等活动时，遵守噪声污染防治的规定", "社区公共区域不得私搭乱建、乱围乱堆"⟩
theorem rule_70d7f58dc077_15 (e : Evidence) (i : Position) :
    review check_70d7f58dc077_15 e i = .listed ↔
    e.applies check_70d7f58dc077_15 i (words check_70d7f58dc077_15 i) = .yes ∧
    e.fact check_70d7f58dc077_15 i (words check_70d7f58dc077_15 i) = .yes :=
  positive_iff check_70d7f58dc077_15 e i
example : tests check_70d7f58dc077_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十六条（节选）　建设文明乡村，遵守下列规定：（一）遵守乡规民约、村规民约，开展人居环境整治，培育文明乡风；（二）及时清理乡村道路、公共区域和房前屋后的畜禽粪便和垃圾，保持干净整洁；
按引导语核对前两项的归属
-/
def check_70d7f58dc077_16 : Rule :=
  ⟨"建设文明乡村，遵守下列规定", .member, "遵守乡规民约、村规民约，开展人居环境整治，培育文明乡风", "及时清理乡村道路、公共区域和房前屋后的畜禽粪便和垃圾，保持干净整洁"⟩
theorem rule_70d7f58dc077_16 (e : Evidence) (i : Position) :
    review check_70d7f58dc077_16 e i = .listed ↔
    e.applies check_70d7f58dc077_16 i (words check_70d7f58dc077_16 i) = .yes ∧
    e.fact check_70d7f58dc077_16 i (words check_70d7f58dc077_16 i) = .yes :=
  positive_iff check_70d7f58dc077_16 e i
example : tests check_70d7f58dc077_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十八条（节选）　弘扬社会正气和中华民族传统美德，鼓励和支持下列行为：（一）见义勇为；（二）助人为乐、拾金不昧；
按引导语核对前两项的归属
-/
def check_70d7f58dc077_18 : Rule :=
  ⟨"弘扬社会正气和中华民族传统美德，鼓励和支持下列行为", .member, "见义勇为", "助人为乐、拾金不昧"⟩
theorem rule_70d7f58dc077_18 (e : Evidence) (i : Position) :
    review check_70d7f58dc077_18 e i = .listed ↔
    e.applies check_70d7f58dc077_18 i (words check_70d7f58dc077_18 i) = .yes ∧
    e.fact check_70d7f58dc077_18 i (words check_70d7f58dc077_18 i) = .yes :=
  positive_iff check_70d7f58dc077_18 e i
example : tests check_70d7f58dc077_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十四条（节选）　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供的物业服务符合国家规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_b6f896f333dd_24 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供的物业服务符合国家规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_b6f896f333dd_24 (e : Evidence) (i : Position) :
    review check_b6f896f333dd_24 e i = .listed ↔
    e.applies check_b6f896f333dd_24 i (words check_b6f896f333dd_24 i) = .yes ∧
    e.fact check_b6f896f333dd_24 i (words check_b6f896f333dd_24 i) = .yes :=
  positive_iff check_b6f896f333dd_24 e i
example : tests check_b6f896f333dd_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
