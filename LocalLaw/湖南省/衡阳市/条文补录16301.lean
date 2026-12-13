import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十九条（节选）　集中供水饮用水水源保护区内应当遵守下列规定：（一）禁止在一级保护区内修建住宅、食宿场馆、养殖场所等与供水设施和保护水源无关的建（构）筑物。原有的住宅、食宿场馆、养殖场所等建（构）筑物应当拆除或者关闭；（二）禁止在保护区内向水体排放污水、废液或者倾倒垃圾、渣土等废弃物；
按引导语核对前两项的归属
-/
def check_9713ae27cae4_19 : Rule :=
  ⟨"集中供水饮用水水源保护区内应当遵守下列规定", .member, "禁止在一级保护区内修建住宅、食宿场馆、养殖场所等与供水设施和保护水源无关的建（构）筑物。原有的住宅、食宿场馆、养殖场所等建（构）筑物应当拆除或者关闭", "禁止在保护区内向水体排放污水、废液或者倾倒垃圾、渣土等废弃物"⟩
theorem rule_9713ae27cae4_19 (e : Evidence) (i : Position) :
    review check_9713ae27cae4_19 e i = .listed ↔
    e.applies check_9713ae27cae4_19 i (words check_9713ae27cae4_19 i) = .yes ∧
    e.fact check_9713ae27cae4_19 i (words check_9713ae27cae4_19 i) = .yes :=
  positive_iff check_9713ae27cae4_19 e i
example : tests check_9713ae27cae4_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十条（节选）　禁止任何单位和个人在历史城区、历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落保护范围内进行下列活动：（一）开山、采石、采砂、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项的归属
-/
def check_691de0cbc7a1_20 : Rule :=
  ⟨"禁止任何单位和个人在历史城区、历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落保护范围内进行下列活动", .member, "开山、采石、采砂、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_691de0cbc7a1_20 (e : Evidence) (i : Position) :
    review check_691de0cbc7a1_20 e i = .listed ↔
    e.applies check_691de0cbc7a1_20 i (words check_691de0cbc7a1_20 i) = .yes ∧
    e.fact check_691de0cbc7a1_20 i (words check_691de0cbc7a1_20 i) = .yes :=
  positive_iff check_691de0cbc7a1_20 e i
example : tests check_691de0cbc7a1_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十三条（节选）　城市绿化作业单位应当采取下列扬尘污染防治措施：（一）产生的垃圾当日清运，不能当日清运的，采取覆盖等有效扬尘污染防治措施；（二）树穴在二十四小时内不能栽植的，采取洒水、覆盖等扬尘污染防治措施；
按引导语核对前两项义务
-/
def check_0fa6217eeb6c_13 : Rule :=
  ⟨"城市绿化作业单位应当采取下列扬尘污染防治措施", .must, "产生的垃圾当日清运，不能当日清运的，采取覆盖等有效扬尘污染防治措施", "树穴在二十四小时内不能栽植的，采取洒水、覆盖等扬尘污染防治措施"⟩
theorem rule_0fa6217eeb6c_13 (e : Evidence) (i : Position) :
    review check_0fa6217eeb6c_13 e i = .fulfilled ↔
    e.applies check_0fa6217eeb6c_13 i (words check_0fa6217eeb6c_13 i) = .yes ∧
    e.fact check_0fa6217eeb6c_13 i (words check_0fa6217eeb6c_13 i) = .yes :=
  positive_iff check_0fa6217eeb6c_13 e i
example : tests check_0fa6217eeb6c_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第九条（节选）　鼓励下列文明行为：（一）实施与自身能力相适应的见义勇为行为；（二）积极参与文明创建、乡村振兴、扶危济困、助学助残、救灾赈灾等“衡阳群众”志愿服务公益活动；
按引导语核对前两项的归属
-/
def check_5c08062ae83b_9 : Rule :=
  ⟨"鼓励下列文明行为", .member, "实施与自身能力相适应的见义勇为行为", "积极参与文明创建、乡村振兴、扶危济困、助学助残、救灾赈灾等“衡阳群众”志愿服务公益活动"⟩
theorem rule_5c08062ae83b_9 (e : Evidence) (i : Position) :
    review check_5c08062ae83b_9 e i = .listed ↔
    e.applies check_5c08062ae83b_9 i (words check_5c08062ae83b_9 i) = .yes ∧
    e.fact check_5c08062ae83b_9 i (words check_5c08062ae83b_9 i) = .yes :=
  positive_iff check_5c08062ae83b_9 e i
example : tests check_5c08062ae83b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
