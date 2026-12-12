import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十二条（节选）　场馆单位应当定期维护场馆及设施，
周期办理
-/
def check_b283db976a91_22 : Rule := ⟨.period, "场馆单位", "定期", "维护场馆及设施"⟩
theorem rule_b283db976a91_22 (e : Evidence) :
    review check_b283db976a91_22 e = .complete ↔ fulfilled check_b283db976a91_22 e :=
  complete_iff check_b283db976a91_22 e
example : tests check_b283db976a91_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十一条（节选）　市、县园林绿化行政主管部门应当会同生态环境主管部门按照国家声环境功能区分类的规定，
会同办理
-/
def check_53f630ee850d_31 : Rule := ⟨.joint, "市、县园林绿化行政主管部门", "会同生态环境主管部门", "按照国家声环境功能区分类的规定"⟩
theorem rule_53f630ee850d_31 (e : Evidence) :
    review check_53f630ee850d_31 e = .complete ↔ fulfilled check_53f630ee850d_31 e :=
  complete_iff check_53f630ee850d_31 e
example : tests check_53f630ee850d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第十六条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_858182c09009_16 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_858182c09009_16 (e : Evidence) :
    review check_858182c09009_16 e = .complete ↔ fulfilled check_858182c09009_16 e :=
  complete_iff check_858182c09009_16 e
example : tests check_858182c09009_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第十四条（节选）　市、县（市）人民政府住房和城乡建设部门应当会同同级文化广电和旅游部门组织有关部门、单位和专家开展评估、论证，
会同办理
-/
def check_341b2698eb44_14 : Rule := ⟨.joint, "市、县（市）人民政府住房和城乡建设部门", "会同同级文化广电和旅游部门", "组织有关部门、单位和专家开展评估、论证"⟩
theorem rule_341b2698eb44_14 (e : Evidence) :
    review check_341b2698eb44_14 e = .complete ↔ fulfilled check_341b2698eb44_14 e :=
  complete_iff check_341b2698eb44_14 e
example : tests check_341b2698eb44_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十七条（节选）　市、县（市）人民政府住房和城乡建设部门应当向社会发布历史文化街区和历史建筑合理利用的相关信息和指引。
社会公开
-/
def check_341b2698eb44_37 : Rule := ⟨.publicNotice, "市、县（市）人民政府住房和城乡建设部门", "向社会", "发布历史文化街区和历史建筑合理利用的相关信息和指引"⟩
theorem rule_341b2698eb44_37 (e : Evidence) :
    review check_341b2698eb44_37 e = .complete ↔ fulfilled check_341b2698eb44_37 e :=
  complete_iff check_341b2698eb44_37 e
example : tests check_341b2698eb44_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当按照立法计划及有关规定组织开展立法调研活动。
依指定依据办理
-/
def check_1cf7b48db569_19 : Rule := ⟨.basis, "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "按照立法计划及有关规定", "组织开展立法调研活动"⟩
theorem rule_1cf7b48db569_19 (e : Evidence) :
    review check_1cf7b48db569_19 e = .complete ↔ fulfilled check_1cf7b48db569_19 e :=
  complete_iff check_1cf7b48db569_19 e
example : tests check_1cf7b48db569_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第七条（节选）　市、县城乡容貌环境卫生行政主管部门应当会同有关部门制定本区域的城乡容貌和环境卫生标准，
会同办理
-/
def check_51533e75f860_7 : Rule := ⟨.joint, "市、县城乡容貌环境卫生行政主管部门", "会同有关部门", "制定本区域的城乡容貌和环境卫生标准"⟩
theorem rule_51533e75f860_7 (e : Evidence) :
    review check_51533e75f860_7 e = .complete ↔ fulfilled check_51533e75f860_7 e :=
  complete_iff check_51533e75f860_7 e
