import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第二十条（节选）　市人大常委会应当每年向市人民代表大会报告讨论、决定重大事项的工作情况。
逐年办理
-/
def check_a7862a613140_20 : Rule := ⟨.period, "市人大常委会", "每年", "向市人民代表大会报告讨论、决定重大事项的工作情况"⟩
theorem rule_a7862a613140_20 (e : Evidence) :
    review check_a7862a613140_20 e = .complete ↔ fulfilled check_a7862a613140_20 e :=
  complete_iff check_a7862a613140_20 e
example : tests check_a7862a613140_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十五条（节选）　供水、供电、供气、供热、通信、排水与污水处理等公用企业，应当向社会公开服务标准、服务流程、办理时限、资费标准、投诉监督等信息，
社会公开
-/
def check_3f81740941e3_15 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、通信、排水与污水处理等公用企业，", "向社会", "公开服务标准、服务流程、办理时限、资费标准、投诉监督等信息"⟩
theorem rule_3f81740941e3_15 (e : Evidence) :
    review check_3f81740941e3_15 e = .complete ↔ fulfilled check_3f81740941e3_15 e :=
  complete_iff check_3f81740941e3_15 e
example : tests check_3f81740941e3_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十三条（节选）　市、区县人民政府应当按照国家有关规定组织实施市场主体强制退出制度，
依指定依据办理
-/
def check_3f81740941e3_23 : Rule := ⟨.basis, "市、区县人民政府", "按照国家有关规定", "组织实施市场主体强制退出制度"⟩
theorem rule_3f81740941e3_23 (e : Evidence) :
    review check_3f81740941e3_23 e = .complete ↔ fulfilled check_3f81740941e3_23 e :=
  complete_iff check_3f81740941e3_23 e
example : tests check_3f81740941e3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十条（节选）　市、区县人民政府及其有关部门应当按照国家规定建立健全以守信激励、失信惩戒为基础的信用监管机制，
依指定依据办理
-/
def check_3f81740941e3_40 : Rule := ⟨.basis, "市、区县人民政府及其有关部门", "按照国家规定", "建立健全以守信激励、失信惩戒为基础的信用监管机制"⟩
theorem rule_3f81740941e3_40 (e : Evidence) :
    review check_3f81740941e3_40 e = .complete ↔ fulfilled check_3f81740941e3_40 e :=
  complete_iff check_3f81740941e3_40 e
example : tests check_3f81740941e3_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第九条（节选）　赡养人对无经济收入或者收入低微的老年人，必须按时给付赡养费，
按时办理
-/
def check_a7c6648bb08a_9 : Rule := ⟨.time, "赡养人对无经济收入或者收入低微的老年人，", "按时", "给付赡养费"⟩
theorem rule_a7c6648bb08a_9 (e : Evidence) :
    review check_a7c6648bb08a_9 e = .complete ↔ fulfilled check_a7c6648bb08a_9 e :=
  complete_iff check_a7c6648bb08a_9 e
example : tests check_a7c6648bb08a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十四条（节选）　发展改革部门应当定期对停车服务收费标准进行评估，
周期办理
-/
def check_097c51d32d21_34 : Rule := ⟨.period, "发展改革部门", "定期", "对停车服务收费标准进行评估"⟩
theorem rule_097c51d32d21_34 (e : Evidence) :
    review check_097c51d32d21_34 e = .complete ↔ fulfilled check_097c51d32d21_34 e :=
  complete_iff check_097c51d32d21_34 e
example : tests check_097c51d32d21_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十八条（节选）　自然资源和规划、住房和城乡建设、公安机关交通管理等部门应当会同综合行政执法部门建立联动执法机制，
会同办理
-/
def check_097c51d32d21_38 : Rule := ⟨.joint, "自然资源和规划、住房和城乡建设、公安机关交通管理等部门", "会同综合行政执法部门", "建立联动执法机制"⟩
theorem rule_097c51d32d21_38 (e : Evidence) :
    review check_097c51d32d21_38 e = .complete ↔ fulfilled check_097c51d32d21_38 e :=
  complete_iff check_097c51d32d21_38 e
example : tests check_097c51d32d21_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十条（节选）　相关部门接到投诉和举报，应当及时受理并组织核查、处理。
及时办理
-/
def check_bf198918c95b_10 : Rule := ⟨.time, "相关部门接到投诉和举报，", "及时", "受理并组织核查、处理"⟩
theorem rule_bf198918c95b_10 (e : Evidence) :
    review check_bf198918c95b_10 e = .complete ↔ fulfilled check_bf198918c95b_10 e :=
  complete_iff check_bf198918c95b_10 e
example : tests check_bf198918c95b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十一条（节选）　市、县（区）城乡交通运输主管部门应当会同同级自然资源和规划、文物主管部门对历史城区、历史文化街区和传统风貌区现有路网结构的通行条件进行科学合理设计，
会同办理
-/
def check_bf198918c95b_41 : Rule := ⟨.joint, "市、县（区）城乡交通运输主管部门", "会同同级自然资源和规划、文物主管部门", "对历史城区、历史文化街区和传统风貌区现有路网结构的通行条件进行科学合理设计"⟩
theorem rule_bf198918c95b_41 (e : Evidence) :
    review check_bf198918c95b_41 e = .complete ↔ fulfilled check_bf198918c95b_41 e :=
  complete_iff check_bf198918c95b_41 e
