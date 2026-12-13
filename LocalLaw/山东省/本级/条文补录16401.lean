import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十一条（节选）　开展专业技术职称评审、人才评价，应当将专利发明人、设计人的相关专利转化运用情况作为综合评价的重要内容。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0c05f06098e_11 : Rule :=
  ⟨"开展专业技术职称评审、人才评价，", "本分句依上下文确定的适用主体", "", "将专利发明人、设计人的相关专利转化运用情况作为综合评价的重要内容", .duty⟩
theorem rule_e0c05f06098e_11 (e : Evidence) :
    review check_e0c05f06098e_11 e = outcome check_e0c05f06098e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0c05f06098e_11.context = .yes ∧ e.party check_e0c05f06098e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0c05f06098e_11.action = .yes ∧ qualification check_e0c05f06098e_11 e = .yes :=
  review_iff check_e0c05f06098e_11 e
example : tests check_e0c05f06098e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十四条（节选）　发生丢失、盗抢等情况时，应当立即向当地公安机关和气象主管机构报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_15bfaf706842_24 : Rule :=
  ⟨"发生丢失、盗抢等情况时，", "本分句依上下文确定的适用主体", "", "立即向当地公安机关和气象主管机构报告", .duty⟩
theorem rule_15bfaf706842_24 (e : Evidence) :
    review check_15bfaf706842_24 e = outcome check_15bfaf706842_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_24.context = .yes ∧ e.party check_15bfaf706842_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_24.action = .yes ∧ qualification check_15bfaf706842_24 e = .yes :=
  review_iff check_15bfaf706842_24 e
example : tests check_15bfaf706842_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十六条（节选）　对不接受劝阻的人员，主持人可以责令其退场。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a853768c455c_26 : Rule :=
  ⟨"对不接受劝阻的人员，主持人", "本分句依上下文确定的适用主体", "", "责令其退场", .choice⟩
theorem rule_a853768c455c_26 (e : Evidence) :
    review check_a853768c455c_26 e = outcome check_a853768c455c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a853768c455c_26.context = .yes ∧ e.party check_a853768c455c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a853768c455c_26.action = .yes ∧ qualification check_a853768c455c_26 e = .yes :=
  review_iff check_a853768c455c_26 e
example : tests check_a853768c455c_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第十条（节选）　在每年七月本省红色文化主题月期间，应当集中开展沂蒙精神宣传教育活动。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6418edba96e6_10 : Rule :=
  ⟨"在每年七月本省红色文化主题月期间，", "本分句依上下文确定的适用主体", "", "集中开展沂蒙精神宣传教育活动", .duty⟩
theorem rule_6418edba96e6_10 (e : Evidence) :
    review check_6418edba96e6_10 e = outcome check_6418edba96e6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6418edba96e6_10.context = .yes ∧ e.party check_6418edba96e6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6418edba96e6_10.action = .yes ∧ qualification check_6418edba96e6_10 e = .yes :=
  review_iff check_6418edba96e6_10 e
example : tests check_6418edba96e6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十九条（节选）　体育竞赛的组织者和运动员、教练员、裁判员必须遵守体育道德和竞赛规则，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3c17d88d1e05_29 : Rule :=
  ⟨"体育竞赛的组织者和运动员、教练员、裁判员", "本分句依上下文确定的适用主体", "", "遵守体育道德和竞赛规则", .duty⟩
theorem rule_3c17d88d1e05_29 (e : Evidence) :
    review check_3c17d88d1e05_29 e = outcome check_3c17d88d1e05_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c17d88d1e05_29.context = .yes ∧ e.party check_3c17d88d1e05_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c17d88d1e05_29.action = .yes ∧ qualification check_3c17d88d1e05_29 e = .yes :=
  review_iff check_3c17d88d1e05_29 e
example : tests check_3c17d88d1e05_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十七条（节选）　人民法院、人民检察院、公安机关和县级以上人民政府信访工作机构等应当针对法律援助、刑事案件律师辩护全覆盖、申诉和再审律师代理、公证参与司法辅助、司法鉴定管理与办案衔接、律师参与信访等工作，在业务衔接、场所使用等方面为公共法律服务提供必要条件。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff516fa19743_27 : Rule :=
  ⟨"人民法院、人民检察院、公安机关和县级以上人民政府信访工作机构等", "本分句依上下文确定的适用主体", "", "针对法律援助、刑事案件律师辩护全覆盖、申诉和再审律师代理、公证参与司法辅助、司法鉴定管理与办案衔接、律师参与信访等工作，在业务衔接、场所使用等方面为公共法律服务提供必要条件", .duty⟩
theorem rule_ff516fa19743_27 (e : Evidence) :
    review check_ff516fa19743_27 e = outcome check_ff516fa19743_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff516fa19743_27.context = .yes ∧ e.party check_ff516fa19743_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff516fa19743_27.action = .yes ∧ qualification check_ff516fa19743_27 e = .yes :=
  review_iff check_ff516fa19743_27 e
