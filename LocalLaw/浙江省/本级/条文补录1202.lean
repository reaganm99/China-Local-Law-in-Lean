import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十九条（节选）　建设可能对相邻地区生态环境产生重大影响的项目，应当及时向相邻地区通报有关信息，
及时办理
-/
def check_2f965052cd82_29 : Rule := ⟨.time, "建设可能对相邻地区生态环境产生重大影响的项目，", "及时", "向相邻地区通报有关信息"⟩
theorem rule_2f965052cd82_29 (e : Evidence) :
    review check_2f965052cd82_29 e = .complete ↔ fulfilled check_2f965052cd82_29 e :=
  complete_iff check_2f965052cd82_29 e
example : tests check_2f965052cd82_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三十六条（节选）　生活垃圾焚烧处理设施产生的飞灰，应当按照国家和省有关危险废物规定进行无害化处理。
依指定依据办理
-/
def check_8356279fe0f8_36 : Rule := ⟨.basis, "生活垃圾焚烧处理设施产生的飞灰，", "按照国家和省有关危险废物规定", "进行无害化处理"⟩
theorem rule_8356279fe0f8_36 (e : Evidence) :
    review check_8356279fe0f8_36 e = .complete ↔ fulfilled check_8356279fe0f8_36 e :=
  complete_iff check_8356279fe0f8_36 e
example : tests check_8356279fe0f8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第四十一条（节选）　供电企业应当定期做好电力负荷控制装置的运行监测和维护。
周期办理
-/
def check_db3c70e51283_41 : Rule := ⟨.period, "供电企业", "定期", "做好电力负荷控制装置的运行监测和维护"⟩
theorem rule_db3c70e51283_41 (e : Evidence) :
    review check_db3c70e51283_41 e = .complete ↔ fulfilled check_db3c70e51283_41 e :=
  complete_iff check_db3c70e51283_41 e
example : tests check_db3c70e51283_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十九条（节选）　发生停电可能造成人身安全事故、公共秩序混乱、较大环境污染、重要设施设备损坏或者重大经济损失的用户，以及对供电可靠性有特殊要求的用户，应当按照国家和省有关规定配备多路电源、自备电源或者采取非电性质应急安全保护措施，
依指定依据办理
-/
def check_db3c70e51283_59 : Rule := ⟨.basis, "发生停电可能造成人身安全事故、公共秩序混乱、较大环境污染、重要设施设备损坏或者重大经济损失的用户，以及对供电可靠性有特殊要求的用户，", "按照国家和省有关规定", "配备多路电源、自备电源或者采取非电性质应急安全保护措施"⟩
theorem rule_db3c70e51283_59 (e : Evidence) :
    review check_db3c70e51283_59 e = .complete ↔ fulfilled check_db3c70e51283_59 e :=
  complete_iff check_db3c70e51283_59 e
example : tests check_db3c70e51283_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十一条（节选）　海上作业设施发生钩挂海底电缆情形的，海上作业者应当立即停止作业，
立即办理
-/
def check_db3c70e51283_71 : Rule := ⟨.time, "海上作业设施发生钩挂海底电缆情形的，海上作业者", "立即", "停止作业"⟩
theorem rule_db3c70e51283_71 (e : Evidence) :
    review check_db3c70e51283_71 e = .complete ↔ fulfilled check_db3c70e51283_71 e :=
  complete_iff check_db3c70e51283_71 e
example : tests check_db3c70e51283_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第八条（节选）　认证机构应当及时将已获得强制性产品认证证书的电动自行车品牌型号、认证证书和产品合格证等有关内容的数据信息上传国家市场监督管理总局相关数据库系统。
及时办理
-/
def check_a30362540735_8 : Rule := ⟨.time, "认证机构", "及时", "将已获得强制性产品认证证书的电动自行车品牌型号、认证证书和产品合格证等有关内容的数据信息上传国家市场监督管理总局相关数据库系统"⟩
theorem rule_a30362540735_8 (e : Evidence) :
    review check_a30362540735_8 e = .complete ↔ fulfilled check_a30362540735_8 e :=
  complete_iff check_a30362540735_8 e
example : tests check_a30362540735_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十一条（节选）　符合国家标准，且申请材料齐全有效的，公安机关交通管理部门应当当场免费登记并发放电动自行车行驶证、号牌；
当场办理
-/
def check_a30362540735_11 : Rule := ⟨.time, "符合国家标准，且申请材料齐全有效的，公安机关交通管理部门", "当场", "免费登记并发放电动自行车行驶证、号牌"⟩
theorem rule_a30362540735_11 (e : Evidence) :
    review check_a30362540735_11 e = .complete ↔ fulfilled check_a30362540735_11 e :=
  complete_iff check_a30362540735_11 e