example : tests check_bf198918c95b_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第七条（节选）　市名泉保护主管部门应当会同市自然资源和规划部门编制名泉保护总体规划和趵突泉泉群、珍珠泉泉群、黑虎泉泉群、五龙潭泉群、白泉泉群、涌泉泉群的保护详细规划，
会同办理
-/
def check_c423a8a4710f_7 : Rule := ⟨.joint, "市名泉保护主管部门", "会同市自然资源和规划部门", "编制名泉保护总体规划和趵突泉泉群、珍珠泉泉群、黑虎泉泉群、五龙潭泉群、白泉泉群、涌泉泉群的保护详细规划"⟩
theorem rule_c423a8a4710f_7 (e : Evidence) :
    review check_c423a8a4710f_7 e = .complete ↔ fulfilled check_c423a8a4710f_7 e :=
  complete_iff check_c423a8a4710f_7 e
example : tests check_c423a8a4710f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十五条（节选）　地名命名、更名和注销的申报人应当如实填写申报表，
如实提供
-/
def check_d29f06259dff_15 : Rule := ⟨.truthful, "地名命名、更名和注销的申报人", "如实", "填写申报表"⟩
theorem rule_d29f06259dff_15 (e : Evidence) :
    review check_d29f06259dff_15 e = .complete ↔ fulfilled check_d29f06259dff_15 e :=
  complete_iff check_d29f06259dff_15 e
example : tests check_d29f06259dff_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十七条（节选）　地方性法规公布后，公告、地方性法规文本以及草案的说明、审议结果报告等，应当及时在《济南市人民代表大会常务委员会公报》、济南人大门户网站和《济南日报》上刊载。
及时办理
-/
def check_c6e29f0666d5_47 : Rule := ⟨.time, "地方性法规公布后，公告、地方性法规文本以及草案的说明、审议结果报告等，", "及时", "在《济南市人民代表大会常务委员会公报》、济南人大门户网站和《济南日报》上刊载"⟩
theorem rule_c6e29f0666d5_47 (e : Evidence) :
    review check_c6e29f0666d5_47 e = .complete ↔ fulfilled check_c6e29f0666d5_47 e :=
  complete_iff check_c6e29f0666d5_47 e
example : tests check_c6e29f0666d5_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八条（节选）　依法批准的城乡规划和建设项目规划许可，组织编制机关和作出许可决定机关应当及时向社会公布，
及时办理
-/
def check_e171b07aa5df_8 : Rule := ⟨.time, "依法批准的城乡规划和建设项目规划许可，组织编制机关和作出许可决定机关", "及时", "向社会公布"⟩
theorem rule_e171b07aa5df_8 (e : Evidence) :
    review check_e171b07aa5df_8 e = .complete ↔ fulfilled check_e171b07aa5df_8 e :=
  complete_iff check_e171b07aa5df_8 e
example : tests check_e171b07aa5df_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十七条（节选）　市、县人民政府应当每年向本级人民代表大会常务委员会报告城乡规划的实施情况，
逐年办理
-/
def check_e171b07aa5df_77 : Rule := ⟨.period, "市、县人民政府", "每年", "向本级人民代表大会常务委员会报告城乡规划的实施情况"⟩
theorem rule_e171b07aa5df_77 (e : Evidence) :
    review check_e171b07aa5df_77 e = .complete ↔ fulfilled check_e171b07aa5df_77 e :=
  complete_iff check_e171b07aa5df_77 e
example : tests check_e171b07aa5df_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十条（节选）　供水主管部门应当定期对二次供水设施的运行管理情况进行监督检查；
周期办理
-/
def check_9af1d8333214_20 : Rule := ⟨.period, "供水主管部门", "定期", "对二次供水设施的运行管理情况进行监督检查"⟩
theorem rule_9af1d8333214_20 (e : Evidence) :
    review check_9af1d8333214_20 e = .complete ↔ fulfilled check_9af1d8333214_20 e :=
  complete_iff check_9af1d8333214_20 e
example : tests check_9af1d8333214_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十四条（节选）　生态环境主管部门和供水主管部门在城市饮用水水源发生突发性污染时，应当立即启动应急预案，
立即办理
-/
def check_9af1d8333214_24 : Rule := ⟨.time, "生态环境主管部门和供水主管部门在城市饮用水水源发生突发性污染时，", "立即", "启动应急预案"⟩
theorem rule_9af1d8333214_24 (e : Evidence) :
    review check_9af1d8333214_24 e = .complete ↔ fulfilled check_9af1d8333214_24 e :=
  complete_iff check_9af1d8333214_24 e
example : tests check_9af1d8333214_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十一条（节选）　建筑物的用地分界采用实体墙的，出现墙体损毁、剥落、污染的，应当及时修缮、维护或者清洁。
及时办理
-/
def check_62465ef20e47_21 : Rule := ⟨.time, "建筑物的用地分界采用实体墙的，出现墙体损毁、剥落、污染的，", "及时", "修缮、维护或者清洁"⟩
theorem rule_62465ef20e47_21 (e : Evidence) :
    review check_62465ef20e47_21 e = .complete ↔ fulfilled check_62465ef20e47_21 e :=
  complete_iff check_62465ef20e47_21 e
