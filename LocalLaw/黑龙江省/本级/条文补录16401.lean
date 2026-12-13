import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十六条（节选）　省人民政府中医药主管部门应当会同省人民政府财政、医疗保障部门制定具体办法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff926fcc50f5_16 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府中医药主管部门", "", "会同省人民政府财政、医疗保障部门制定具体办法", .duty⟩
theorem rule_ff926fcc50f5_16 (e : Evidence) :
    review check_ff926fcc50f5_16 e = outcome check_ff926fcc50f5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_16.context = .yes ∧ e.party check_ff926fcc50f5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_16.action = .yes ∧ qualification check_ff926fcc50f5_16 e = .yes :=
  review_iff check_ff926fcc50f5_16 e
example : tests check_ff926fcc50f5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第九条（节选）　临时召集的会议，可以临时通知。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e6495edd671_9 : Rule :=
  ⟨"临时召集的会议，", "本分句依上下文确定的适用主体", "", "临时通知", .choice⟩
theorem rule_7e6495edd671_9 (e : Evidence) :
    review check_7e6495edd671_9 e = outcome check_7e6495edd671_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e6495edd671_9.context = .yes ∧ e.party check_7e6495edd671_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e6495edd671_9.action = .yes ∧ qualification check_7e6495edd671_9 e = .yes :=
  review_iff check_7e6495edd671_9 e
example : tests check_7e6495edd671_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十八条（节选）　农民工比较集中的单位应当有相应比例的农民工职工代表。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6093593b1cdf_18 : Rule :=
  ⟨"本条适用范围与共同条件", "农民工比较集中的单位", "", "有相应比例的农民工职工代表", .duty⟩
theorem rule_6093593b1cdf_18 (e : Evidence) :
    review check_6093593b1cdf_18 e = outcome check_6093593b1cdf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6093593b1cdf_18.context = .yes ∧ e.party check_6093593b1cdf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6093593b1cdf_18.action = .yes ∧ qualification check_6093593b1cdf_18 e = .yes :=
  review_iff check_6093593b1cdf_18 e
example : tests check_6093593b1cdf_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十九条（节选）　物业管理区域内设置车位、停放车辆，不得占用疏散通道、消防车通道、安全通道、公共绿地、公共健身场地和其他机动车通道，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2ed5c52b1e0_59 : Rule :=
  ⟨"物业管理区域内设置车位、停放车辆，", "本分句依上下文确定的适用主体", "", "占用疏散通道、消防车通道、安全通道、公共绿地、公共健身场地和其他机动车通道", .ban⟩
theorem rule_e2ed5c52b1e0_59 (e : Evidence) :
    review check_e2ed5c52b1e0_59 e = outcome check_e2ed5c52b1e0_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2ed5c52b1e0_59.context = .yes ∧ e.party check_e2ed5c52b1e0_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2ed5c52b1e0_59.action = .yes ∧ qualification check_e2ed5c52b1e0_59 e = .yes :=
  review_iff check_e2ed5c52b1e0_59 e
example : tests check_e2ed5c52b1e0_59 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十四条（节选）　体育竞赛的组织者和运动员、教练员、裁判员应当遵守体育道德，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb38994544c2_34 : Rule :=
  ⟨"体育竞赛的组织者和运动员、教练员、裁判员", "本分句依上下文确定的适用主体", "", "遵守体育道德", .duty⟩
theorem rule_bb38994544c2_34 (e : Evidence) :
    review check_bb38994544c2_34 e = outcome check_bb38994544c2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb38994544c2_34.context = .yes ∧ e.party check_bb38994544c2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb38994544c2_34.action = .yes ∧ qualification check_bb38994544c2_34 e = .yes :=
  review_iff check_bb38994544c2_34 e
example : tests check_bb38994544c2_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十八条（节选）　体育经营活动中严禁进行封建迷信、赌博及色情服务等危害人民群众和青少年身心健康，扰乱社会治安的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb96892ab8e8_18 : Rule :=
  ⟨"体育经营活动中", "本分句依上下文确定的适用主体", "", "进行封建迷信、赌博及色情服务等危害人民群众和青少年身心健康，扰乱社会治安的行为", .ban⟩
