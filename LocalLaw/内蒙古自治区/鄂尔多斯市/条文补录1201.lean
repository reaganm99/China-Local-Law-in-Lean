import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十二条（节选）　提案人应当按时向常务委员会提出法规案。
按时办理
-/
def check_9a8ce6c14dde_12 : Rule := ⟨.time, "提案人", "按时", "向常务委员会提出法规案"⟩
theorem rule_9a8ce6c14dde_12 (e : Evidence) :
    review check_9a8ce6c14dde_12 e = .complete ↔ fulfilled check_9a8ce6c14dde_12 e :=
  complete_iff check_9a8ce6c14dde_12 e
example : tests check_9a8ce6c14dde_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第五条（节选）　市、旗区人民政府应当向社会公布管理区的具体范围。
社会公开
-/
def check_aa6199ec458d_5 : Rule := ⟨.publicNotice, "市、旗区人民政府", "向社会", "公布管理区的具体范围"⟩
theorem rule_aa6199ec458d_5 (e : Evidence) :
    review check_aa6199ec458d_5 e = .complete ↔ fulfilled check_aa6199ec458d_5 e :=
  complete_iff check_aa6199ec458d_5 e
example : tests check_aa6199ec458d_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人应当立即将伤者送至医疗卫生机构诊治，
立即办理
-/
def check_aa6199ec458d_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将伤者送至医疗卫生机构诊治"⟩
theorem rule_aa6199ec458d_26 (e : Evidence) :
    review check_aa6199ec458d_26 e = .complete ↔ fulfilled check_aa6199ec458d_26 e :=
  complete_iff check_aa6199ec458d_26 e
example : tests check_aa6199ec458d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十七条（节选）　市、旗区人民政府财政、审计部门应当按照有关规定对政府举办或者接受政府补贴的养老机构、居家社区养老服务组织的资金使用情况进行监督。
依指定依据办理
-/
def check_9f28d338bd12_57 : Rule := ⟨.basis, "市、旗区人民政府财政、审计部门", "按照有关规定", "对政府举办或者接受政府补贴的养老机构、居家社区养老服务组织的资金使用情况进行监督"⟩
theorem rule_9f28d338bd12_57 (e : Evidence) :
    review check_9f28d338bd12_57 e = .complete ↔ fulfilled check_9f28d338bd12_57 e :=
  complete_iff check_9f28d338bd12_57 e
example : tests check_9f28d338bd12_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十四条（节选）　嘎查村民委员会、社区居民委员会应当定期组织灭鼠、灭蚊、灭蝇、灭蟑活动，
周期办理
-/
def check_1a31f5ffe9b1_44 : Rule := ⟨.period, "嘎查村民委员会、社区居民委员会", "定期", "组织灭鼠、灭蚊、灭蝇、灭蟑活动"⟩
theorem rule_1a31f5ffe9b1_44 (e : Evidence) :
    review check_1a31f5ffe9b1_44 e = .complete ↔ fulfilled check_1a31f5ffe9b1_44 e :=
  complete_iff check_1a31f5ffe9b1_44 e
example : tests check_1a31f5ffe9b1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第四十二条（节选）　发生危险化学品事故后，市、旗区人民政府应当立即组织应急管理、生态环境、卫生健康、交通运输等部门和公安机关，
立即办理
-/
def check_7a0f5ab5fc11_42 : Rule := ⟨.time, "发生危险化学品事故后，市、旗区人民政府", "立即", "组织应急管理、生态环境、卫生健康、交通运输等部门和公安机关"⟩
theorem rule_7a0f5ab5fc11_42 (e : Evidence) :
    review check_7a0f5ab5fc11_42 e = .complete ↔ fulfilled check_7a0f5ab5fc11_42 e :=
  complete_iff check_7a0f5ab5fc11_42 e
example : tests check_7a0f5ab5fc11_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第八条（节选）　国家机关、人民团体、企业事业单位、社会组织应当按照有关规定组织本单位人员履行植树或者其他绿化义务。
依指定依据办理
-/
def check_0e45be31b32d_8 : Rule := ⟨.basis, "国家机关、人民团体、企业事业单位、社会组织", "按照有关规定", "组织本单位人员履行植树或者其他绿化义务"⟩
theorem rule_0e45be31b32d_8 (e : Evidence) :
    review check_0e45be31b32d_8 e = .complete ↔ fulfilled check_0e45be31b32d_8 e :=
  complete_iff check_0e45be31b32d_8 e