example : tests check_51533e75f860_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第八条（节选）　市、城区人民政府应当定期组织住房和城乡建设、生态环境、水行政、交通运输、农业农村、市政和园林等有关部门实施城市内河湖泊清淤疏浚、生态补水和污水截流等治理，
周期办理
-/
def check_fc0bdabb3c50_8 : Rule := ⟨.period, "市、城区人民政府", "定期", "组织住房和城乡建设、生态环境、水行政、交通运输、农业农村、市政和园林等有关部门实施城市内河湖泊清淤疏浚、生态补水和污水截流等治理"⟩
theorem rule_fc0bdabb3c50_8 (e : Evidence) :
    review check_fc0bdabb3c50_8 e = .complete ↔ fulfilled check_fc0bdabb3c50_8 e :=
  complete_iff check_fc0bdabb3c50_8 e
example : tests check_fc0bdabb3c50_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十八条（节选）　城市轨道交通运营单位应当定期向市交通运输行政主管部门报送运行情况报告和运营指标统计数据。
周期办理
-/
def check_809b243de5be_28 : Rule := ⟨.period, "城市轨道交通运营单位", "定期", "向市交通运输行政主管部门报送运行情况报告和运营指标统计数据"⟩
theorem rule_809b243de5be_28 (e : Evidence) :
    review check_809b243de5be_28 e = .complete ↔ fulfilled check_809b243de5be_28 e :=
  complete_iff check_809b243de5be_28 e
example : tests check_809b243de5be_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第四十一条（节选）　城市轨道交通建设、运营发生突发事件后，市、县（区）人民政府和有关单位应当立即启动相应的应急预案，
立即办理
-/
def check_809b243de5be_41 : Rule := ⟨.time, "城市轨道交通建设、运营发生突发事件后，市、县（区）人民政府和有关单位", "立即", "启动相应的应急预案"⟩
theorem rule_809b243de5be_41 (e : Evidence) :
    review check_809b243de5be_41 e = .complete ↔ fulfilled check_809b243de5be_41 e :=
  complete_iff check_809b243de5be_41 e
example : tests check_809b243de5be_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十八条（节选）　发生有毒、有害或者易燃、易爆物质等排入城镇排水与污水处理设施突发事件或者事故时，排水单位和个人应当立即采取补救措施，
立即办理
-/
def check_67da9d6cf326_18 : Rule := ⟨.time, "发生有毒、有害或者易燃、易爆物质等排入城镇排水与污水处理设施突发事件或者事故时，排水单位和个人", "立即", "采取补救措施"⟩
theorem rule_67da9d6cf326_18 (e : Evidence) :
    review check_67da9d6cf326_18 e = .complete ↔ fulfilled check_67da9d6cf326_18 e :=
  complete_iff check_67da9d6cf326_18 e
example : tests check_67da9d6cf326_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十四条（节选）　施工完成后，应当及时清理场地，
及时办理
-/
def check_594d0714b7a3_24 : Rule := ⟨.time, "施工完成后，", "及时", "清理场地"⟩
theorem rule_594d0714b7a3_24 (e : Evidence) :
    review check_594d0714b7a3_24 e = .complete ↔ fulfilled check_594d0714b7a3_24 e :=
  complete_iff check_594d0714b7a3_24 e
example : tests check_594d0714b7a3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十五条（节选）　大明山保护管理机构应当会同市水利、生态环境等部门编制大明山水资源开发利用规划，
会同办理
-/
def check_594d0714b7a3_25 : Rule := ⟨.joint, "大明山保护管理机构", "会同市水利、生态环境等部门", "编制大明山水资源开发利用规划"⟩
theorem rule_594d0714b7a3_25 (e : Evidence) :
    review check_594d0714b7a3_25 e = .complete ↔ fulfilled check_594d0714b7a3_25 e :=
  complete_iff check_594d0714b7a3_25 e