theorem rule_cb96892ab8e8_18 (e : Evidence) :
    review check_cb96892ab8e8_18 e = outcome check_cb96892ab8e8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb96892ab8e8_18.context = .yes ∧ e.party check_cb96892ab8e8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb96892ab8e8_18.action = .yes ∧ qualification check_cb96892ab8e8_18 e = .yes :=
  review_iff check_cb96892ab8e8_18 e
example : tests check_cb96892ab8e8_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十五条（节选）　人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，除另有规定外，不得被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c05df9149d2_15 : Rule :=
  ⟨"人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，除另有规定外，", "本分句依上下文确定的适用主体", "", "被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位", .ban⟩
theorem rule_1c05df9149d2_15 (e : Evidence) :
    review check_1c05df9149d2_15 e = outcome check_1c05df9149d2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_15.context = .yes ∧ e.party check_1c05df9149d2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_15.action = .yes ∧ qualification check_1c05df9149d2_15 e = .yes :=
  review_iff check_1c05df9149d2_15 e
example : tests check_1c05df9149d2_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十八条（节选）　单位负责人可以在管理权限范围内，授予内部审计机构通报、警告、内部罚款、收缴违纪资金、责令改正等权力。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b8a8b0246b34_18 : Rule :=
  ⟨"本条适用范围与共同条件", "单位负责人", "", "在管理权限范围内，授予内部审计机构通报、警告、内部罚款、收缴违纪资金、责令改正等权力", .choice⟩
theorem rule_b8a8b0246b34_18 (e : Evidence) :
    review check_b8a8b0246b34_18 e = outcome check_b8a8b0246b34_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a8b0246b34_18.context = .yes ∧ e.party check_b8a8b0246b34_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a8b0246b34_18.action = .yes ∧ qualification check_b8a8b0246b34_18 e = .yes :=
  review_iff check_b8a8b0246b34_18 e
example : tests check_b8a8b0246b34_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二十一条（节选）　禁止生产、销售国家明令淘汰和假冒伪劣的农村可再生能源产品和设备，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fbffbd5cd8bd_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售国家明令淘汰和假冒伪劣的农村可再生能源产品和设备", .ban⟩
theorem rule_fbffbd5cd8bd_21 (e : Evidence) :
    review check_fbffbd5cd8bd_21 e = outcome check_fbffbd5cd8bd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbffbd5cd8bd_21.context = .yes ∧ e.party check_fbffbd5cd8bd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbffbd5cd8bd_21.action = .yes ∧ qualification check_fbffbd5cd8bd_21 e = .yes :=
  review_iff check_fbffbd5cd8bd_21 e
example : tests check_fbffbd5cd8bd_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十五条（节选）　调解达成协议的，应当制作调解书;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0df572eb6a0a_25 : Rule :=
  ⟨"调解达成协议的，", "本分句依上下文确定的适用主体", "", "制作调解书", .duty⟩
theorem rule_0df572eb6a0a_25 (e : Evidence) :
    review check_0df572eb6a0a_25 e = outcome check_0df572eb6a0a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df572eb6a0a_25.context = .yes ∧ e.party check_0df572eb6a0a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df572eb6a0a_25.action = .yes ∧ qualification check_0df572eb6a0a_25 e = .yes :=
  review_iff check_0df572eb6a0a_25 e
example : tests check_0df572eb6a0a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第二十七条（节选）　人力资源和社会保障行政部门作出吊销许可证或者符合听证条件罚款处罚的，应当告知当事人有要求举行听证的权利;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87247e0a3ac6_27 : Rule :=
  ⟨"人力资源和社会保障行政部门作出吊销许可证或者符合听证条件罚款处罚的，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_87247e0a3ac6_27 (e : Evidence) :
    review check_87247e0a3ac6_27 e = outcome check_87247e0a3ac6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_87247e0a3ac6_27.context = .yes ∧ e.party check_87247e0a3ac6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87247e0a3ac6_27.action = .yes ∧ qualification check_87247e0a3ac6_27 e = .yes :=
  review_iff check_87247e0a3ac6_27 e
