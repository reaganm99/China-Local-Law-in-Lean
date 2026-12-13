import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十二条（节选）　专利权人向他人发出侵犯专利权的警告，被警告人或者利害关系人经书面催告专利权人向人民法院起诉或者请求市专利管理部门裁决，自专利权人收到该书面催告之日起一个月内或者自书面催告发出之日起二个月内，专利权人不撤回警告，也不向人民法院起诉或者请求市专利管理部门裁决的，被警告人或者利害关系人可以请求市专利管理部门对是否侵权进行裁决。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c490ba76abd3_22 : Rule :=
  ⟨"专利权人向他人发出侵犯专利权的警告，被警告人或者利害关系人经书面催告专利权人向人民法院起诉或者请求市专利管理部门裁决，自专利权人收到该书面催告之日起一个月内或者自书面催告发出之日起二个月内，专利权人不撤回警告，也不向人民法院起诉或者请求市专利管理部门裁决的，被警告人或者利害关系人", "本分句依上下文确定的适用主体", "", "请求市专利管理部门对是否侵权进行裁决", .choice⟩
theorem rule_c490ba76abd3_22 (e : Evidence) :
    review check_c490ba76abd3_22 e = outcome check_c490ba76abd3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c490ba76abd3_22.context = .yes ∧ e.party check_c490ba76abd3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c490ba76abd3_22.action = .yes ∧ qualification check_c490ba76abd3_22 e = .yes :=
  review_iff check_c490ba76abd3_22 e
example : tests check_c490ba76abd3_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十五条（节选）　严禁利用超声技术等技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_300e74380f35_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术等技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_300e74380f35_35 (e : Evidence) :
    review check_300e74380f35_35 e = outcome check_300e74380f35_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_300e74380f35_35.context = .yes ∧ e.party check_300e74380f35_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_300e74380f35_35.action = .yes ∧ qualification check_300e74380f35_35 e = .yes :=
  review_iff check_300e74380f35_35 e
example : tests check_300e74380f35_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第六条（节选）　代表建议、批评和意见工作所需经费，应当纳入本级财政予以保障。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4dde4c1cf394_6 : Rule :=
  ⟨"代表建议、批评和意见工作所需经费，", "本分句依上下文确定的适用主体", "", "纳入本级财政予以保障", .duty⟩
theorem rule_4dde4c1cf394_6 (e : Evidence) :
    review check_4dde4c1cf394_6 e = outcome check_4dde4c1cf394_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dde4c1cf394_6.context = .yes ∧ e.party check_4dde4c1cf394_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dde4c1cf394_6.action = .yes ∧ qualification check_4dde4c1cf394_6 e = .yes :=
  review_iff check_4dde4c1cf394_6 e
example : tests check_4dde4c1cf394_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十七条（节选）　电力设施保护区内不得种植可能危及电力设施安全的高杆植物，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9b38fdc929af_17 : Rule :=
  ⟨"电力设施保护区内", "本分句依上下文确定的适用主体", "", "种植可能危及电力设施安全的高杆植物", .ban⟩
theorem rule_9b38fdc929af_17 (e : Evidence) :
    review check_9b38fdc929af_17 e = outcome check_9b38fdc929af_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b38fdc929af_17.context = .yes ∧ e.party check_9b38fdc929af_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b38fdc929af_17.action = .yes ∧ qualification check_9b38fdc929af_17 e = .yes :=
  review_iff check_9b38fdc929af_17 e
example : tests check_9b38fdc929af_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十五条（节选）　信访工作机构对滞留的无民事行为能力、限制民事行为能力或者生活不能自理的信访人，应当通知其监护人、有关单位或者户籍地（经常居住地）人民政府将其带回并负责落实监护措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c2cf33144fc_55 : Rule :=
  ⟨"信访工作机构对滞留的无民事行为能力、限制民事行为能力或者生活不能自理的信访人，", "本分句依上下文确定的适用主体", "", "通知其监护人、有关单位或者户籍地（经常居住地）人民政府将其带回并负责落实监护措施", .duty⟩
theorem rule_1c2cf33144fc_55 (e : Evidence) :
    review check_1c2cf33144fc_55 e = outcome check_1c2cf33144fc_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c2cf33144fc_55.context = .yes ∧ e.party check_1c2cf33144fc_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c2cf33144fc_55.action = .yes ∧ qualification check_1c2cf33144fc_55 e = .yes :=
  review_iff check_1c2cf33144fc_55 e
