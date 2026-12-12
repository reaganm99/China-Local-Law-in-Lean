import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十七条（节选）　各企、事业单位应当开展计量年度自查，并将自查情况报计量行政部门登记备案。
并列义务
-/
def check_1cb93e0d50bb_27 : Clause := .both "各企、事业单位" "开展计量年度自查" "将自查情况报计量行政部门登记备案"
theorem rule_1cb93e0d50bb_27 (f : Key → Fact) :
    evaluate check_1cb93e0d50bb_27 f = .opposed ↔ Opposed check_1cb93e0d50bb_27 f :=
  opposed_iff _ _
example : probes check_1cb93e0d50bb_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十五条（节选）　造成经济损失的，应当赔偿。
条件义务
-/
def check_1cb93e0d50bb_35 : Clause := .duty "造成经济损失的" "" "赔偿"
theorem rule_1cb93e0d50bb_35 (f : Key → Fact) :
    evaluate check_1cb93e0d50bb_35 f = .opposed ↔ Opposed check_1cb93e0d50bb_35 f :=
  opposed_iff _ _
example : probes check_1cb93e0d50bb_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十六条（节选）　对公民、法人和其它组织的合法权益造成损害的，应当赔偿。
条件义务
-/
def check_1cb93e0d50bb_36 : Clause := .duty "对公民、法人和其它组织的合法权益造成损害的" "" "赔偿"
theorem rule_1cb93e0d50bb_36 (f : Key → Fact) :
    evaluate check_1cb93e0d50bb_36 f = .opposed ↔ Opposed check_1cb93e0d50bb_36 f :=
  opposed_iff _ _
example : probes check_1cb93e0d50bb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十八条（节选）　被审计单位负责人应当对本单位所提供资料的真实性和完整性负责，并作出书面承诺。
并列义务
-/
def check_1efee7485f97_18 : Clause := .both "被审计单位负责人" "对本单位所提供资料的真实性和完整性负责" "作出书面承诺"
theorem rule_1efee7485f97_18 (f : Key → Fact) :
    evaluate check_1efee7485f97_18 f = .opposed ↔ Opposed check_1efee7485f97_18 f :=
  opposed_iff _ _
example : probes check_1efee7485f97_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十三条（节选）　对不符合国土空间用途管制要求的，赤水河流域县级以上地方人民政府自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_f328f43bb027_13 : Clause := .ban "对不符合国土空间用途管制要求的" "赤水河流域县级以上地方人民政府自然资源主管部门" "办理规划许可"
theorem rule_f328f43bb027_13 (f : Key → Fact) :
    evaluate check_f328f43bb027_13 f = .opposed ↔ Opposed check_f328f43bb027_13 f :=
  opposed_iff _ _
example : probes check_f328f43bb027_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十条（节选）　不符合生态环境保护要求的，所在地县级人民政府应当依法采取措施进行治理。
条件义务
-/
def check_f328f43bb027_30 : Clause := .duty "不符合生态环境保护要求的" "所在地县级人民政府" "依法采取措施进行治理"
theorem rule_f328f43bb027_30 (f : Key → Fact) :
    evaluate check_f328f43bb027_30 f = .opposed ↔ Opposed check_f328f43bb027_30 f :=
  opposed_iff _ _
example : probes check_f328f43bb027_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十七条（节选）　排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放总量的，赤水河流域县级以上地方人民政府应当依法采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持。
条件义务
-/
def check_f328f43bb027_37 : Clause := .duty "排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放总量的" "赤水河流域县级以上地方人民政府" "依法采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持"
theorem rule_f328f43bb027_37 (f : Key → Fact) :
    evaluate check_f328f43bb027_37 f = .opposed ↔ Opposed check_f328f43bb027_37 f :=
  opposed_iff _ _
example : probes check_f328f43bb027_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十九条（节选）　在运输过程中造成承运货物毁损、灭失的，应当依法承担赔偿责任。
条件义务
-/
def check_64d4165d6897_49 : Clause := .duty "在运输过程中造成承运货物毁损、灭失的" "" "依法承担赔偿责任"
theorem rule_64d4165d6897_49 (f : Key → Fact) :
    evaluate check_64d4165d6897_49 f = .opposed ↔ Opposed check_64d4165d6897_49 f :=
  opposed_iff _ _
