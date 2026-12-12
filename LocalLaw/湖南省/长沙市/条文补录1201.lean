import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十二条（节选）　古树名木主管部门应当会同岳麓山风景名胜区管理机构对风景名胜区内的古树名木登记建档，
会同办理
-/
def check_b07c18552faf_12 : Rule := ⟨.joint, "古树名木主管部门", "会同岳麓山风景名胜区管理机构", "对风景名胜区内的古树名木登记建档"⟩
theorem rule_b07c18552faf_12 (e : Evidence) :
    review check_b07c18552faf_12 e = .complete ↔ fulfilled check_b07c18552faf_12 e :=
  complete_iff check_b07c18552faf_12 e
example : tests check_b07c18552faf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十三条（节选）　风景名胜区的建设项目，在规划选址阶段应当按照有关规定进行环境影响评价和地质灾害评估，
依指定依据办理
-/
def check_b07c18552faf_23 : Rule := ⟨.basis, "风景名胜区的建设项目，在规划选址阶段", "按照有关规定", "进行环境影响评价和地质灾害评估"⟩
theorem rule_b07c18552faf_23 (e : Evidence) :
    review check_b07c18552faf_23 e = .complete ↔ fulfilled check_b07c18552faf_23 e :=
  complete_iff check_b07c18552faf_23 e
example : tests check_b07c18552faf_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十四条（节选）　核心景区内的建设工程应当向社会公开征求意见。
社会公开
-/
def check_b07c18552faf_24 : Rule := ⟨.publicNotice, "核心景区内的建设工程", "向社会", "公开征求意见"⟩
theorem rule_b07c18552faf_24 (e : Evidence) :
    review check_b07c18552faf_24 e = .complete ↔ fulfilled check_b07c18552faf_24 e :=
  complete_iff check_b07c18552faf_24 e
example : tests check_b07c18552faf_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十六条（节选）　工程竣工后，应当及时清理施工现场，
及时办理
-/
def check_b07c18552faf_26 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工现场"⟩
theorem rule_b07c18552faf_26 (e : Evidence) :
    review check_b07c18552faf_26 e = .complete ↔ fulfilled check_b07c18552faf_26 e :=
  complete_iff check_b07c18552faf_26 e
example : tests check_b07c18552faf_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十七条（节选）　地方性法规施行后，相关法律、行政法规、本省的省级地方性法规制定、修改或者废止的，主要实施机关、有关单位应当及时进行研究，
及时办理
-/
def check_d3f3ca786257_57 : Rule := ⟨.time, "地方性法规施行后，相关法律、行政法规、本省的省级地方性法规制定、修改或者废止的，主要实施机关、有关单位", "及时", "进行研究"⟩
theorem rule_d3f3ca786257_57 (e : Evidence) :
    review check_d3f3ca786257_57 e = .complete ↔ fulfilled check_d3f3ca786257_57 e :=
  complete_iff check_d3f3ca786257_57 e
example : tests check_d3f3ca786257_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十九条（节选）　办理建议的部门应当及时将办理情况书面反馈给监委会。
及时办理
-/
def check_1d3b17c1168b_39 : Rule := ⟨.time, "办理建议的部门", "及时", "将办理情况书面反馈给监委会"⟩
theorem rule_1d3b17c1168b_39 (e : Evidence) :
    review check_1d3b17c1168b_39 e = .complete ↔ fulfilled check_1d3b17c1168b_39 e :=
  complete_iff check_1d3b17c1168b_39 e
example : tests check_1d3b17c1168b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_ec363f4c69fb_27 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_ec363f4c69fb_27 (e : Evidence) :
    review check_ec363f4c69fb_27 e = .complete ↔ fulfilled check_ec363f4c69fb_27 e :=
  complete_iff check_ec363f4c69fb_27 e
example : tests check_ec363f4c69fb_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三十条（节选）　犬只死亡的，养犬人应当及时对犬只进行无害化处理，
及时办理
-/
def check_ec363f4c69fb_30 : Rule := ⟨.time, "犬只死亡的，养犬人", "及时", "对犬只进行无害化处理"⟩
theorem rule_ec363f4c69fb_30 (e : Evidence) :
    review check_ec363f4c69fb_30 e = .complete ↔ fulfilled check_ec363f4c69fb_30 e :=
  complete_iff check_ec363f4c69fb_30 e