example : tests check_1c2cf33144fc_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第三十二条（节选）　通过道路运输进入本市或者经过本市的动物，应当通过指定通道进入或者经过本市。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_366746c519ba_32 : Rule :=
  ⟨"通过道路运输进入本市或者经过本市的动物，", "本分句依上下文确定的适用主体", "", "通过指定通道进入或者经过本市", .duty⟩
theorem rule_366746c519ba_32 (e : Evidence) :
    review check_366746c519ba_32 e = outcome check_366746c519ba_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_366746c519ba_32.context = .yes ∧ e.party check_366746c519ba_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366746c519ba_32.action = .yes ∧ qualification check_366746c519ba_32 e = .yes :=
  review_iff check_366746c519ba_32 e
example : tests check_366746c519ba_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十二条（节选）　对规范性文件没有上位法依据，但是符合法治原则、改革方向的创新性规定，可以予以支持。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db50c4654fe3_42 : Rule :=
  ⟨"对规范性文件没有上位法依据，但是符合法治原则、改革方向的创新性规定，", "本分句依上下文确定的适用主体", "", "予以支持", .choice⟩
theorem rule_db50c4654fe3_42 (e : Evidence) :
    review check_db50c4654fe3_42 e = outcome check_db50c4654fe3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_db50c4654fe3_42.context = .yes ∧ e.party check_db50c4654fe3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db50c4654fe3_42.action = .yes ∧ qualification check_db50c4654fe3_42 e = .yes :=
  review_iff check_db50c4654fe3_42 e
example : tests check_db50c4654fe3_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十七条（节选）　记载不一致的，除有证据证明不动产登记簿确有错误外，应当以不动产登记簿为准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_093e81c0475a_27 : Rule :=
  ⟨"记载不一致的，除有证据证明不动产登记簿确有错误外，", "本分句依上下文确定的适用主体", "", "以不动产登记簿为准", .duty⟩
theorem rule_093e81c0475a_27 (e : Evidence) :
    review check_093e81c0475a_27 e = outcome check_093e81c0475a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_093e81c0475a_27.context = .yes ∧ e.party check_093e81c0475a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093e81c0475a_27.action = .yes ∧ qualification check_093e81c0475a_27 e = .yes :=
  review_iff check_093e81c0475a_27 e
example : tests check_093e81c0475a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十二条（节选）　行政执法机关应当畅通投诉举报渠道，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e4b13ef22c8d_12 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法机关", "", "畅通投诉举报渠道", .duty⟩
theorem rule_e4b13ef22c8d_12 (e : Evidence) :
    review check_e4b13ef22c8d_12 e = outcome check_e4b13ef22c8d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4b13ef22c8d_12.context = .yes ∧ e.party check_e4b13ef22c8d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4b13ef22c8d_12.action = .yes ∧ qualification check_e4b13ef22c8d_12 e = .yes :=
  review_iff check_e4b13ef22c8d_12 e
example : tests check_e4b13ef22c8d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十九条（节选）　不得违背妇女意志，以带有性内容或与性有关的语言、文字、图片、声像、电子信息或肢体行为等形式，对妇女实施性骚扰。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9d665c54bbbc_39 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违背妇女意志，以带有性内容或与性有关的语言、文字、图片、声像、电子信息或肢体行为等形式，对妇女实施性骚扰", .ban⟩
theorem rule_9d665c54bbbc_39 (e : Evidence) :
    review check_9d665c54bbbc_39 e = outcome check_9d665c54bbbc_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d665c54bbbc_39.context = .yes ∧ e.party check_9d665c54bbbc_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d665c54bbbc_39.action = .yes ∧ qualification check_9d665c54bbbc_39 e = .yes :=
  review_iff check_9d665c54bbbc_39 e
example : tests check_9d665c54bbbc_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第三十条（节选）　法律、行政法规和本办法规定由文物行政部门实施的行政处罚，文物行政部门可以委托具备法定条件的组织实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_03ddb6e88d9a_30 : Rule :=
  ⟨"法律、行政法规和本办法规定由文物行政部门实施的行政处罚", "文物行政部门", "", "委托具备法定条件的组织实施", .choice⟩
