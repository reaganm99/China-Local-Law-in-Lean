import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十六条（节选）　市、县（区）和乡（镇）人民政府应当每年对传统村落保护工作情况进行检查，
逐年办理
-/
def check_ef7065c37e97_36 : Rule := ⟨.period, "市、县（区）和乡（镇）人民政府", "每年", "对传统村落保护工作情况进行检查"⟩
theorem rule_ef7065c37e97_36 (e : Evidence) :
    review check_ef7065c37e97_36 e = .complete ↔ fulfilled check_ef7065c37e97_36 e :=
  complete_iff check_ef7065c37e97_36 e
example : tests check_ef7065c37e97_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十九条（节选）　经动态监测、年度评估认定，因保护工作不力造成传统村落资源破坏的，住房城乡建设主管部门应当及时提出警告。
及时办理
-/
def check_ef7065c37e97_39 : Rule := ⟨.time, "经动态监测、年度评估认定，因保护工作不力造成传统村落资源破坏的，住房城乡建设主管部门", "及时", "提出警告"⟩
theorem rule_ef7065c37e97_39 (e : Evidence) :
    review check_ef7065c37e97_39 e = .complete ↔ fulfilled check_ef7065c37e97_39 e :=
  complete_iff check_ef7065c37e97_39 e
example : tests check_ef7065c37e97_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第七条（节选）　市、县、区人民政府物业管理主管部门应当定期对街道办事处、乡镇人民政府、居（村）民委员会物业管理工作人员，
周期办理
-/
def check_f56bef3f9b7c_7 : Rule := ⟨.period, "市、县、区人民政府物业管理主管部门", "定期", "对街道办事处、乡镇人民政府、居（村）民委员会物业管理工作人员"⟩
theorem rule_f56bef3f9b7c_7 (e : Evidence) :
    review check_f56bef3f9b7c_7 e = .complete ↔ fulfilled check_f56bef3f9b7c_7 e :=
  complete_iff check_f56bef3f9b7c_7 e
example : tests check_f56bef3f9b7c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十二条（节选）　发现违反应急管理措施的行为，应当及时报有关部门依法处理。
及时办理
-/
def check_f56bef3f9b7c_32 : Rule := ⟨.time, "发现违反应急管理措施的行为，", "及时", "报有关部门依法处理"⟩
theorem rule_f56bef3f9b7c_32 (e : Evidence) :
    review check_f56bef3f9b7c_32 e = .complete ↔ fulfilled check_f56bef3f9b7c_32 e :=
  complete_iff check_f56bef3f9b7c_32 e
example : tests check_f56bef3f9b7c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十一条（节选）　公共停车场、专用停车场应当按照有关规定建设新能源汽车充电设施或者预留安装条件。
依指定依据办理
-/
def check_878f8b2750ab_11 : Rule := ⟨.basis, "公共停车场、专用停车场", "按照有关规定", "建设新能源汽车充电设施或者预留安装条件"⟩
theorem rule_878f8b2750ab_11 (e : Evidence) :
    review check_878f8b2750ab_11 e = .complete ↔ fulfilled check_878f8b2750ab_11 e :=
  complete_iff check_878f8b2750ab_11 e
example : tests check_878f8b2750ab_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十条（节选）　城市管理部门会同公安机关交通管理、交通运输部门和相关街道社区对道路停车泊位的设置和使用情况应当定期组织评估，
周期办理
-/
def check_878f8b2750ab_20 : Rule := ⟨.period, "城市管理部门会同公安机关交通管理、交通运输部门和相关街道社区对道路停车泊位的设置和使用情况", "定期", "组织评估"⟩
theorem rule_878f8b2750ab_20 (e : Evidence) :
    review check_878f8b2750ab_20 e = .complete ↔ fulfilled check_878f8b2750ab_20 e :=
  complete_iff check_878f8b2750ab_20 e
example : tests check_878f8b2750ab_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十一条（节选）　道路停车泊位被撤销的，停车泊位施划部门应当及时清除其标识、标线、标牌，
及时办理
-/
def check_878f8b2750ab_31 : Rule := ⟨.time, "道路停车泊位被撤销的，停车泊位施划部门", "及时", "清除其标识、标线、标牌"⟩
theorem rule_878f8b2750ab_31 (e : Evidence) :
    review check_878f8b2750ab_31 e = .complete ↔ fulfilled check_878f8b2750ab_31 e :=
  complete_iff check_878f8b2750ab_31 e