example : tests check_594d0714b7a3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第九条（节选）　见义勇为负伤人员因长期治疗或者见义勇为烈士的配偶、子女、父母有重大疾病，导致家庭医疗费用负担较重的，应当按照优抚、社会救助相关规定给予保障。
依指定依据办理
-/
def check_d3a0b07802f0_9 : Rule := ⟨.basis, "见义勇为负伤人员因长期治疗或者见义勇为烈士的配偶、子女、父母有重大疾病，导致家庭医疗费用负担较重的，", "按照优抚、社会救助相关规定", "给予保障"⟩
theorem rule_d3a0b07802f0_9 (e : Evidence) :
    review check_d3a0b07802f0_9 e = .complete ↔ fulfilled check_d3a0b07802f0_9 e :=
  complete_iff check_d3a0b07802f0_9 e
example : tests check_d3a0b07802f0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十条（节选）　配套建设的养老服务设施经验收合格后，县（市、区）人民政府民政部门应当及时接收并依法办理不动产权属登记，
及时办理
-/
def check_ee41caa27c41_10 : Rule := ⟨.time, "配套建设的养老服务设施经验收合格后，县（市、区）人民政府民政部门", "及时", "接收并依法办理不动产权属登记"⟩
theorem rule_ee41caa27c41_10 (e : Evidence) :
    review check_ee41caa27c41_10 e = .complete ↔ fulfilled check_ee41caa27c41_10 e :=
  complete_iff check_ee41caa27c41_10 e
example : tests check_ee41caa27c41_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十一条（节选）　市、县（市、区）人民政府民政部门应当定期开展或者委托第三方专业机构开展养老服务机构服务质量评估，
周期办理
-/
def check_ee41caa27c41_11 : Rule := ⟨.period, "市、县（市、区）人民政府民政部门", "定期", "开展或者委托第三方专业机构开展养老服务机构服务质量评估"⟩
theorem rule_ee41caa27c41_11 (e : Evidence) :
    review check_ee41caa27c41_11 e = .complete ↔ fulfilled check_ee41caa27c41_11 e :=
  complete_iff check_ee41caa27c41_11 e
example : tests check_ee41caa27c41_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十三条（节选）　外事部门应当会同有关部门建立健全外语志愿服务协调保障机制，
会同办理
-/
def check_7f8e15064049_13 : Rule := ⟨.joint, "外事部门", "会同有关部门", "建立健全外语志愿服务协调保障机制"⟩
theorem rule_7f8e15064049_13 (e : Evidence) :
    review check_7f8e15064049_13 e = .complete ↔ fulfilled check_7f8e15064049_13 e :=
  complete_iff check_7f8e15064049_13 e
example : tests check_7f8e15064049_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十七条（节选）　市、县（市、区）志愿服务工作机构应当会同民政等有关部门加强对志愿服务组织、志愿服务团队开展能力测评、技能培训等工作的指导，
会同办理
-/
def check_7f8e15064049_17 : Rule := ⟨.joint, "市、县（市、区）志愿服务工作机构", "会同民政等有关部门", "加强对志愿服务组织、志愿服务团队开展能力测评、技能培训等工作的指导"⟩
theorem rule_7f8e15064049_17 (e : Evidence) :
    review check_7f8e15064049_17 e = .complete ↔ fulfilled check_7f8e15064049_17 e :=
  complete_iff check_7f8e15064049_17 e
example : tests check_7f8e15064049_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十九条（节选）　市、县（市、区）志愿服务工作机构应当会同有关部门建立志愿服务激励机制，
会同办理
-/
def check_7f8e15064049_19 : Rule := ⟨.joint, "市、县（市、区）志愿服务工作机构", "会同有关部门", "建立志愿服务激励机制"⟩
theorem rule_7f8e15064049_19 (e : Evidence) :
    review check_7f8e15064049_19 e = .complete ↔ fulfilled check_7f8e15064049_19 e :=
  complete_iff check_7f8e15064049_19 e
