import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十条（节选）　应当及时收集濒临失传的传统地方戏剧代表性剧目、演艺技艺、制作技艺等有关资料和实物，
及时办理
-/
def check_16727c12d46f_10 : Rule := ⟨.time, "", "及时", "收集濒临失传的传统地方戏剧代表性剧目、演艺技艺、制作技艺等有关资料和实物"⟩
theorem rule_16727c12d46f_10 (e : Evidence) :
    review check_16727c12d46f_10 e = .complete ↔ fulfilled check_16727c12d46f_10 e :=
  complete_iff check_16727c12d46f_10 e
example : tests check_16727c12d46f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三十一条（节选）　热用户负责管理维护的供热设施发生故障，热用户应当立即采取应急措施，
立即办理
-/
def check_f0c5a083d1f8_31 : Rule := ⟨.time, "热用户负责管理维护的供热设施发生故障，热用户", "立即", "采取应急措施"⟩
theorem rule_f0c5a083d1f8_31 (e : Evidence) :
    review check_f0c5a083d1f8_31 e = .complete ↔ fulfilled check_f0c5a083d1f8_31 e :=
  complete_iff check_f0c5a083d1f8_31 e
example : tests check_f0c5a083d1f8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十七条（节选）　在运营期限内，因运营企业自身原因导致运营线路不能正常经营的，市、县级人民政府交通运输主管部门应当及时采取指定临时运营企业、调配车辆或者收回城市公共交通线路运营权等措施，
及时办理
-/
def check_ff77a28c0f33_17 : Rule := ⟨.time, "在运营期限内，因运营企业自身原因导致运营线路不能正常经营的，市、县级人民政府交通运输主管部门", "及时", "采取指定临时运营企业、调配车辆或者收回城市公共交通线路运营权等措施"⟩
theorem rule_ff77a28c0f33_17 (e : Evidence) :
    review check_ff77a28c0f33_17 e = .complete ↔ fulfilled check_ff77a28c0f33_17 e :=
  complete_iff check_ff77a28c0f33_17 e
example : tests check_ff77a28c0f33_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第三十六条（节选）　市、县级人民政府交通运输主管部门应当会同有关部门制定城市公共交通突发事件应急预案，
会同办理
-/
def check_ff77a28c0f33_36 : Rule := ⟨.joint, "市、县级人民政府交通运输主管部门", "会同有关部门", "制定城市公共交通突发事件应急预案"⟩
theorem rule_ff77a28c0f33_36 (e : Evidence) :
    review check_ff77a28c0f33_36 e = .complete ↔ fulfilled check_ff77a28c0f33_36 e :=
  complete_iff check_ff77a28c0f33_36 e
example : tests check_ff77a28c0f33_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十五条（节选）　门店招牌和标识应当及时清洗、粉饰、更换。
及时办理
-/
def check_2b7615f24642_35 : Rule := ⟨.time, "门店招牌和标识", "及时", "清洗、粉饰、更换"⟩
theorem rule_2b7615f24642_35 (e : Evidence) :
    review check_2b7615f24642_35 e = .complete ↔ fulfilled check_2b7615f24642_35 e :=
  complete_iff check_2b7615f24642_35 e
example : tests check_2b7615f24642_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十九条（节选）　城市市容和环境卫生责任人对责任区内的积雪，应当及时组织人员清扫和铲除干净。
及时办理
-/
def check_2b7615f24642_49 : Rule := ⟨.time, "城市市容和环境卫生责任人对责任区内的积雪，", "及时", "组织人员清扫和铲除干净"⟩
theorem rule_2b7615f24642_49 (e : Evidence) :
    review check_2b7615f24642_49 e = .complete ↔ fulfilled check_2b7615f24642_49 e :=
  complete_iff check_2b7615f24642_49 e
example : tests check_2b7615f24642_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第八条（节选）　市住房城乡建设部门、县级人民政府确定的城市更新主管部门应当会同有关部门设立由规划、房屋、土地、产业、建筑、交通、生态环境、城市安全、文史、社会、经济和法律等方面专家组成的城市更新专家委员会，
会同办理
-/
def check_6e7ba13f4f1d_8 : Rule := ⟨.joint, "市住房城乡建设部门、县级人民政府确定的城市更新主管部门", "会同有关部门", "设立由规划、房屋、土地、产业、建筑、交通、生态环境、城市安全、文史、社会、经济和法律等方面专家组成的城市更新专家委员会"⟩
theorem rule_6e7ba13f4f1d_8 (e : Evidence) :
    review check_6e7ba13f4f1d_8 e = .complete ↔ fulfilled check_6e7ba13f4f1d_8 e :=
  complete_iff check_6e7ba13f4f1d_8 e