example : probes check_64d4165d6897_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十七条（节选）　道路运输车辆逾期未进行年度审验超过六个月的，道路运输管理机构应当依法办理有关道路运输经营许可证的注销手续。
条件义务
-/
def check_64d4165d6897_57 : Clause := .duty "道路运输车辆逾期未进行年度审验超过六个月的" "道路运输管理机构" "依法办理有关道路运输经营许可证的注销手续"
theorem rule_64d4165d6897_57 (f : Key → Fact) :
    evaluate check_64d4165d6897_57 f = .opposed ↔ Opposed check_64d4165d6897_57 f :=
  opposed_iff _ _
example : probes check_64d4165d6897_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十八条（节选）　属于邮政企业责任造成给据邮件丢失、损毁、内件短少的，邮政企业应当按照《中华人民共和国邮政法》的规定予以赔偿。
条件义务
-/
def check_128215ca4c03_28 : Clause := .duty "属于邮政企业责任造成给据邮件丢失、损毁、内件短少的" "邮政企业" "按照《中华人民共和国邮政法》的规定予以赔偿"
theorem rule_128215ca4c03_28 (f : Key → Fact) :
    evaluate check_128215ca4c03_28 f = .opposed ↔ Opposed check_128215ca4c03_28 f :=
  opposed_iff _ _
example : probes check_128215ca4c03_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十八条（节选）　外国人在四川省行政区域内对农业农村主管部门管理的国家重点保护野生植物进行野外考察的，应当经省人民政府农业农村主管部门批准。
条件义务
-/
def check_8672e15a2269_18 : Clause := .duty "外国人在四川省行政区域内对农业农村主管部门管理的国家重点保护野生植物进行野外考察的" "" "经省人民政府农业农村主管部门批准"
theorem rule_8672e15a2269_18 (f : Key → Fact) :
    evaluate check_8672e15a2269_18 f = .opposed ↔ Opposed check_8672e15a2269_18 f :=
  opposed_iff _ _
example : probes check_8672e15a2269_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十三条（节选）　因特殊情况确需调整变动的，必须报经原审批部门批准。
条件义务
-/
def check_e5ac3e7d973e_13 : Clause := .duty "因特殊情况确需调整变动的" "" "报经原审批部门批准"
theorem rule_e5ac3e7d973e_13 (f : Key → Fact) :
    evaluate check_e5ac3e7d973e_13 f = .opposed ↔ Opposed check_e5ac3e7d973e_13 f :=
  opposed_iff _ _
example : probes check_e5ac3e7d973e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二十条（节选）　古城保护区内的整治、修缮活动涉及文物的，应当符合文物保护的有关规定。
条件义务
-/
def check_0ee331bcb530_20 : Clause := .duty "古城保护区内的整治、修缮活动涉及文物的" "" "符合文物保护的有关规定"
theorem rule_0ee331bcb530_20 (f : Key → Fact) :
    evaluate check_0ee331bcb530_20 f = .opposed ↔ Opposed check_0ee331bcb530_20 f :=
  opposed_iff _ _
example : probes check_0ee331bcb530_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十七条（节选）　首席代表因故不能参加协商的，应当书面委托一名协商代表代理。
条件义务
-/
def check_88b13df21348_17 : Clause := .duty "首席代表因故不能参加协商的" "" "书面委托一名协商代表代理"
theorem rule_88b13df21348_17 (f : Key → Fact) :
    evaluate check_88b13df21348_17 f = .opposed ↔ Opposed check_88b13df21348_17 f :=
  opposed_iff _ _
example : probes check_88b13df21348_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二十九条（节选）　推荐传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_250e377c926c_29 : Clause := .duty "推荐传承人的" "" "征得被推荐人的书面同意"
theorem rule_250e377c926c_29 (f : Key → Fact) :
    evaluate check_250e377c926c_29 f = .opposed ↔ Opposed check_250e377c926c_29 f :=
  opposed_iff _ _
example : probes check_250e377c926c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十一条（节选）　属于增加举借政府债务数额的，应当说明政府债务限额及余额变动情况、债务偿还计划、风险防控措施等。
条件义务
-/
def check_d224da2c6165_31 : Clause := .duty "属于增加举借政府债务数额的" "" "说明政府债务限额及余额变动情况、债务偿还计划、风险防控措施等"
theorem rule_d224da2c6165_31 (f : Key → Fact) :
    evaluate check_d224da2c6165_31 f = .opposed ↔ Opposed check_d224da2c6165_31 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十五条（节选）　预算调整方案未获得通过的，本级人民政府不得调整预算。