example : tests check_7f8e15064049_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十二条（节选）　施工完成后，应当及时清理施工场地，
及时办理
-/
def check_7983f969d207_22 : Rule := ⟨.time, "施工完成后，", "及时", "清理施工场地"⟩
theorem rule_7983f969d207_22 (e : Evidence) :
    review check_7983f969d207_22 e = .complete ↔ fulfilled check_7983f969d207_22 e :=
  complete_iff check_7983f969d207_22 e
example : tests check_7983f969d207_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十八条（节选）　活动结束后，应当及时清除临时设施，
及时办理
-/
def check_7983f969d207_28 : Rule := ⟨.time, "活动结束后，", "及时", "清除临时设施"⟩
theorem rule_7983f969d207_28 (e : Evidence) :
    review check_7983f969d207_28 e = .complete ↔ fulfilled check_7983f969d207_28 e :=
  complete_iff check_7983f969d207_28 e
example : tests check_7983f969d207_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十六条（节选）　施工完成后，应当及时清理场地，
及时办理
-/
def check_7ffb79c0b015_16 : Rule := ⟨.time, "施工完成后，", "及时", "清理场地"⟩
theorem rule_7ffb79c0b015_16 (e : Evidence) :
    review check_7ffb79c0b015_16 e = .complete ↔ fulfilled check_7ffb79c0b015_16 e :=
  complete_iff check_7ffb79c0b015_16 e
example : tests check_7ffb79c0b015_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十三条（节选）　水库管理机构或者水库所有人应当按照国家和自治区的有关规定编制水库调度规程，
依指定依据办理
-/
def check_1577178cee66_13 : Rule := ⟨.basis, "水库管理机构或者水库所有人", "按照国家和自治区的有关规定", "编制水库调度规程"⟩
theorem rule_1577178cee66_13 (e : Evidence) :
    review check_1577178cee66_13 e = .complete ↔ fulfilled check_1577178cee66_13 e :=
  complete_iff check_1577178cee66_13 e
example : tests check_1577178cee66_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十九条（节选）　经鉴定为病险水库的，水库管理机构或者水库所有人应当及时制定除险加固方案，
及时办理
-/
def check_1577178cee66_19 : Rule := ⟨.time, "经鉴定为病险水库的，水库管理机构或者水库所有人", "及时", "制定除险加固方案"⟩
theorem rule_1577178cee66_19 (e : Evidence) :
    review check_1577178cee66_19 e = .complete ↔ fulfilled check_1577178cee66_19 e :=
  complete_iff check_1577178cee66_19 e
example : tests check_1577178cee66_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第五条（节选）　公安、自然资源、住房和城乡建设、气象、供水、供电、燃气、通信等部门和单位，应当及时无偿提供涉及消防安全和灭火救援工作的信息资料。
及时办理
-/
def check_4ce3e9d15f02_5 : Rule := ⟨.time, "公安、自然资源、住房和城乡建设、气象、供水、供电、燃气、通信等部门和单位，", "及时", "无偿提供涉及消防安全和灭火救援工作的信息资料"⟩
theorem rule_4ce3e9d15f02_5 (e : Evidence) :
    review check_4ce3e9d15f02_5 e = .complete ↔ fulfilled check_4ce3e9d15f02_5 e :=
  complete_iff check_4ce3e9d15f02_5 e
example : tests check_4ce3e9d15f02_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十一条（节选）　市、县（区）人民政府应当每年组织国家综合性消防救援队、专职消防队与交通运输、卫生健康、生态环境、气象、地震、测绘、供水、供电、供气、通信等有关单位和其他应急救援队伍开展消防演练。
逐年办理
-/
def check_4ce3e9d15f02_21 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "组织国家综合性消防救援队、专职消防队与交通运输、卫生健康、生态环境、气象、地震、测绘、供水、供电、供气、通信等有关单位和其他应急救援队伍开展消防演练"⟩
theorem rule_4ce3e9d15f02_21 (e : Evidence) :
    review check_4ce3e9d15f02_21 e = .complete ↔ fulfilled check_4ce3e9d15f02_21 e :=
  complete_iff check_4ce3e9d15f02_21 e