example : tests check_ec363f4c69fb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十二条（节选）　城市供水企业对其管理的供水设施应当按照国家规定定期检查维护，
依指定依据办理
-/
def check_d905177eea96_12 : Rule := ⟨.basis, "城市供水企业对其管理的供水设施", "按照国家规定", "定期检查维护"⟩
theorem rule_d905177eea96_12 (e : Evidence) :
    review check_d905177eea96_12 e = .complete ↔ fulfilled check_d905177eea96_12 e :=
  complete_iff check_d905177eea96_12 e
example : tests check_d905177eea96_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十三条（节选）　二次供水水质受污染时，二次供水设施管理主体应当立即停止向用户供水，
立即办理
-/
def check_d905177eea96_23 : Rule := ⟨.time, "二次供水水质受污染时，二次供水设施管理主体", "立即", "停止向用户供水"⟩
theorem rule_d905177eea96_23 (e : Evidence) :
    review check_d905177eea96_23 e = .complete ↔ fulfilled check_d905177eea96_23 e :=
  complete_iff check_d905177eea96_23 e
example : tests check_d905177eea96_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十条（节选）　非居民用户应按照下达的用水计划指标用水，超出核定的用水计划用水的，供水行政主管部门应当书面通知其采取措施，
书面方式
-/
def check_d905177eea96_40 : Rule := ⟨.written, "非居民用户应按照下达的用水计划指标用水，超出核定的用水计划用水的，供水行政主管部门", "书面", "通知其采取措施"⟩
theorem rule_d905177eea96_40 (e : Evidence) :
    review check_d905177eea96_40 e = .complete ↔ fulfilled check_d905177eea96_40 e :=
  complete_iff check_d905177eea96_40 e
example : tests check_d905177eea96_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十三条（节选）　公共客运主管部门授予公共客运经营者经营许可，应当按照有关规定确定合理期限。
依指定依据办理
-/
def check_186f49e2f736_23 : Rule := ⟨.basis, "公共客运主管部门授予公共客运经营者经营许可，", "按照有关规定", "确定合理期限"⟩
theorem rule_186f49e2f736_23 (e : Evidence) :
    review check_186f49e2f736_23 e = .complete ↔ fulfilled check_186f49e2f736_23 e :=
  complete_iff check_186f49e2f736_23 e
example : tests check_186f49e2f736_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十八条（节选）　市城市建设档案馆对接收、收集的地下管线工程档案，应当及时登记、整理并编制检索工具，
及时办理
-/
def check_d5d0d0730aab_18 : Rule := ⟨.time, "市城市建设档案馆对接收、收集的地下管线工程档案，", "及时", "登记、整理并编制检索工具"⟩
theorem rule_d5d0d0730aab_18 (e : Evidence) :
    review check_d5d0d0730aab_18 e = .complete ↔ fulfilled check_d5d0d0730aab_18 e :=
  complete_iff check_d5d0d0730aab_18 e
example : tests check_d5d0d0730aab_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十条（节选）　市城市建设档案馆对需要保密的地下管线工程档案，必须按照国家有关规定进行保密管理，
依指定依据办理
-/
def check_d5d0d0730aab_20 : Rule := ⟨.basis, "市城市建设档案馆对需要保密的地下管线工程档案，", "按照国家有关规定", "进行保密管理"⟩
theorem rule_d5d0d0730aab_20 (e : Evidence) :
    review check_d5d0d0730aab_20 e = .complete ↔ fulfilled check_d5d0d0730aab_20 e :=
  complete_iff check_d5d0d0730aab_20 e
example : tests check_d5d0d0730aab_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十一条（节选）　不能进入城市污水系统的粪便，责任单位应当及时清运到指定的粪便处置场。
及时办理
-/
def check_010ccf4d1ae8_31 : Rule := ⟨.time, "不能进入城市污水系统的粪便，责任单位", "及时", "清运到指定的粪便处置场"⟩
theorem rule_010ccf4d1ae8_31 (e : Evidence) :
    review check_010ccf4d1ae8_31 e = .complete ↔ fulfilled check_010ccf4d1ae8_31 e :=
  complete_iff check_010ccf4d1ae8_31 e
example : tests check_010ccf4d1ae8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第二十二条（节选）　城市桥梁、隧道出现塌陷、断裂等突发情形，城市桥梁、隧道养护人应当立即设置明显的安全警示标志，
立即办理
-/
def check_96d06283357f_22 : Rule := ⟨.time, "城市桥梁、隧道出现塌陷、断裂等突发情形，城市桥梁、隧道养护人", "立即", "设置明显的安全警示标志"⟩
theorem rule_96d06283357f_22 (e : Evidence) :
    review check_96d06283357f_22 e = .complete ↔ fulfilled check_96d06283357f_22 e :=
  complete_iff check_96d06283357f_22 e