example : tests check_ff516fa19743_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十六条（节选）　影响公路运行安全的，公路沿线人民政府应当采取措施，予以改造或者迁移。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2dc39b38b2df_26 : Rule :=
  ⟨"影响公路运行安全的", "公路沿线人民政府", "", "采取措施，予以改造或者迁移", .duty⟩
theorem rule_2dc39b38b2df_26 (e : Evidence) :
    review check_2dc39b38b2df_26 e = outcome check_2dc39b38b2df_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dc39b38b2df_26.context = .yes ∧ e.party check_2dc39b38b2df_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dc39b38b2df_26.action = .yes ∧ qualification check_2dc39b38b2df_26 e = .yes :=
  review_iff check_2dc39b38b2df_26 e
example : tests check_2dc39b38b2df_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十九条（节选）　不得徇私舞弊，弄虚作假，欺骗应用者。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_207bebde888f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "徇私舞弊，弄虚作假，欺骗应用者", .ban⟩
theorem rule_207bebde888f_19 (e : Evidence) :
    review check_207bebde888f_19 e = outcome check_207bebde888f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_207bebde888f_19.context = .yes ∧ e.party check_207bebde888f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207bebde888f_19.action = .yes ∧ qualification check_207bebde888f_19 e = .yes :=
  review_iff check_207bebde888f_19 e
example : tests check_207bebde888f_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二十三条（节选）　饮酒或者患有妨碍安全驾驶农业机械的疾病，或者过度疲劳影响安全驾驶的，不得驾驶农业机械。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cac238dd912a_23 : Rule :=
  ⟨"饮酒或者患有妨碍安全驾驶农业机械的疾病，或者过度疲劳影响安全驾驶的，", "本分句依上下文确定的适用主体", "", "驾驶农业机械", .ban⟩
theorem rule_cac238dd912a_23 (e : Evidence) :
    review check_cac238dd912a_23 e = outcome check_cac238dd912a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cac238dd912a_23.context = .yes ∧ e.party check_cac238dd912a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cac238dd912a_23.action = .yes ∧ qualification check_cac238dd912a_23 e = .yes :=
  review_iff check_cac238dd912a_23 e
example : tests check_cac238dd912a_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十八条（节选）　禁止在饮用水水源保护区和畜禽、水产养殖区域以及有机食品、绿色食品种植区域附近开展航空防治作业。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1aa2e44d4e4_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在饮用水水源保护区和畜禽、水产养殖区域以及有机食品、绿色食品种植区域附近开展航空防治作业", .ban⟩
theorem rule_f1aa2e44d4e4_38 (e : Evidence) :
    review check_f1aa2e44d4e4_38 e = outcome check_f1aa2e44d4e4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_38.context = .yes ∧ e.party check_f1aa2e44d4e4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_38.action = .yes ∧ qualification check_f1aa2e44d4e4_38 e = .yes :=
  review_iff check_f1aa2e44d4e4_38 e
example : tests check_f1aa2e44d4e4_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十五条（节选）　在农村供水工程管理范围内，禁止从事与供水和水质保护无关的生产经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc4831d2befc_15 : Rule :=
  ⟨"在农村供水工程管理范围内，", "本分句依上下文确定的适用主体", "", "从事与供水和水质保护无关的生产经营活动", .ban⟩
theorem rule_dc4831d2befc_15 (e : Evidence) :
    review check_dc4831d2befc_15 e = outcome check_dc4831d2befc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc4831d2befc_15.context = .yes ∧ e.party check_dc4831d2befc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc4831d2befc_15.action = .yes ∧ qualification check_dc4831d2befc_15 e = .yes :=
  review_iff check_dc4831d2befc_15 e
example : tests check_dc4831d2befc_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第七条（节选）　农村集体经济组织所有的集体资产受法律保护，禁止任何单位和个人侵占、哄抢、挪用、私分、损坏、挥霍浪费或者非法查封、扣押、冻结、没收、平调农村集体资产，以及非法用农村集体资产进行担保。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4b877a29718_7 : Rule :=
  ⟨"农村集体经济组织所有的集体资产受法律保护，", "本分句依上下文确定的适用主体", "", "任何单位和个人侵占、哄抢、挪用、私分、损坏、挥霍浪费或者非法查封、扣押、冻结、没收、平调农村集体资产，以及非法用农村集体资产进行担保", .ban⟩
theorem rule_d4b877a29718_7 (e : Evidence) :
    review check_d4b877a29718_7 e = outcome check_d4b877a29718_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b877a29718_7.context = .yes ∧ e.party check_d4b877a29718_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b877a29718_7.action = .yes ∧ qualification check_d4b877a29718_7 e = .yes :=
  review_iff check_d4b877a29718_7 e