example : tests check_87247e0a3ac6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十八条（节选）　对直接责任人、主管负责人和单位主要负责人，有关部门应当根据情节轻重，给予相应的处罚。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_be3312706a53_28 : Rule :=
  ⟨"对直接责任人、主管负责人和单位主要负责人", "有关部门", "", "根据情节轻重，给予相应的处罚", .duty⟩
theorem rule_be3312706a53_28 (e : Evidence) :
    review check_be3312706a53_28 e = outcome check_be3312706a53_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3312706a53_28.context = .yes ∧ e.party check_be3312706a53_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3312706a53_28.action = .yes ∧ qualification check_be3312706a53_28 e = .yes :=
  review_iff check_be3312706a53_28 e
example : tests check_be3312706a53_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十二条（节选）　在保护范围内，不得污损、移动、拆除、破坏渤海上京遗址保护标志、界桩或者说明，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65200513a5f1_22 : Rule :=
  ⟨"在保护范围内，", "本分句依上下文确定的适用主体", "", "污损、移动、拆除、破坏渤海上京遗址保护标志、界桩或者说明", .ban⟩
theorem rule_65200513a5f1_22 (e : Evidence) :
    review check_65200513a5f1_22 e = outcome check_65200513a5f1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_22.context = .yes ∧ e.party check_65200513a5f1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_22.action = .yes ∧ qualification check_65200513a5f1_22 e = .yes :=
  review_iff check_65200513a5f1_22 e
example : tests check_65200513a5f1_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十八条（节选）　严禁在各类出版物、广播、电影、电视、戏曲、广告和其他活动中出现歧视、侮辱少数民族和违反民族政策、伤害民族感情的语言、文字和图像。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ffe702c5e8ef_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在各类出版物、广播、电影、电视、戏曲、广告和其他活动中出现歧视、侮辱少数民族和违反民族政策、伤害民族感情的语言、文字和图像", .ban⟩
theorem rule_ffe702c5e8ef_28 (e : Evidence) :
    review check_ffe702c5e8ef_28 e = outcome check_ffe702c5e8ef_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffe702c5e8ef_28.context = .yes ∧ e.party check_ffe702c5e8ef_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffe702c5e8ef_28.action = .yes ∧ qualification check_ffe702c5e8ef_28 e = .yes :=
  review_iff check_ffe702c5e8ef_28 e
example : tests check_ffe702c5e8ef_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十八条（节选）　承租人未经产权单位同意和有关部门的批准，不得改修、改建、增添、拆除与房屋主体结构相连接的设施设备;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3cb78e362f64_18 : Rule :=
  ⟨"承租人未经产权单位同意和有关部门的批准，", "本分句依上下文确定的适用主体", "", "改修、改建、增添、拆除与房屋主体结构相连接的设施设备", .ban⟩
theorem rule_3cb78e362f64_18 (e : Evidence) :
    review check_3cb78e362f64_18 e = outcome check_3cb78e362f64_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cb78e362f64_18.context = .yes ∧ e.party check_3cb78e362f64_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cb78e362f64_18.action = .yes ∧ qualification check_3cb78e362f64_18 e = .yes :=
  review_iff check_3cb78e362f64_18 e
example : tests check_3cb78e362f64_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十八条（节选）　房产经营单位应把人力、财力、物力主要用于房屋修缮，租金用于房屋修缮的比例不得少于国家的规定;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3cb78e362f64_28 : Rule :=
  ⟨"房产经营单位应把人力、财力、物力主要用于房屋修缮，租金用于房屋修缮的比例", "本分句依上下文确定的适用主体", "", "少于国家的规定", .ban⟩