example : tests check_62465ef20e47_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十六条（节选）　城市道路两侧不符合城市容貌标准的供电、通信线杆等设施，供电、通信等单位应当及时改造或者迁移，
及时办理
-/
def check_62465ef20e47_26 : Rule := ⟨.time, "城市道路两侧不符合城市容貌标准的供电、通信线杆等设施，供电、通信等单位", "及时", "改造或者迁移"⟩
theorem rule_62465ef20e47_26 (e : Evidence) :
    review check_62465ef20e47_26 e = .complete ↔ fulfilled check_62465ef20e47_26 e :=
  complete_iff check_62465ef20e47_26 e
example : tests check_62465ef20e47_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十七条（节选）　对陈旧、破损的设施，应当及时清洗、维修或者更换。
及时办理
-/
def check_62465ef20e47_27 : Rule := ⟨.time, "对陈旧、破损的设施，", "及时", "清洗、维修或者更换"⟩
theorem rule_62465ef20e47_27 (e : Evidence) :
    review check_62465ef20e47_27 e = .complete ↔ fulfilled check_62465ef20e47_27 e :=
  complete_iff check_62465ef20e47_27 e
example : tests check_62465ef20e47_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十九条（节选）　陈旧、损坏的户外广告设施与标识应当及时修复、更新，
及时办理
-/
def check_62465ef20e47_49 : Rule := ⟨.time, "陈旧、损坏的户外广告设施与标识", "及时", "修复、更新"⟩
theorem rule_62465ef20e47_49 (e : Evidence) :
    review check_62465ef20e47_49 e = .complete ↔ fulfilled check_62465ef20e47_49 e :=
  complete_iff check_62465ef20e47_49 e
example : tests check_62465ef20e47_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五十五条（节选）　有关部门接到投诉、举报后应当及时调查处理。
及时办理
-/
def check_62465ef20e47_55 : Rule := ⟨.time, "有关部门接到投诉、举报后", "及时", "调查处理"⟩
theorem rule_62465ef20e47_55 (e : Evidence) :
    review check_62465ef20e47_55 e = .complete ↔ fulfilled check_62465ef20e47_55 e :=
  complete_iff check_62465ef20e47_55 e
example : tests check_62465ef20e47_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十五条（节选）　城市轨道交通建设工程完工后，城市轨道交通经营单位应当及时拆除和清理临时设施，
及时办理
-/
def check_43b306a64e48_25 : Rule := ⟨.time, "城市轨道交通建设工程完工后，城市轨道交通经营单位", "及时", "拆除和清理临时设施"⟩
theorem rule_43b306a64e48_25 (e : Evidence) :
    review check_43b306a64e48_25 e = .complete ↔ fulfilled check_43b306a64e48_25 e :=
  complete_iff check_43b306a64e48_25 e
example : tests check_43b306a64e48_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十六条（节选）　城市轨道交通建设工程应当按照有关规定进行验收、试运行和初期运营。
依指定依据办理
-/
def check_43b306a64e48_26 : Rule := ⟨.basis, "城市轨道交通建设工程", "按照有关规定", "进行验收、试运行和初期运营"⟩
theorem rule_43b306a64e48_26 (e : Evidence) :
    review check_43b306a64e48_26 e = .complete ↔ fulfilled check_43b306a64e48_26 e :=
  complete_iff check_43b306a64e48_26 e
example : tests check_43b306a64e48_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十二条（节选）　作业单位或者个人应当立即停止作业，
立即办理
-/
def check_43b306a64e48_32 : Rule := ⟨.time, "作业单位或者个人", "立即", "停止作业"⟩
theorem rule_43b306a64e48_32 (e : Evidence) :
    review check_43b306a64e48_32 e = .complete ↔ fulfilled check_43b306a64e48_32 e :=
  complete_iff check_43b306a64e48_32 e
example : tests check_43b306a64e48_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五十五条（节选）　城市轨道交通建设、运营发生突发事件，城市轨道交通经营单位应当立即启动应急预案，
立即办理
-/
def check_43b306a64e48_55 : Rule := ⟨.time, "城市轨道交通建设、运营发生突发事件，城市轨道交通经营单位", "立即", "启动应急预案"⟩
theorem rule_43b306a64e48_55 (e : Evidence) :
    review check_43b306a64e48_55 e = .complete ↔ fulfilled check_43b306a64e48_55 e :=
  complete_iff check_43b306a64e48_55 e
example : tests check_43b306a64e48_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第七条（节选）　发现井盖缺失、损毁，应当立即予以补装、更换；
立即办理
-/
def check_50cc0b53432a_7 : Rule := ⟨.time, "发现井盖缺失、损毁，", "立即", "予以补装、更换"⟩
theorem rule_50cc0b53432a_7 (e : Evidence) :
    review check_50cc0b53432a_7 e = .complete ↔ fulfilled check_50cc0b53432a_7 e :=
  complete_iff check_50cc0b53432a_7 e