example : tests check_d4b877a29718_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十一条（节选）　集体争议案件的劳动者一方可以推举三至五名代表人参加仲裁活动。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad20becafe1b_41 : Rule :=
  ⟨"集体争议案件的劳动者一方", "本分句依上下文确定的适用主体", "", "推举三至五名代表人参加仲裁活动", .choice⟩
theorem rule_ad20becafe1b_41 (e : Evidence) :
    review check_ad20becafe1b_41 e = outcome check_ad20becafe1b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad20becafe1b_41.context = .yes ∧ e.party check_ad20becafe1b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad20becafe1b_41.action = .yes ∧ qualification check_ad20becafe1b_41 e = .yes :=
  review_iff check_ad20becafe1b_41 e
example : tests check_ad20becafe1b_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十五条（节选）　被判处拘役、受拘留处罚的人也可以在选举日回原选区参加选举。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e09e07284c3_45 : Rule :=
  ⟨"被判处拘役、受拘留处罚的人也", "本分句依上下文确定的适用主体", "", "在选举日回原选区参加选举", .choice⟩
theorem rule_1e09e07284c3_45 (e : Evidence) :
    review check_1e09e07284c3_45 e = outcome check_1e09e07284c3_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e09e07284c3_45.context = .yes ∧ e.party check_1e09e07284c3_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e09e07284c3_45.action = .yes ∧ qualification check_1e09e07284c3_45 e = .yes :=
  review_iff check_1e09e07284c3_45 e
example : tests check_1e09e07284c3_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第七条（节选）　审判机关应当将司法鉴定意见的采信、司法鉴定人出庭作证等情况定期向同级司法行政部门通报；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_980f8451f170_7 : Rule :=
  ⟨"本条适用范围与共同条件", "审判机关", "", "将司法鉴定意见的采信、司法鉴定人出庭作证等情况定期向同级司法行政部门通报", .duty⟩
theorem rule_980f8451f170_7 (e : Evidence) :
    review check_980f8451f170_7 e = outcome check_980f8451f170_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_980f8451f170_7.context = .yes ∧ e.party check_980f8451f170_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980f8451f170_7.action = .yes ∧ qualification check_980f8451f170_7 e = .yes :=
  review_iff check_980f8451f170_7 e
example : tests check_980f8451f170_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十八条（节选）　国有林场对林场内列为国家和省重点保护的野生动物，应当依照有关野生动物保护法律、法规的规定切实加以保护。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da28f18c756f_18 : Rule :=
  ⟨"国有林场对林场内列为国家和省重点保护的野生动物，", "本分句依上下文确定的适用主体", "", "依照有关野生动物保护法律、法规的规定切实加以保护", .duty⟩
theorem rule_da28f18c756f_18 (e : Evidence) :
    review check_da28f18c756f_18 e = outcome check_da28f18c756f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_da28f18c756f_18.context = .yes ∧ e.party check_da28f18c756f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da28f18c756f_18.action = .yes ∧ qualification check_da28f18c756f_18 e = .yes :=
  review_iff check_da28f18c756f_18 e
example : tests check_da28f18c756f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十五条（节选）　城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、海岸带、自然保护区、防汛通道、消防通道、垃圾填埋场及焚烧厂、污水处理厂、轨道交通、公交场站、燃气设施、供热设施、给水排水设施和公共服务设施的用地以及其他需要依法保护的用地，禁止擅自改变用途；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7633544400d9_35 : Rule :=
  ⟨"城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、海岸带、自然保护区、防汛通道、消防通道、垃圾填埋场及焚烧厂、污水处理厂、轨道交通、公交场站、燃气设施、供热设施、给水排水设施和公共服务设施的用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "", "擅自改变用途", .ban⟩
theorem rule_7633544400d9_35 (e : Evidence) :
    review check_7633544400d9_35 e = outcome check_7633544400d9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_35.context = .yes ∧ e.party check_7633544400d9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_35.action = .yes ∧ qualification check_7633544400d9_35 e = .yes :=
  review_iff check_7633544400d9_35 e
example : tests check_7633544400d9_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十条（节选）　律师、基层法律服务工作者或者其他中立第三方可以根据当事人的共同委托，对纠纷事实、法律适用进行评估，或者对纠纷事实依法进行调查。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9c7edd3960be_30 : Rule :=
  ⟨"律师、基层法律服务工作者或者其他中立第三方", "本分句依上下文确定的适用主体", "", "根据当事人的共同委托，对纠纷事实、法律适用进行评估，或者对纠纷事实依法进行调查", .choice⟩
theorem rule_9c7edd3960be_30 (e : Evidence) :
    review check_9c7edd3960be_30 e = outcome check_9c7edd3960be_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_30.context = .yes ∧ e.party check_9c7edd3960be_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_30.action = .yes ∧ qualification check_9c7edd3960be_30 e = .yes :=
  review_iff check_9c7edd3960be_30 e