theorem rule_03ddb6e88d9a_30 (e : Evidence) :
    review check_03ddb6e88d9a_30 e = outcome check_03ddb6e88d9a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_03ddb6e88d9a_30.context = .yes ∧ e.party check_03ddb6e88d9a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03ddb6e88d9a_30.action = .yes ∧ qualification check_03ddb6e88d9a_30 e = .yes :=
  review_iff check_03ddb6e88d9a_30 e
example : tests check_03ddb6e88d9a_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第九条（节选）　村民自治章程、村规民约以及村民会议、村民代表会议的决定不得与宪法、法律、法规和国家的政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ec5f7c1f0bbc_9 : Rule :=
  ⟨"本条适用范围与共同条件", "村民自治章程、村规民约以及村民会议、村民代表会议的决定", "", "与宪法、法律、法规和国家的政策相抵触", .ban⟩
theorem rule_ec5f7c1f0bbc_9 (e : Evidence) :
    review check_ec5f7c1f0bbc_9 e = outcome check_ec5f7c1f0bbc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec5f7c1f0bbc_9.context = .yes ∧ e.party check_ec5f7c1f0bbc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec5f7c1f0bbc_9.action = .yes ∧ qualification check_ec5f7c1f0bbc_9 e = .yes :=
  review_iff check_ec5f7c1f0bbc_9 e
example : tests check_ec5f7c1f0bbc_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十三条（节选）　严禁对胎儿进行性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e957d3c4857e_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "对胎儿进行性别鉴定", .ban⟩
theorem rule_e957d3c4857e_23 (e : Evidence) :
    review check_e957d3c4857e_23 e = outcome check_e957d3c4857e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e957d3c4857e_23.context = .yes ∧ e.party check_e957d3c4857e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e957d3c4857e_23.action = .yes ∧ qualification check_e957d3c4857e_23 e = .yes :=
  review_iff check_e957d3c4857e_23 e
example : tests check_e957d3c4857e_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第七条（节选）　民族自治地方可以结合本地方的实际，在法律、法规和政策允许的范围内，制定优惠措施，引进国内外的资金、技术、设备，加快地方经济建设。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_637354c87c7d_7 : Rule :=
  ⟨"民族自治地方", "本分句依上下文确定的适用主体", "", "结合本地方的实际，在法律、法规和政策允许的范围内，制定优惠措施，引进国内外的资金、技术、设备，加快地方经济建设", .choice⟩
theorem rule_637354c87c7d_7 (e : Evidence) :
    review check_637354c87c7d_7 e = outcome check_637354c87c7d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_637354c87c7d_7.context = .yes ∧ e.party check_637354c87c7d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_637354c87c7d_7.action = .yes ∧ qualification check_637354c87c7d_7 e = .yes :=
  review_iff check_637354c87c7d_7 e
example : tests check_637354c87c7d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第十五条（节选）　民族自治地方因执行国家出台的税收减免政策造成的财政减收，市财政在安排转移支付时应当给予照顾。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_637354c87c7d_15 : Rule :=
  ⟨"民族自治地方因执行国家出台的税收减免政策造成的财政减收，市财政在安排转移支付时", "本分句依上下文确定的适用主体", "", "给予照顾", .duty⟩
theorem rule_637354c87c7d_15 (e : Evidence) :
    review check_637354c87c7d_15 e = outcome check_637354c87c7d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_637354c87c7d_15.context = .yes ∧ e.party check_637354c87c7d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_637354c87c7d_15.action = .yes ∧ qualification check_637354c87c7d_15 e = .yes :=
  review_iff check_637354c87c7d_15 e
example : tests check_637354c87c7d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十条（节选）　禁止使用小于最小网目尺寸的网具进行捕捞。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8770e9b5b00_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用小于最小网目尺寸的网具进行捕捞", .ban⟩
theorem rule_d8770e9b5b00_30 (e : Evidence) :
    review check_d8770e9b5b00_30 e = outcome check_d8770e9b5b00_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8770e9b5b00_30.context = .yes ∧ e.party check_d8770e9b5b00_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8770e9b5b00_30.action = .yes ∧ qualification check_d8770e9b5b00_30 e = .yes :=
  review_iff check_d8770e9b5b00_30 e