example : tests check_96d06283357f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第八条（节选）　浏阳市人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告大围山区域生态和人文资源保护工作情况，
逐年办理
-/
def check_23dc8af0ed94_8 : Rule := ⟨.period, "浏阳市人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告大围山区域生态和人文资源保护工作情况"⟩
theorem rule_23dc8af0ed94_8 (e : Evidence) :
    review check_23dc8af0ed94_8 e = .complete ↔ fulfilled check_23dc8af0ed94_8 e :=
  complete_iff check_23dc8af0ed94_8 e
example : tests check_23dc8af0ed94_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十二条（节选）　大围山区域内的白沙古镇、东门古镇、楚东村、象形村等历史古镇、传统村落应当按照有关规定编制规划并予以严格保护。
依指定依据办理
-/
def check_23dc8af0ed94_32 : Rule := ⟨.basis, "大围山区域内的白沙古镇、东门古镇、楚东村、象形村等历史古镇、传统村落", "按照有关规定", "编制规划并予以严格保护"⟩
theorem rule_23dc8af0ed94_32 (e : Evidence) :
    review check_23dc8af0ed94_32 e = .complete ↔ fulfilled check_23dc8af0ed94_32 e :=
  complete_iff check_23dc8af0ed94_32 e
example : tests check_23dc8af0ed94_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十三条（节选）　居家养老服务组织应当定期开展从业人员职业道德教育和职业技能培训。
周期办理
-/
def check_74641ee329ee_33 : Rule := ⟨.period, "居家养老服务组织", "定期", "开展从业人员职业道德教育和职业技能培训"⟩
theorem rule_74641ee329ee_33 (e : Evidence) :
    review check_74641ee329ee_33 e = .complete ↔ fulfilled check_74641ee329ee_33 e :=
  complete_iff check_74641ee329ee_33 e
example : tests check_74641ee329ee_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十七条（节选）　市、区县（市）民政行政主管部门应当会同相关部门建立居家养老服务综合监管机制，
会同办理
-/
def check_74641ee329ee_37 : Rule := ⟨.joint, "市、区县（市）民政行政主管部门", "会同相关部门", "建立居家养老服务综合监管机制"⟩
theorem rule_74641ee329ee_37 (e : Evidence) :
    review check_74641ee329ee_37 e = .complete ↔ fulfilled check_74641ee329ee_37 e :=
  complete_iff check_74641ee329ee_37 e
example : tests check_74641ee329ee_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十四条（节选）　市、区县（市）人民政府应当按照国家规定开展平安创建活动，
依指定依据办理
-/
def check_0031ec4127a1_44 : Rule := ⟨.basis, "市、区县（市）人民政府", "按照国家规定", "开展平安创建活动"⟩
theorem rule_0031ec4127a1_44 (e : Evidence) :
    review check_0031ec4127a1_44 e = .complete ↔ fulfilled check_0031ec4127a1_44 e :=
  complete_iff check_0031ec4127a1_44 e
example : tests check_0031ec4127a1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第四条（节选）　县（市、区）人民政府应当及时落实土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等的补偿费用、社会保障费用等，
及时办理
-/
def check_c5d8a3f74220_4 : Rule := ⟨.time, "县（市、区）人民政府", "及时", "落实土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等的补偿费用、社会保障费用等"⟩
theorem rule_c5d8a3f74220_4 (e : Evidence) :
    review check_c5d8a3f74220_4 e = .complete ↔ fulfilled check_c5d8a3f74220_4 e :=
  complete_iff check_c5d8a3f74220_4 e
example : tests check_c5d8a3f74220_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十四条（节选）　按照国家有关规定，捐赠人捐赠财产享受税收优惠的，税收征收部门应当及时办理相关手续。
及时办理
-/
def check_34afc8529bbb_14 : Rule := ⟨.time, "按照国家有关规定，捐赠人捐赠财产享受税收优惠的，税收征收部门", "及时", "办理相关手续"⟩
theorem rule_34afc8529bbb_14 (e : Evidence) :
    review check_34afc8529bbb_14 e = .complete ↔ fulfilled check_34afc8529bbb_14 e :=
  complete_iff check_34afc8529bbb_14 e
