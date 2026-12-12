import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十五条（节选）　市人民政府教育督导机构应当会同市教育、财政、统计部门对县级市、区人民政府义务教育经费投入和执行情况定期进行督导，
会同办理
-/
def check_823bd5d3c5d8_35 : Rule := ⟨.joint, "市人民政府教育督导机构", "会同市教育、财政、统计部门", "对县级市、区人民政府义务教育经费投入和执行情况定期进行督导"⟩
theorem rule_823bd5d3c5d8_35 (e : Evidence) :
    review check_823bd5d3c5d8_35 e = .complete ↔ fulfilled check_823bd5d3c5d8_35 e :=
  complete_iff check_823bd5d3c5d8_35 e
example : tests check_823bd5d3c5d8_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第十三条（节选）　产品质量检验机构应当及时将检验结果通知被检查者并报送检验任务下达部门。
及时办理
-/
def check_c211ec5f449d_13 : Rule := ⟨.time, "产品质量检验机构", "及时", "将检验结果通知被检查者并报送检验任务下达部门"⟩
theorem rule_c211ec5f449d_13 (e : Evidence) :
    review check_c211ec5f449d_13 e = .complete ↔ fulfilled check_c211ec5f449d_13 e :=
  complete_iff check_c211ec5f449d_13 e
example : tests check_c211ec5f449d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第二十八条（节选）　协商双方应当定期对工资协议的履行情况进行检查，
周期办理
-/
def check_6678eb062d16_28 : Rule := ⟨.period, "协商双方", "定期", "对工资协议的履行情况进行检查"⟩
theorem rule_6678eb062d16_28 (e : Evidence) :
    review check_6678eb062d16_28 e = .complete ↔ fulfilled check_6678eb062d16_28 e :=
  complete_iff check_6678eb062d16_28 e
example : tests check_6678eb062d16_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十六条（节选）　市、县级市、区人民政府应当会同司法机关完善知识产权快速协同保护机制，
会同办理
-/
def check_fdb5285a6d90_26 : Rule := ⟨.joint, "市、县级市、区人民政府", "会同司法机关", "完善知识产权快速协同保护机制"⟩
theorem rule_fdb5285a6d90_26 (e : Evidence) :
    review check_fdb5285a6d90_26 e = .complete ↔ fulfilled check_fdb5285a6d90_26 e :=
  complete_iff check_fdb5285a6d90_26 e
example : tests check_fdb5285a6d90_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十六条（节选）　对市场主体提出异议的信用信息，有关部门和单位应当及时采取核查、更正、删除、回复等必要处理措施。
及时办理
-/
def check_fdb5285a6d90_56 : Rule := ⟨.time, "对市场主体提出异议的信用信息，有关部门和单位", "及时", "采取核查、更正、删除、回复等必要处理措施"⟩
theorem rule_fdb5285a6d90_56 (e : Evidence) :
    review check_fdb5285a6d90_56 e = .complete ↔ fulfilled check_fdb5285a6d90_56 e :=
  complete_iff check_fdb5285a6d90_56 e
example : tests check_fdb5285a6d90_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十四条（节选）　公安机关应当会同有关部门制定低空飞行安全管理应急预案并定期演练，
会同办理
-/
def check_87fabaf35add_44 : Rule := ⟨.joint, "公安机关", "会同有关部门", "制定低空飞行安全管理应急预案并定期演练"⟩
theorem rule_87fabaf35add_44 (e : Evidence) :
    review check_87fabaf35add_44 e = .complete ↔ fulfilled check_87fabaf35add_44 e :=
  complete_iff check_87fabaf35add_44 e
example : tests check_87fabaf35add_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第五十二条（节选）　在发生或者可能发生国家安全数据以及单位和个人信息相关数据泄露、丢失和损毁的情况时，应当立即采取补救措施，
立即办理
-/
def check_87fabaf35add_52 : Rule := ⟨.time, "在发生或者可能发生国家安全数据以及单位和个人信息相关数据泄露、丢失和损毁的情况时，", "立即", "采取补救措施"⟩
theorem rule_87fabaf35add_52 (e : Evidence) :
    review check_87fabaf35add_52 e = .complete ↔ fulfilled check_87fabaf35add_52 e :=
  complete_iff check_87fabaf35add_52 e
example : tests check_87fabaf35add_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十九条（节选）　建设单位、施工单位在施工中造成供水设施损坏的，应当及时通知供水企业修复，
及时办理
-/
def check_6c0c2b241c1d_29 : Rule := ⟨.time, "建设单位、施工单位在施工中造成供水设施损坏的，", "及时", "通知供水企业修复"⟩
theorem rule_6c0c2b241c1d_29 (e : Evidence) :
    review check_6c0c2b241c1d_29 e = .complete ↔ fulfilled check_6c0c2b241c1d_29 e :=
  complete_iff check_6c0c2b241c1d_29 e
example : tests check_6c0c2b241c1d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十四条（节选）　地方金融监管部门应当会同有关部门加强对中小企业上市工作的指导。
会同办理
-/
def check_f3e718aa6b43_14 : Rule := ⟨.joint, "地方金融监管部门", "会同有关部门", "加强对中小企业上市工作的指导"⟩
theorem rule_f3e718aa6b43_14 (e : Evidence) :
    review check_f3e718aa6b43_14 e = .complete ↔ fulfilled check_f3e718aa6b43_14 e :=
  complete_iff check_f3e718aa6b43_14 e