example : tests check_d8770e9b5b00_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十四条（节选）　禁止任何单位和个人将天然水域划段割据，占为己有，向渔民收取费用或者分成。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8770e9b5b00_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人将天然水域划段割据，占为己有，向渔民收取费用或者分成", .ban⟩
theorem rule_d8770e9b5b00_34 (e : Evidence) :
    review check_d8770e9b5b00_34 e = outcome check_d8770e9b5b00_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8770e9b5b00_34.context = .yes ∧ e.party check_d8770e9b5b00_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8770e9b5b00_34.action = .yes ∧ qualification check_d8770e9b5b00_34 e = .yes :=
  review_iff check_d8770e9b5b00_34 e
example : tests check_d8770e9b5b00_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十六条（节选）　对为红十字事业做出重大贡献的单位和个人，可以会同有关部门或者申报同级人民政府予以表彰和奖励。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_19c49ad7ff09_26 : Rule :=
  ⟨"对为红十字事业做出重大贡献的单位和个人，", "本分句依上下文确定的适用主体", "", "会同有关部门或者申报同级人民政府予以表彰和奖励", .choice⟩
theorem rule_19c49ad7ff09_26 (e : Evidence) :
    review check_19c49ad7ff09_26 e = outcome check_19c49ad7ff09_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_26.context = .yes ∧ e.party check_19c49ad7ff09_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_26.action = .yes ∧ qualification check_19c49ad7ff09_26 e = .yes :=
  review_iff check_19c49ad7ff09_26 e
example : tests check_19c49ad7ff09_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十四条（节选）　接收地的区县（自治县）人民政府应当签注意见。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_540e00300e52_14 : Rule :=
  ⟨"本条适用范围与共同条件", "接收地的区县（自治县）人民政府", "", "签注意见", .duty⟩
theorem rule_540e00300e52_14 (e : Evidence) :
    review check_540e00300e52_14 e = outcome check_540e00300e52_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_540e00300e52_14.context = .yes ∧ e.party check_540e00300e52_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_540e00300e52_14.action = .yes ∧ qualification check_540e00300e52_14 e = .yes :=
  review_iff check_540e00300e52_14 e
example : tests check_540e00300e52_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十七条（节选）　未成年子女应当接受父母或者其他监护人的教育，参加学校和社区（村）家庭教育指导机构开展的家庭教育活动。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c88e19429304_17 : Rule :=
  ⟨"未成年子女", "本分句依上下文确定的适用主体", "", "接受父母或者其他监护人的教育，参加学校和社区（村）家庭教育指导机构开展的家庭教育活动", .duty⟩
theorem rule_c88e19429304_17 (e : Evidence) :
    review check_c88e19429304_17 e = outcome check_c88e19429304_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88e19429304_17.context = .yes ∧ e.party check_c88e19429304_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88e19429304_17.action = .yes ∧ qualification check_c88e19429304_17 e = .yes :=
  review_iff check_c88e19429304_17 e
example : tests check_c88e19429304_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十四条（节选）　各级人民政府以及有关部门应当建立健全科学高效的自然灾害防治体系，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0efdf1de99bd_34 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府以及有关部门", "", "建立健全科学高效的自然灾害防治体系", .duty⟩
theorem rule_0efdf1de99bd_34 (e : Evidence) :
    review check_0efdf1de99bd_34 e = outcome check_0efdf1de99bd_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_34.context = .yes ∧ e.party check_0efdf1de99bd_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_34.action = .yes ∧ qualification check_0efdf1de99bd_34 e = .yes :=
  review_iff check_0efdf1de99bd_34 e
example : tests check_0efdf1de99bd_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十二条（节选）　建筑企业应当建立健全劳动安全生产教育培训制度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9502480e74c6_52 : Rule :=
  ⟨"本条适用范围与共同条件", "建筑企业", "", "建立健全劳动安全生产教育培训制度", .duty⟩
theorem rule_9502480e74c6_52 (e : Evidence) :
    review check_9502480e74c6_52 e = outcome check_9502480e74c6_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_9502480e74c6_52.context = .yes ∧ e.party check_9502480e74c6_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9502480e74c6_52.action = .yes ∧ qualification check_9502480e74c6_52 e = .yes :=
  review_iff check_9502480e74c6_52 e