example : tests check_34afc8529bbb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十条（节选）　发生造成或者可能造成株树桥水库饮用水水源污染的突发性事故或者公共卫生事件时，有关责任单位和个人必须及时采取排除或者减轻污染危害的措施，
及时办理
-/
def check_d35091af297d_20 : Rule := ⟨.time, "发生造成或者可能造成株树桥水库饮用水水源污染的突发性事故或者公共卫生事件时，有关责任单位和个人", "及时", "采取排除或者减轻污染危害的措施"⟩
theorem rule_d35091af297d_20 (e : Evidence) :
    review check_d35091af297d_20 e = .complete ↔ fulfilled check_d35091af297d_20 e :=
  complete_iff check_d35091af297d_20 e
example : tests check_d35091af297d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第九条（节选）　组织承办重大会议活动、承担重点建设项目以及应对重特大事件的单位，应当按照有关规定做好档案的收集、整理、移交工作。
依指定依据办理
-/
def check_d59dc1d78fec_9 : Rule := ⟨.basis, "组织承办重大会议活动、承担重点建设项目以及应对重特大事件的单位，", "按照有关规定", "做好档案的收集、整理、移交工作"⟩
theorem rule_d59dc1d78fec_9 (e : Evidence) :
    review check_d59dc1d78fec_9 e = .complete ↔ fulfilled check_d59dc1d78fec_9 e :=
  complete_iff check_d59dc1d78fec_9 e
example : tests check_d59dc1d78fec_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十七条（节选）　市、区、县（市）水行政主管部门应当会同相关部门制定旱灾、洪灾、水污染等紧急情况下的水量调度预案，
会同办理
-/
def check_93c037c72ffe_17 : Rule := ⟨.joint, "市、区、县（市）水行政主管部门", "会同相关部门", "制定旱灾、洪灾、水污染等紧急情况下的水量调度预案"⟩
theorem rule_93c037c72ffe_17 (e : Evidence) :
    review check_93c037c72ffe_17 e = .complete ↔ fulfilled check_93c037c72ffe_17 e :=
  complete_iff check_93c037c72ffe_17 e
example : tests check_93c037c72ffe_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十八条（节选）　工程竣工后，应当及时清理施工现场，
及时办理
-/
def check_169b04385274_28 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工现场"⟩
theorem rule_169b04385274_28 (e : Evidence) :
    review check_169b04385274_28 e = .complete ↔ fulfilled check_169b04385274_28 e :=
  complete_iff check_169b04385274_28 e
example : tests check_169b04385274_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第五条（节选）　市、区县（市）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况，
逐年办理
-/
def check_4f541893adba_5 : Rule := ⟨.period, "市、区县（市）人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况"⟩
theorem rule_4f541893adba_5 (e : Evidence) :
    review check_4f541893adba_5 e = .complete ↔ fulfilled check_4f541893adba_5 e :=
  complete_iff check_4f541893adba_5 e
example : tests check_4f541893adba_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十二条（节选）　市、区县（市）人民政府应当按照国家规定建立、健全饮用水水源地水质监测及预警系统，
依指定依据办理
-/
def check_4f541893adba_12 : Rule := ⟨.basis, "市、区县（市）人民政府", "按照国家规定", "建立、健全饮用水水源地水质监测及预警系统"⟩
theorem rule_4f541893adba_12 (e : Evidence) :
    review check_4f541893adba_12 e = .complete ↔ fulfilled check_4f541893adba_12 e :=
  complete_iff check_4f541893adba_12 e
example : tests check_4f541893adba_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十七条（节选）　湘江长沙段、浏阳河、捞刀河、沩水、沙河、龙王港、靳江河等生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有科普教育、生态展示等功能的湿地，应当根据实际情况和有关规定申请设立湿地公园。
依指定依据办理
-/
def check_b8f0e46ee953_17 : Rule := ⟨.basis, "湘江长沙段、浏阳河、捞刀河、沩水、沙河、龙王港、靳江河等生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有科普教育、生态展示等功能的湿地，", "根据实际情况和有关规定", "申请设立湿地公园"⟩
theorem rule_b8f0e46ee953_17 (e : Evidence) :
    review check_b8f0e46ee953_17 e = .complete ↔ fulfilled check_b8f0e46ee953_17 e :=
  complete_iff check_b8f0e46ee953_17 e