example : tests check_f3e718aa6b43_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十条（节选）　公共汽车站点应当按照地名管理的规定使用标准地名，
依指定依据办理
-/
def check_2d1b19d5a5cd_30 : Rule := ⟨.basis, "公共汽车站点", "按照地名管理的规定", "使用标准地名"⟩
theorem rule_2d1b19d5a5cd_30 (e : Evidence) :
    review check_2d1b19d5a5cd_30 e = .complete ↔ fulfilled check_2d1b19d5a5cd_30 e :=
  complete_iff check_2d1b19d5a5cd_30 e
example : tests check_2d1b19d5a5cd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十二条（节选）　公共汽车场站、候车亭、站牌等设施应当定期维护保养，
周期办理
-/
def check_2d1b19d5a5cd_32 : Rule := ⟨.period, "公共汽车场站、候车亭、站牌等设施", "定期", "维护保养"⟩
theorem rule_2d1b19d5a5cd_32 (e : Evidence) :
    review check_2d1b19d5a5cd_32 e = .complete ↔ fulfilled check_2d1b19d5a5cd_32 e :=
  complete_iff check_2d1b19d5a5cd_32 e
example : tests check_2d1b19d5a5cd_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十八条（节选）　公共交通运营发生突发事件的，公共交通经营企业应当立即启动应急预案，
立即办理
-/
def check_2d1b19d5a5cd_38 : Rule := ⟨.time, "公共交通运营发生突发事件的，公共交通经营企业", "立即", "启动应急预案"⟩
theorem rule_2d1b19d5a5cd_38 (e : Evidence) :
    review check_2d1b19d5a5cd_38 e = .complete ↔ fulfilled check_2d1b19d5a5cd_38 e :=
  complete_iff check_2d1b19d5a5cd_38 e
example : tests check_2d1b19d5a5cd_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十五条（节选）　市、县级市公安机关应当会同交通运输、城乡规划、建设等部门根据道路条件、交通状况，
会同办理
-/
def check_2d1b19d5a5cd_45 : Rule := ⟨.joint, "市、县级市公安机关", "会同交通运输、城乡规划、建设等部门", "根据道路条件、交通状况"⟩
theorem rule_2d1b19d5a5cd_45 (e : Evidence) :
    review check_2d1b19d5a5cd_45 e = .complete ↔ fulfilled check_2d1b19d5a5cd_45 e :=
  complete_iff check_2d1b19d5a5cd_45 e
example : tests check_2d1b19d5a5cd_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十九条（节选）　公路建设项目应当按照国家和省有关规定实行法人负责制度、招标投标制度、工程监理制度、合同管理制度、质量安全监督制度。
依指定依据办理
-/
def check_583625fa1c80_19 : Rule := ⟨.basis, "公路建设项目", "按照国家和省有关规定", "实行法人负责制度、招标投标制度、工程监理制度、合同管理制度、质量安全监督制度"⟩
theorem rule_583625fa1c80_19 (e : Evidence) :
    review check_583625fa1c80_19 e = .complete ↔ fulfilled check_583625fa1c80_19 e :=
  complete_iff check_583625fa1c80_19 e
example : tests check_583625fa1c80_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十七条（节选）　公路养护工程应当按照有关规定实行招标投标、工程监理、合同管理和竣工验收等制度。
依指定依据办理
-/
def check_583625fa1c80_27 : Rule := ⟨.basis, "公路养护工程", "按照有关规定", "实行招标投标、工程监理、合同管理和竣工验收等制度"⟩
theorem rule_583625fa1c80_27 (e : Evidence) :
    review check_583625fa1c80_27 e = .complete ↔ fulfilled check_583625fa1c80_27 e :=
  complete_iff check_583625fa1c80_27 e
example : tests check_583625fa1c80_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十二条（节选）　任何单位和个人造成公路、公路附属设施损坏，应当立即报告公路养护管理机构，
立即办理
-/
def check_583625fa1c80_42 : Rule := ⟨.time, "任何单位和个人造成公路、公路附属设施损坏，", "立即", "报告公路养护管理机构"⟩
theorem rule_583625fa1c80_42 (e : Evidence) :
    review check_583625fa1c80_42 e = .complete ↔ fulfilled check_583625fa1c80_42 e :=
  complete_iff check_583625fa1c80_42 e
example : tests check_583625fa1c80_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十七条（节选）　市、县级市、区人民政府应当及时组织交通运输、城市管理、公安、市场监管等部门，
及时办理
-/
def check_583625fa1c80_47 : Rule := ⟨.time, "市、县级市、区人民政府", "及时", "组织交通运输、城市管理、公安、市场监管等部门"⟩
theorem rule_583625fa1c80_47 (e : Evidence) :
    review check_583625fa1c80_47 e = .complete ↔ fulfilled check_583625fa1c80_47 e :=
  complete_iff check_583625fa1c80_47 e
example : tests check_583625fa1c80_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十四条（节选）　乘客、用户投诉计价器失准，运输管理机构应当立即封存计价器和附设装置，
立即办理
-/
def check_75b813b18933_34 : Rule := ⟨.time, "乘客、用户投诉计价器失准，运输管理机构", "立即", "封存计价器和附设装置"⟩
theorem rule_75b813b18933_34 (e : Evidence) :
    review check_75b813b18933_34 e = .complete ↔ fulfilled check_75b813b18933_34 e :=
  complete_iff check_75b813b18933_34 e
example : tests check_75b813b18933_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第六十二条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关应当及时对地方性法规进行清理，
及时办理
-/
def check_277a9dd402aa_62 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关", "及时", "对地方性法规进行清理"⟩
theorem rule_277a9dd402aa_62 (e : Evidence) :
    review check_277a9dd402aa_62 e = .complete ↔ fulfilled check_277a9dd402aa_62 e :=
  complete_iff check_277a9dd402aa_62 e