example : tests check_a30362540735_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十五条（节选）　电动自行车所有人或者驾驶人应当定期检修蓄电池电气线路，
周期办理
-/
def check_a30362540735_15 : Rule := ⟨.period, "电动自行车所有人或者驾驶人", "定期", "检修蓄电池电气线路"⟩
theorem rule_a30362540735_15 (e : Evidence) :
    review check_a30362540735_15 e = .complete ↔ fulfilled check_a30362540735_15 e :=
  complete_iff check_a30362540735_15 e
example : tests check_a30362540735_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第十六条（节选）　省知识产权主管部门应当会同省司法行政部门建立公共存证登记平台，
会同办理
-/
def check_d649c9985651_16 : Rule := ⟨.joint, "省知识产权主管部门", "会同省司法行政部门", "建立公共存证登记平台"⟩
theorem rule_d649c9985651_16 (e : Evidence) :
    review check_d649c9985651_16 e = .complete ↔ fulfilled check_d649c9985651_16 e :=
  complete_iff check_d649c9985651_16 e
example : tests check_d649c9985651_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十二条（节选）　知识产权技术调查官名录应当向社会公布并动态调整。
社会公开
-/
def check_d649c9985651_32 : Rule := ⟨.publicNotice, "知识产权技术调查官名录", "向社会", "公布并动态调整"⟩
theorem rule_d649c9985651_32 (e : Evidence) :
    review check_d649c9985651_32 e = .complete ↔ fulfilled check_d649c9985651_32 e :=
  complete_iff check_d649c9985651_32 e
example : tests check_d649c9985651_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十七条（节选）　发生管道事故的，管道企业应当立即启动本企业管道事故应急预案，
立即办理
-/
def check_2076f8be197a_37 : Rule := ⟨.time, "发生管道事故的，管道企业", "立即", "启动本企业管道事故应急预案"⟩
theorem rule_2076f8be197a_37 (e : Evidence) :
    review check_2076f8be197a_37 e = .complete ↔ fulfilled check_2076f8be197a_37 e :=
  complete_iff check_2076f8be197a_37 e
example : tests check_2076f8be197a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十八条（节选）　已获得社会救助的家庭，人口、收入、财产状况发生变化的，应当及时告知乡镇人民政府、街道办事处。
及时办理
-/
def check_f99aa438d81a_48 : Rule := ⟨.time, "已获得社会救助的家庭，人口、收入、财产状况发生变化的，", "及时", "告知乡镇人民政府、街道办事处"⟩
theorem rule_f99aa438d81a_48 (e : Evidence) :
    review check_f99aa438d81a_48 e = .complete ↔ fulfilled check_f99aa438d81a_48 e :=
  complete_iff check_f99aa438d81a_48 e
example : tests check_f99aa438d81a_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第二十条（节选）　省科学技术主管部门、省科学技术协会应当会同有关部门组织开展科普资源调查，
会同办理
-/
def check_3d9c7892e2ec_20 : Rule := ⟨.joint, "省科学技术主管部门、省科学技术协会", "会同有关部门", "组织开展科普资源调查"⟩
theorem rule_3d9c7892e2ec_20 (e : Evidence) :
    review check_3d9c7892e2ec_20 e = .complete ↔ fulfilled check_3d9c7892e2ec_20 e :=
  complete_iff check_3d9c7892e2ec_20 e
example : tests check_3d9c7892e2ec_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第二十六条（节选）　经认定的科普教育基地和科学家精神教育基地应当及时向社会公布开放时间、活动内容、优惠措施、接待制度等信息，
及时办理
-/
def check_3d9c7892e2ec_26 : Rule := ⟨.time, "经认定的科普教育基地和科学家精神教育基地", "及时", "向社会公布开放时间、活动内容、优惠措施、接待制度等信息"⟩
theorem rule_3d9c7892e2ec_26 (e : Evidence) :
    review check_3d9c7892e2ec_26 e = .complete ↔ fulfilled check_3d9c7892e2ec_26 e :=
  complete_iff check_3d9c7892e2ec_26 e