example : tests check_b8f0e46ee953_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第十八条（节选）　生产企业发现重大安全隐患应当立即停产整改，
立即办理
-/
def check_414fb8b19e32_18 : Rule := ⟨.time, "生产企业发现重大安全隐患", "立即", "停产整改"⟩
theorem rule_414fb8b19e32_18 (e : Evidence) :
    review check_414fb8b19e32_18 e = .complete ↔ fulfilled check_414fb8b19e32_18 e :=
  complete_iff check_414fb8b19e32_18 e
example : tests check_414fb8b19e32_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十条（节选）　燃气经营企业销售瓶装燃气，应当如实记录用户基本信息以及用户持有气瓶的数量、定期检验周期和报废期限等情况。
如实提供
-/
def check_a17f0c8551a5_20 : Rule := ⟨.truthful, "燃气经营企业销售瓶装燃气，", "如实", "记录用户基本信息以及用户持有气瓶的数量、定期检验周期和报废期限等情况"⟩
theorem rule_a17f0c8551a5_20 (e : Evidence) :
    review check_a17f0c8551a5_20 e = .complete ↔ fulfilled check_a17f0c8551a5_20 e :=
  complete_iff check_a17f0c8551a5_20 e
example : tests check_a17f0c8551a5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十九条（节选）　燃气经营企业应当及时将燃气计量表具登记造册，
及时办理
-/
def check_a17f0c8551a5_29 : Rule := ⟨.time, "燃气经营企业", "及时", "将燃气计量表具登记造册"⟩
theorem rule_a17f0c8551a5_29 (e : Evidence) :
    review check_a17f0c8551a5_29 e = .complete ↔ fulfilled check_a17f0c8551a5_29 e :=
  complete_iff check_a17f0c8551a5_29 e
example : tests check_a17f0c8551a5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第四十四条（节选）　燃气经营企业自行关停或者受到责令停产停业、吊销燃气经营许可证的处罚的，燃气主管部门应当会同应急管理、市场监督管理等部门指导、督促燃气经营企业做好燃气及相关设施、设备的安全处置工作，
会同办理
-/
def check_a17f0c8551a5_44 : Rule := ⟨.joint, "燃气经营企业自行关停或者受到责令停产停业、吊销燃气经营许可证的处罚的，燃气主管部门", "会同应急管理、市场监督管理等部门", "指导、督促燃气经营企业做好燃气及相关设施、设备的安全处置工作"⟩
theorem rule_a17f0c8551a5_44 (e : Evidence) :
    review check_a17f0c8551a5_44 e = .complete ↔ fulfilled check_a17f0c8551a5_44 e :=
  complete_iff check_a17f0c8551a5_44 e
example : tests check_a17f0c8551a5_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第十一条（节选）　公共厕所应当免费向公众开放。
免费办理
-/
def check_372cb2d91895_11 : Rule := ⟨.free, "公共厕所", "免费", "向公众开放"⟩
theorem rule_372cb2d91895_11 (e : Evidence) :
    review check_372cb2d91895_11 e = .complete ↔ fulfilled check_372cb2d91895_11 e :=
  complete_iff check_372cb2d91895_11 e
example : tests check_372cb2d91895_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第十二条（节选）　市、区县（市）爱卫会应当按照国家有关规定组织开展卫生城镇创建工作，
依指定依据办理
-/
def check_372cb2d91895_12 : Rule := ⟨.basis, "市、区县（市）爱卫会", "按照国家有关规定", "组织开展卫生城镇创建工作"⟩
theorem rule_372cb2d91895_12 (e : Evidence) :
    review check_372cb2d91895_12 e = .complete ↔ fulfilled check_372cb2d91895_12 e :=
  complete_iff check_372cb2d91895_12 e
example : tests check_372cb2d91895_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第五条（节选）　知识产权主管部门应当会同有关部门加强对知识产权发展现状、趋势和竞争态势的研究，
会同办理
-/
def check_ca2a12bef409_5 : Rule := ⟨.joint, "知识产权主管部门", "会同有关部门", "加强对知识产权发展现状、趋势和竞争态势的研究"⟩
theorem rule_ca2a12bef409_5 (e : Evidence) :
    review check_ca2a12bef409_5 e = .complete ↔ fulfilled check_ca2a12bef409_5 e :=
  complete_iff check_ca2a12bef409_5 e