example : tests check_9502480e74c6_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十九条（节选）　依照本条例规定，作出处十万元以上罚款的行政处罚前，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16d9b2888cc0_39 : Rule :=
  ⟨"依照本条例规定，作出处十万元以上罚款的行政处罚前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_16d9b2888cc0_39 (e : Evidence) :
    review check_16d9b2888cc0_39 e = outcome check_16d9b2888cc0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_16d9b2888cc0_39.context = .yes ∧ e.party check_16d9b2888cc0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16d9b2888cc0_39.action = .yes ∧ qualification check_16d9b2888cc0_39 e = .yes :=
  review_iff check_16d9b2888cc0_39 e
example : tests check_16d9b2888cc0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十六条（节选）　禁止使用带有歧视、侮辱少数民族，伤害少数民族感情、影响民族团结的称谓、地名、标志、牌匾和字号。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e64bb3ae9cd4_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用带有歧视、侮辱少数民族，伤害少数民族感情、影响民族团结的称谓、地名、标志、牌匾和字号", .ban⟩
theorem rule_e64bb3ae9cd4_26 (e : Evidence) :
    review check_e64bb3ae9cd4_26 e = outcome check_e64bb3ae9cd4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e64bb3ae9cd4_26.context = .yes ∧ e.party check_e64bb3ae9cd4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e64bb3ae9cd4_26.action = .yes ∧ qualification check_e64bb3ae9cd4_26 e = .yes :=
  review_iff check_e64bb3ae9cd4_26 e
example : tests check_e64bb3ae9cd4_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二条（节选）　未成年人的合法权益应当得到特殊、优先保护。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3319b6f498f7_2 : Rule :=
  ⟨"未成年人的合法权益", "本分句依上下文确定的适用主体", "", "得到特殊、优先保护", .duty⟩
theorem rule_3319b6f498f7_2 (e : Evidence) :
    review check_3319b6f498f7_2 e = outcome check_3319b6f498f7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_2.context = .yes ∧ e.party check_3319b6f498f7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_2.action = .yes ∧ qualification check_3319b6f498f7_2 e = .yes :=
  review_iff check_3319b6f498f7_2 e
example : tests check_3319b6f498f7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第二十条（节选）　未达到本条例规定的数额不予处罚的赌博行为，公安机关、有关单位和基层群众性自治组织有权制止，并给予必要的批评教育。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e75967f0f818_20 : Rule :=
  ⟨"未达到本条例规定的数额不予处罚的赌博行为", "公安机关、有关单位和基层群众性自治组织", "", "制止，并给予必要的批评教育", .right⟩
theorem rule_e75967f0f818_20 (e : Evidence) :
    review check_e75967f0f818_20 e = outcome check_e75967f0f818_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e75967f0f818_20.context = .yes ∧ e.party check_e75967f0f818_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e75967f0f818_20.action = .yes ∧ qualification check_e75967f0f818_20 e = .yes :=
  review_iff check_e75967f0f818_20 e
example : tests check_e75967f0f818_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十八条（节选）　本条例规定的行政处罚，由市、区县（自治县）水行政主管部门依据职权决定，市水行政主管部门可以委托市水文机构实施行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a720ed8e961_38 : Rule :=
  ⟨"本条例规定的行政处罚，由市、区县（自治县）水行政主管部门依据职权决定", "市水行政主管部门", "", "委托市水文机构实施行政处罚", .choice⟩
theorem rule_0a720ed8e961_38 (e : Evidence) :
    review check_0a720ed8e961_38 e = outcome check_0a720ed8e961_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a720ed8e961_38.context = .yes ∧ e.party check_0a720ed8e961_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a720ed8e961_38.action = .yes ∧ qualification check_0a720ed8e961_38 e = .yes :=
  review_iff check_0a720ed8e961_38 e
example : tests check_0a720ed8e961_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第七十六条（节选）　消防救援机构根据工作需要，可以依法委托乡镇人民政府、街道办事处等符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e044c29a15fc_76 : Rule :=
  ⟨"消防救援机构根据工作需要，", "本分句依上下文确定的适用主体", "", "依法委托乡镇人民政府、街道办事处等符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚", .choice⟩
theorem rule_e044c29a15fc_76 (e : Evidence) :
    review check_e044c29a15fc_76 e = outcome check_e044c29a15fc_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_76.context = .yes ∧ e.party check_e044c29a15fc_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_76.action = .yes ∧ qualification check_e044c29a15fc_76 e = .yes :=
  review_iff check_e044c29a15fc_76 e