example : tests check_50cc0b53432a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十条（节选）　县（市、区）人民政府应当每年组织安排享受本市城乡居民最低生活保障、达到法定结婚年龄、符合计划生育政策的妇女进行免费健康查体。
逐年办理
-/
def check_579dbfe4c4c3_20 : Rule := ⟨.period, "县（市、区）人民政府", "每年", "组织安排享受本市城乡居民最低生活保障、达到法定结婚年龄、符合计划生育政策的妇女进行免费健康查体"⟩
theorem rule_579dbfe4c4c3_20 (e : Evidence) :
    review check_579dbfe4c4c3_20 e = .complete ↔ fulfilled check_579dbfe4c4c3_20 e :=
  complete_iff check_579dbfe4c4c3_20 e
example : tests check_579dbfe4c4c3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十一条（节选）　对因自然因素或者开发建设遭到破损的山体以及存在地质灾害隐患的山体，应当及时修复治理，
及时办理
-/
def check_f1add642c296_21 : Rule := ⟨.time, "对因自然因素或者开发建设遭到破损的山体以及存在地质灾害隐患的山体，", "及时", "修复治理"⟩
theorem rule_f1add642c296_21 (e : Evidence) :
    review check_f1add642c296_21 e = .complete ↔ fulfilled check_f1add642c296_21 e :=
  complete_iff check_f1add642c296_21 e
example : tests check_f1add642c296_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十四条（节选）　各级人民政府及其有关部门，企业、事业单位、机关、社会团体和其他组织，应当每年度给工会一定的经费补助，
逐年办理
-/
def check_8565113714bb_34 : Rule := ⟨.period, "各级人民政府及其有关部门，企业、事业单位、机关、社会团体和其他组织，", "每年", "度给工会一定的经费补助"⟩
theorem rule_8565113714bb_34 (e : Evidence) :
    review check_8565113714bb_34 e = .complete ↔ fulfilled check_8565113714bb_34 e :=
  complete_iff check_8565113714bb_34 e
example : tests check_8565113714bb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十九条（节选）　对损坏、缺失的，应当及时维修、补缺，
及时办理
-/
def check_1d68ba7b3e30_19 : Rule := ⟨.time, "对损坏、缺失的，", "及时", "维修、补缺"⟩
theorem rule_1d68ba7b3e30_19 (e : Evidence) :
    review check_1d68ba7b3e30_19 e = .complete ↔ fulfilled check_1d68ba7b3e30_19 e :=
  complete_iff check_1d68ba7b3e30_19 e
example : tests check_1d68ba7b3e30_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十二条（节选）　市和县（市、区）志愿服务工作委员会应当向社会公告志愿服务组织的名称、住所、服务范围以及设立、变更、注销情况。
社会公开
-/
def check_11dc18d790f9_12 : Rule := ⟨.publicNotice, "市和县（市、区）志愿服务工作委员会", "向社会", "公告志愿服务组织的名称、住所、服务范围以及设立、变更、注销情况"⟩
theorem rule_11dc18d790f9_12 (e : Evidence) :
    review check_11dc18d790f9_12 e = .complete ↔ fulfilled check_11dc18d790f9_12 e :=
  complete_iff check_11dc18d790f9_12 e
example : tests check_11dc18d790f9_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十五条（节选）　志愿服务组织招募志愿者应当向社会公告招募人数、条件，
社会公开
-/
def check_11dc18d790f9_15 : Rule := ⟨.publicNotice, "志愿服务组织招募志愿者", "向社会", "公告招募人数、条件"⟩
theorem rule_11dc18d790f9_15 (e : Evidence) :
    review check_11dc18d790f9_15 e = .complete ↔ fulfilled check_11dc18d790f9_15 e :=
  complete_iff check_11dc18d790f9_15 e
example : tests check_11dc18d790f9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十八条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_d8558067ceb3_28 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_d8558067ceb3_28 (e : Evidence) :
    review check_d8558067ceb3_28 e = .complete ↔ fulfilled check_d8558067ceb3_28 e :=
  complete_iff check_d8558067ceb3_28 e
example : tests check_d8558067ceb3_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十八条（节选）　镇人民政府、街道办事处对发现的或者市民发现告知的流浪犬，应当及时进行控制和处置。
及时办理
-/
def check_d8558067ceb3_38 : Rule := ⟨.time, "镇人民政府、街道办事处对发现的或者市民发现告知的流浪犬，", "及时", "进行控制和处置"⟩
theorem rule_d8558067ceb3_38 (e : Evidence) :
    review check_d8558067ceb3_38 e = .complete ↔ fulfilled check_d8558067ceb3_38 e :=
  complete_iff check_d8558067ceb3_38 e
example : tests check_d8558067ceb3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十九条（节选）　不可移动文物丢失或者损毁，其使用人或者所有人应当立即向公安机关报案，
立即办理
-/
def check_6c4074b13540_19 : Rule := ⟨.time, "不可移动文物丢失或者损毁，其使用人或者所有人", "立即", "向公安机关报案"⟩
theorem rule_6c4074b13540_19 (e : Evidence) :
    review check_6c4074b13540_19 e = .complete ↔ fulfilled check_6c4074b13540_19 e :=
  complete_iff check_6c4074b13540_19 e