条件禁止
-/
def check_d224da2c6165_35 : Clause := .ban "预算调整方案未获得通过的" "本级人民政府" "调整预算"
theorem rule_d224da2c6165_35 (f : Key → Fact) :
    evaluate check_d224da2c6165_35 f = .opposed ↔ Opposed check_d224da2c6165_35 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十一条（节选）　出售犬只、犬皮、犬肉的，必须出示家犬免疫、检疫证明。
条件义务
-/
def check_875c5f4972a4_11 : Clause := .duty "出售犬只、犬皮、犬肉的" "" "出示家犬免疫、检疫证明"
theorem rule_875c5f4972a4_11 (f : Key → Fact) :
    evaluate check_875c5f4972a4_11 f = .opposed ↔ Opposed check_875c5f4972a4_11 f :=
  opposed_iff _ _
example : probes check_875c5f4972a4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十一条（节选）　确需修改的，应当依照法定程序报原审批机关批准。
条件义务
-/
def check_176ca4b79cef_21 : Clause := .duty "确需修改的" "" "依照法定程序报原审批机关批准"
theorem rule_176ca4b79cef_21 (f : Key → Fact) :
    evaluate check_176ca4b79cef_21 f = .opposed ↔ Opposed check_176ca4b79cef_21 f :=
  opposed_iff _ _
example : probes check_176ca4b79cef_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十八条（节选）　确需引进的，应当依法经有关部门批准。
条件义务
-/
def check_176ca4b79cef_28 : Clause := .duty "确需引进的" "" "依法经有关部门批准"
theorem rule_176ca4b79cef_28 (f : Key → Fact) :
    evaluate check_176ca4b79cef_28 f = .opposed ↔ Opposed check_176ca4b79cef_28 f :=
  opposed_iff _ _
example : probes check_176ca4b79cef_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十五条（节选）　向食品生产经营者、消费者销售食用用途粮食的，应当符合食品安全法律、法规和标准规定的条件和要求。
条件义务
-/
def check_d040942681ff_15 : Clause := .duty "向食品生产经营者、消费者销售食用用途粮食的" "" "符合食品安全法律、法规和标准规定的条件和要求"
theorem rule_d040942681ff_15 (f : Key → Fact) :
    evaluate check_d040942681ff_15 f = .opposed ↔ Opposed check_d040942681ff_15 f :=
  opposed_iff _ _
example : probes check_d040942681ff_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十六条（节选）　经考核不具备食品安全管理能力的，不得上岗。
条件禁止
-/
def check_d040942681ff_16 : Clause := .ban "经考核不具备食品安全管理能力的" "" "上岗"
theorem rule_d040942681ff_16 (f : Key → Fact) :
    evaluate check_d040942681ff_16 f = .opposed ↔ Opposed check_d040942681ff_16 f :=
  opposed_iff _ _
example : probes check_d040942681ff_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十九条（节选）　销售保健食品的，应当在显著位置标注警示用语和消费提示信息。
条件义务
-/
def check_d040942681ff_19 : Clause := .duty "销售保健食品的" "" "在显著位置标注警示用语和消费提示信息"
theorem rule_d040942681ff_19 (f : Key → Fact) :
    evaluate check_d040942681ff_19 f = .opposed ↔ Opposed check_d040942681ff_19 f :=
  opposed_iff _ _
example : probes check_d040942681ff_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十五条（节选）　食用农产品贮存、运输的受托方发现委托方涉嫌食品安全违法行为的，应当向食用农产品的贮存地、托运地、途经地或者卸货地的县级人民政府市场监督管理部门报告。
条件义务
-/
def check_d040942681ff_35 : Clause := .duty "食用农产品贮存、运输的受托方发现委托方涉嫌食品安全违法行为的" "" "向食用农产品的贮存地、托运地、途经地或者卸货地的县级人民政府市场监督管理部门报告"
theorem rule_d040942681ff_35 (f : Key → Fact) :
    evaluate check_d040942681ff_35 f = .opposed ↔ Opposed check_d040942681ff_35 f :=
  opposed_iff _ _
example : probes check_d040942681ff_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十二条（节选）　网络食品交易第三方平台提供者和通过自建网站交易食品的生产经营者应当依法记录、保存平台上发布的食品和服务信息、交易信息，并确保信息的完整性、准确性。
并列义务
-/
def check_d040942681ff_62 : Clause := .both "网络食品交易第三方平台提供者和通过自建网站交易食品的生产经营者" "依法记录、保存平台上发布的食品和服务信息、交易信息" "确保信息的完整性、准确性"
theorem rule_d040942681ff_62 (f : Key → Fact) :
    evaluate check_d040942681ff_62 f = .opposed ↔ Opposed check_d040942681ff_62 f :=
  opposed_iff _ _