example : tests check_878f8b2750ab_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十六条（节选）　城市管理部门应当会同有关部门建立互联网租赁自行车经营监管机制，
会同办理
-/
def check_878f8b2750ab_36 : Rule := ⟨.joint, "城市管理部门", "会同有关部门", "建立互联网租赁自行车经营监管机制"⟩
theorem rule_878f8b2750ab_36 (e : Evidence) :
    review check_878f8b2750ab_36 e = .complete ↔ fulfilled check_878f8b2750ab_36 e :=
  complete_iff check_878f8b2750ab_36 e
example : tests check_878f8b2750ab_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十四条（节选）　城镇干线道路临街建筑外墙面应当定期清洗、粉刷。
周期办理
-/
def check_37343e54f7f2_14 : Rule := ⟨.period, "城镇干线道路临街建筑外墙面", "定期", "清洗、粉刷"⟩
theorem rule_37343e54f7f2_14 (e : Evidence) :
    review check_37343e54f7f2_14 e = .complete ↔ fulfilled check_37343e54f7f2_14 e :=
  complete_iff check_37343e54f7f2_14 e
example : tests check_37343e54f7f2_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十五条（节选）　主要街道和重点区域内的建筑物、构筑物和公共设施应当按照市、县（区）人民政府的规定设置景观灯光设施。
依指定依据办理
-/
def check_e96b4b3ef705_25 : Rule := ⟨.basis, "主要街道和重点区域内的建筑物、构筑物和公共设施", "按照市、县（区）人民政府的规定", "设置景观灯光设施"⟩
theorem rule_e96b4b3ef705_25 (e : Evidence) :
    review check_e96b4b3ef705_25 e = .complete ↔ fulfilled check_e96b4b3ef705_25 e :=
  complete_iff check_e96b4b3ef705_25 e
example : tests check_e96b4b3ef705_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第六条（节选）　市、县、区排水主管部门应当会同有关部门编制本行政区域排水规划，
会同办理
-/
def check_667813961dc9_6 : Rule := ⟨.joint, "市、县、区排水主管部门", "会同有关部门", "编制本行政区域排水规划"⟩
theorem rule_667813961dc9_6 (e : Evidence) :
    review check_667813961dc9_6 e = .complete ↔ fulfilled check_667813961dc9_6 e :=
  complete_iff check_667813961dc9_6 e
example : tests check_667813961dc9_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十五条（节选）　因建设或者其他特殊情况确需临时占用城市绿地的，应当按照有关规定办理临时占用手续。
依指定依据办理
-/
def check_413eaeab29a8_25 : Rule := ⟨.basis, "因建设或者其他特殊情况确需临时占用城市绿地的，", "按照有关规定", "办理临时占用手续"⟩
theorem rule_413eaeab29a8_25 (e : Evidence) :
    review check_413eaeab29a8_25 e = .complete ↔ fulfilled check_413eaeab29a8_25 e :=
  complete_iff check_413eaeab29a8_25 e
example : tests check_413eaeab29a8_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十八条（节选）　园林绿化管理单位应当及时处理可能妨碍城市道路交通安全设施正常使用的树木或者其他植物。
及时办理
-/
def check_946462194ae8_18 : Rule := ⟨.time, "园林绿化管理单位", "及时", "处理可能妨碍城市道路交通安全设施正常使用的树木或者其他植物"⟩
theorem rule_946462194ae8_18 (e : Evidence) :
    review check_946462194ae8_18 e = .complete ↔ fulfilled check_946462194ae8_18 e :=
  complete_iff check_946462194ae8_18 e
example : tests check_946462194ae8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十四条（节选）　市人民政府发展改革部门应当会同工业和信息化、生态环境等部门组织实施煤炭消费减量替代，
会同办理
-/
def check_ea33ca1693db_14 : Rule := ⟨.joint, "市人民政府发展改革部门", "会同工业和信息化、生态环境等部门", "组织实施煤炭消费减量替代"⟩
theorem rule_ea33ca1693db_14 (e : Evidence) :
    review check_ea33ca1693db_14 e = .complete ↔ fulfilled check_ea33ca1693db_14 e :=
  complete_iff check_ea33ca1693db_14 e