theorem rule_3cb78e362f64_28 (e : Evidence) :
    review check_3cb78e362f64_28 e = outcome check_3cb78e362f64_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cb78e362f64_28.context = .yes ∧ e.party check_3cb78e362f64_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cb78e362f64_28.action = .yes ∧ qualification check_3cb78e362f64_28 e = .yes :=
  review_iff check_3cb78e362f64_28 e
example : tests check_3cb78e362f64_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十一条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制，完善联席会议、信息共享、案情通报和案件移送等制度。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_97badc8bd6e7_21 : Rule :=
  ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", "本分句依上下文确定的适用主体", "", "加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制，完善联席会议、信息共享、案情通报和案件移送等制度", .duty⟩
theorem rule_97badc8bd6e7_21 (e : Evidence) :
    review check_97badc8bd6e7_21 e = outcome check_97badc8bd6e7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_21.context = .yes ∧ e.party check_97badc8bd6e7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_21.action = .yes ∧ qualification check_97badc8bd6e7_21 e = .yes :=
  review_iff check_97badc8bd6e7_21 e
example : tests check_97badc8bd6e7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十六条（节选）　其他独立经营的奶站应当到县级以上工商行政管理部门办理营业执照。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0256bb63654b_26 : Rule :=
  ⟨"其他独立经营的奶站", "本分句依上下文确定的适用主体", "", "到县级以上工商行政管理部门办理营业执照", .duty⟩
theorem rule_0256bb63654b_26 (e : Evidence) :
    review check_0256bb63654b_26 e = outcome check_0256bb63654b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_26.context = .yes ∧ e.party check_0256bb63654b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_26.action = .yes ∧ qualification check_0256bb63654b_26 e = .yes :=
  review_iff check_0256bb63654b_26 e
example : tests check_0256bb63654b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十七条（节选）　禁止侮辱、殴打教师，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32b7abce4e02_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "侮辱、殴打教师", .ban⟩
theorem rule_32b7abce4e02_27 (e : Evidence) :
    review check_32b7abce4e02_27 e = outcome check_32b7abce4e02_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_32b7abce4e02_27.context = .yes ∧ e.party check_32b7abce4e02_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32b7abce4e02_27.action = .yes ∧ qualification check_32b7abce4e02_27 e = .yes :=
  review_iff check_32b7abce4e02_27 e
example : tests check_32b7abce4e02_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第四条（节选）　任何单位和个人不得以捐赠为名组织摊派、变相摊派或从事营利活动;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cfc5bd2fa3b_4 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "以捐赠为名组织摊派、变相摊派或从事营利活动", .ban⟩
theorem rule_7cfc5bd2fa3b_4 (e : Evidence) :
    review check_7cfc5bd2fa3b_4 e = outcome check_7cfc5bd2fa3b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_4.context = .yes ∧ e.party check_7cfc5bd2fa3b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_4.action = .yes ∧ qualification check_7cfc5bd2fa3b_4 e = .yes :=
  review_iff check_7cfc5bd2fa3b_4 e
example : tests check_7cfc5bd2fa3b_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十三条（节选）　受赠人对受赠的外汇或人民币，应当在银行开设专项帐户;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cfc5bd2fa3b_13 : Rule :=
  ⟨"受赠人对受赠的外汇或人民币，", "本分句依上下文确定的适用主体", "", "在银行开设专项帐户", .duty⟩
theorem rule_7cfc5bd2fa3b_13 (e : Evidence) :
    review check_7cfc5bd2fa3b_13 e = outcome check_7cfc5bd2fa3b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_13.context = .yes ∧ e.party check_7cfc5bd2fa3b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_13.action = .yes ∧ qualification check_7cfc5bd2fa3b_13 e = .yes :=
  review_iff check_7cfc5bd2fa3b_13 e
example : tests check_7cfc5bd2fa3b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十九条（节选）　经各级人民政府批准捐建的公益项目，计划部门应当优先立项;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cfc5bd2fa3b_19 : Rule :=
  ⟨"经各级人民政府批准捐建的公益项目", "计划部门", "", "优先立项", .duty⟩
