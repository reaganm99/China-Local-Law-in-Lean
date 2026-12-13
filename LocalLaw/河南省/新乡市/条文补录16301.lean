import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十四条（节选）　在传统村落保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用传统村落保护发展规划确定保留的园林绿地、林地、湿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_1cb0576e86c9_14 : Rule :=
  ⟨"在传统村落保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用传统村落保护发展规划确定保留的园林绿地、林地、湿地、河湖水系、道路等"⟩
theorem rule_1cb0576e86c9_14 (e : Evidence) (i : Position) :
    review check_1cb0576e86c9_14 e i = .prohibited ↔
    e.applies check_1cb0576e86c9_14 i (words check_1cb0576e86c9_14 i) = .yes ∧
    e.fact check_1cb0576e86c9_14 i (words check_1cb0576e86c9_14 i) = .yes :=
  positive_iff check_1cb0576e86c9_14 e i
example : tests check_1cb0576e86c9_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十七条（节选）　禁止下列损坏城市绿化及其设施的行为：（一）损坏、攀爬、践踏树木花草，擅自采摘植物花卉、果实；（二）在树木上架设电线、钉钉、刻划、捆绑铁丝绳索；
按引导语核对前两项禁止事项
-/
def check_bb090d543ca6_27 : Rule :=
  ⟨"禁止下列损坏城市绿化及其设施的行为", .ban, "损坏、攀爬、践踏树木花草，擅自采摘植物花卉、果实", "在树木上架设电线、钉钉、刻划、捆绑铁丝绳索"⟩
theorem rule_bb090d543ca6_27 (e : Evidence) (i : Position) :
    review check_bb090d543ca6_27 e i = .prohibited ↔
    e.applies check_bb090d543ca6_27 i (words check_bb090d543ca6_27 i) = .yes ∧
    e.fact check_bb090d543ca6_27 i (words check_bb090d543ca6_27 i) = .yes :=
  positive_iff check_bb090d543ca6_27 e i
example : tests check_bb090d543ca6_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第八条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在图书馆、博物馆、影剧院等公共场所和公共交通工具、电梯等密闭空间合理控制手机等电子设备外放音量，不妨碍他人；（二）不在中小学校、幼儿园、医院诊所、室内公共场所、室内工作场所、公共交通工具等禁烟场所吸烟（含电子烟）；
按引导语核对前两项义务
-/
def check_7455332e5ef5_8 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .must, "在图书馆、博物馆、影剧院等公共场所和公共交通工具、电梯等密闭空间合理控制手机等电子设备外放音量，不妨碍他人", "不在中小学校、幼儿园、医院诊所、室内公共场所、室内工作场所、公共交通工具等禁烟场所吸烟（含电子烟）"⟩
theorem rule_7455332e5ef5_8 (e : Evidence) (i : Position) :
    review check_7455332e5ef5_8 e i = .fulfilled ↔
    e.applies check_7455332e5ef5_8 i (words check_7455332e5ef5_8 i) = .yes ∧
    e.fact check_7455332e5ef5_8 i (words check_7455332e5ef5_8 i) = .yes :=
  positive_iff check_7455332e5ef5_8 e i
example : tests check_7455332e5ef5_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十二条（节选）　网格化服务管理事项主要包括以下内容：（一）政策法律法规宣传。宣传党的路线方针政策，宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭、消防安全等方面的法律、法规，弘扬社会主义核心价值观；（二）基础信息采集。依法采集、登记、核实网格内的实有人口、房屋、单位和标准地址等基础数据、动态信息；
按引导语核对前两项的归属
-/
def check_b000c7a555cc_12 : Rule :=
  ⟨"网格化服务管理事项主要包括以下内容", .member, "政策法律法规宣传。宣传党的路线方针政策，宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭、消防安全等方面的法律、法规，弘扬社会主义核心价值观", "基础信息采集。依法采集、登记、核实网格内的实有人口、房屋、单位和标准地址等基础数据、动态信息"⟩
theorem rule_b000c7a555cc_12 (e : Evidence) (i : Position) :
    review check_b000c7a555cc_12 e i = .listed ↔
    e.applies check_b000c7a555cc_12 i (words check_b000c7a555cc_12 i) = .yes ∧
    e.fact check_b000c7a555cc_12 i (words check_b000c7a555cc_12 i) = .yes :=
  positive_iff check_b000c7a555cc_12 e i
example : tests check_b000c7a555cc_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