example : tests check_4ce3e9d15f02_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十二条（节选）　爱卫会及其成员单位应当及时受理、调查投诉举报事项，
及时办理
-/
def check_5c3f6b84805c_12 : Rule := ⟨.time, "爱卫会及其成员单位", "及时", "受理、调查投诉举报事项"⟩
theorem rule_5c3f6b84805c_12 (e : Evidence) :
    review check_5c3f6b84805c_12 e = .complete ↔ fulfilled check_5c3f6b84805c_12 e :=
  complete_iff check_5c3f6b84805c_12 e
example : tests check_5c3f6b84805c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十六条（节选）　公共厕所应当免费向公众开放。
免费办理
-/
def check_5c3f6b84805c_36 : Rule := ⟨.free, "公共厕所", "免费", "向公众开放"⟩
theorem rule_5c3f6b84805c_36 (e : Evidence) :
    review check_5c3f6b84805c_36 e = .complete ↔ fulfilled check_5c3f6b84805c_36 e :=
  complete_iff check_5c3f6b84805c_36 e
example : tests check_5c3f6b84805c_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四十二条（节选）　爱卫会应当定期免费开展病媒生物预防控制专（兼）职管理人员和专业技术人员培训。
周期办理
-/
def check_5c3f6b84805c_42 : Rule := ⟨.period, "爱卫会", "定期", "免费开展病媒生物预防控制专（兼）职管理人员和专业技术人员培训"⟩
theorem rule_5c3f6b84805c_42 (e : Evidence) :
    review check_5c3f6b84805c_42 e = .complete ↔ fulfilled check_5c3f6b84805c_42 e :=
  complete_iff check_5c3f6b84805c_42 e
example : tests check_5c3f6b84805c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十六条（节选）　按摩服务业经营者对凌晨二时至八时在场所内接受服务的人员，应当如实记录其姓名、住址、身份证件种类和号码等信息。
如实提供
-/
def check_18dd069506f0_16 : Rule := ⟨.truthful, "按摩服务业经营者对凌晨二时至八时在场所内接受服务的人员，", "如实", "记录其姓名、住址、身份证件种类和号码等信息"⟩
theorem rule_18dd069506f0_16 (e : Evidence) :
    review check_18dd069506f0_16 e = .complete ↔ fulfilled check_18dd069506f0_16 e :=
  complete_iff check_18dd069506f0_16 e
example : tests check_18dd069506f0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十三条（节选）　接到检举、控告的部门应当及时依法处理。
及时办理
-/
def check_19822b9404c3_13 : Rule := ⟨.time, "接到检举、控告的部门", "及时", "依法处理"⟩
theorem rule_19822b9404c3_13 (e : Evidence) :
    review check_19822b9404c3_13 e = .complete ↔ fulfilled check_19822b9404c3_13 e :=
  complete_iff check_19822b9404c3_13 e
example : tests check_19822b9404c3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第二十条（节选）　重大灾害性、突发性事件所在地的单位和个人，应当及时给予急、危、重伤病员紧急援助，
及时办理
-/
def check_22dd605bb453_20 : Rule := ⟨.time, "重大灾害性、突发性事件所在地的单位和个人，", "及时", "给予急、危、重伤病员紧急援助"⟩
theorem rule_22dd605bb453_20 (e : Evidence) :
    review check_22dd605bb453_20 e = .complete ↔ fulfilled check_22dd605bb453_20 e :=
  complete_iff check_22dd605bb453_20 e