example : tests check_277a9dd402aa_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十七条（节选）　司法机关的工作计划，总结、重要工作情况等材料，应当及时报送同级人大常委会。
及时办理
-/
def check_1a3fe46da0c2_17 : Rule := ⟨.time, "司法机关的工作计划，总结、重要工作情况等材料，", "及时", "报送同级人大常委会"⟩
theorem rule_1a3fe46da0c2_17 (e : Evidence) :
    review check_1a3fe46da0c2_17 e = .complete ↔ fulfilled check_1a3fe46da0c2_17 e :=
  complete_iff check_1a3fe46da0c2_17 e
example : tests check_1a3fe46da0c2_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十三条（节选）　市、县级市、区人民政府应当定期对下一级人民政府和美乡村工作情况开展监督检查。
周期办理
-/
def check_11cef00b7965_63 : Rule := ⟨.period, "市、县级市、区人民政府", "定期", "对下一级人民政府和美乡村工作情况开展监督检查"⟩
theorem rule_11cef00b7965_63 (e : Evidence) :
    review check_11cef00b7965_63 e = .complete ↔ fulfilled check_11cef00b7965_63 e :=
  complete_iff check_11cef00b7965_63 e
example : tests check_11cef00b7965_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十四条（节选）　市、县级市、区人民政府应当定期向本级人民代表大会或者其常务委员会报告和美乡村工作情况。
周期办理
-/
def check_11cef00b7965_64 : Rule := ⟨.period, "市、县级市、区人民政府", "定期", "向本级人民代表大会或者其常务委员会报告和美乡村工作情况"⟩
theorem rule_11cef00b7965_64 (e : Evidence) :
    review check_11cef00b7965_64 e = .complete ↔ fulfilled check_11cef00b7965_64 e :=
  complete_iff check_11cef00b7965_64 e
example : tests check_11cef00b7965_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十条（节选）　因交通事故造成城市照明设施损坏的，公安机关交通管理部门处置交通事故时应当及时通知城市照明管理机构。
及时办理
-/
def check_40e31bcb6950_30 : Rule := ⟨.time, "因交通事故造成城市照明设施损坏的，公安机关交通管理部门处置交通事故时", "及时", "通知城市照明管理机构"⟩
theorem rule_40e31bcb6950_30 (e : Evidence) :
    review check_40e31bcb6950_30 e = .complete ↔ fulfilled check_40e31bcb6950_30 e :=
  complete_iff check_40e31bcb6950_30 e
example : tests check_40e31bcb6950_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第七条（节选）　城市中的单位和有劳动能力的公民，应当按照国家和省有关规定履行植树和其他绿化城市的义务。
依指定依据办理
-/
def check_de93a6ce8d7a_7 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "按照国家和省有关规定", "履行植树和其他绿化城市的义务"⟩
theorem rule_de93a6ce8d7a_7 (e : Evidence) :
    review check_de93a6ce8d7a_7 e = .complete ↔ fulfilled check_de93a6ce8d7a_7 e :=
  complete_iff check_de93a6ce8d7a_7 e
example : tests check_de93a6ce8d7a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第六条（节选）　对保护城市道路做出显著成绩的单位和个人，市、县级市、区人民政府应当按照国家和省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_c208b48f7dc5_6 : Rule := ⟨.basis, "对保护城市道路做出显著成绩的单位和个人，市、县级市、区人民政府", "按照国家和省有关规定", "给予表彰、奖励"⟩
theorem rule_c208b48f7dc5_6 (e : Evidence) :
    review check_c208b48f7dc5_6 e = .complete ↔ fulfilled check_c208b48f7dc5_6 e :=
  complete_iff check_c208b48f7dc5_6 e
example : tests check_c208b48f7dc5_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十条（节选）　广播、电视、报刊、互联网等媒体和通信运营商应当免费发布见义勇为公益广告，
免费办理
-/
def check_58f8394d5e5b_10 : Rule := ⟨.free, "广播、电视、报刊、互联网等媒体和通信运营商", "免费", "发布见义勇为公益广告"⟩
theorem rule_58f8394d5e5b_10 (e : Evidence) :
    review check_58f8394d5e5b_10 e = .complete ↔ fulfilled check_58f8394d5e5b_10 e :=
  complete_iff check_58f8394d5e5b_10 e
example : tests check_58f8394d5e5b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十一条（节选）　市、县级市、区人民政府应当定期开展对见义勇为人员的褒扬奖励工作；
周期办理
-/
def check_58f8394d5e5b_21 : Rule := ⟨.period, "市、县级市、区人民政府", "定期", "开展对见义勇为人员的褒扬奖励工作"⟩
theorem rule_58f8394d5e5b_21 (e : Evidence) :
    review check_58f8394d5e5b_21 e = .complete ↔ fulfilled check_58f8394d5e5b_21 e :=
  complete_iff check_58f8394d5e5b_21 e
example : tests check_58f8394d5e5b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十五条（节选）　市、县级市、区人民政府及其民政部门、见义勇为基金会应当每年对见义勇为烈士的遗属进行慰问。
逐年办理
-/
def check_58f8394d5e5b_35 : Rule := ⟨.period, "市、县级市、区人民政府及其民政部门、见义勇为基金会", "每年", "对见义勇为烈士的遗属进行慰问"⟩
theorem rule_58f8394d5e5b_35 (e : Evidence) :
    review check_58f8394d5e5b_35 e = .complete ↔ fulfilled check_58f8394d5e5b_35 e :=
  complete_iff check_58f8394d5e5b_35 e