example : tests check_6e7ba13f4f1d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十六条（节选）　完善城市功能、加强城市基础设施建设改造的，应当及时排查有关基础设施风险隐患，
及时办理
-/
def check_6e7ba13f4f1d_26 : Rule := ⟨.time, "完善城市功能、加强城市基础设施建设改造的，", "及时", "排查有关基础设施风险隐患"⟩
theorem rule_6e7ba13f4f1d_26 (e : Evidence) :
    review check_6e7ba13f4f1d_26 e = .complete ↔ fulfilled check_6e7ba13f4f1d_26 e :=
  complete_iff check_6e7ba13f4f1d_26 e
example : tests check_6e7ba13f4f1d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第二十条（节选）　生态环境主管部门应当会同相关部门制定生产调控方案，
会同办理
-/
def check_fe6e45bc579f_20 : Rule := ⟨.joint, "生态环境主管部门", "会同相关部门", "制定生产调控方案"⟩
theorem rule_fe6e45bc579f_20 (e : Evidence) :
    review check_fe6e45bc579f_20 e = .complete ↔ fulfilled check_fe6e45bc579f_20 e :=
  complete_iff check_fe6e45bc579f_20 e
example : tests check_fe6e45bc579f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十一条（节选）　各有关单位在接到妇女遭受家庭暴力、虐待、遗弃等侵害的投诉后，应当及时制止、调解和依法处理，
及时办理
-/
def check_b5fa0ed35a9c_21 : Rule := ⟨.time, "各有关单位在接到妇女遭受家庭暴力、虐待、遗弃等侵害的投诉后，", "及时", "制止、调解和依法处理"⟩
theorem rule_b5fa0ed35a9c_21 (e : Evidence) :
    review check_b5fa0ed35a9c_21 e = .complete ↔ fulfilled check_b5fa0ed35a9c_21 e :=
  complete_iff check_b5fa0ed35a9c_21 e
example : tests check_b5fa0ed35a9c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第十五条（节选）　教育行政部门和学校主管部门应当定期对校舍、相关设施进行安全检查，
周期办理
-/
def check_a968ed3179a0_15 : Rule := ⟨.period, "教育行政部门和学校主管部门", "定期", "对校舍、相关设施进行安全检查"⟩
theorem rule_a968ed3179a0_15 (e : Evidence) :
    review check_a968ed3179a0_15 e = .complete ↔ fulfilled check_a968ed3179a0_15 e :=
  complete_iff check_a968ed3179a0_15 e
example : tests check_a968ed3179a0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十七条（节选）　学校主管部门和事故主管部门接到报告后，应当立即赶到事故现场，
立即办理
-/
def check_a968ed3179a0_37 : Rule := ⟨.time, "学校主管部门和事故主管部门接到报告后，", "立即", "赶到事故现场"⟩
theorem rule_a968ed3179a0_37 (e : Evidence) :
    review check_a968ed3179a0_37 e = .complete ↔ fulfilled check_a968ed3179a0_37 e :=
  complete_iff check_a968ed3179a0_37 e
example : tests check_a968ed3179a0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十三条（节选）　对不属于本部门职责范围内的投诉，应当及时告知居住证申请人、持有人向有管辖权的部门申诉或者控告。
及时办理
-/
def check_6a37607592b5_23 : Rule := ⟨.time, "对不属于本部门职责范围内的投诉，", "及时", "告知居住证申请人、持有人向有管辖权的部门申诉或者控告"⟩
theorem rule_6a37607592b5_23 (e : Evidence) :
    review check_6a37607592b5_23 e = .complete ↔ fulfilled check_6a37607592b5_23 e :=
  complete_iff check_6a37607592b5_23 e
example : tests check_6a37607592b5_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三十九条（节选）　施工中，造成市政设施或者依附于市政设施设置的管线、杆线损坏的，施工单位应当及时通知市政设施管理单位和管线、杆线产权单位，
及时办理
-/
def check_5357dddde63f_39 : Rule := ⟨.time, "施工中，造成市政设施或者依附于市政设施设置的管线、杆线损坏的，施工单位", "及时", "通知市政设施管理单位和管线、杆线产权单位"⟩
theorem rule_5357dddde63f_39 (e : Evidence) :
    review check_5357dddde63f_39 e = .complete ↔ fulfilled check_5357dddde63f_39 e :=
  complete_iff check_5357dddde63f_39 e