theorem rule_7cfc5bd2fa3b_19 (e : Evidence) :
    review check_7cfc5bd2fa3b_19 e = outcome check_7cfc5bd2fa3b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_19.context = .yes ∧ e.party check_7cfc5bd2fa3b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_19.action = .yes ∧ qualification check_7cfc5bd2fa3b_19 e = .yes :=
  review_iff check_7cfc5bd2fa3b_19 e
example : tests check_7cfc5bd2fa3b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十七条（节选）　对审计机关作出的审计决定不服的，可以依法申请行政复议;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b8b5bce993c6_47 : Rule :=
  ⟨"对审计机关作出的审计决定不服的，", "本分句依上下文确定的适用主体", "", "依法申请行政复议", .choice⟩
theorem rule_b8b5bce993c6_47 (e : Evidence) :
    review check_b8b5bce993c6_47 e = outcome check_b8b5bce993c6_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_47.context = .yes ∧ e.party check_b8b5bce993c6_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_47.action = .yes ∧ qualification check_b8b5bce993c6_47 e = .yes :=
  review_iff check_b8b5bce993c6_47 e
example : tests check_b8b5bce993c6_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十一条（节选）　在文物保护单位的特别保护区内禁止动土、堆放杂物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68dcd8146f67_11 : Rule :=
  ⟨"在文物保护单位的特别保护区内", "本分句依上下文确定的适用主体", "", "动土、堆放杂物", .ban⟩
theorem rule_68dcd8146f67_11 (e : Evidence) :
    review check_68dcd8146f67_11 e = outcome check_68dcd8146f67_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_11.context = .yes ∧ e.party check_68dcd8146f67_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_11.action = .yes ∧ qualification check_68dcd8146f67_11 e = .yes :=
  review_iff check_68dcd8146f67_11 e
example : tests check_68dcd8146f67_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十九条（节选）　对难以判明是否已成年的，经营者应当要求其出示身份证件。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e306630cda0_39 : Rule :=
  ⟨"对难以判明是否已成年的", "经营者", "", "要求其出示身份证件", .duty⟩
theorem rule_8e306630cda0_39 (e : Evidence) :
    review check_8e306630cda0_39 e = outcome check_8e306630cda0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_39.context = .yes ∧ e.party check_8e306630cda0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_39.action = .yes ∧ qualification check_8e306630cda0_39 e = .yes :=
  review_iff check_8e306630cda0_39 e
example : tests check_8e306630cda0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十一条（节选）　在车流量较大的学校门前道路应当设置车辆缓行减速带、人行横道线，并在未成年学生横过道路集中的学校路口设置手动控制交通信号灯。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e306630cda0_41 : Rule :=
  ⟨"本条适用范围与共同条件", "在车流量较大的学校门前道路", "", "设置车辆缓行减速带、人行横道线，并在未成年学生横过道路集中的学校路口设置手动控制交通信号灯", .duty⟩
theorem rule_8e306630cda0_41 (e : Evidence) :
    review check_8e306630cda0_41 e = outcome check_8e306630cda0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_41.context = .yes ∧ e.party check_8e306630cda0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_41.action = .yes ∧ qualification check_8e306630cda0_41 e = .yes :=
  review_iff check_8e306630cda0_41 e
example : tests check_8e306630cda0_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第十三条（节选）　不得采伐植物园的林木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8ee4c4ac4371_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采伐植物园的林木", .ban⟩
theorem rule_8ee4c4ac4371_13 (e : Evidence) :
    review check_8ee4c4ac4371_13 e = outcome check_8ee4c4ac4371_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ee4c4ac4371_13.context = .yes ∧ e.party check_8ee4c4ac4371_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ee4c4ac4371_13.action = .yes ∧ qualification check_8ee4c4ac4371_13 e = .yes :=
  review_iff check_8ee4c4ac4371_13 e