example : tests check_58f8394d5e5b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十六条（节选）　见义勇为人员或者其近亲属因见义勇为遭受人身损害、财产损失，以及因见义勇为引起其他民事权益纠纷请求法律援助的，法律援助机构应当及时提供法律援助。
及时办理
-/
def check_58f8394d5e5b_46 : Rule := ⟨.time, "见义勇为人员或者其近亲属因见义勇为遭受人身损害、财产损失，以及因见义勇为引起其他民事权益纠纷请求法律援助的，法律援助机构", "及时", "提供法律援助"⟩
theorem rule_58f8394d5e5b_46 (e : Evidence) :
    review check_58f8394d5e5b_46 e = .complete ↔ fulfilled check_58f8394d5e5b_46 e :=
  complete_iff check_58f8394d5e5b_46 e
example : tests check_58f8394d5e5b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十六条（节选）　危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，应当按照国家有关规定配备相关专业的注册安全工程师从事安全生产管理工作。
依指定依据办理
-/
def check_3f1138a69e6d_16 : Rule := ⟨.basis, "危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，", "按照国家有关规定", "配备相关专业的注册安全工程师从事安全生产管理工作"⟩
theorem rule_3f1138a69e6d_16 (e : Evidence) :
    review check_3f1138a69e6d_16 e = .complete ↔ fulfilled check_3f1138a69e6d_16 e :=
  complete_iff check_3f1138a69e6d_16 e
example : tests check_3f1138a69e6d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十一条（节选）　负有安全生产监督管理职责的部门负责人接到事故报告后，应当立即赶赴事故现场，
立即办理
-/
def check_3f1138a69e6d_71 : Rule := ⟨.time, "负有安全生产监督管理职责的部门负责人接到事故报告后，", "立即", "赶赴事故现场"⟩
theorem rule_3f1138a69e6d_71 (e : Evidence) :
    review check_3f1138a69e6d_71 e = .complete ↔ fulfilled check_3f1138a69e6d_71 e :=
  complete_iff check_3f1138a69e6d_71 e
example : tests check_3f1138a69e6d_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十二条（节选）　接到主管机关许可的通知后，决定不举行集会、游行、示威的，应当及时告知主管机关，
及时办理
-/
def check_f5dd9a29fb18_12 : Rule := ⟨.time, "接到主管机关许可的通知后，决定不举行集会、游行、示威的，", "及时", "告知主管机关"⟩
theorem rule_f5dd9a29fb18_12 (e : Evidence) :
    review check_f5dd9a29fb18_12 e = .complete ↔ fulfilled check_f5dd9a29fb18_12 e :=
  complete_iff check_f5dd9a29fb18_12 e
example : tests check_f5dd9a29fb18_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十七条（节选）　工会劳动法律监督员发现用人单位违反劳动法律、法规，应当及时向工会或者工会劳动法律监督组织报告，
及时办理
-/
def check_1537a836cdbf_17 : Rule := ⟨.time, "工会劳动法律监督员发现用人单位违反劳动法律、法规，", "及时", "向工会或者工会劳动法律监督组织报告"⟩
theorem rule_1537a836cdbf_17 (e : Evidence) :
    review check_1537a836cdbf_17 e = .complete ↔ fulfilled check_1537a836cdbf_17 e :=
  complete_iff check_1537a836cdbf_17 e
example : tests check_1537a836cdbf_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十一条（节选）　公共厕所应当免费向社会开放。
免费办理
-/
def check_c19bf90261c5_31 : Rule := ⟨.free, "公共厕所", "免费", "向社会开放"⟩
theorem rule_c19bf90261c5_31 (e : Evidence) :
    review check_c19bf90261c5_31 e = .complete ↔ fulfilled check_c19bf90261c5_31 e :=
  complete_iff check_c19bf90261c5_31 e
example : tests check_c19bf90261c5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十条（节选）　从事建筑垃圾运输的单位应当按照国家有关规定向城市管理部门申请建筑垃圾处置（运输）核准。
依指定依据办理
-/
def check_48608b8dc31b_20 : Rule := ⟨.basis, "从事建筑垃圾运输的单位", "按照国家有关规定", "向城市管理部门申请建筑垃圾处置（运输）核准"⟩
theorem rule_48608b8dc31b_20 (e : Evidence) :
    review check_48608b8dc31b_20 e = .complete ↔ fulfilled check_48608b8dc31b_20 e :=
  complete_iff check_48608b8dc31b_20 e
example : tests check_48608b8dc31b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十六条（节选）　无法在施工现场进行资源化利用的建筑垃圾，应当及时清运至其他指定处置场所或者委托具备相应能力的建筑垃圾处置企业进行再生利用。
及时办理
-/
def check_48608b8dc31b_26 : Rule := ⟨.time, "无法在施工现场进行资源化利用的建筑垃圾，", "及时", "清运至其他指定处置场所或者委托具备相应能力的建筑垃圾处置企业进行再生利用"⟩
theorem rule_48608b8dc31b_26 (e : Evidence) :
    review check_48608b8dc31b_26 e = .complete ↔ fulfilled check_48608b8dc31b_26 e :=
  complete_iff check_48608b8dc31b_26 e
example : tests check_48608b8dc31b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十五条（节选）　通信工程、有线广播电视传输覆盖网、环境保护设施、特种设备等交付使用前应当按照相关规定进行验收。
依指定依据办理
-/
def check_baea46f1855e_45 : Rule := ⟨.basis, "通信工程、有线广播电视传输覆盖网、环境保护设施、特种设备等交付使用前", "按照相关规定", "进行验收"⟩
theorem rule_baea46f1855e_45 (e : Evidence) :
    review check_baea46f1855e_45 e = .complete ↔ fulfilled check_baea46f1855e_45 e :=
  complete_iff check_baea46f1855e_45 e