example : tests check_0e45be31b32d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十条（节选）　市、旗区人民政府城市园林绿化主管部门应当会同自然资源主管部门组织编制本行政区域绿地系统规划，
会同办理
-/
def check_0e45be31b32d_10 : Rule := ⟨.joint, "市、旗区人民政府城市园林绿化主管部门", "会同自然资源主管部门", "组织编制本行政区域绿地系统规划"⟩
theorem rule_0e45be31b32d_10 (e : Evidence) :
    review check_0e45be31b32d_10 e = .complete ↔ fulfilled check_0e45be31b32d_10 e :=
  complete_iff check_0e45be31b32d_10 e
example : tests check_0e45be31b32d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十一条（节选）　市、旗区人民政府自然资源主管部门应当会同城市园林绿化主管部门根据绿地系统规划、控制性详细规划和城市园林绿化现状，
会同办理
-/
def check_0e45be31b32d_11 : Rule := ⟨.joint, "市、旗区人民政府自然资源主管部门", "会同城市园林绿化主管部门", "根据绿地系统规划、控制性详细规划和城市园林绿化现状"⟩
theorem rule_0e45be31b32d_11 (e : Evidence) :
    review check_0e45be31b32d_11 e = .complete ↔ fulfilled check_0e45be31b32d_11 e :=
  complete_iff check_0e45be31b32d_11 e
example : tests check_0e45be31b32d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十条（节选）　生态环境主管部门应当会同能源、自然资源等主管部门开展联合执法行动。
会同办理
-/
def check_b092dfed780c_20 : Rule := ⟨.joint, "生态环境主管部门", "会同能源、自然资源等主管部门", "开展联合执法行动"⟩
theorem rule_b092dfed780c_20 (e : Evidence) :
    review check_b092dfed780c_20 e = .complete ↔ fulfilled check_b092dfed780c_20 e :=
  complete_iff check_b092dfed780c_20 e
example : tests check_b092dfed780c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十四条（节选）　气象部门发布大风、沙尘、霾等气象预警信息时，矿山企业应当及时启动应急预案，
及时办理
-/
def check_b092dfed780c_24 : Rule := ⟨.time, "气象部门发布大风、沙尘、霾等气象预警信息时，矿山企业", "及时", "启动应急预案"⟩
theorem rule_b092dfed780c_24 (e : Evidence) :
    review check_b092dfed780c_24 e = .complete ↔ fulfilled check_b092dfed780c_24 e :=
  complete_iff check_b092dfed780c_24 e
example : tests check_b092dfed780c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第八条（节选）　市、旗区人民政府对在居民住宅区火灾预防和扑救、消防宣传培训教育、消防科技研究等工作中做出显著成绩的单位和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_15495d608bd7_8 : Rule := ⟨.basis, "市、旗区人民政府对在居民住宅区火灾预防和扑救、消防宣传培训教育、消防科技研究等工作中做出显著成绩的单位和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_15495d608bd7_8 (e : Evidence) :
    review check_15495d608bd7_8 e = .complete ↔ fulfilled check_15495d608bd7_8 e :=
  complete_iff check_15495d608bd7_8 e
example : tests check_15495d608bd7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十三条（节选）　地下车位（库）电动汽车充电设施产权人、管理人或者使用人应当定期对充电设施开展消防安全检查、维修保养、隐患排查，
周期办理
-/
def check_15495d608bd7_23 : Rule := ⟨.period, "地下车位（库）电动汽车充电设施产权人、管理人或者使用人", "定期", "对充电设施开展消防安全检查、维修保养、隐患排查"⟩
theorem rule_15495d608bd7_23 (e : Evidence) :
    review check_15495d608bd7_23 e = .complete ↔ fulfilled check_15495d608bd7_23 e :=
  complete_iff check_15495d608bd7_23 e
example : tests check_15495d608bd7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十条（节选）　接到报告的人民政府应当及时核实情况，
及时办理
-/
def check_15495d608bd7_30 : Rule := ⟨.time, "接到报告的人民政府", "及时", "核实情况"⟩
theorem rule_15495d608bd7_30 (e : Evidence) :
    review check_15495d608bd7_30 e = .complete ↔ fulfilled check_15495d608bd7_30 e :=
  complete_iff check_15495d608bd7_30 e