example : tests check_8ee4c4ac4371_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十八条（节选）　工商行政管理部门和其他有关行政部门对投诉、举报、行政检查、其他行政部门移送或者通过其他方式发现的经营者侵害消费者合法权益的行为，应当责令改正，依法作出警告、罚款、责令停业整顿等行政处罚；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f56872ff003_48 : Rule :=
  ⟨"工商行政管理部门和其他有关行政部门对投诉、举报、行政检查、其他行政部门移送或者通过其他方式发现的经营者侵害消费者合法权益的行为，", "本分句依上下文确定的适用主体", "", "责令改正，依法作出警告、罚款、责令停业整顿等行政处罚", .duty⟩
theorem rule_5f56872ff003_48 (e : Evidence) :
    review check_5f56872ff003_48 e = outcome check_5f56872ff003_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f56872ff003_48.context = .yes ∧ e.party check_5f56872ff003_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f56872ff003_48.action = .yes ∧ qualification check_5f56872ff003_48 e = .yes :=
  review_iff check_5f56872ff003_48 e
example : tests check_5f56872ff003_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第三十条（节选）　价格鉴证机构对同级办案机构办理的刑事案件、行政执法（执纪）案件涉案物价格鉴证所需费用，纳入财政预算，由同级财政部门拨付，不得向办案机构另行收取。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_70c73e77f330_30 : Rule :=
  ⟨"价格鉴证机构对同级办案机构办理的刑事案件、行政执法（执纪）案件涉案物价格鉴证所需费用，纳入财政预算，由同级财政部门拨付，", "本分句依上下文确定的适用主体", "", "向办案机构另行收取", .ban⟩
theorem rule_70c73e77f330_30 (e : Evidence) :
    review check_70c73e77f330_30 e = outcome check_70c73e77f330_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_30.context = .yes ∧ e.party check_70c73e77f330_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_30.action = .yes ∧ qualification check_70c73e77f330_30 e = .yes :=
  review_iff check_70c73e77f330_30 e
example : tests check_70c73e77f330_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十三条（节选）　给用血者健康造成损害的，应当依法赔偿;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bad8bc0616e_43 : Rule :=
  ⟨"给用血者健康造成损害的，", "本分句依上下文确定的适用主体", "", "依法赔偿", .duty⟩
theorem rule_0bad8bc0616e_43 (e : Evidence) :
    review check_0bad8bc0616e_43 e = outcome check_0bad8bc0616e_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_43.context = .yes ∧ e.party check_0bad8bc0616e_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_43.action = .yes ∧ qualification check_0bad8bc0616e_43 e = .yes :=
  review_iff check_0bad8bc0616e_43 e
example : tests check_0bad8bc0616e_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三十条（节选）　在知识产权民事诉讼中，当事人及其诉讼代理人因客观原因不能自行收集证据时，或者人民法院认为审理案件需要的证据，人民法院应当调查收集。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7035628d2f11_30 : Rule :=
  ⟨"在知识产权民事诉讼中，当事人及其诉讼代理人因客观原因不能自行收集证据时，或者人民法院认为审理案件需要的证据", "人民法院", "", "调查收集", .duty⟩
theorem rule_7035628d2f11_30 (e : Evidence) :
    review check_7035628d2f11_30 e = outcome check_7035628d2f11_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7035628d2f11_30.context = .yes ∧ e.party check_7035628d2f11_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7035628d2f11_30.action = .yes ∧ qualification check_7035628d2f11_30 e = .yes :=
  review_iff check_7035628d2f11_30 e
example : tests check_7035628d2f11_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第七条（节选）　各级人民政府应当鼓励、支持社会组织、企业事业单位和公民参与社会治安综合治理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee201675896d_7 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "鼓励、支持社会组织、企业事业单位和公民参与社会治安综合治理", .duty⟩
theorem rule_ee201675896d_7 (e : Evidence) :
    review check_ee201675896d_7 e = outcome check_ee201675896d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_7.context = .yes ∧ e.party check_ee201675896d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_7.action = .yes ∧ qualification check_ee201675896d_7 e = .yes :=
  review_iff check_ee201675896d_7 e