example : tests check_ea33ca1693db_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第十八条（节选）　政务服务管理部门应当会同有关部门按照减环节、减材料、减时限、减费用、减跑动、优流程的要求，
会同办理
-/
def check_1b4553b9c3f5_18 : Rule := ⟨.joint, "政务服务管理部门", "会同有关部门", "按照减环节、减材料、减时限、减费用、减跑动、优流程的要求"⟩
theorem rule_1b4553b9c3f5_18 (e : Evidence) :
    review check_1b4553b9c3f5_18 e = .complete ↔ fulfilled check_1b4553b9c3f5_18 e :=
  complete_iff check_1b4553b9c3f5_18 e
example : tests check_1b4553b9c3f5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十二条（节选）　市、县、区人民政府文化旅游主管部门应当会同人力资源社会保障、教育等部门制定民宿专业人才培养计划和政策，
会同办理
-/
def check_ab519164291f_12 : Rule := ⟨.joint, "市、县、区人民政府文化旅游主管部门", "会同人力资源社会保障、教育等部门", "制定民宿专业人才培养计划和政策"⟩
theorem rule_ab519164291f_12 (e : Evidence) :
    review check_ab519164291f_12 e = .complete ↔ fulfilled check_ab519164291f_12 e :=
  complete_iff check_ab519164291f_12 e
example : tests check_ab519164291f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十六条（节选）　采砂点开采出的河砂应当及时转运至储砂场进行储存，
及时办理
-/
def check_2438e3e147ed_26 : Rule := ⟨.time, "采砂点开采出的河砂", "及时", "转运至储砂场进行储存"⟩
theorem rule_2438e3e147ed_26 (e : Evidence) :
    review check_2438e3e147ed_26 e = .complete ↔ fulfilled check_2438e3e147ed_26 e :=
  complete_iff check_2438e3e147ed_26 e
example : tests check_2438e3e147ed_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第九条（节选）　市、县（区）人民政府应当按照有关规定对在红色资源保护方面做出突出贡献的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_9d14e8868137_9 : Rule := ⟨.basis, "市、县（区）人民政府", "按照有关规定", "对在红色资源保护方面做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_9d14e8868137_9 (e : Evidence) :
    review check_9d14e8868137_9 e = .complete ↔ fulfilled check_9d14e8868137_9 e :=
  complete_iff check_9d14e8868137_9 e
example : tests check_9d14e8868137_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十条（节选）　市、县（区）人民政府文化文物旅游主管部门应当定期会同宣传、党史研究、地方志、住房城乡建设、退役军人事务等部门开展红色资源普查和专项调查工作。
周期办理
-/
def check_9d14e8868137_10 : Rule := ⟨.period, "市、县（区）人民政府文化文物旅游主管部门", "定期", "会同宣传、党史研究、地方志、住房城乡建设、退役军人事务等部门开展红色资源普查和专项调查工作"⟩
theorem rule_9d14e8868137_10 (e : Evidence) :
    review check_9d14e8868137_10 e = .complete ↔ fulfilled check_9d14e8868137_10 e :=
  complete_iff check_9d14e8868137_10 e
example : tests check_9d14e8868137_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十二条（节选）　利用红色资源开展爱国主义教育和革命传统教育的，其陈列展示的主题、内容、史料以及讲解词应当按照相关规定报经审定，
依指定依据办理
-/
def check_9d14e8868137_32 : Rule := ⟨.basis, "利用红色资源开展爱国主义教育和革命传统教育的，其陈列展示的主题、内容、史料以及讲解词", "按照相关规定", "报经审定"⟩
theorem rule_9d14e8868137_32 (e : Evidence) :
    review check_9d14e8868137_32 e = .complete ↔ fulfilled check_9d14e8868137_32 e :=
  complete_iff check_9d14e8868137_32 e
example : tests check_9d14e8868137_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十八条（节选）　县人民政府生态环境主管部门应当定期对饮用水水源水质状况进行监测；
周期办理
-/
def check_d080b10cadfd_18 : Rule := ⟨.period, "县人民政府生态环境主管部门", "定期", "对饮用水水源水质状况进行监测"⟩
theorem rule_d080b10cadfd_18 (e : Evidence) :
    review check_d080b10cadfd_18 e = .complete ↔ fulfilled check_d080b10cadfd_18 e :=
  complete_iff check_d080b10cadfd_18 e
example : tests check_d080b10cadfd_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