example : tests check_15495d608bd7_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十一条（节选）　负有消防安全管理职责的部门（机构）在监督检查中发现火灾隐患、消防违法行为需要由其他有关部门处理的，应当及时移送其他有关部门并记录备查，
及时办理
-/
def check_15495d608bd7_31 : Rule := ⟨.time, "负有消防安全管理职责的部门（机构）在监督检查中发现火灾隐患、消防违法行为需要由其他有关部门处理的，", "及时", "移送其他有关部门并记录备查"⟩
theorem rule_15495d608bd7_31 (e : Evidence) :
    review check_15495d608bd7_31 e = .complete ↔ fulfilled check_15495d608bd7_31 e :=
  complete_iff check_15495d608bd7_31 e
example : tests check_15495d608bd7_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十四条（节选）　市、旗区人民政府市场监督管理部门应当会同有关部门加强食品安全监督管理，
会同办理
-/
def check_3d709e33ad1e_24 : Rule := ⟨.joint, "市、旗区人民政府市场监督管理部门", "会同有关部门", "加强食品安全监督管理"⟩
theorem rule_3d709e33ad1e_24 (e : Evidence) :
    review check_3d709e33ad1e_24 e = .complete ↔ fulfilled check_3d709e33ad1e_24 e :=
  complete_iff check_3d709e33ad1e_24 e
example : tests check_3d709e33ad1e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十三条（节选）　对在平安建设工作中做出突出贡献的组织和个人，应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_3d709e33ad1e_43 : Rule := ⟨.basis, "对在平安建设工作中做出突出贡献的组织和个人，", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_3d709e33ad1e_43 (e : Evidence) :
    review check_3d709e33ad1e_43 e = .complete ↔ fulfilled check_3d709e33ad1e_43 e :=
  complete_iff check_3d709e33ad1e_43 e
example : tests check_3d709e33ad1e_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十六条（节选）　市、旗区人民政府应当按照国家有关规定建立健全12345政务服务便民热线，
依指定依据办理
-/
def check_6e673c210492_16 : Rule := ⟨.basis, "市、旗区人民政府", "按照国家有关规定", "建立健全12345政务服务便民热线"⟩
theorem rule_6e673c210492_16 (e : Evidence) :
    review check_6e673c210492_16 e = .complete ↔ fulfilled check_6e673c210492_16 e :=
  complete_iff check_6e673c210492_16 e
example : tests check_6e673c210492_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第四十三条（节选）　对窗口单位经办人员受到的投诉举报，应当及时核实情况，
及时办理
-/
def check_6e673c210492_43 : Rule := ⟨.time, "对窗口单位经办人员受到的投诉举报，", "及时", "核实情况"⟩
theorem rule_6e673c210492_43 (e : Evidence) :
    review check_6e673c210492_43 e = .complete ↔ fulfilled check_6e673c210492_43 e :=
  complete_iff check_6e673c210492_43 e
example : tests check_6e673c210492_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十六条（节选）　对成功挂牌、上市的民营经济组织应当按照有关规定给予奖励。
依指定依据办理
-/
def check_031a5ec38e46_16 : Rule := ⟨.basis, "对成功挂牌、上市的民营经济组织", "按照有关规定", "给予奖励"⟩
theorem rule_031a5ec38e46_16 (e : Evidence) :
    review check_031a5ec38e46_16 e = .complete ↔ fulfilled check_031a5ec38e46_16 e :=
  complete_iff check_031a5ec38e46_16 e
example : tests check_031a5ec38e46_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十五条（节选）　市、旗区人民政府应当定期组织对民营经济发展促进工作的监督检查。
周期办理
-/
def check_031a5ec38e46_25 : Rule := ⟨.period, "市、旗区人民政府", "定期", "组织对民营经济发展促进工作的监督检查"⟩
theorem rule_031a5ec38e46_25 (e : Evidence) :
    review check_031a5ec38e46_25 e = .complete ↔ fulfilled check_031a5ec38e46_25 e :=
  complete_iff check_031a5ec38e46_25 e
example : tests check_031a5ec38e46_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十条（节选）　市、旗区人民政府水行政主管部门应当及时更新用水统计调查基本单位名录库，
及时办理
-/
def check_50b22565abb8_30 : Rule := ⟨.time, "市、旗区人民政府水行政主管部门", "及时", "更新用水统计调查基本单位名录库"⟩
theorem rule_50b22565abb8_30 (e : Evidence) :
    review check_50b22565abb8_30 e = .complete ↔ fulfilled check_50b22565abb8_30 e :=
  complete_iff check_50b22565abb8_30 e