example : tests check_ee201675896d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十三条（节选）　审判机关应当依法惩处各种刑事犯罪；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee201675896d_13 : Rule :=
  ⟨"本条适用范围与共同条件", "审判机关", "", "依法惩处各种刑事犯罪", .duty⟩
theorem rule_ee201675896d_13 (e : Evidence) :
    review check_ee201675896d_13 e = outcome check_ee201675896d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_13.context = .yes ∧ e.party check_ee201675896d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_13.action = .yes ∧ qualification check_ee201675896d_13 e = .yes :=
  review_iff check_ee201675896d_13 e
example : tests check_ee201675896d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第二十二条（节选）　科协的资产、经费任何组织和个人不得侵占、挪用和任意调拨;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c65493e8105c_22 : Rule :=
  ⟨"本条适用范围与共同条件", "科协的资产、经费任何组织和个人", "", "侵占、挪用和任意调拨", .ban⟩
theorem rule_c65493e8105c_22 (e : Evidence) :
    review check_c65493e8105c_22 e = outcome check_c65493e8105c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65493e8105c_22.context = .yes ∧ e.party check_c65493e8105c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65493e8105c_22.action = .yes ∧ qualification check_c65493e8105c_22 e = .yes :=
  review_iff check_c65493e8105c_22 e
example : tests check_c65493e8105c_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十六条（节选）　子女或者其他亲属不得以隐匿、扣押老年人合法财产、有关证件，或者以威胁、恐吓、刁难等方式干涉老年人离婚、再婚及婚姻生活。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73a0691bbe17_16 : Rule :=
  ⟨"子女或者其他亲属", "本分句依上下文确定的适用主体", "", "以隐匿、扣押老年人合法财产、有关证件，或者以威胁、恐吓、刁难等方式干涉老年人离婚、再婚及婚姻生活", .ban⟩
theorem rule_73a0691bbe17_16 (e : Evidence) :
    review check_73a0691bbe17_16 e = outcome check_73a0691bbe17_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_73a0691bbe17_16.context = .yes ∧ e.party check_73a0691bbe17_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73a0691bbe17_16.action = .yes ∧ qualification check_73a0691bbe17_16 e = .yes :=
  review_iff check_73a0691bbe17_16 e
example : tests check_73a0691bbe17_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十九条（节选）　对耕地造成污染的，应当责令进行土壤修复，并按照污染面积处以每平方米三十元的罚款。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb770fcd9e39_59 : Rule :=
  ⟨"对耕地造成污染的，", "本分句依上下文确定的适用主体", "", "责令进行土壤修复，并按照污染面积处以每平方米三十元的罚款", .duty⟩
theorem rule_cb770fcd9e39_59 (e : Evidence) :
    review check_cb770fcd9e39_59 e = outcome check_cb770fcd9e39_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb770fcd9e39_59.context = .yes ∧ e.party check_cb770fcd9e39_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb770fcd9e39_59.action = .yes ∧ qualification check_cb770fcd9e39_59 e = .yes :=
  review_iff check_cb770fcd9e39_59 e
example : tests check_cb770fcd9e39_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十四条（节选）　不符合国家标准、行业标准和本省地方标准的高耗能设备，使用单位应当逐步或限期更新、改造；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bfb2189f743e_14 : Rule :=
  ⟨"不符合国家标准、行业标准和本省地方标准的高耗能设备", "使用单位", "", "逐步或限期更新、改造", .duty⟩
theorem rule_bfb2189f743e_14 (e : Evidence) :
    review check_bfb2189f743e_14 e = outcome check_bfb2189f743e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfb2189f743e_14.context = .yes ∧ e.party check_bfb2189f743e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfb2189f743e_14.action = .yes ∧ qualification check_bfb2189f743e_14 e = .yes :=
  review_iff check_bfb2189f743e_14 e