example : tests check_baea46f1855e_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十九条（节选）　市、县级市、区人民代表大会常务委员会应当每年至少召开一次开发区人大代表联席会议，
逐年办理
-/
def check_c940665d0840_19 : Rule := ⟨.period, "市、县级市、区人民代表大会常务委员会", "每年", "至少召开一次开发区人大代表联席会议"⟩
theorem rule_c940665d0840_19 (e : Evidence) :
    review check_c940665d0840_19 e = .complete ↔ fulfilled check_c940665d0840_19 e :=
  complete_iff check_c940665d0840_19 e
example : tests check_c940665d0840_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十七条（节选）　房屋安全责任人是危险房屋治理的责任主体，应当及时采取治理措施。
及时办理
-/
def check_f073d67d341c_27 : Rule := ⟨.time, "房屋安全责任人是危险房屋治理的责任主体，", "及时", "采取治理措施"⟩
theorem rule_f073d67d341c_27 (e : Evidence) :
    review check_f073d67d341c_27 e = .complete ↔ fulfilled check_f073d67d341c_27 e :=
  complete_iff check_f073d67d341c_27 e
example : tests check_f073d67d341c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十一条（节选）　申请领取排水许可证，应当按照国家规定提交相关材料。
依指定依据办理
-/
def check_949201351e5f_21 : Rule := ⟨.basis, "申请领取排水许可证，", "按照国家规定", "提交相关材料"⟩
theorem rule_949201351e5f_21 (e : Evidence) :
    review check_949201351e5f_21 e = .complete ↔ fulfilled check_949201351e5f_21 e :=
  complete_iff check_949201351e5f_21 e
example : tests check_949201351e5f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十五条（节选）　排水户因发生事故或者其他突发事件，排放的污水可能危及公共排水设施安全运行的，应当立即采取措施消除危害，
立即办理
-/
def check_949201351e5f_35 : Rule := ⟨.time, "排水户因发生事故或者其他突发事件，排放的污水可能危及公共排水设施安全运行的，", "立即", "采取措施消除危害"⟩
theorem rule_949201351e5f_35 (e : Evidence) :
    review check_949201351e5f_35 e = .complete ↔ fulfilled check_949201351e5f_35 e :=
  complete_iff check_949201351e5f_35 e
example : tests check_949201351e5f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十三条（节选）　排水管理机构应当定期对公共排水设施的运行维护情况进行检查和监测。
周期办理
-/
def check_949201351e5f_43 : Rule := ⟨.period, "排水管理机构", "定期", "对公共排水设施的运行维护情况进行检查和监测"⟩
theorem rule_949201351e5f_43 (e : Evidence) :
    review check_949201351e5f_43 e = .complete ↔ fulfilled check_949201351e5f_43 e :=
  complete_iff check_949201351e5f_43 e
example : tests check_949201351e5f_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十七条（节选）　市数据主管部门、市工业和信息化部门应当会同有关部门推进绿色高效的算力基础设施建设，
会同办理
-/
def check_0274cc242b2c_17 : Rule := ⟨.joint, "市数据主管部门、市工业和信息化部门", "会同有关部门", "推进绿色高效的算力基础设施建设"⟩
theorem rule_0274cc242b2c_17 (e : Evidence) :
    review check_0274cc242b2c_17 e = .complete ↔ fulfilled check_0274cc242b2c_17 e :=
  complete_iff check_0274cc242b2c_17 e
example : tests check_0274cc242b2c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十三条（节选）　市、县级市、区人民政府有关部门应当会同市场监管部门推进数字化领域相关标准体系建设，
会同办理
-/
def check_0274cc242b2c_43 : Rule := ⟨.joint, "市、县级市、区人民政府有关部门", "会同市场监管部门", "推进数字化领域相关标准体系建设"⟩
theorem rule_0274cc242b2c_43 (e : Evidence) :
    review check_0274cc242b2c_43 e = .complete ↔ fulfilled check_0274cc242b2c_43 e :=
  complete_iff check_0274cc242b2c_43 e
example : tests check_0274cc242b2c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第五十二条（节选）　市、县级市、区人民政府应当定期对本级数字化转型情况进行评估，
周期办理
-/
def check_0274cc242b2c_52 : Rule := ⟨.period, "市、县级市、区人民政府", "定期", "对本级数字化转型情况进行评估"⟩
theorem rule_0274cc242b2c_52 (e : Evidence) :
    review check_0274cc242b2c_52 e = .complete ↔ fulfilled check_0274cc242b2c_52 e :=
  complete_iff check_0274cc242b2c_52 e
example : tests check_0274cc242b2c_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第二十一条（节选）　数据提供单位应当及时依法处理并反馈。
及时办理
-/
def check_e2b87a45285a_21 : Rule := ⟨.time, "数据提供单位", "及时", "依法处理并反馈"⟩
theorem rule_e2b87a45285a_21 (e : Evidence) :
    review check_e2b87a45285a_21 e = .complete ↔ fulfilled check_e2b87a45285a_21 e :=
  complete_iff check_e2b87a45285a_21 e
example : tests check_e2b87a45285a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十七条（节选）　市、县级市、区人民政府应当依照法律、法规规定建立健全数据安全治理体系，
依指定依据办理
-/
def check_e2b87a45285a_37 : Rule := ⟨.basis, "市、县级市、区人民政府", "依照法律、法规规定", "建立健全数据安全治理体系"⟩
theorem rule_e2b87a45285a_37 (e : Evidence) :
    review check_e2b87a45285a_37 e = .complete ↔ fulfilled check_e2b87a45285a_37 e :=
  complete_iff check_e2b87a45285a_37 e