example : tests check_3d9c7892e2ec_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第十一条（节选）　省科学技术主管部门应当会同省有关部门根据省科技创新发展规划，
会同办理
-/
def check_84498656d85e_11 : Rule := ⟨.joint, "省科学技术主管部门", "会同省有关部门", "根据省科技创新发展规划"⟩
theorem rule_84498656d85e_11 (e : Evidence) :
    review check_84498656d85e_11 e = .complete ↔ fulfilled check_84498656d85e_11 e :=
  complete_iff check_84498656d85e_11 e
example : tests check_84498656d85e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第三条（节选）　省人民政府应当每年对设区的市人民政府进行粮食安全责任制考核，
逐年办理
-/
def check_eb63b04da706_3 : Rule := ⟨.period, "省人民政府", "每年", "对设区的市人民政府进行粮食安全责任制考核"⟩
theorem rule_eb63b04da706_3 (e : Evidence) :
    review check_eb63b04da706_3 e = .complete ↔ fulfilled check_eb63b04da706_3 e :=
  complete_iff check_eb63b04da706_3 e
example : tests check_eb63b04da706_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十四条（节选）　对属于特困供养人员、最低生活保障家庭和最低生活保障边缘家庭的精神障碍患者，应当依照《浙江省社会救助条例》有关规定给予救助。
依指定依据办理
-/
def check_66259d4643ca_24 : Rule := ⟨.basis, "对属于特困供养人员、最低生活保障家庭和最低生活保障边缘家庭的精神障碍患者，", "依照《浙江省社会救助条例》有关规定", "给予救助"⟩
theorem rule_66259d4643ca_24 (e : Evidence) :
    review check_66259d4643ca_24 e = .complete ↔ fulfilled check_66259d4643ca_24 e :=
  complete_iff check_66259d4643ca_24 e
example : tests check_66259d4643ca_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十一条（节选）　县级以上红十字会理事会应当定期将捐赠财产的收入、管理、使用等情况，
周期办理
-/
def check_2f95ac4c9517_41 : Rule := ⟨.period, "县级以上红十字会理事会", "定期", "将捐赠财产的收入、管理、使用等情况"⟩
theorem rule_2f95ac4c9517_41 (e : Evidence) :
    review check_2f95ac4c9517_41 e = .complete ↔ fulfilled check_2f95ac4c9517_41 e :=
  complete_iff check_2f95ac4c9517_41 e
example : tests check_2f95ac4c9517_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十五条（节选）　会费的收缴、使用和管理情况应当定期向会员代表大会报告。
周期办理
-/
def check_2f95ac4c9517_45 : Rule := ⟨.period, "会费的收缴、使用和管理情况", "定期", "向会员代表大会报告"⟩
theorem rule_2f95ac4c9517_45 (e : Evidence) :
    review check_2f95ac4c9517_45 e = .complete ↔ fulfilled check_2f95ac4c9517_45 e :=
  complete_iff check_2f95ac4c9517_45 e
example : tests check_2f95ac4c9517_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四十七条（节选）　红色资源保护传承有关部门应当及时受理投诉、举报并调查核实，
及时办理
-/
def check_a0a93f3d2fce_47 : Rule := ⟨.time, "红色资源保护传承有关部门", "及时", "受理投诉、举报并调查核实"⟩
theorem rule_a0a93f3d2fce_47 (e : Evidence) :
    review check_a0a93f3d2fce_47 e = .complete ↔ fulfilled check_a0a93f3d2fce_47 e :=
  complete_iff check_a0a93f3d2fce_47 e
example : tests check_a0a93f3d2fce_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十七条（节选）　县级行政执法机关应当及时给予指导和支持。
及时办理
-/
def check_b411474446e1_17 : Rule := ⟨.time, "县级行政执法机关", "及时", "给予指导和支持"⟩
theorem rule_b411474446e1_17 (e : Evidence) :
    review check_b411474446e1_17 e = .complete ↔ fulfilled check_b411474446e1_17 e :=
  complete_iff check_b411474446e1_17 e
example : tests check_b411474446e1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第三十六条（节选）　公共机构应当按照国家规定采取节能措施，
依指定依据办理
-/
def check_d7b78ac9e847_36 : Rule := ⟨.basis, "公共机构", "按照国家规定", "采取节能措施"⟩
theorem rule_d7b78ac9e847_36 (e : Evidence) :
    review check_d7b78ac9e847_36 e = .complete ↔ fulfilled check_d7b78ac9e847_36 e :=
  complete_iff check_d7b78ac9e847_36 e