example : tests check_6c4074b13540_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十七条（节选）　考古发掘单位尚未移交的出土文物和依法保留的文物标本，持有人应当按照国有博物馆等文物收藏单位收藏文物的规定予以保护，
依指定依据办理
-/
def check_6c4074b13540_27 : Rule := ⟨.basis, "考古发掘单位尚未移交的出土文物和依法保留的文物标本，持有人", "按照国有博物馆等文物收藏单位收藏文物的规定", "予以保护"⟩
theorem rule_6c4074b13540_27 (e : Evidence) :
    review check_6c4074b13540_27 e = .complete ↔ fulfilled check_6c4074b13540_27 e :=
  complete_iff check_6c4074b13540_27 e
example : tests check_6c4074b13540_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十一条（节选）　公共博物馆、纪念馆、文化馆、科技馆等场馆和全国爱国主义教育示范基地以及城市休闲公园，应当按照国家有关规定向社会免费开放。
依指定依据办理
-/
def check_ea6bed7598ef_51 : Rule := ⟨.basis, "公共博物馆、纪念馆、文化馆、科技馆等场馆和全国爱国主义教育示范基地以及城市休闲公园，", "按照国家有关规定", "向社会免费开放"⟩
theorem rule_ea6bed7598ef_51 (e : Evidence) :
    review check_ea6bed7598ef_51 e = .complete ↔ fulfilled check_ea6bed7598ef_51 e :=
  complete_iff check_ea6bed7598ef_51 e
example : tests check_ea6bed7598ef_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十一条（节选）　市生态环境主管部门应当及时将各类标准和相关规定向社会公布。
及时办理
-/
def check_e93ddb2ef599_11 : Rule := ⟨.time, "市生态环境主管部门", "及时", "将各类标准和相关规定向社会公布"⟩
theorem rule_e93ddb2ef599_11 (e : Evidence) :
    review check_e93ddb2ef599_11 e = .complete ↔ fulfilled check_e93ddb2ef599_11 e :=
  complete_iff check_e93ddb2ef599_11 e
example : tests check_e93ddb2ef599_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十条（节选）　征用、占用林地的单位和个人，必须依照国务院有关规定缴纳森林植被恢复费。
依指定依据办理
-/
def check_600cb1eb0c98_10 : Rule := ⟨.basis, "征用、占用林地的单位和个人，", "依照国务院有关规定", "缴纳森林植被恢复费"⟩
theorem rule_600cb1eb0c98_10 (e : Evidence) :
    review check_600cb1eb0c98_10 e = .complete ↔ fulfilled check_600cb1eb0c98_10 e :=
  complete_iff check_600cb1eb0c98_10 e
example : tests check_600cb1eb0c98_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十五条（节选）　森林分布集中的乡（镇）、国有林场、乡村林场、森林公园、风景游览区，应当按照国家规定建立护林防火队伍，
依指定依据办理
-/
def check_600cb1eb0c98_15 : Rule := ⟨.basis, "森林分布集中的乡（镇）、国有林场、乡村林场、森林公园、风景游览区，", "按照国家规定", "建立护林防火队伍"⟩
theorem rule_600cb1eb0c98_15 (e : Evidence) :
    review check_600cb1eb0c98_15 e = .complete ↔ fulfilled check_600cb1eb0c98_15 e :=
  complete_iff check_600cb1eb0c98_15 e
example : tests check_600cb1eb0c98_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十八条（节选）　应急管理、水行政、自然资源和规划、生态环境、农业农村、住房城乡建设、城市管理、交通运输、园林和林业绿化、卫生健康、公安机关交通管理等部门应当会同气象主管机构建立联合会商、联防联控工作机制。
会同办理
-/
def check_556720ee47d8_28 : Rule := ⟨.joint, "应急管理、水行政、自然资源和规划、生态环境、农业农村、住房城乡建设、城市管理、交通运输、园林和林业绿化、卫生健康、公安机关交通管理等部门", "会同气象主管机构", "建立联合会商、联防联控工作机制"⟩
theorem rule_556720ee47d8_28 (e : Evidence) :
    review check_556720ee47d8_28 e = .complete ↔ fulfilled check_556720ee47d8_28 e :=
  complete_iff check_556720ee47d8_28 e
example : tests check_556720ee47d8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三十条（节选）　学校、医院、社区、工矿企业、建设工地等单位应当及时接收与传播气象灾害预警信息。
及时办理
-/
def check_556720ee47d8_30 : Rule := ⟨.time, "学校、医院、社区、工矿企业、建设工地等单位", "及时", "接收与传播气象灾害预警信息"⟩
theorem rule_556720ee47d8_30 (e : Evidence) :
    review check_556720ee47d8_30 e = .complete ↔ fulfilled check_556720ee47d8_30 e :=
  complete_iff check_556720ee47d8_30 e
example : tests check_556720ee47d8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三十三条（节选）　气象主管机构所属气象台站应当及时向本级人民政府、有关部门报告气象灾害预报预警信息和气象灾害可能影响的范围、程度等情况。
及时办理
-/
def check_556720ee47d8_33 : Rule := ⟨.time, "气象主管机构所属气象台站", "及时", "向本级人民政府、有关部门报告气象灾害预报预警信息和气象灾害可能影响的范围、程度等情况"⟩
theorem rule_556720ee47d8_33 (e : Evidence) :
    review check_556720ee47d8_33 e = .complete ↔ fulfilled check_556720ee47d8_33 e :=
  complete_iff check_556720ee47d8_33 e