example : tests check_9c7edd3960be_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第二十八条（节选）　政务信息系统的开发、购买等，除法律、行政法规另有规定外，应当按照规定报本级人民政府大数据工作主管部门审核；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_039a7bf182e0_28 : Rule :=
  ⟨"政务信息系统的开发、购买等，除法律、行政法规另有规定外，", "本分句依上下文确定的适用主体", "", "按照规定报本级人民政府大数据工作主管部门审核", .duty⟩
theorem rule_039a7bf182e0_28 (e : Evidence) :
    review check_039a7bf182e0_28 e = outcome check_039a7bf182e0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_039a7bf182e0_28.context = .yes ∧ e.party check_039a7bf182e0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_039a7bf182e0_28.action = .yes ∧ qualification check_039a7bf182e0_28 e = .yes :=
  review_iff check_039a7bf182e0_28 e
example : tests check_039a7bf182e0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第十一条（节选）　企业事业单位和其他生产经营者排放的大气污染物，不得超过国家和省规定的排放标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a96df763123_11 : Rule :=
  ⟨"企业事业单位和其他生产经营者排放的大气污染物，", "本分句依上下文确定的适用主体", "", "超过国家和省规定的排放标准", .ban⟩
theorem rule_3a96df763123_11 (e : Evidence) :
    review check_3a96df763123_11 e = outcome check_3a96df763123_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a96df763123_11.context = .yes ∧ e.party check_3a96df763123_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a96df763123_11.action = .yes ∧ qualification check_3a96df763123_11 e = .yes :=
  review_iff check_3a96df763123_11 e
example : tests check_3a96df763123_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十一条（节选）　公安机关应当依法及时采取措施，予以处置，维护教育教学秩序。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a9a199b748f7_51 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "依法及时采取措施，予以处置，维护教育教学秩序", .duty⟩
theorem rule_a9a199b748f7_51 (e : Evidence) :
    review check_a9a199b748f7_51 e = outcome check_a9a199b748f7_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_51.context = .yes ∧ e.party check_a9a199b748f7_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_51.action = .yes ∧ qualification check_a9a199b748f7_51 e = .yes :=
  review_iff check_a9a199b748f7_51 e
example : tests check_a9a199b748f7_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第十四条（节选）　未取得许可的，不得从事相关生产经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f2944509df6c_14 : Rule :=
  ⟨"未取得许可的，", "本分句依上下文确定的适用主体", "", "从事相关生产经营活动", .ban⟩
theorem rule_f2944509df6c_14 (e : Evidence) :
    review check_f2944509df6c_14 e = outcome check_f2944509df6c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_14.context = .yes ∧ e.party check_f2944509df6c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_14.action = .yes ∧ qualification check_f2944509df6c_14 e = .yes :=
  review_iff check_f2944509df6c_14 e
example : tests check_f2944509df6c_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十九条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c497a7af6eb_49 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_7c497a7af6eb_49 (e : Evidence) :
    review check_7c497a7af6eb_49 e = outcome check_7c497a7af6eb_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c497a7af6eb_49.context = .yes ∧ e.party check_7c497a7af6eb_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c497a7af6eb_49.action = .yes ∧ qualification check_7c497a7af6eb_49 e = .yes :=
  review_iff check_7c497a7af6eb_49 e
example : tests check_7c497a7af6eb_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十条（节选）　对同时担任两级以上的地方各级人民代表大会代表职务的代表采取逮捕、刑事审判或者法律规定的其他限制人身自由的措施，应当按照本办法规定的程序分别报经许可或者报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_23bea56af515_40 : Rule :=
  ⟨"对同时担任两级以上的地方各级人民代表大会代表职务的代表采取逮捕、刑事审判或者法律规定的其他限制人身自由的措施，", "本分句依上下文确定的适用主体", "", "按照本办法规定的程序分别报经许可或者报告", .duty⟩
theorem rule_23bea56af515_40 (e : Evidence) :
    review check_23bea56af515_40 e = outcome check_23bea56af515_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_23bea56af515_40.context = .yes ∧ e.party check_23bea56af515_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23bea56af515_40.action = .yes ∧ qualification check_23bea56af515_40 e = .yes :=
  review_iff check_23bea56af515_40 e
example : tests check_23bea56af515_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第八条（节选）　属于全部使用国有资金投资或者国有资金占控股或者主导地位并需要审批的工程建设项目的，其邀请招标应当报经项目审批部门批准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6abcebca8cd5_8 : Rule :=
  ⟨"属于全部使用国有资金投资或者国有资金占控股或者主导地位并需要审批的工程建设项目的，其邀请招标", "本分句依上下文确定的适用主体", "", "报经项目审批部门批准", .duty⟩