example : tests check_d7b78ac9e847_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第八条（节选）　设区的市、县（市）人民政府城乡建设主管部门应当会同同级发展改革、自然资源、经济和信息化等部门组织编制本行政区域绿色建筑专项规划，
会同办理
-/
def check_1084ab218d70_8 : Rule := ⟨.joint, "设区的市、县（市）人民政府城乡建设主管部门", "会同同级发展改革、自然资源、经济和信息化等部门", "组织编制本行政区域绿色建筑专项规划"⟩
theorem rule_1084ab218d70_8 (e : Evidence) :
    review check_1084ab218d70_8 e = .complete ↔ fulfilled check_1084ab218d70_8 e :=
  complete_iff check_1084ab218d70_8 e
example : tests check_1084ab218d70_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十二条（节选）　民用建筑应当按照国家和省有关规定使用预拌砂浆、预拌混凝土、高强钢筋和新型墙体材料，
依指定依据办理
-/
def check_1084ab218d70_32 : Rule := ⟨.basis, "民用建筑", "按照国家和省有关规定", "使用预拌砂浆、预拌混凝土、高强钢筋和新型墙体材料"⟩
theorem rule_1084ab218d70_32 (e : Evidence) :
    review check_1084ab218d70_32 e = .complete ↔ fulfilled check_1084ab218d70_32 e :=
  complete_iff check_1084ab218d70_32 e
example : tests check_1084ab218d70_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十一条（节选）　各市、县应当按时足额缴纳省级调剂基金。
按时办理
-/
def check_e81b1a594a42_21 : Rule := ⟨.time, "各市、县", "按时", "足额缴纳省级调剂基金"⟩
theorem rule_e81b1a594a42_21 (e : Evidence) :
    review check_e81b1a594a42_21 e = .complete ↔ fulfilled check_e81b1a594a42_21 e :=
  complete_iff check_e81b1a594a42_21 e
example : tests check_e81b1a594a42_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十二条（节选）　当发生航道变迁、航道实际尺度不能达到维护尺度、内河航标异常等情形时，港航管理机构应当及时发布航道通告，
及时办理
-/
def check_ca370df2a79b_22 : Rule := ⟨.time, "当发生航道变迁、航道实际尺度不能达到维护尺度、内河航标异常等情形时，港航管理机构", "及时", "发布航道通告"⟩
theorem rule_ca370df2a79b_22 (e : Evidence) :
    review check_ca370df2a79b_22 e = .complete ↔ fulfilled check_ca370df2a79b_22 e :=
  complete_iff check_ca370df2a79b_22 e
example : tests check_ca370df2a79b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十三条（节选）　修建涉航建筑物施工结束后，建设单位应当及时清除堤坝、围堰、护桩、沉箱、墩台等施工设施，
及时办理
-/
def check_ca370df2a79b_33 : Rule := ⟨.time, "修建涉航建筑物施工结束后，建设单位", "及时", "清除堤坝、围堰、护桩、沉箱、墩台等施工设施"⟩
theorem rule_ca370df2a79b_33 (e : Evidence) :
    review check_ca370df2a79b_33 e = .complete ↔ fulfilled check_ca370df2a79b_33 e :=
  complete_iff check_ca370df2a79b_33 e
example : tests check_ca370df2a79b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十八条（节选）　码头、船厂、排水口等建筑物在使用过程中造成航道淤积的，责任者应当及时清除淤积物。
及时办理
-/
def check_ca370df2a79b_38 : Rule := ⟨.time, "码头、船厂、排水口等建筑物在使用过程中造成航道淤积的，责任者", "及时", "清除淤积物"⟩
theorem rule_ca370df2a79b_38 (e : Evidence) :
    review check_ca370df2a79b_38 e = .complete ↔ fulfilled check_ca370df2a79b_38 e :=
  complete_iff check_ca370df2a79b_38 e
example : tests check_ca370df2a79b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第九条（节选）　在鉴湖水域保护范围内，造成或者可能造成水污染事故的，当事人必须立即采取应急措施，
立即办理
-/
def check_d16b582efcd8_9 : Rule := ⟨.time, "在鉴湖水域保护范围内，造成或者可能造成水污染事故的，当事人", "立即", "采取应急措施"⟩
theorem rule_d16b582efcd8_9 (e : Evidence) :
    review check_d16b582efcd8_9 e = .complete ↔ fulfilled check_d16b582efcd8_9 e :=
  complete_iff check_d16b582efcd8_9 e