example : tests check_e044c29a15fc_76 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十二条（节选）　街道办事处、乡（镇）人民政府、建设单位、物业服务企业、业主委员会及其工作人员应当妥善保存业主信息资料，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53b44a05d5c7_72 : Rule :=
  ⟨"本条适用范围与共同条件", "街道办事处、乡（镇）人民政府、建设单位、物业服务企业、业主委员会及其工作人员", "", "妥善保存业主信息资料", .duty⟩
theorem rule_53b44a05d5c7_72 (e : Evidence) :
    review check_53b44a05d5c7_72 e = outcome check_53b44a05d5c7_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_53b44a05d5c7_72.context = .yes ∧ e.party check_53b44a05d5c7_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53b44a05d5c7_72.action = .yes ∧ qualification check_53b44a05d5c7_72 e = .yes :=
  review_iff check_53b44a05d5c7_72 e
example : tests check_53b44a05d5c7_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十九条（节选）　禁止将未经环境风险评估的潜在污染地块土壤或者经环境风险评估认定的污染土壤擅自转移倾倒。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_35b3ceb95a12_59 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将未经环境风险评估的潜在污染地块土壤或者经环境风险评估认定的污染土壤擅自转移倾倒", .ban⟩
theorem rule_35b3ceb95a12_59 (e : Evidence) :
    review check_35b3ceb95a12_59 e = outcome check_35b3ceb95a12_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_59.context = .yes ∧ e.party check_35b3ceb95a12_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_59.action = .yes ∧ qualification check_35b3ceb95a12_59 e = .yes :=
  review_iff check_35b3ceb95a12_59 e
example : tests check_35b3ceb95a12_59 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十一条（节选）　高、中考期间，禁止在考场周围一百米区域内进行产生噪声扰民的作业。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_35b3ceb95a12_61 : Rule :=
  ⟨"高、中考期间，", "本分句依上下文确定的适用主体", "", "在考场周围一百米区域内进行产生噪声扰民的作业", .ban⟩
theorem rule_35b3ceb95a12_61 (e : Evidence) :
    review check_35b3ceb95a12_61 e = outcome check_35b3ceb95a12_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_61.context = .yes ∧ e.party check_35b3ceb95a12_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_61.action = .yes ∧ qualification check_35b3ceb95a12_61 e = .yes :=
  review_iff check_35b3ceb95a12_61 e
example : tests check_35b3ceb95a12_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十一条（节选）　未成年人的父母或者其他监护人应当践行绿色生活方式，树立崇尚生态文明、践行绿色生活的良好家风，培育和引导未成年人树立生态文明理念。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_37dd5b3ab33a_21 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "践行绿色生活方式，树立崇尚生态文明、践行绿色生活的良好家风，培育和引导未成年人树立生态文明理念", .duty⟩
theorem rule_37dd5b3ab33a_21 (e : Evidence) :
    review check_37dd5b3ab33a_21 e = outcome check_37dd5b3ab33a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_37dd5b3ab33a_21.context = .yes ∧ e.party check_37dd5b3ab33a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37dd5b3ab33a_21.action = .yes ∧ qualification check_37dd5b3ab33a_21 e = .yes :=
  review_iff check_37dd5b3ab33a_21 e
example : tests check_37dd5b3ab33a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第八条（节选）　对企业实施罚款，必须依照法律、法规或者规章的规定进行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2af3ded93f5_8 : Rule :=
  ⟨"对企业实施罚款，", "本分句依上下文确定的适用主体", "", "依照法律、法规或者规章的规定进行", .duty⟩
theorem rule_e2af3ded93f5_8 (e : Evidence) :
    review check_e2af3ded93f5_8 e = outcome check_e2af3ded93f5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af3ded93f5_8.context = .yes ∧ e.party check_e2af3ded93f5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af3ded93f5_8.action = .yes ∧ qualification check_e2af3ded93f5_8 e = .yes :=
  review_iff check_e2af3ded93f5_8 e
example : tests check_e2af3ded93f5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十六条（节选）　具备条件的，应当进行网络直报或者自动速报；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_423c1931157d_46 : Rule :=
  ⟨"具备条件的，", "本分句依上下文确定的适用主体", "", "进行网络直报或者自动速报", .duty⟩
theorem rule_423c1931157d_46 (e : Evidence) :
    review check_423c1931157d_46 e = outcome check_423c1931157d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_46.context = .yes ∧ e.party check_423c1931157d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_46.action = .yes ∧ qualification check_423c1931157d_46 e = .yes :=
  review_iff check_423c1931157d_46 e