example : tests check_556720ee47d8_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十条（节选）　单位或个人因从事自然资源开发、生产建设和其他活动破坏地形、地貌、植被等水土保持设施，使原有水土保持功能降低或者丧失的，应当按照省有关规定缴纳水土保持设施补偿费。
依指定依据办理
-/
def check_6dd2040e348e_20 : Rule := ⟨.basis, "单位或个人因从事自然资源开发、生产建设和其他活动破坏地形、地貌、植被等水土保持设施，使原有水土保持功能降低或者丧失的，", "按照省有关规定", "缴纳水土保持设施补偿费"⟩
theorem rule_6dd2040e348e_20 (e : Evidence) :
    review check_6dd2040e348e_20 e = .complete ↔ fulfilled check_6dd2040e348e_20 e :=
  complete_iff check_6dd2040e348e_20 e
example : tests check_6dd2040e348e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十四条（节选）　市、区县水行政主管部门应当定期组织河道管理范围内水工程运行的安全检查，
周期办理
-/
def check_6699a2a37f4b_34 : Rule := ⟨.period, "市、区县水行政主管部门", "定期", "组织河道管理范围内水工程运行的安全检查"⟩
theorem rule_6699a2a37f4b_34 (e : Evidence) :
    review check_6699a2a37f4b_34 e = .complete ↔ fulfilled check_6699a2a37f4b_34 e :=
  complete_iff check_6699a2a37f4b_34 e
example : tests check_6699a2a37f4b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十八条（节选）　市、县（市、区）人民政府接到报告后，应当及时组织烟草专卖、公安、工商、质监等部门，
及时办理
-/
def check_9a2180065b06_18 : Rule := ⟨.time, "市、县（市、区）人民政府接到报告后，", "及时", "组织烟草专卖、公安、工商、质监等部门"⟩
theorem rule_9a2180065b06_18 (e : Evidence) :
    review check_9a2180065b06_18 e = .complete ↔ fulfilled check_9a2180065b06_18 e :=
  complete_iff check_9a2180065b06_18 e
example : tests check_9a2180065b06_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十八条（节选）　任何单位和个人发现燃气安全事故或者燃气安全隐患等情况，应当立即告知燃气经营企业，
立即办理
-/
def check_828f9557fba9_38 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全隐患等情况，", "立即", "告知燃气经营企业"⟩
theorem rule_828f9557fba9_38 (e : Evidence) :
    review check_828f9557fba9_38 e = .complete ↔ fulfilled check_828f9557fba9_38 e :=
  complete_iff check_828f9557fba9_38 e
example : tests check_828f9557fba9_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十九条（节选）　对检查中发现的安全隐患，应当立即处理或者告知相关责任单位，
立即办理
-/
def check_6a0924ef5b6d_59 : Rule := ⟨.time, "对检查中发现的安全隐患，", "立即", "处理或者告知相关责任单位"⟩
theorem rule_6a0924ef5b6d_59 (e : Evidence) :
    review check_6a0924ef5b6d_59 e = .complete ↔ fulfilled check_6a0924ef5b6d_59 e :=
  complete_iff check_6a0924ef5b6d_59 e
example : tests check_6a0924ef5b6d_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十条（节选）　发现重大事故隐患或者发生安全事故及其他紧急事件时，物业服务人应当及时采取应急措施，
及时办理
-/
def check_6a0924ef5b6d_60 : Rule := ⟨.time, "发现重大事故隐患或者发生安全事故及其他紧急事件时，物业服务人", "及时", "采取应急措施"⟩
theorem rule_6a0924ef5b6d_60 (e : Evidence) :
    review check_6a0924ef5b6d_60 e = .complete ↔ fulfilled check_6a0924ef5b6d_60 e :=
  complete_iff check_6a0924ef5b6d_60 e
example : tests check_6a0924ef5b6d_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十九条（节选）　业主专有部分存在安全隐患，危及公共利益或者他人合法权益的，应当及时进行修缮或者采取其他消除危险的安全治理措施。
及时办理
-/
def check_6a0924ef5b6d_69 : Rule := ⟨.time, "业主专有部分存在安全隐患，危及公共利益或者他人合法权益的，", "及时", "进行修缮或者采取其他消除危险的安全治理措施"⟩
theorem rule_6a0924ef5b6d_69 (e : Evidence) :
    review check_6a0924ef5b6d_69 e = .complete ↔ fulfilled check_6a0924ef5b6d_69 e :=
  complete_iff check_6a0924ef5b6d_69 e
example : tests check_6a0924ef5b6d_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第八条（节选）　公民献血时应当如实填写《献血健康征询表》。
如实提供
-/
def check_f680082836e5_8 : Rule := ⟨.truthful, "公民献血时", "如实", "填写《献血健康征询表》"⟩
theorem rule_f680082836e5_8 (e : Evidence) :
    review check_f680082836e5_8 e = .complete ↔ fulfilled check_f680082836e5_8 e :=
  complete_iff check_f680082836e5_8 e