example : probes check_d040942681ff_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十四条（节选）　网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的，应当依法履行网络食品交易第三方平台提供者的义务。
条件义务
-/
def check_d040942681ff_64 : Clause := .duty "网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的" "" "依法履行网络食品交易第三方平台提供者的义务"
theorem rule_d040942681ff_64 (f : Key → Fact) :
    evaluate check_d040942681ff_64 f = .opposed ↔ Opposed check_d040942681ff_64 f :=
  opposed_iff _ _
example : probes check_d040942681ff_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十四条（节选）　委托食品检验机构开展食用农产品抽样检验的，应当有两名以上执法人员参与现场抽样。
条件义务
-/
def check_d040942681ff_74 : Clause := .duty "委托食品检验机构开展食用农产品抽样检验的" "" "有两名以上执法人员参与现场抽样"
theorem rule_d040942681ff_74 (f : Key → Fact) :
    evaluate check_d040942681ff_74 f = .opposed ↔ Opposed check_d040942681ff_74 f :=
  opposed_iff _ _
example : probes check_d040942681ff_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第一百一十条（节选）　利用车厢型餐车、自动制售机等设备从事食品经营活动的，应当依法取得许可或者备案。
条件义务
-/
def check_d040942681ff_110 : Clause := .duty "利用车厢型餐车、自动制售机等设备从事食品经营活动的" "" "依法取得许可或者备案"
theorem rule_d040942681ff_110 (f : Key → Fact) :
    evaluate check_d040942681ff_110 f = .opposed ↔ Opposed check_d040942681ff_110 f :=
  opposed_iff _ _
example : probes check_d040942681ff_110 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十三条（节选）　村民委员会、农村集体经济组织发现违反高标准农田种植用途管控要求行为的，应当及时向乡镇人民政府或者县级人民政府农业农村主管部门报告。
条件义务
-/
def check_fb28649ae4bb_23 : Clause := .duty "村民委员会、农村集体经济组织发现违反高标准农田种植用途管控要求行为的" "" "及时向乡镇人民政府或者县级人民政府农业农村主管部门报告"
theorem rule_fb28649ae4bb_23 (f : Key → Fact) :
    evaluate check_fb28649ae4bb_23 f = .opposed ↔ Opposed check_fb28649ae4bb_23 f :=
  opposed_iff _ _
example : probes check_fb28649ae4bb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十四条（节选）　经依法批准占用高标准农田的，应当按照国家相关规定进行补充。
条件义务
-/
def check_fb28649ae4bb_24 : Clause := .duty "经依法批准占用高标准农田的" "" "按照国家相关规定进行补充"
theorem rule_fb28649ae4bb_24 (f : Key → Fact) :
    evaluate check_fb28649ae4bb_24 f = .opposed ↔ Opposed check_fb28649ae4bb_24 f :=
  opposed_iff _ _
example : probes check_fb28649ae4bb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十五条（节选）　实施高标准农田建设工程需要对耕作层土壤进行剥离的，应当将剥离的耕作层土壤回填再利用。
条件义务
-/
def check_fb28649ae4bb_25 : Clause := .duty "实施高标准农田建设工程需要对耕作层土壤进行剥离的" "" "将剥离的耕作层土壤回填再利用"
theorem rule_fb28649ae4bb_25 (f : Key → Fact) :
    evaluate check_fb28649ae4bb_25 f = .opposed ↔ Opposed check_fb28649ae4bb_25 f :=
  opposed_iff _ _
example : probes check_fb28649ae4bb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十六条（节选）　县（市、区）人民政府农业农村主管部门应当将高标准农田的位置、范围向社会公告，并设立保护标志。
并列义务
-/
def check_fb28649ae4bb_26 : Clause := .both "县（市、区）人民政府农业农村主管部门" "将高标准农田的位置、范围向社会公告" "设立保护标志"
theorem rule_fb28649ae4bb_26 (f : Key → Fact) :
    evaluate check_fb28649ae4bb_26 f = .opposed ↔ Opposed check_fb28649ae4bb_26 f :=
  opposed_iff _ _
example : probes check_fb28649ae4bb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