example : tests check_e2b87a45285a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十八条（节选）　市、县级市、区人民政府及其有关部门应当按照国家和省有关规定建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置等机制，
依指定依据办理
-/
def check_e2b87a45285a_38 : Rule := ⟨.basis, "市、县级市、区人民政府及其有关部门", "按照国家和省有关规定", "建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置等机制"⟩
theorem rule_e2b87a45285a_38 (e : Evidence) :
    review check_e2b87a45285a_38 e = .complete ↔ fulfilled check_e2b87a45285a_38 e :=
  complete_iff check_e2b87a45285a_38 e
example : tests check_e2b87a45285a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十三条（节选）　市精神文明建设工作机构应当定期对重点治理工作进行评估，
周期办理
-/
def check_f8e4ccbfedfb_23 : Rule := ⟨.period, "市精神文明建设工作机构", "定期", "对重点治理工作进行评估"⟩
theorem rule_f8e4ccbfedfb_23 (e : Evidence) :
    review check_f8e4ccbfedfb_23 e = .complete ↔ fulfilled check_f8e4ccbfedfb_23 e :=
  complete_iff check_f8e4ccbfedfb_23 e
example : tests check_f8e4ccbfedfb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十五条（节选）　旅游者人数可能达到最大承载量时，景区应当向社会公告并向当地人民政府和旅游主管部门报告，
社会公开
-/
def check_59f5b49100cd_15 : Rule := ⟨.publicNotice, "旅游者人数可能达到最大承载量时，景区", "向社会", "公告并向当地人民政府和旅游主管部门报告"⟩
theorem rule_59f5b49100cd_15 (e : Evidence) :
    review check_59f5b49100cd_15 e = .complete ↔ fulfilled check_59f5b49100cd_15 e :=
  complete_iff check_59f5b49100cd_15 e
example : tests check_59f5b49100cd_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十四条（节选）　改制为非公有制经济组织的，改制前及其改制过程中形成的档案归国家所有，应当及时向当地综合档案馆移交。
及时办理
-/
def check_494774c1e335_24 : Rule := ⟨.time, "改制为非公有制经济组织的，改制前及其改制过程中形成的档案归国家所有，", "及时", "向当地综合档案馆移交"⟩
theorem rule_494774c1e335_24 (e : Evidence) :
    review check_494774c1e335_24 e = .complete ↔ fulfilled check_494774c1e335_24 e :=
  complete_iff check_494774c1e335_24 e
example : tests check_494774c1e335_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十一条（节选）　举报人应当如实提供被举报人的姓名、单位、地址和涉嫌犯罪事实。
如实提供
-/
def check_814abf84965b_11 : Rule := ⟨.truthful, "举报人", "如实", "提供被举报人的姓名、单位、地址和涉嫌犯罪事实"⟩
theorem rule_814abf84965b_11 (e : Evidence) :
    review check_814abf84965b_11 e = .complete ↔ fulfilled check_814abf84965b_11 e :=
  complete_iff check_814abf84965b_11 e
example : tests check_814abf84965b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第九条（节选）　新闻媒体应当免费刊播残疾人公益广告、残疾人专场活动等相关公益节目。
免费办理
-/
def check_cd04728146cd_9 : Rule := ⟨.free, "新闻媒体", "免费", "刊播残疾人公益广告、残疾人专场活动等相关公益节目"⟩
theorem rule_cd04728146cd_9 (e : Evidence) :
    review check_cd04728146cd_9 e = .complete ↔ fulfilled check_cd04728146cd_9 e :=
  complete_iff check_cd04728146cd_9 e
example : tests check_cd04728146cd_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十七条（节选）　市、县级市、区人民政府应当每年从残疾人就业保障金中安排一定比例的资金，
逐年办理
-/
def check_cd04728146cd_27 : Rule := ⟨.period, "市、县级市、区人民政府", "每年", "从残疾人就业保障金中安排一定比例的资金"⟩
theorem rule_cd04728146cd_27 (e : Evidence) :
    review check_cd04728146cd_27 e = .complete ↔ fulfilled check_cd04728146cd_27 e :=
  complete_iff check_cd04728146cd_27 e
example : tests check_cd04728146cd_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第三十七条（节选）　残疾人联合会应当每年向社会公布本地区用人单位的残疾人就业安置情况。
逐年办理
-/
def check_cd04728146cd_37 : Rule := ⟨.period, "残疾人联合会", "每年", "向社会公布本地区用人单位的残疾人就业安置情况"⟩
theorem rule_cd04728146cd_37 (e : Evidence) :
    review check_cd04728146cd_37 e = .complete ↔ fulfilled check_cd04728146cd_37 e :=
  complete_iff check_cd04728146cd_37 e
example : tests check_cd04728146cd_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十四条（节选）　市、县级市电视台应当定期播出手语或者配有字幕的新闻节目。
周期办理
-/
def check_cd04728146cd_54 : Rule := ⟨.period, "市、县级市电视台", "定期", "播出手语或者配有字幕的新闻节目"⟩
theorem rule_cd04728146cd_54 (e : Evidence) :
    review check_cd04728146cd_54 e = .complete ↔ fulfilled check_cd04728146cd_54 e :=
  complete_iff check_cd04728146cd_54 e