theorem rule_6abcebca8cd5_8 (e : Evidence) :
    review check_6abcebca8cd5_8 e = outcome check_6abcebca8cd5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_8.context = .yes ∧ e.party check_6abcebca8cd5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_8.action = .yes ∧ qualification check_6abcebca8cd5_8 e = .yes :=
  review_iff check_6abcebca8cd5_8 e
example : tests check_6abcebca8cd5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第六条（节选）　中心血站、基层血站或者中心血库的设置必须经省人民政府卫生行政部门批准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a7041358959_6 : Rule :=
  ⟨"本条适用范围与共同条件", "中心血站、基层血站或者中心血库的设置", "", "经省人民政府卫生行政部门批准", .duty⟩
theorem rule_0a7041358959_6 (e : Evidence) :
    review check_0a7041358959_6 e = outcome check_0a7041358959_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7041358959_6.context = .yes ∧ e.party check_0a7041358959_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7041358959_6.action = .yes ∧ qualification check_0a7041358959_6 e = .yes :=
  review_iff check_0a7041358959_6 e
example : tests check_0a7041358959_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十二条（节选）　不合格的，血站应当向献血者说明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a7041358959_12 : Rule :=
  ⟨"不合格的，血站", "本分句依上下文确定的适用主体", "", "向献血者说明", .duty⟩
theorem rule_0a7041358959_12 (e : Evidence) :
    review check_0a7041358959_12 e = outcome check_0a7041358959_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7041358959_12.context = .yes ∧ e.party check_0a7041358959_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7041358959_12.action = .yes ∧ qualification check_0a7041358959_12 e = .yes :=
  review_iff check_0a7041358959_12 e
example : tests check_0a7041358959_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十五条（节选）　罚款必须使用省财政部门统一印制的票据，罚款一律上缴同级财政部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79f283f17670_35 : Rule :=
  ⟨"罚款", "本分句依上下文确定的适用主体", "", "使用省财政部门统一印制的票据，罚款一律上缴同级财政部门", .duty⟩
theorem rule_79f283f17670_35 (e : Evidence) :
    review check_79f283f17670_35 e = outcome check_79f283f17670_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_79f283f17670_35.context = .yes ∧ e.party check_79f283f17670_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79f283f17670_35.action = .yes ∧ qualification check_79f283f17670_35 e = .yes :=
  review_iff check_79f283f17670_35 e
example : tests check_79f283f17670_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十一条（节选）　禁止破坏野生动物的窝、巢以及其他生息繁衍场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f44749c8740_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏野生动物的窝、巢以及其他生息繁衍场所", .ban⟩
theorem rule_4f44749c8740_11 (e : Evidence) :
    review check_4f44749c8740_11 e = outcome check_4f44749c8740_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f44749c8740_11.context = .yes ∧ e.party check_4f44749c8740_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f44749c8740_11.action = .yes ∧ qualification check_4f44749c8740_11 e = .yes :=
  review_iff check_4f44749c8740_11 e
example : tests check_4f44749c8740_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十三条（节选）　未成年人的父母或者其他监护人以及其他家庭成员应当注重家庭建设，树立和传承优良家风，弘扬孝悌忠信、礼义廉耻等中华传统美德，践行忠诚相爱、亲情陪伴、终身学习、绿色生态等现代家庭理念，构建文明、和睦的家庭关系，为未成年人健康成长营造良好的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_472da91e071c_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人以及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭建设，树立和传承优良家风，弘扬孝悌忠信、礼义廉耻等中华传统美德，践行忠诚相爱、亲情陪伴、终身学习、绿色生态等现代家庭理念，构建文明、和睦的家庭关系，为未成年人健康成长营造良好的家庭环境", .duty⟩
theorem rule_472da91e071c_13 (e : Evidence) :
    review check_472da91e071c_13 e = outcome check_472da91e071c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_13.context = .yes ∧ e.party check_472da91e071c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_13.action = .yes ∧ qualification check_472da91e071c_13 e = .yes :=
  review_iff check_472da91e071c_13 e
example : tests check_472da91e071c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十七条（节选）　未成年人的父母或者其他监护人应当理性对待未成年人的学习成绩和兴趣，用客观、全面和发展的眼光评价未成年人，用科学的方式方法鼓励引导未成年人成长成才。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_472da91e071c_17 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "理性对待未成年人的学习成绩和兴趣，用客观、全面和发展的眼光评价未成年人，用科学的方式方法鼓励引导未成年人成长成才", .duty⟩
theorem rule_472da91e071c_17 (e : Evidence) :
    review check_472da91e071c_17 e = outcome check_472da91e071c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_17.context = .yes ∧ e.party check_472da91e071c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_17.action = .yes ∧ qualification check_472da91e071c_17 e = .yes :=
  review_iff check_472da91e071c_17 e