example : tests check_bfb2189f743e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十六条（节选）　人民调解组织调解平等民事主体之间，涉及当事人有权处分的人身、财产权益的纠纷。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_018ffe94b876_16 : Rule :=
  ⟨"人民调解组织调解平等民事主体之间", "涉及当事人", "", "处分的人身、财产权益的纠纷", .right⟩
theorem rule_018ffe94b876_16 (e : Evidence) :
    review check_018ffe94b876_16 e = outcome check_018ffe94b876_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_018ffe94b876_16.context = .yes ∧ e.party check_018ffe94b876_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018ffe94b876_16.action = .yes ∧ qualification check_018ffe94b876_16 e = .yes :=
  review_iff check_018ffe94b876_16 e
example : tests check_018ffe94b876_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十九条（节选）　情况复杂或者有其他特殊情形的，经当事人同意，调解期限可以延长三十日。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_018ffe94b876_49 : Rule :=
  ⟨"情况复杂或者有其他特殊情形的，经当事人同意，调解期限", "本分句依上下文确定的适用主体", "", "延长三十日", .choice⟩
theorem rule_018ffe94b876_49 (e : Evidence) :
    review check_018ffe94b876_49 e = outcome check_018ffe94b876_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_018ffe94b876_49.context = .yes ∧ e.party check_018ffe94b876_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018ffe94b876_49.action = .yes ∧ qualification check_018ffe94b876_49 e = .yes :=
  review_iff check_018ffe94b876_49 e
example : tests check_018ffe94b876_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十八条（节选）　驾驶应当登记的非机动车上道路行驶，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3f68cd1e21b_38 : Rule :=
  ⟨"驾驶", "本分句依上下文确定的适用主体", "", "登记的非机动车上道路行驶", .duty⟩
theorem rule_d3f68cd1e21b_38 (e : Evidence) :
    review check_d3f68cd1e21b_38 e = outcome check_d3f68cd1e21b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_38.context = .yes ∧ e.party check_d3f68cd1e21b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_38.action = .yes ∧ qualification check_d3f68cd1e21b_38 e = .yes :=
  review_iff check_d3f68cd1e21b_38 e
example : tests check_d3f68cd1e21b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百二十八条（节选）　被吊销核准证的食品生产经营者、直接负责的主管人员和直接责任人员，自处罚决定作出之日起五年内不得申请食品生产经营许可、核准，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0060519ef94d_128 : Rule :=
  ⟨"被吊销核准证的食品生产经营者、直接负责的主管人员和直接责任人员，自处罚决定作出之日起五年内", "本分句依上下文确定的适用主体", "", "申请食品生产经营许可、核准，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员", .ban⟩
theorem rule_0060519ef94d_128 (e : Evidence) :
    review check_0060519ef94d_128 e = outcome check_0060519ef94d_128.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_128.context = .yes ∧ e.party check_0060519ef94d_128.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_128.action = .yes ∧ qualification check_0060519ef94d_128 e = .yes :=
  review_iff check_0060519ef94d_128 e
example : tests check_0060519ef94d_128 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十八条（节选）　高速公路中央分隔带活动护栏开口处，是养护、抢险、救援专用车道，禁止其他车辆擅自通行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_41a05fc83c29_38 : Rule :=
  ⟨"高速公路中央分隔带活动护栏开口处，是养护、抢险、救援专用车道，", "本分句依上下文确定的适用主体", "", "其他车辆擅自通行", .ban⟩
theorem rule_41a05fc83c29_38 (e : Evidence) :
    review check_41a05fc83c29_38 e = outcome check_41a05fc83c29_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_41a05fc83c29_38.context = .yes ∧ e.party check_41a05fc83c29_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41a05fc83c29_38.action = .yes ∧ qualification check_41a05fc83c29_38 e = .yes :=
  review_iff check_41a05fc83c29_38 e
example : tests check_41a05fc83c29_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