example : tests check_cd04728146cd_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第二十七条（节选）　城镇污水集中处理设施的出水水质超过水污染物排放标准，或者水污染物排放总量超过控制指标的，运营单位应当立即采取措施消除、减轻危害后果，
立即办理
-/
def check_163d6b0a7b41_27 : Rule := ⟨.time, "城镇污水集中处理设施的出水水质超过水污染物排放标准，或者水污染物排放总量超过控制指标的，运营单位", "立即", "采取措施消除、减轻危害后果"⟩
theorem rule_163d6b0a7b41_27 (e : Evidence) :
    review check_163d6b0a7b41_27 e = .complete ↔ fulfilled check_163d6b0a7b41_27 e :=
  complete_iff check_163d6b0a7b41_27 e
example : tests check_163d6b0a7b41_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十八条（节选）　市、县级市发展改革部门应当会同生态环境、水利、供水等有关部门编制本行政区域内饮用水水源地安全保障规划，
会同办理
-/
def check_163d6b0a7b41_38 : Rule := ⟨.joint, "市、县级市发展改革部门", "会同生态环境、水利、供水等有关部门", "编制本行政区域内饮用水水源地安全保障规划"⟩
theorem rule_163d6b0a7b41_38 (e : Evidence) :
    review check_163d6b0a7b41_38 e = .complete ↔ fulfilled check_163d6b0a7b41_38 e :=
  complete_iff check_163d6b0a7b41_38 e
example : tests check_163d6b0a7b41_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十二条（节选）　重点计划用水户应当定期开展水平衡测试。
周期办理
-/
def check_27c77244cd8b_32 : Rule := ⟨.period, "重点计划用水户", "定期", "开展水平衡测试"⟩
theorem rule_27c77244cd8b_32 (e : Evidence) :
    review check_27c77244cd8b_32 e = .complete ↔ fulfilled check_27c77244cd8b_32 e :=
  complete_iff check_27c77244cd8b_32 e
example : tests check_27c77244cd8b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第八条（节选）　市、县级市测绘主管部门应当会同有关部门根据国家和上一级人民政府的基础测绘规划和本行政区域的实际情况，
会同办理
-/
def check_e4502911af3b_8 : Rule := ⟨.joint, "市、县级市测绘主管部门", "会同有关部门", "根据国家和上一级人民政府的基础测绘规划和本行政区域的实际情况"⟩
theorem rule_e4502911af3b_8 (e : Evidence) :
    review check_e4502911af3b_8 e = .complete ↔ fulfilled check_e4502911af3b_8 e :=
  complete_iff check_e4502911af3b_8 e
example : tests check_e4502911af3b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第九条（节选）　市、县级市发展改革部门应当会同同级测绘主管部门根据本行政区域基础测绘规划以及当年经济建设和社会发展实际情况，
会同办理
-/
def check_e4502911af3b_9 : Rule := ⟨.joint, "市、县级市发展改革部门", "会同同级测绘主管部门", "根据本行政区域基础测绘规划以及当年经济建设和社会发展实际情况"⟩
theorem rule_e4502911af3b_9 (e : Evidence) :
    review check_e4502911af3b_9 e = .complete ↔ fulfilled check_e4502911af3b_9 e :=
  complete_iff check_e4502911af3b_9 e
example : tests check_e4502911af3b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十六条（节选）　地下交通、隧道等经营管理单位应当定期检查通风排烟等消防设施，
周期办理
-/
def check_93335003cc38_26 : Rule := ⟨.period, "地下交通、隧道等经营管理单位", "定期", "检查通风排烟等消防设施"⟩
theorem rule_93335003cc38_26 (e : Evidence) :
    review check_93335003cc38_26 e = .complete ↔ fulfilled check_93335003cc38_26 e :=
  complete_iff check_93335003cc38_26 e
example : tests check_93335003cc38_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十一条（节选）　大型发电厂、民用机场、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地、被列为全国重点文物保护单位的古建筑群等单位，应当按照国家和省有关规定建立单位专职消防队。
依指定依据办理
-/
def check_93335003cc38_41 : Rule := ⟨.basis, "大型发电厂、民用机场、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地、被列为全国重点文物保护单位的古建筑群等单位，", "按照国家和省有关规定", "建立单位专职消防队"⟩
theorem rule_93335003cc38_41 (e : Evidence) :
    review check_93335003cc38_41 e = .complete ↔ fulfilled check_93335003cc38_41 e :=
  complete_iff check_93335003cc38_41 e
example : tests check_93335003cc38_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四十七条（节选）　燃气事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_4034f05c8b82_47 : Rule := ⟨.time, "燃气事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_4034f05c8b82_47 (e : Evidence) :
    review check_4034f05c8b82_47 e = .complete ↔ fulfilled check_4034f05c8b82_47 e :=
  complete_iff check_4034f05c8b82_47 e
example : tests check_4034f05c8b82_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第十五条（节选）　业主委员会任期届满三个月前，应当书面告知街道办事处（镇人民政府）。
书面方式
-/
def check_0ff0fc08b1af_15 : Rule := ⟨.written, "业主委员会任期届满三个月前，", "书面", "告知街道办事处（镇人民政府）"⟩
theorem rule_0ff0fc08b1af_15 (e : Evidence) :
    review check_0ff0fc08b1af_15 e = .complete ↔ fulfilled check_0ff0fc08b1af_15 e :=
  complete_iff check_0ff0fc08b1af_15 e
example : tests check_0ff0fc08b1af_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十五条（节选）　对献血后经检测血液不合格的，血站应当及时向献血者告知检测情况。
及时办理
-/
def check_9dd445fd9ce9_25 : Rule := ⟨.time, "对献血后经检测血液不合格的，血站", "及时", "向献血者告知检测情况"⟩
theorem rule_9dd445fd9ce9_25 (e : Evidence) :
    review check_9dd445fd9ce9_25 e = .complete ↔ fulfilled check_9dd445fd9ce9_25 e :=
  complete_iff check_9dd445fd9ce9_25 e