example : tests check_472da91e071c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第九条（节选）　未成年人的父母或者其他监护人以及其他家庭成员应当注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，营造良好、和睦、文明的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb709dcc5de3_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人以及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，营造良好、和睦、文明的家庭环境", .duty⟩
theorem rule_bb709dcc5de3_9 (e : Evidence) :
    review check_bb709dcc5de3_9 e = outcome check_bb709dcc5de3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb709dcc5de3_9.context = .yes ∧ e.party check_bb709dcc5de3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb709dcc5de3_9.action = .yes ∧ qualification check_bb709dcc5de3_9 e = .yes :=
  review_iff check_bb709dcc5de3_9 e
example : tests check_bb709dcc5de3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十二条（节选）　财务收支情况应当逐项逐笔每月公布一次；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73c4da83116c_12 : Rule :=
  ⟨"财务收支情况", "本分句依上下文确定的适用主体", "", "逐项逐笔每月公布一次", .duty⟩
theorem rule_73c4da83116c_12 (e : Evidence) :
    review check_73c4da83116c_12 e = outcome check_73c4da83116c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_73c4da83116c_12.context = .yes ∧ e.party check_73c4da83116c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73c4da83116c_12.action = .yes ∧ qualification check_73c4da83116c_12 e = .yes :=
  review_iff check_73c4da83116c_12 e
example : tests check_73c4da83116c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十八条（节选）　建筑所有权人、使用权人应当保证建筑用能系统正常运行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0962f592862f_38 : Rule :=
  ⟨"本条适用范围与共同条件", "建筑所有权人、使用权人", "", "保证建筑用能系统正常运行", .duty⟩
theorem rule_0962f592862f_38 (e : Evidence) :
    review check_0962f592862f_38 e = outcome check_0962f592862f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0962f592862f_38.context = .yes ∧ e.party check_0962f592862f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0962f592862f_38.action = .yes ∧ qualification check_0962f592862f_38 e = .yes :=
  review_iff check_0962f592862f_38 e
example : tests check_0962f592862f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二条（节选）　符合国务院《法律援助条例》和本条例规定的公民可以免费获得法律咨询、代理、刑事辩护等法律服务。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5df19917c446_2 : Rule :=
  ⟨"本条适用范围与共同条件", "符合国务院《法律援助条例》和本条例规定的公民", "", "免费获得法律咨询、代理、刑事辩护等法律服务", .choice⟩
theorem rule_5df19917c446_2 (e : Evidence) :
    review check_5df19917c446_2 e = outcome check_5df19917c446_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5df19917c446_2.context = .yes ∧ e.party check_5df19917c446_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5df19917c446_2.action = .yes ∧ qualification check_5df19917c446_2 e = .yes :=
  review_iff check_5df19917c446_2 e
example : tests check_5df19917c446_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第七条（节选）　对原件复印、缩微胶片复印、翻拍、扫描等相关材料复制费给予减收或者免收，减收的所收费用不得超出原材料成本费。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5df19917c446_7 : Rule :=
  ⟨"对原件复印、缩微胶片复印、翻拍、扫描等相关材料复制费给予减收或者免收", "减收的所收费用", "", "超出原材料成本费", .ban⟩
theorem rule_5df19917c446_7 (e : Evidence) :
    review check_5df19917c446_7 e = outcome check_5df19917c446_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5df19917c446_7.context = .yes ∧ e.party check_5df19917c446_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5df19917c446_7.action = .yes ∧ qualification check_5df19917c446_7 e = .yes :=
  review_iff check_5df19917c446_7 e
example : tests check_5df19917c446_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十七条（节选）　在民事诉讼法律援助工作中，当事人以人民法院给予司法救助的决定为依据向法律援助机构申请法律援助的，法律援助机构不再审查其是否符合经济困难标准，应当直接作出给予法律援助的决定；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5df19917c446_17 : Rule :=
  ⟨"在民事诉讼法律援助工作中，当事人以人民法院给予司法救助的决定为依据向法律援助机构申请法律援助的，法律援助机构不再审查其是否符合经济困难标准，", "本分句依上下文确定的适用主体", "", "直接作出给予法律援助的决定", .duty⟩
theorem rule_5df19917c446_17 (e : Evidence) :
    review check_5df19917c446_17 e = outcome check_5df19917c446_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5df19917c446_17.context = .yes ∧ e.party check_5df19917c446_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5df19917c446_17.action = .yes ∧ qualification check_5df19917c446_17 e = .yes :=
  review_iff check_5df19917c446_17 e