example : tests check_f680082836e5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十三条（节选）　邮政、快递、物流企业应当按照国家相关规定使用电子运单和环保箱（袋）、环保胶带等环保包装。
依指定依据办理
-/
def check_5792722dfe78_13 : Rule := ⟨.basis, "邮政、快递、物流企业", "按照国家相关规定", "使用电子运单和环保箱（袋）、环保胶带等环保包装"⟩
theorem rule_5792722dfe78_13 (e : Evidence) :
    review check_5792722dfe78_13 e = .complete ↔ fulfilled check_5792722dfe78_13 e :=
  complete_iff check_5792722dfe78_13 e
example : tests check_5792722dfe78_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十七条（节选）　回收单位应当向社会公布电话或者联系方式。
社会公开
-/
def check_5792722dfe78_27 : Rule := ⟨.publicNotice, "回收单位", "向社会", "公布电话或者联系方式"⟩
theorem rule_5792722dfe78_27 (e : Evidence) :
    review check_5792722dfe78_27 e = .complete ↔ fulfilled check_5792722dfe78_27 e :=
  complete_iff check_5792722dfe78_27 e
example : tests check_5792722dfe78_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十九条（节选）　市、县城市管理部门应当会同有关部门根据国土空间总体规划，
会同办理
-/
def check_5792722dfe78_39 : Rule := ⟨.joint, "市、县城市管理部门", "会同有关部门", "根据国土空间总体规划"⟩
theorem rule_5792722dfe78_39 (e : Evidence) :
    review check_5792722dfe78_39 e = .complete ↔ fulfilled check_5792722dfe78_39 e :=
  complete_iff check_5792722dfe78_39 e
example : tests check_5792722dfe78_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十二条（节选）　对于高能耗、环境污染严重、超耗能标准企业以及列入国家限制类、淘汰类生产设备的用电，应当按照国家和省有关规定实行差别电价或者惩罚性电价，
依指定依据办理
-/
def check_65a54c721f6f_22 : Rule := ⟨.basis, "对于高能耗、环境污染严重、超耗能标准企业以及列入国家限制类、淘汰类生产设备的用电，", "按照国家和省有关规定", "实行差别电价或者惩罚性电价"⟩
theorem rule_65a54c721f6f_22 (e : Evidence) :
    review check_65a54c721f6f_22 e = .complete ↔ fulfilled check_65a54c721f6f_22 e :=
  complete_iff check_65a54c721f6f_22 e
example : tests check_65a54c721f6f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第三十九条（节选）　电力设施产权人应当根据国家和省的规定建立健全安全管理制度和内部治安保卫工作制度，
依指定依据办理
-/
def check_65a54c721f6f_39 : Rule := ⟨.basis, "电力设施产权人", "根据国家和省的规定", "建立健全安全管理制度和内部治安保卫工作制度"⟩
theorem rule_65a54c721f6f_39 (e : Evidence) :
    review check_65a54c721f6f_39 e = .complete ↔ fulfilled check_65a54c721f6f_39 e :=
  complete_iff check_65a54c721f6f_39 e
example : tests check_65a54c721f6f_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五十条（节选）　用户发现用于结算收费的用电计量装置发生故障、损坏或者丢失，应当及时告知电力供应企业；
及时办理
-/
def check_65a54c721f6f_50 : Rule := ⟨.time, "用户发现用于结算收费的用电计量装置发生故障、损坏或者丢失，", "及时", "告知电力供应企业"⟩
theorem rule_65a54c721f6f_50 (e : Evidence) :
    review check_65a54c721f6f_50 e = .complete ↔ fulfilled check_65a54c721f6f_50 e :=
  complete_iff check_65a54c721f6f_50 e
example : tests check_65a54c721f6f_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十一条（节选）　当事人不同意调解或者调解不成的，人民法院对符合立案条件的应当及时登记立案。
及时办理
-/
def check_dab875d950e5_31 : Rule := ⟨.time, "当事人不同意调解或者调解不成的，人民法院对符合立案条件的", "及时", "登记立案"⟩
theorem rule_dab875d950e5_31 (e : Evidence) :
    review check_dab875d950e5_31 e = .complete ↔ fulfilled check_dab875d950e5_31 e :=
  complete_iff check_dab875d950e5_31 e
example : tests check_dab875d950e5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十八条（节选）　公民同违法犯罪行为作斗争负伤的，医疗单位应当及时抢救和治疗，
及时办理
-/
def check_fae13ab59e26_28 : Rule := ⟨.time, "公民同违法犯罪行为作斗争负伤的，医疗单位", "及时", "抢救和治疗"⟩
theorem rule_fae13ab59e26_28 (e : Evidence) :
    review check_fae13ab59e26_28 e = .complete ↔ fulfilled check_fae13ab59e26_28 e :=
  complete_iff check_fae13ab59e26_28 e
example : tests check_fae13ab59e26_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第六条（节选）　科学技术行政管理部门应当会同有关部门制定科技开发与成果转化计划。
会同办理
-/
def check_a73b39daba73_6 : Rule := ⟨.joint, "科学技术行政管理部门", "会同有关部门", "制定科技开发与成果转化计划"⟩
theorem rule_a73b39daba73_6 (e : Evidence) :
    review check_a73b39daba73_6 e = .complete ↔ fulfilled check_a73b39daba73_6 e :=
  complete_iff check_a73b39daba73_6 e