example : tests check_9dd445fd9ce9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第四十四条（节选）　市场监督管理部门接到电梯事故报告后，应当立即赶赴现场，
立即办理
-/
def check_899c1a097606_44 : Rule := ⟨.time, "市场监督管理部门接到电梯事故报告后，", "立即", "赶赴现场"⟩
theorem rule_899c1a097606_44 (e : Evidence) :
    review check_899c1a097606_44 e = .complete ↔ fulfilled check_899c1a097606_44 e :=
  complete_iff check_899c1a097606_44 e
example : tests check_899c1a097606_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十一条（节选）　对警情案件高发、治安隐患突出的地区和群众反映强烈的问题，公安机关应当会同有关部门加强信息预警、动态研判，
会同办理
-/
def check_db966d46a0bc_31 : Rule := ⟨.joint, "对警情案件高发、治安隐患突出的地区和群众反映强烈的问题，公安机关", "会同有关部门", "加强信息预警、动态研判"⟩
theorem rule_db966d46a0bc_31 (e : Evidence) :
    review check_db966d46a0bc_31 e = .complete ↔ fulfilled check_db966d46a0bc_31 e :=
  complete_iff check_db966d46a0bc_31 e
example : tests check_db966d46a0bc_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十四条（节选）　市、县级市、区人民政府应当依照奖励和保护见义勇为人员的相关规定给予褒扬奖励，
依指定依据办理
-/
def check_db966d46a0bc_64 : Rule := ⟨.basis, "市、县级市、区人民政府", "依照奖励和保护见义勇为人员的相关规定", "给予褒扬奖励"⟩
theorem rule_db966d46a0bc_64 (e : Evidence) :
    review check_db966d46a0bc_64 e = .complete ↔ fulfilled check_db966d46a0bc_64 e :=
  complete_iff check_db966d46a0bc_64 e
example : tests check_db966d46a0bc_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十二条（节选）　社区戒毒康复人员在社区戒毒康复期间下落不明的，社区戒毒康复工作小组应当及时查找并报告。
及时办理
-/
def check_53e35a4c877b_22 : Rule := ⟨.time, "社区戒毒康复人员在社区戒毒康复期间下落不明的，社区戒毒康复工作小组", "及时", "查找并报告"⟩
theorem rule_53e35a4c877b_22 (e : Evidence) :
    review check_53e35a4c877b_22 e = .complete ↔ fulfilled check_53e35a4c877b_22 e :=
  complete_iff check_53e35a4c877b_22 e
example : tests check_53e35a4c877b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十一条（节选）　市、县级市、区人民政府应当会同司法机关完善知识产权协同保护机制，
会同办理
-/
def check_89eadd110cc4_51 : Rule := ⟨.joint, "市、县级市、区人民政府", "会同司法机关", "完善知识产权协同保护机制"⟩
theorem rule_89eadd110cc4_51 (e : Evidence) :
    review check_89eadd110cc4_51 e = .complete ↔ fulfilled check_89eadd110cc4_51 e :=
  complete_iff check_89eadd110cc4_51 e
example : tests check_89eadd110cc4_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十五条（节选）　利用财政性资金或者国有资本购置、建设的重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施，应当按照有关规定向社会开放共享。
依指定依据办理
-/
def check_89eadd110cc4_65 : Rule := ⟨.basis, "利用财政性资金或者国有资本购置、建设的重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施，", "按照有关规定", "向社会开放共享"⟩
theorem rule_89eadd110cc4_65 (e : Evidence) :
    review check_89eadd110cc4_65 e = .complete ↔ fulfilled check_89eadd110cc4_65 e :=
  complete_iff check_89eadd110cc4_65 e
example : tests check_89eadd110cc4_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十五条（节选）　民办职业学校应当按照国家有关规定配备专任教师，
依指定依据办理
-/
def check_1b9d89d6a25f_25 : Rule := ⟨.basis, "民办职业学校", "按照国家有关规定", "配备专任教师"⟩
theorem rule_1b9d89d6a25f_25 (e : Evidence) :
    review check_1b9d89d6a25f_25 e = .complete ↔ fulfilled check_1b9d89d6a25f_25 e :=
  complete_iff check_1b9d89d6a25f_25 e
example : tests check_1b9d89d6a25f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第七条（节选）　景区管理机构应当会同城乡规划等有关部门根据太湖风景名胜区总体规划和详细规划，
会同办理
-/
def check_1c39d13e45bf_7 : Rule := ⟨.joint, "景区管理机构", "会同城乡规划等有关部门", "根据太湖风景名胜区总体规划和详细规划"⟩
theorem rule_1c39d13e45bf_7 (e : Evidence) :
    review check_1c39d13e45bf_7 e = .complete ↔ fulfilled check_1c39d13e45bf_7 e :=
  complete_iff check_1c39d13e45bf_7 e
example : tests check_1c39d13e45bf_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第二十六条（节选）　水位不足或者超出范围时，景区管理机构应当及时告知水行政主管部门，
及时办理
-/
def check_1c39d13e45bf_26 : Rule := ⟨.time, "水位不足或者超出范围时，景区管理机构", "及时", "告知水行政主管部门"⟩
theorem rule_1c39d13e45bf_26 (e : Evidence) :
    review check_1c39d13e45bf_26 e = .complete ↔ fulfilled check_1c39d13e45bf_26 e :=
  complete_iff check_1c39d13e45bf_26 e
example : tests check_1c39d13e45bf_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