example : tests check_50b22565abb8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第七条（节选）　市、旗区人民政府住房和城乡建设部门应当会同自然资源、水行政、生态环境、林业和草原、城市管理综合执法等部门编制海绵城市专项规划，
会同办理
-/
def check_3c3d3079b2da_7 : Rule := ⟨.joint, "市、旗区人民政府住房和城乡建设部门", "会同自然资源、水行政、生态环境、林业和草原、城市管理综合执法等部门", "编制海绵城市专项规划"⟩
theorem rule_3c3d3079b2da_7 (e : Evidence) :
    review check_3c3d3079b2da_7 e = .complete ↔ fulfilled check_3c3d3079b2da_7 e :=
  complete_iff check_3c3d3079b2da_7 e
example : tests check_3c3d3079b2da_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第七条（节选）　市、旗区人民政府对在生态环境保护工作中做出显著成绩的单位和个人，应当按照国家、自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_acf0f3999ed2_7 : Rule := ⟨.basis, "市、旗区人民政府对在生态环境保护工作中做出显著成绩的单位和个人，", "按照国家、自治区有关规定", "给予表彰和奖励"⟩
theorem rule_acf0f3999ed2_7 (e : Evidence) :
    review check_acf0f3999ed2_7 e = .complete ↔ fulfilled check_acf0f3999ed2_7 e :=
  complete_iff check_acf0f3999ed2_7 e
example : tests check_acf0f3999ed2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第十条（节选）　市、旗区人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境保护状况和生态环境保护目标完成情况。
逐年办理
-/
def check_acf0f3999ed2_10 : Rule := ⟨.period, "市、旗区人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境保护状况和生态环境保护目标完成情况"⟩
theorem rule_acf0f3999ed2_10 (e : Evidence) :
    review check_acf0f3999ed2_10 e = .complete ↔ fulfilled check_acf0f3999ed2_10 e :=
  complete_iff check_acf0f3999ed2_10 e
example : tests check_acf0f3999ed2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十六条（节选）　石油、天然气开发单位应当定期对油气输送管线和储存设施进行巡查、检测、防护，
周期办理
-/
def check_acf0f3999ed2_26 : Rule := ⟨.period, "石油、天然气开发单位", "定期", "对油气输送管线和储存设施进行巡查、检测、防护"⟩
theorem rule_acf0f3999ed2_26 (e : Evidence) :
    review check_acf0f3999ed2_26 e = .complete ↔ fulfilled check_acf0f3999ed2_26 e :=
  complete_iff check_acf0f3999ed2_26 e
example : tests check_acf0f3999ed2_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十一条（节选）　无法有效排除故障或者发现存在事故隐患的，应当书面通知电梯使用管理单位暂停使用电梯，
书面方式
-/
def check_7071c553e9c2_21 : Rule := ⟨.written, "无法有效排除故障或者发现存在事故隐患的，", "书面", "通知电梯使用管理单位暂停使用电梯"⟩
theorem rule_7071c553e9c2_21 (e : Evidence) :
    review check_7071c553e9c2_21 e = .complete ↔ fulfilled check_7071c553e9c2_21 e :=
  complete_iff check_7071c553e9c2_21 e
example : tests check_7071c553e9c2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十九条（节选）　电梯发生困人故障后，使用管理单位应当立即启动应急专项预案，
立即办理
-/
def check_7071c553e9c2_39 : Rule := ⟨.time, "电梯发生困人故障后，使用管理单位", "立即", "启动应急专项预案"⟩
theorem rule_7071c553e9c2_39 (e : Evidence) :
    review check_7071c553e9c2_39 e = .complete ↔ fulfilled check_7071c553e9c2_39 e :=
  complete_iff check_7071c553e9c2_39 e
example : tests check_7071c553e9c2_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十五条（节选）　达到稳定状态的，应当及时采取回填平整、植被重建等综合治理措施进行治理，
及时办理
-/
def check_4a2dd4f781f3_25 : Rule := ⟨.time, "达到稳定状态的，", "及时", "采取回填平整、植被重建等综合治理措施进行治理"⟩
theorem rule_4a2dd4f781f3_25 (e : Evidence) :
    review check_4a2dd4f781f3_25 e = .complete ↔ fulfilled check_4a2dd4f781f3_25 e :=
  complete_iff check_4a2dd4f781f3_25 e
example : tests check_4a2dd4f781f3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