example : tests check_a73b39daba73_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十三条（节选）　市科学技术行政管理部门应当会同有关部门建立、健全全社会科学技术投入的考核指标体系。
会同办理
-/
def check_a73b39daba73_23 : Rule := ⟨.joint, "市科学技术行政管理部门", "会同有关部门", "建立、健全全社会科学技术投入的考核指标体系"⟩
theorem rule_a73b39daba73_23 (e : Evidence) :
    review check_a73b39daba73_23 e = .complete ↔ fulfilled check_a73b39daba73_23 e :=
  complete_iff check_a73b39daba73_23 e
example : tests check_a73b39daba73_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十四条（节选）　机关、事业单位等公共机构应当根据有关规定实施政府优先采购政策，
依指定依据办理
-/
def check_284707f7a9b2_24 : Rule := ⟨.basis, "机关、事业单位等公共机构", "根据有关规定", "实施政府优先采购政策"⟩
theorem rule_284707f7a9b2_24 (e : Evidence) :
    review check_284707f7a9b2_24 e = .complete ↔ fulfilled check_284707f7a9b2_24 e :=
  complete_iff check_284707f7a9b2_24 e
example : tests check_284707f7a9b2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第六条（节选）　涉及划转行政审批事项的法律、法规、规章和行政规范性文件、技术标准规范等发生变化的，行政审批服务部门、监督管理部门应当及时函告对方，
及时办理
-/
def check_a9954c042f91_6 : Rule := ⟨.time, "涉及划转行政审批事项的法律、法规、规章和行政规范性文件、技术标准规范等发生变化的，行政审批服务部门、监督管理部门", "及时", "函告对方"⟩
theorem rule_a9954c042f91_6 (e : Evidence) :
    review check_a9954c042f91_6 e = .complete ↔ fulfilled check_a9954c042f91_6 e :=
  complete_iff check_a9954c042f91_6 e
example : tests check_a9954c042f91_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当定期向社会公开重大道路交通事故、道路交通安全隐患整治、运输企业安全生产状况、违规生产机动车车辆的企业及产品、驾驶人培训机构培训质量等重要交通安全信息。
周期办理
-/
def check_4e3e1f2a03cc_46 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向社会公开重大道路交通事故、道路交通安全隐患整治、运输企业安全生产状况、违规生产机动车车辆的企业及产品、驾驶人培训机构培训质量等重要交通安全信息"⟩
theorem rule_4e3e1f2a03cc_46 (e : Evidence) :
    review check_4e3e1f2a03cc_46 e = .complete ↔ fulfilled check_4e3e1f2a03cc_46 e :=
  complete_iff check_4e3e1f2a03cc_46 e
example : tests check_4e3e1f2a03cc_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十条（节选）　新建、扩建、改建的地震应急避难场所应当按照国家《地震应急避难场所场址及配套设施》规定的标准进行设计和建设。
依指定依据办理
-/
def check_6130f85cc416_40 : Rule := ⟨.basis, "新建、扩建、改建的地震应急避难场所", "按照国家《地震应急避难场所场址及配套设施》规定的标准", "进行设计和建设"⟩
theorem rule_6130f85cc416_40 (e : Evidence) :
    review check_6130f85cc416_40 e = .complete ↔ fulfilled check_6130f85cc416_40 e :=
  complete_iff check_6130f85cc416_40 e
example : tests check_6130f85cc416_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十七条（节选）　公安民警、消防救援人员、公共交通工作人员等重点职业人群所在单位，应当定期组织相关人员参加急救常识和基本急救技能培训。
周期办理
-/
def check_cbf5d8cc7190_17 : Rule := ⟨.period, "公安民警、消防救援人员、公共交通工作人员等重点职业人群所在单位，", "定期", "组织相关人员参加急救常识和基本急救技能培训"⟩
theorem rule_cbf5d8cc7190_17 (e : Evidence) :
    review check_cbf5d8cc7190_17 e = .complete ↔ fulfilled check_cbf5d8cc7190_17 e :=
  complete_iff check_cbf5d8cc7190_17 e
example : tests check_cbf5d8cc7190_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十七条（节选）　急救站应当定期对急救车进行维护、保养，
周期办理
-/
def check_cbf5d8cc7190_27 : Rule := ⟨.period, "急救站", "定期", "对急救车进行维护、保养"⟩
theorem rule_cbf5d8cc7190_27 (e : Evidence) :
    review check_cbf5d8cc7190_27 e = .complete ↔ fulfilled check_cbf5d8cc7190_27 e :=
  complete_iff check_cbf5d8cc7190_27 e
example : tests check_cbf5d8cc7190_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十三条（节选）　高新区管委会应当按照国家有关规定对高新技术企业定期进行资格复审，
依指定依据办理
-/
def check_83f3af86cb9d_13 : Rule := ⟨.basis, "高新区管委会", "按照国家有关规定", "对高新技术企业定期进行资格复审"⟩
theorem rule_83f3af86cb9d_13 (e : Evidence) :
    review check_83f3af86cb9d_13 e = .complete ↔ fulfilled check_83f3af86cb9d_13 e :=
  complete_iff check_83f3af86cb9d_13 e
example : tests check_83f3af86cb9d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