example : tests check_5357dddde63f_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十七条（节选）　在工农业生产和基本建设工程中，发现文物或者古墓葬，应当立即停工或者局部停工，
立即办理
-/
def check_57bc783eebab_17 : Rule := ⟨.time, "在工农业生产和基本建设工程中，发现文物或者古墓葬，", "立即", "停工或者局部停工"⟩
theorem rule_57bc783eebab_17 (e : Evidence) :
    review check_57bc783eebab_17 e = .complete ↔ fulfilled check_57bc783eebab_17 e :=
  complete_iff check_57bc783eebab_17 e
example : tests check_57bc783eebab_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十七条（节选）　气象主管机构所属的气象台（站）应当及时发布气象灾害监测预报信息。
及时办理
-/
def check_f1b305a135e4_17 : Rule := ⟨.time, "气象主管机构所属的气象台（站）", "及时", "发布气象灾害监测预报信息"⟩
theorem rule_f1b305a135e4_17 (e : Evidence) :
    review check_f1b305a135e4_17 e = .complete ↔ fulfilled check_f1b305a135e4_17 e :=
  complete_iff check_f1b305a135e4_17 e
example : tests check_f1b305a135e4_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十四条（节选）　气象灾害应急预案启动后，对可能造成人员伤亡或者重大财产损失的区域，市、县级人民政府应当及时划定气象灾害危险区，
及时办理
-/
def check_f1b305a135e4_24 : Rule := ⟨.time, "气象灾害应急预案启动后，对可能造成人员伤亡或者重大财产损失的区域，市、县级人民政府", "及时", "划定气象灾害危险区"⟩
theorem rule_f1b305a135e4_24 (e : Evidence) :
    review check_f1b305a135e4_24 e = .complete ↔ fulfilled check_f1b305a135e4_24 e :=
  complete_iff check_f1b305a135e4_24 e
example : tests check_f1b305a135e4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十一条（节选）　市人民政府农业、林业行政主管部门应当会同有关部门制定农林节水规划、计划，
会同办理
-/
def check_f0d16e0372f3_21 : Rule := ⟨.joint, "市人民政府农业、林业行政主管部门", "会同有关部门", "制定农林节水规划、计划"⟩
theorem rule_f0d16e0372f3_21 (e : Evidence) :
    review check_f0d16e0372f3_21 e = .complete ↔ fulfilled check_f0d16e0372f3_21 e :=
  complete_iff check_f0d16e0372f3_21 e
example : tests check_f0d16e0372f3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十三条（节选）　市和县（市、区）人民政府环境保护主管部门应当会同同级有关部门编制水污染事故的应急预案，
会同办理
-/
def check_f0d16e0372f3_33 : Rule := ⟨.joint, "市和县（市、区）人民政府环境保护主管部门", "会同同级有关部门", "编制水污染事故的应急预案"⟩
theorem rule_f0d16e0372f3_33 (e : Evidence) :
    review check_f0d16e0372f3_33 e = .complete ↔ fulfilled check_f0d16e0372f3_33 e :=
  complete_iff check_f0d16e0372f3_33 e
example : tests check_f0d16e0372f3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第十一条（节选）　烈士纪念设施应当免费向社会开放,供公众瞻仰、悼念烈士，
免费办理
-/
def check_25cd46befd3f_11 : Rule := ⟨.free, "烈士纪念设施", "免费", "向社会开放,供公众瞻仰、悼念烈士"⟩
theorem rule_25cd46befd3f_11 (e : Evidence) :
    review check_25cd46befd3f_11 e = .complete ↔ fulfilled check_25cd46befd3f_11 e :=
  complete_iff check_25cd46befd3f_11 e
example : tests check_25cd46befd3f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第十五条（节选）　燃气供应严重短缺、供应中断等突发事件发生后，市、县级人民政府应当及时采取动用储备、紧急调度等应急措施，
及时办理
-/
def check_d2e797ab5d2c_15 : Rule := ⟨.time, "燃气供应严重短缺、供应中断等突发事件发生后，市、县级人民政府", "及时", "采取动用储备、紧急调度等应急措施"⟩
theorem rule_d2e797ab5d2c_15 (e : Evidence) :
    review check_d2e797ab5d2c_15 e = .complete ↔ fulfilled check_d2e797ab5d2c_15 e :=
  complete_iff check_d2e797ab5d2c_15 e
example : tests check_d2e797ab5d2c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第二十八条（节选）　燃气计量装置出现故障，燃气经营者应当及时维修或者更换。
及时办理
-/
def check_d2e797ab5d2c_28 : Rule := ⟨.time, "燃气计量装置出现故障，燃气经营者", "及时", "维修或者更换"⟩
theorem rule_d2e797ab5d2c_28 (e : Evidence) :
    review check_d2e797ab5d2c_28 e = .complete ↔ fulfilled check_d2e797ab5d2c_28 e :=
  complete_iff check_d2e797ab5d2c_28 e