example : tests check_22dd605bb453_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第三十二条（节选）　医疗机构、红十字会应当定期在街道、社区开展医疗急救常识宣传和技术培训。
周期办理
-/
def check_22dd605bb453_32 : Rule := ⟨.period, "医疗机构、红十字会", "定期", "在街道、社区开展医疗急救常识宣传和技术培训"⟩
theorem rule_22dd605bb453_32 (e : Evidence) :
    review check_22dd605bb453_32 e = .complete ↔ fulfilled check_22dd605bb453_32 e :=
  complete_iff check_22dd605bb453_32 e
example : tests check_22dd605bb453_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第九条（节选）　数字化城市监督管理机构巡查时发现在建工程项目未按照规定设置规划公示牌，或者发现违法建设的，应当立即通报查处机关。
立即办理
-/
def check_c3eb31063bae_9 : Rule := ⟨.time, "数字化城市监督管理机构巡查时发现在建工程项目未按照规定设置规划公示牌，或者发现违法建设的，", "立即", "通报查处机关"⟩
theorem rule_c3eb31063bae_9 (e : Evidence) :
    review check_c3eb31063bae_9 e = .complete ↔ fulfilled check_c3eb31063bae_9 e :=
  complete_iff check_c3eb31063bae_9 e
example : tests check_c3eb31063bae_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十六条（节选）　公安机关交通管理部门发现允许社会机动车辆通行的广场、公共停车场等公众场所存在交通安全隐患的，应当及时向其管理人提出消除隐患的建议，
及时办理
-/
def check_c0ea741b3101_16 : Rule := ⟨.time, "公安机关交通管理部门发现允许社会机动车辆通行的广场、公共停车场等公众场所存在交通安全隐患的，", "及时", "向其管理人提出消除隐患的建议"⟩
theorem rule_c0ea741b3101_16 (e : Evidence) :
    review check_c0ea741b3101_16 e = .complete ↔ fulfilled check_c0ea741b3101_16 e :=
  complete_iff check_c0ea741b3101_16 e
example : tests check_c0ea741b3101_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二十八条（节选）　县（区）人民政府接到供水单位报告后，应当及时采取有效措施防治污染或者进行应急处置，
及时办理
-/
def check_0c6ee43ad832_28 : Rule := ⟨.time, "县（区）人民政府接到供水单位报告后，", "及时", "采取有效措施防治污染或者进行应急处置"⟩
theorem rule_0c6ee43ad832_28 (e : Evidence) :
    review check_0c6ee43ad832_28 e = .complete ↔ fulfilled check_0c6ee43ad832_28 e :=
  complete_iff check_0c6ee43ad832_28 e
example : tests check_0c6ee43ad832_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三十三条（节选）　环境保护行政主管部门应当及时向社会公布水污染事故信息。
及时办理
-/
def check_0c6ee43ad832_33 : Rule := ⟨.time, "环境保护行政主管部门", "及时", "向社会公布水污染事故信息"⟩
theorem rule_0c6ee43ad832_33 (e : Evidence) :
    review check_0c6ee43ad832_33 e = .complete ↔ fulfilled check_0c6ee43ad832_33 e :=
  complete_iff check_0c6ee43ad832_33 e
example : tests check_0c6ee43ad832_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十二条（节选）　经济技术开发区的发展纳入南宁市城市总体规划和土地利用总体规划并实行统一管理，确有必要扩大管理范围或调整区位的，应当按照国家级经济技术开发区的有关规定报请审批。
依指定依据办理
-/
def check_be165f0c0486_12 : Rule := ⟨.basis, "经济技术开发区的发展纳入南宁市城市总体规划和土地利用总体规划并实行统一管理，确有必要扩大管理范围或调整区位的，", "按照国家级经济技术开发区的有关规定", "报请审批"⟩
theorem rule_be165f0c0486_12 (e : Evidence) :
    review check_be165f0c0486_12 e = .complete ↔ fulfilled check_be165f0c0486_12 e :=
  complete_iff check_be165f0c0486_12 e
example : tests check_be165f0c0486_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