example : tests check_d16b582efcd8_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十一条（节选）　船舶在鉴湖水域保护范围内造成水污染事故的，必须立即采取应急措施，
立即办理
-/
def check_d16b582efcd8_11 : Rule := ⟨.time, "船舶在鉴湖水域保护范围内造成水污染事故的，", "立即", "采取应急措施"⟩
theorem rule_d16b582efcd8_11 (e : Evidence) :
    review check_d16b582efcd8_11 e = .complete ↔ fulfilled check_d16b582efcd8_11 e :=
  complete_iff check_d16b582efcd8_11 e
example : tests check_d16b582efcd8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第十七条（节选）　县级以上人民政府防汛防台抗旱指挥机构以及负有防汛防台抗旱职责的部门和单位，应当定期组织防汛防台抗旱应急演练，
周期办理
-/
def check_95084866da84_17 : Rule := ⟨.period, "县级以上人民政府防汛防台抗旱指挥机构以及负有防汛防台抗旱职责的部门和单位，", "定期", "组织防汛防台抗旱应急演练"⟩
theorem rule_95084866da84_17 (e : Evidence) :
    review check_95084866da84_17 e = .complete ↔ fulfilled check_95084866da84_17 e :=
  complete_iff check_95084866da84_17 e
example : tests check_95084866da84_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第四十三条（节选）　广播、电视、报刊、互联网站等新闻媒体应当及时刊登、播报、发送防汛防台抗旱预警信息和防御指引，
及时办理
-/
def check_95084866da84_43 : Rule := ⟨.time, "广播、电视、报刊、互联网站等新闻媒体", "及时", "刊登、播报、发送防汛防台抗旱预警信息和防御指引"⟩
theorem rule_95084866da84_43 (e : Evidence) :
    review check_95084866da84_43 e = .complete ↔ fulfilled check_95084866da84_43 e :=
  complete_iff check_95084866da84_43 e
example : tests check_95084866da84_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十八条（节选）　设区的市、县（市、区）卫生健康主管部门应当会同应急管理、公安、消防救援、渔业、海事等部门根据需要，
会同办理
-/
def check_eadb481e1c82_18 : Rule := ⟨.joint, "设区的市、县（市、区）卫生健康主管部门", "会同应急管理、公安、消防救援、渔业、海事等部门", "根据需要"⟩
theorem rule_eadb481e1c82_18 (e : Evidence) :
    review check_eadb481e1c82_18 e = .complete ↔ fulfilled check_eadb481e1c82_18 e :=
  complete_iff check_eadb481e1c82_18 e
example : tests check_eadb481e1c82_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、民族宗教、经贸、建设、规划、环境保护、国土资源、教育、旅游、体育、文物等部门应当按照相关法律、法规和各自职责做好非物质文化遗产保护工作。
依指定依据办理
-/
def check_27d97e437ab1_5 : Rule := ⟨.basis, "县级以上人民政府发展改革、财政、民族宗教、经贸、建设、规划、环境保护、国土资源、教育、旅游、体育、文物等部门", "按照相关法律、法规和各自职责", "做好非物质文化遗产保护工作"⟩
theorem rule_27d97e437ab1_5 (e : Evidence) :
    review check_27d97e437ab1_5 e = .complete ↔ fulfilled check_27d97e437ab1_5 e :=
  complete_iff check_27d97e437ab1_5 e
example : tests check_27d97e437ab1_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十六条（节选）　对列入非物质文化遗产名录的项目，县级以上人民政府文化行政部门应当及时跟踪调查保护情况，
及时办理
-/
def check_27d97e437ab1_26 : Rule := ⟨.time, "对列入非物质文化遗产名录的项目，县级以上人民政府文化行政部门", "及时", "跟踪调查保护情况"⟩
theorem rule_27d97e437ab1_26 (e : Evidence) :
    review check_27d97e437ab1_26 e = .complete ↔ fulfilled check_27d97e437ab1_26 e :=
  complete_iff check_27d97e437ab1_26 e
example : tests check_27d97e437ab1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十一条（节选）　列入非物质文化遗产名录的表演艺术、传统工艺和制作技艺等，属于国家秘密的，应当按照国家保密法律、法规规定的程序确定密级，
依指定依据办理
-/
def check_27d97e437ab1_31 : Rule := ⟨.basis, "列入非物质文化遗产名录的表演艺术、传统工艺和制作技艺等，属于国家秘密的，", "按照国家保密法律、法规规定的程序", "确定密级"⟩
theorem rule_27d97e437ab1_31 (e : Evidence) :
    review check_27d97e437ab1_31 e = .complete ↔ fulfilled check_27d97e437ab1_31 e :=
  complete_iff check_27d97e437ab1_31 e