example : tests check_423c1931157d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十条（节选）　未成年人的父母或者其他监护人应当重视未成年人的陪伴、营养、睡眠、运动、劳动、人际关系等，关注未成年人的心理健康状况，根据未成年人的身心发展特点开展家庭教育。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2c7177e9fd0_20 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "重视未成年人的陪伴、营养、睡眠、运动、劳动、人际关系等，关注未成年人的心理健康状况，根据未成年人的身心发展特点开展家庭教育", .duty⟩
theorem rule_a2c7177e9fd0_20 (e : Evidence) :
    review check_a2c7177e9fd0_20 e = outcome check_a2c7177e9fd0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_20.context = .yes ∧ e.party check_a2c7177e9fd0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_20.action = .yes ∧ qualification check_a2c7177e9fd0_20 e = .yes :=
  review_iff check_a2c7177e9fd0_20 e
example : tests check_a2c7177e9fd0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十九条（节选）　监护人不同意的，医疗机构不得对患者实施住院治疗。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2c7177e9fd0_29 : Rule :=
  ⟨"监护人不同意的", "医疗机构", "", "对患者实施住院治疗", .ban⟩
theorem rule_a2c7177e9fd0_29 (e : Evidence) :
    review check_a2c7177e9fd0_29 e = outcome check_a2c7177e9fd0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_29.context = .yes ∧ e.party check_a2c7177e9fd0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_29.action = .yes ∧ qualification check_a2c7177e9fd0_29 e = .yes :=
  review_iff check_a2c7177e9fd0_29 e
example : tests check_a2c7177e9fd0_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第二十条（节选）　市和区县（自治县）人民政府所属部门及法律、法规授权行使行政执法权的组织，应当将本单位本年度推行行政执法责任制的情况，重点是行政审批许可、行政事业性收费、行政处罚、行政复议、行政诉讼、行政赔偿、过错责任追究、行政执法考评等情况报告本级人民政府。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a1cf67ed8b99_20 : Rule :=
  ⟨"市和区县（自治县）人民政府所属部门及法律、法规授权行使行政执法权的组织，", "本分句依上下文确定的适用主体", "", "将本单位本年度推行行政执法责任制的情况，重点是行政审批许可、行政事业性收费、行政处罚、行政复议、行政诉讼、行政赔偿、过错责任追究、行政执法考评等情况报告本级人民政府", .duty⟩
theorem rule_a1cf67ed8b99_20 (e : Evidence) :
    review check_a1cf67ed8b99_20 e = outcome check_a1cf67ed8b99_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1cf67ed8b99_20.context = .yes ∧ e.party check_a1cf67ed8b99_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1cf67ed8b99_20.action = .yes ∧ qualification check_a1cf67ed8b99_20 e = .yes :=
  review_iff check_a1cf67ed8b99_20 e
example : tests check_a1cf67ed8b99_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十条（节选）　见义勇为人员认定的申请、推荐应当自行为发生之日起一年内向行为发生地的区县（自治县）公安机关提出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96d0ed89e8f3_10 : Rule :=
  ⟨"见义勇为人员认定的申请、推荐", "本分句依上下文确定的适用主体", "", "自行为发生之日起一年内向行为发生地的区县（自治县）公安机关提出", .duty⟩
theorem rule_96d0ed89e8f3_10 (e : Evidence) :
    review check_96d0ed89e8f3_10 e = outcome check_96d0ed89e8f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d0ed89e8f3_10.context = .yes ∧ e.party check_96d0ed89e8f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d0ed89e8f3_10.action = .yes ∧ qualification check_96d0ed89e8f3_10 e = .yes :=
  review_iff check_96d0ed89e8f3_10 e
example : tests check_96d0ed89e8f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十七条（节选）　巡游出租汽车以外的其他车辆不得设置与巡游出租汽车相同或者相似的车辆外观标识，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_054a00526d21_17 : Rule :=
  ⟨"巡游出租汽车以外的其他车辆", "本分句依上下文确定的适用主体", "", "设置与巡游出租汽车相同或者相似的车辆外观标识", .ban⟩
theorem rule_054a00526d21_17 (e : Evidence) :
    review check_054a00526d21_17 e = outcome check_054a00526d21_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_054a00526d21_17.context = .yes ∧ e.party check_054a00526d21_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054a00526d21_17.action = .yes ∧ qualification check_054a00526d21_17 e = .yes :=
  review_iff check_054a00526d21_17 e