example : tests check_ca2a12bef409_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三十二条（节选）　在发生或者可能发生涉及国家安全、用户个人信息的数据泄露、损毁、丢失等情况时，相关企业应当立即采取补救、处置措施，
立即办理
-/
def check_4f34282a3343_32 : Rule := ⟨.time, "在发生或者可能发生涉及国家安全、用户个人信息的数据泄露、损毁、丢失等情况时，相关企业", "立即", "采取补救、处置措施"⟩
theorem rule_4f34282a3343_32 (e : Evidence) :
    review check_4f34282a3343_32 e = .complete ↔ fulfilled check_4f34282a3343_32 e :=
  complete_iff check_4f34282a3343_32 e
example : tests check_4f34282a3343_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第七条（节选）　市、区、县（市）蔬菜行政主管部门应当会同土地行政主管部门对蔬菜基地登记造册，
会同办理
-/
def check_3da03c6a3dc5_7 : Rule := ⟨.joint, "市、区、县（市）蔬菜行政主管部门", "会同土地行政主管部门", "对蔬菜基地登记造册"⟩
theorem rule_3da03c6a3dc5_7 (e : Evidence) :
    review check_3da03c6a3dc5_7 e = .complete ↔ fulfilled check_3da03c6a3dc5_7 e :=
  complete_iff check_3da03c6a3dc5_7 e
example : tests check_3da03c6a3dc5_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第七条（节选）　被监督机关及其人员应当如实反映情况，
如实提供
-/
def check_ad31adc68c0c_7 : Rule := ⟨.truthful, "被监督机关及其人员", "如实", "反映情况"⟩
theorem rule_ad31adc68c0c_7 (e : Evidence) :
    review check_ad31adc68c0c_7 e = .complete ↔ fulfilled check_ad31adc68c0c_7 e :=
  complete_iff check_ad31adc68c0c_7 e
example : tests check_ad31adc68c0c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十条（节选）　轨道交通运营单位应当按照有关规定制定票务规则，
依指定依据办理
-/
def check_22e2bec29548_40 : Rule := ⟨.basis, "轨道交通运营单位", "按照有关规定", "制定票务规则"⟩
theorem rule_22e2bec29548_40 (e : Evidence) :
    review check_22e2bec29548_40 e = .complete ↔ fulfilled check_22e2bec29548_40 e :=
  complete_iff check_22e2bec29548_40 e
example : tests check_22e2bec29548_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十二条（节选）　轨道交通运营单位应当及时发布乘客遗失物招领信息，
及时办理
-/
def check_22e2bec29548_52 : Rule := ⟨.time, "轨道交通运营单位", "及时", "发布乘客遗失物招领信息"⟩
theorem rule_22e2bec29548_52 (e : Evidence) :
    review check_22e2bec29548_52 e = .complete ↔ fulfilled check_22e2bec29548_52 e :=
  complete_iff check_22e2bec29548_52 e
example : tests check_22e2bec29548_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十四条（节选）　任何单位和个人发现有危害轨道交通运营安全的情况，应当及时向轨道交通运营单位报告或者报警。
及时办理
-/
def check_22e2bec29548_54 : Rule := ⟨.time, "任何单位和个人发现有危害轨道交通运营安全的情况，", "及时", "向轨道交通运营单位报告或者报警"⟩
theorem rule_22e2bec29548_54 (e : Evidence) :
    review check_22e2bec29548_54 e = .complete ↔ fulfilled check_22e2bec29548_54 e :=
  complete_iff check_22e2bec29548_54 e
example : tests check_22e2bec29548_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十三条（节选）　出现危及运营安全的情形时，施工单位应当立即停止作业，
立即办理
-/
def check_22e2bec29548_63 : Rule := ⟨.time, "出现危及运营安全的情形时，施工单位", "立即", "停止作业"⟩
theorem rule_22e2bec29548_63 (e : Evidence) :
    review check_22e2bec29548_63 e = .complete ↔ fulfilled check_22e2bec29548_63 e :=
  complete_iff check_22e2bec29548_63 e
example : tests check_22e2bec29548_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十五条（节选）　公安、教育、交通等部门应当定期组织人民警察、消防队员、学校教师和公共客运司乘人员等参加院前医疗急救基本技能培训。
周期办理
-/
def check_83b81b3316f7_15 : Rule := ⟨.period, "公安、教育、交通等部门", "定期", "组织人民警察、消防队员、学校教师和公共客运司乘人员等参加院前医疗急救基本技能培训"⟩
theorem rule_83b81b3316f7_15 (e : Evidence) :
    review check_83b81b3316f7_15 e = .complete ↔ fulfilled check_83b81b3316f7_15 e :=
  complete_iff check_83b81b3316f7_15 e
example : tests check_83b81b3316f7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