example : tests check_27d97e437ab1_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十条（节选）　对代表提出的意见，应当及时予以反馈。
及时办理
-/
def check_010f64d20836_20 : Rule := ⟨.time, "对代表提出的意见，", "及时", "予以反馈"⟩
theorem rule_010f64d20836_20 (e : Evidence) :
    review check_010f64d20836_20 e = .complete ↔ fulfilled check_010f64d20836_20 e :=
  complete_iff check_010f64d20836_20 e
example : tests check_010f64d20836_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十二条（节选）　对正在实施的家庭暴力，受理投诉、求助的单位应当及时劝阻和制止；
及时办理
-/
def check_87c4c658a4ee_12 : Rule := ⟨.time, "对正在实施的家庭暴力，受理投诉、求助的单位", "及时", "劝阻和制止"⟩
theorem rule_87c4c658a4ee_12 (e : Evidence) :
    review check_87c4c658a4ee_12 e = .complete ↔ fulfilled check_87c4c658a4ee_12 e :=
  complete_iff check_87c4c658a4ee_12 e
example : tests check_87c4c658a4ee_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十七条（节选）　司法鉴定机构应当及时受理家庭暴力受害人的伤情鉴定申请，
及时办理
-/
def check_87c4c658a4ee_17 : Rule := ⟨.time, "司法鉴定机构", "及时", "受理家庭暴力受害人的伤情鉴定申请"⟩
theorem rule_87c4c658a4ee_17 (e : Evidence) :
    review check_87c4c658a4ee_17 e = .complete ↔ fulfilled check_87c4c658a4ee_17 e :=
  complete_iff check_87c4c658a4ee_17 e
example : tests check_87c4c658a4ee_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十一条（节选）　风景名胜区经批准设立并公布后，县级以上人民政府应当及时组织有关部门和风景名胜区管理机构，
及时办理
-/
def check_5e3d94522811_11 : Rule := ⟨.time, "风景名胜区经批准设立并公布后，县级以上人民政府", "及时", "组织有关部门和风景名胜区管理机构"⟩
theorem rule_5e3d94522811_11 (e : Evidence) :
    review check_5e3d94522811_11 e = .complete ↔ fulfilled check_5e3d94522811_11 e :=
  complete_iff check_5e3d94522811_11 e
example : tests check_5e3d94522811_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十九条（节选）　风景名胜区管理机构应当每年向省人民政府建设主管部门报送风景名胜区规划实施和资源保护情况。
逐年办理
-/
def check_5e3d94522811_39 : Rule := ⟨.period, "风景名胜区管理机构", "每年", "向省人民政府建设主管部门报送风景名胜区规划实施和资源保护情况"⟩
theorem rule_5e3d94522811_39 (e : Evidence) :
    review check_5e3d94522811_39 e = .complete ↔ fulfilled check_5e3d94522811_39 e :=
  complete_iff check_5e3d94522811_39 e
example : tests check_5e3d94522811_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十九条（节选）　省标准化主管部门应当会同省科技主管部门建立完善技术标准转化机制，
会同办理
-/
def check_1eb9bd6134b5_19 : Rule := ⟨.joint, "省标准化主管部门", "会同省科技主管部门", "建立完善技术标准转化机制"⟩
theorem rule_1eb9bd6134b5_19 (e : Evidence) :
    review check_1eb9bd6134b5_19 e = .complete ↔ fulfilled check_1eb9bd6134b5_19 e :=
  complete_iff check_1eb9bd6134b5_19 e
example : tests check_1eb9bd6134b5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十四条（节选）　工商行政管理部门应当定期将担保公司、投资咨询公司、典当行、寄售行等机构办理工商注册登记的信息抄送地方金融管理部门。
周期办理
-/
def check_4dca232a2ed6_34 : Rule := ⟨.period, "工商行政管理部门", "定期", "将担保公司、投资咨询公司、典当行、寄售行等机构办理工商注册登记的信息抄送地方金融管理部门"⟩
theorem rule_4dca232a2ed6_34 (e : Evidence) :
    review check_4dca232a2ed6_34 e = .complete ↔ fulfilled check_4dca232a2ed6_34 e :=
  complete_iff check_4dca232a2ed6_34 e
example : tests check_4dca232a2ed6_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