example : tests check_d2e797ab5d2c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四十二条（节选）　新建、改建、扩建燃气建设项目应当按照国家有关规定进行安全评价。
依指定依据办理
-/
def check_d2e797ab5d2c_42 : Rule := ⟨.basis, "新建、改建、扩建燃气建设项目", "按照国家有关规定", "进行安全评价"⟩
theorem rule_d2e797ab5d2c_42 (e : Evidence) :
    review check_d2e797ab5d2c_42 e = .complete ↔ fulfilled check_d2e797ab5d2c_42 e :=
  complete_iff check_d2e797ab5d2c_42 e
example : tests check_d2e797ab5d2c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四十七条（节选）　燃气安全事故发生后，燃气经营者应当立即启动本单位燃气安全事故应急方案，
立即办理
-/
def check_d2e797ab5d2c_47 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营者", "立即", "启动本单位燃气安全事故应急方案"⟩
theorem rule_d2e797ab5d2c_47 (e : Evidence) :
    review check_d2e797ab5d2c_47 e = .complete ↔ fulfilled check_d2e797ab5d2c_47 e :=
  complete_iff check_d2e797ab5d2c_47 e
example : tests check_d2e797ab5d2c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十五条（节选）　市、县级人民政府或者爱卫会对在爱国卫生工作中作出突出贡献的单位和个人，应当按照国家有关规定予以表彰奖励。
依指定依据办理
-/
def check_6106e8ddad70_25 : Rule := ⟨.basis, "市、县级人民政府或者爱卫会对在爱国卫生工作中作出突出贡献的单位和个人，", "按照国家有关规定", "予以表彰奖励"⟩
theorem rule_6106e8ddad70_25 (e : Evidence) :
    review check_6106e8ddad70_25 e = .complete ↔ fulfilled check_6106e8ddad70_25 e :=
  complete_iff check_6106e8ddad70_25 e
example : tests check_6106e8ddad70_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四十一条（节选）　市、县级特种设备安全监督管理部门接到电梯事故报告，应当立即赶赴现场，
立即办理
-/
def check_27b225a0a9f6_41 : Rule := ⟨.time, "市、县级特种设备安全监督管理部门接到电梯事故报告，", "立即", "赶赴现场"⟩
theorem rule_27b225a0a9f6_41 (e : Evidence) :
    review check_27b225a0a9f6_41 e = .complete ↔ fulfilled check_27b225a0a9f6_41 e :=
  complete_iff check_27b225a0a9f6_41 e
example : tests check_27b225a0a9f6_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十四条（节选）　行政部门和群团组织在办理公务过程中发现见义勇为行为，应当及时向承担平安建设职能的领导机构通报。
及时办理
-/
def check_4c1e339b97ca_14 : Rule := ⟨.time, "行政部门和群团组织在办理公务过程中发现见义勇为行为，", "及时", "向承担平安建设职能的领导机构通报"⟩
theorem rule_4c1e339b97ca_14 (e : Evidence) :
    review check_4c1e339b97ca_14 e = .complete ↔ fulfilled check_4c1e339b97ca_14 e :=
  complete_iff check_4c1e339b97ca_14 e
example : tests check_4c1e339b97ca_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十五条（节选）　市、县级人民政府应当每年定期开展对见义勇为人员的褒扬奖励工作；
逐年办理
-/
def check_4c1e339b97ca_15 : Rule := ⟨.period, "市、县级人民政府", "每年", "定期开展对见义勇为人员的褒扬奖励工作"⟩
theorem rule_4c1e339b97ca_15 (e : Evidence) :
    review check_4c1e339b97ca_15 e = .complete ↔ fulfilled check_4c1e339b97ca_15 e :=
  complete_iff check_4c1e339b97ca_15 e
example : tests check_4c1e339b97ca_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十七条（节选）　预防单位对职工群众的建设、批评和意见，应当及时研究办理并予以答复。
及时办理
-/
def check_a6cfcb8bb40d_17 : Rule := ⟨.time, "预防单位对职工群众的建设、批评和意见，", "及时", "研究办理并予以答复"⟩
theorem rule_a6cfcb8bb40d_17 (e : Evidence) :
    review check_a6cfcb8bb40d_17 e = .complete ↔ fulfilled check_a6cfcb8bb40d_17 e :=
  complete_iff check_a6cfcb8bb40d_17 e
example : tests check_a6cfcb8bb40d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