example : tests check_054a00526d21_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十四条（节选）　禁止破坏野生动物栖息地，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_697194218e5e_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏野生动物栖息地", .ban⟩
theorem rule_697194218e5e_14 (e : Evidence) :
    review check_697194218e5e_14 e = outcome check_697194218e5e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_697194218e5e_14.context = .yes ∧ e.party check_697194218e5e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_697194218e5e_14.action = .yes ∧ qualification check_697194218e5e_14 e = .yes :=
  review_iff check_697194218e5e_14 e
example : tests check_697194218e5e_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十九条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_697194218e5e_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_697194218e5e_19 (e : Evidence) :
    review check_697194218e5e_19 e = outcome check_697194218e5e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_697194218e5e_19.context = .yes ∧ e.party check_697194218e5e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_697194218e5e_19.action = .yes ∧ qualification check_697194218e5e_19 e = .yes :=
  review_iff check_697194218e5e_19 e
example : tests check_697194218e5e_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十三条（节选）　禁止向铁路线路安全保护区排水，危害铁路安全。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a86ce9b2de09_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向铁路线路安全保护区排水，危害铁路安全", .ban⟩
theorem rule_a86ce9b2de09_23 (e : Evidence) :
    review check_a86ce9b2de09_23 e = outcome check_a86ce9b2de09_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86ce9b2de09_23.context = .yes ∧ e.party check_a86ce9b2de09_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86ce9b2de09_23.action = .yes ∧ qualification check_a86ce9b2de09_23 e = .yes :=
  review_iff check_a86ce9b2de09_23 e
example : tests check_a86ce9b2de09_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三十八条（节选）　区县（自治县）人民政府疾病预防控制机构接到请求的，应当给予协助与配合。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a86ce9b2de09_38 : Rule :=
  ⟨"区县（自治县）人民政府疾病预防控制机构接到请求的，", "本分句依上下文确定的适用主体", "", "给予协助与配合", .duty⟩
theorem rule_a86ce9b2de09_38 (e : Evidence) :
    review check_a86ce9b2de09_38 e = outcome check_a86ce9b2de09_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86ce9b2de09_38.context = .yes ∧ e.party check_a86ce9b2de09_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86ce9b2de09_38.action = .yes ∧ qualification check_a86ce9b2de09_38 e = .yes :=
  review_iff check_a86ce9b2de09_38 e
example : tests check_a86ce9b2de09_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十五条（节选）　管线施工单位在铺设管线的施工作业中，应严格加强现场管理，禁止发生不按验线后的线路走向开挖，扩大开挖宽度，非地质原因改变开挖深度，乱甩弃土、乱堆材料，损坏公路设施等妨碍公路快速安全运行和路产完好的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a3a61f06dc8_15 : Rule :=
  ⟨"管线施工单位在铺设管线的施工作业中，应严格加强现场管理，", "本分句依上下文确定的适用主体", "", "发生不按验线后的线路走向开挖，扩大开挖宽度，非地质原因改变开挖深度，乱甩弃土、乱堆材料，损坏公路设施等妨碍公路快速安全运行和路产完好的行为", .ban⟩
theorem rule_6a3a61f06dc8_15 (e : Evidence) :
    review check_6a3a61f06dc8_15 e = outcome check_6a3a61f06dc8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a3a61f06dc8_15.context = .yes ∧ e.party check_6a3a61f06dc8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a3a61f06dc8_15.action = .yes ∧ qualification check_6a3a61f06dc8_15 e = .yes :=
  review_iff check_6a3a61f06dc8_15 e
example : tests check_6a3a61f06dc8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十九条（节选）　当事人对行政机关作出的行政处罚不服，可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a3a61f06dc8_19 : Rule :=
  ⟨"当事人对行政机关作出的行政处罚不服，", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_6a3a61f06dc8_19 (e : Evidence) :
    review check_6a3a61f06dc8_19 e = outcome check_6a3a61f06dc8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a3a61f06dc8_19.context = .yes ∧ e.party check_6a3a61f06dc8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a3a61f06dc8_19.action = .yes ∧ qualification check_6a3a61f06dc8_19 e = .yes :=
  review_iff check_6a3a61f06dc8_19 e
example : tests check_6a3a61f06dc8_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