example : tests check_5df19917c446_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十五条（节选）　禁止在承担生活供水的湖泊内，采取人工投饵性鱼类网箱、网围等方式从事渔业养殖。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b88a6d440bb4_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在承担生活供水的湖泊内，采取人工投饵性鱼类网箱、网围等方式从事渔业养殖", .ban⟩
theorem rule_b88a6d440bb4_25 (e : Evidence) :
    review check_b88a6d440bb4_25 e = outcome check_b88a6d440bb4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b88a6d440bb4_25.context = .yes ∧ e.party check_b88a6d440bb4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b88a6d440bb4_25.action = .yes ∧ qualification check_b88a6d440bb4_25 e = .yes :=
  review_iff check_b88a6d440bb4_25 e
example : tests check_b88a6d440bb4_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第九条（节选）　对燃气专项规划范围内的燃气工程，自然资源主管部门在依法核发选址意见书时，应当就燃气工程建设是否符合燃气专项规划征求燃气管理部门的意见；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ed4cfe40233d_9 : Rule :=
  ⟨"对燃气专项规划范围内的燃气工程，自然资源主管部门在依法核发选址意见书时，", "本分句依上下文确定的适用主体", "", "就燃气工程建设是否符合燃气专项规划征求燃气管理部门的意见", .duty⟩
theorem rule_ed4cfe40233d_9 (e : Evidence) :
    review check_ed4cfe40233d_9 e = outcome check_ed4cfe40233d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed4cfe40233d_9.context = .yes ∧ e.party check_ed4cfe40233d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed4cfe40233d_9.action = .yes ∧ qualification check_ed4cfe40233d_9 e = .yes :=
  review_iff check_ed4cfe40233d_9 e
example : tests check_ed4cfe40233d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十三条（节选）　住宅小区内的社区居民委员会用房，应当按照规划要求进行配套建设。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4a45af942e52_13 : Rule :=
  ⟨"住宅小区内的社区居民委员会用房，", "本分句依上下文确定的适用主体", "", "按照规划要求进行配套建设", .duty⟩
theorem rule_4a45af942e52_13 (e : Evidence) :
    review check_4a45af942e52_13 e = outcome check_4a45af942e52_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a45af942e52_13.context = .yes ∧ e.party check_4a45af942e52_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a45af942e52_13.action = .yes ∧ qualification check_4a45af942e52_13 e = .yes :=
  review_iff check_4a45af942e52_13 e
example : tests check_4a45af942e52_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十五条（节选）　禁止在距三十五千伏及以下架空电力线路杆塔、拉线基础、接地极外缘五米的区域内和距三十五千伏以上架空电力线路杆塔、拉线基础、接地极外缘十米的区域内取土、打桩、钻探、挖掘或者倾倒酸、碱、盐以及其他有害化学物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb386d22c9e8_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在距三十五千伏及以下架空电力线路杆塔、拉线基础、接地极外缘五米的区域内和距三十五千伏以上架空电力线路杆塔、拉线基础、接地极外缘十米的区域内取土、打桩、钻探、挖掘或者倾倒酸、碱、盐以及其他有害化学物品", .ban⟩
theorem rule_eb386d22c9e8_15 (e : Evidence) :
    review check_eb386d22c9e8_15 e = outcome check_eb386d22c9e8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb386d22c9e8_15.context = .yes ∧ e.party check_eb386d22c9e8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb386d22c9e8_15.action = .yes ∧ qualification check_eb386d22c9e8_15 e = .yes :=
  review_iff check_eb386d22c9e8_15 e
example : tests check_eb386d22c9e8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十三条（节选）　县级以上有关主管部门和社会科学界联合会认定的社会科学普及教育基地，应当发挥示范和辐射作用，普及社会科学知识。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43925676c8d7_23 : Rule :=
  ⟨"县级以上有关主管部门和社会科学界联合会认定的社会科学普及教育基地，", "本分句依上下文确定的适用主体", "", "发挥示范和辐射作用，普及社会科学知识", .duty⟩
theorem rule_43925676c8d7_23 (e : Evidence) :
    review check_43925676c8d7_23 e = outcome check_43925676c8d7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_43925676c8d7_23.context = .yes ∧ e.party check_43925676c8d7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43925676c8d7_23.action = .yes ∧ qualification check_43925676c8d7_23 e = .yes :=
  review_iff check_43925676c8d7_23 e
example : tests check_43925676c8d7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十一条（节选）　不得播出其作为主创人员参与制作的电影、电视剧、广播电视节目以及代言的商业广告。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6858842852fa_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "播出其作为主创人员参与制作的电影、电视剧、广播电视节目以及代言的商业广告", .ban⟩
theorem rule_6858842852fa_31 (e : Evidence) :
    review check_6858842852fa_31 e = outcome check_6858842852fa_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_31.context = .yes ∧ e.party check_6858842852fa_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_31.action = .yes ∧ qualification check_6858842852fa_31 e = .yes :=
  review_iff check_6858842852fa_31 e
example : tests check_6858842852fa_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十九条（节选）　未完成整治任务的，不得参加以地区为单位的文明创建、平安创建等评比表彰活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6858842852fa_49 : Rule :=
  ⟨"未完成整治任务的，", "本分句依上下文确定的适用主体", "", "参加以地区为单位的文明创建、平安创建等评比表彰活动", .ban⟩
theorem rule_6858842852fa_49 (e : Evidence) :
    review check_6858842852fa_49 e = outcome check_6858842852fa_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_49.context = .yes ∧ e.party check_6858842852fa_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_49.action = .yes ∧ qualification check_6858842852fa_49 e = .yes :=
  review_iff check_6858842852fa_49 e
example : tests check_6858842852fa_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第六十四条（节选）　对学校、医院、养老院、福利院、监所、通信盲区等特殊场所，应当采取有针对性的公告方式。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3e14f148fa0_64 : Rule :=
  ⟨"对学校、医院、养老院、福利院、监所、通信盲区等特殊场所，", "本分句依上下文确定的适用主体", "", "采取有针对性的公告方式", .duty⟩
theorem rule_b3e14f148fa0_64 (e : Evidence) :
    review check_b3e14f148fa0_64 e = outcome check_b3e14f148fa0_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_64.context = .yes ∧ e.party check_b3e14f148fa0_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_64.action = .yes ∧ qualification check_b3e14f148fa0_64 e = .yes :=
  review_iff check_b3e14f148fa0_64 e
example : tests check_b3e14f148fa0_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十三条（节选）　非药品广告不得有涉及药品的内容。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5fa8420741b_23 : Rule :=
  ⟨"非药品广告", "本分句依上下文确定的适用主体", "", "有涉及药品的内容", .ban⟩
theorem rule_e5fa8420741b_23 (e : Evidence) :
    review check_e5fa8420741b_23 e = outcome check_e5fa8420741b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_23.context = .yes ∧ e.party check_e5fa8420741b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_23.action = .yes ∧ qualification check_e5fa8420741b_23 e = .yes :=
  review_iff check_e5fa8420741b_23 e
example : tests check_e5fa8420741b_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十五条（节选）　禁止弄虚作假，骗取见义勇为称号和相关待遇。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e08a8f891a9_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "弄虚作假，骗取见义勇为称号和相关待遇", .ban⟩
theorem rule_0e08a8f891a9_15 (e : Evidence) :
    review check_0e08a8f891a9_15 e = outcome check_0e08a8f891a9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e08a8f891a9_15.context = .yes ∧ e.party check_0e08a8f891a9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e08a8f891a9_15.action = .yes ∧ qualification check_0e08a8f891a9_15 e = .yes :=
  review_iff check_0e08a8f891a9_15 e
example : tests check_0e08a8f891a9_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第七条（节选）　有关部门应当依法受理，为举报单位和个人保密，并按照有关规定对举报有功人员予以奖励。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd437c1825a7_7 : Rule :=
  ⟨"本条适用范围与共同条件", "有关部门", "", "依法受理，为举报单位和个人保密，并按照有关规定对举报有功人员予以奖励", .duty⟩
theorem rule_cd437c1825a7_7 (e : Evidence) :
    review check_cd437c1825a7_7 e = outcome check_cd437c1825a7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd437c1825a7_7.context = .yes ∧ e.party check_cd437c1825a7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd437c1825a7_7.action = .yes ∧ qualification check_cd437c1825a7_7 e = .yes :=
  review_iff check_cd437c1825a7_7 e
example : tests check_cd437c1825a7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十四条（节选）　通过桥梁、渡口、隧道时，有关单位应当优先放行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e6384622f691_24 : Rule :=
  ⟨"通过桥梁、渡口、隧道时", "有关单位", "", "优先放行", .duty⟩
theorem rule_e6384622f691_24 (e : Evidence) :
    review check_e6384622f691_24 e = outcome check_e6384622f691_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_24.context = .yes ∧ e.party check_e6384622f691_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_24.action = .yes ∧ qualification check_e6384622f691_24 e = .yes :=
  review_iff check_e6384622f691_24 e
example : tests check_e6384622f691_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第三十一条（节选）　销售特殊食品的，应当设置专柜或者专区，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_715ec9a2c2e1_31 : Rule :=
  ⟨"销售特殊食品的，", "本分句依上下文确定的适用主体", "", "设置专柜或者专区", .duty⟩
theorem rule_715ec9a2c2e1_31 (e : Evidence) :
    review check_715ec9a2c2e1_31 e = outcome check_715ec9a2c2e1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_715ec9a2c2e1_31.context = .yes ∧ e.party check_715ec9a2c2e1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_715ec9a2c2e1_31.action = .yes ∧ qualification check_715ec9a2c2e1_31 e = .yes :=
  review_iff check_715ec9a2c2e1_31 e
example : tests check_715ec9a2c2e1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
