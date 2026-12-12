import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十九条（节选）　政府采购主体和大型企业确因结算方式需要等原因未支付中小企业账款的，应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_f5d37619ae8b_19 : Rule := ⟨.time, "政府采购主体和大型企业确因结算方式需要等原因未支付中小企业账款的，", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_f5d37619ae8b_19 (e : Evidence) :
    review check_f5d37619ae8b_19 e = .complete ↔ fulfilled check_f5d37619ae8b_19 e :=
  complete_iff check_f5d37619ae8b_19 e
example : tests check_f5d37619ae8b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十四条（节选）　气象部门发布大风、沙尘暴、大雾、霾等气象灾害预警时，矿山企业应当及时启动应对预案，
及时办理
-/
def check_53686dbd0bf8_14 : Rule := ⟨.time, "气象部门发布大风、沙尘暴、大雾、霾等气象灾害预警时，矿山企业", "及时", "启动应对预案"⟩
theorem rule_53686dbd0bf8_14 (e : Evidence) :
    review check_53686dbd0bf8_14 e = .complete ↔ fulfilled check_53686dbd0bf8_14 e :=
  complete_iff check_53686dbd0bf8_14 e
example : tests check_53686dbd0bf8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十六条（节选）　气象主管机构接到人工影响天气作业单位的作业安全事故报告后，应当立即向本级人民政府和上一级气象主管机构报告，
立即办理
-/
def check_7472505594c4_26 : Rule := ⟨.time, "气象主管机构接到人工影响天气作业单位的作业安全事故报告后，", "立即", "向本级人民政府和上一级气象主管机构报告"⟩
theorem rule_7472505594c4_26 (e : Evidence) :
    review check_7472505594c4_26 e = .complete ↔ fulfilled check_7472505594c4_26 e :=
  complete_iff check_7472505594c4_26 e
example : tests check_7472505594c4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十四条（节选）　纸质答复件应当及时报常务委员会代表工作委员会备案存档。
及时办理
-/
def check_9fc243516b90_24 : Rule := ⟨.time, "纸质答复件", "及时", "报常务委员会代表工作委员会备案存档"⟩
theorem rule_9fc243516b90_24 (e : Evidence) :
    review check_9fc243516b90_24 e = .complete ↔ fulfilled check_9fc243516b90_24 e :=
  complete_iff check_9fc243516b90_24 e
example : tests check_9fc243516b90_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十五条（节选）　承办单位答复代表建议、批评和意见后，提建议、批评和意见代表应当及时通过自治区人大代表履职平台填写《代表建议办理和答复满意度反馈表》，
及时办理
-/
def check_9fc243516b90_25 : Rule := ⟨.time, "承办单位答复代表建议、批评和意见后，提建议、批评和意见代表", "及时", "通过自治区人大代表履职平台填写《代表建议办理和答复满意度反馈表》"⟩
theorem rule_9fc243516b90_25 (e : Evidence) :
    review check_9fc243516b90_25 e = .complete ↔ fulfilled check_9fc243516b90_25 e :=
  complete_iff check_9fc243516b90_25 e
example : tests check_9fc243516b90_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十六条（节选）　自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织，应当及时向代表通报工作情况，
及时办理
-/
def check_9fc243516b90_36 : Rule := ⟨.time, "自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织，", "及时", "向代表通报工作情况"⟩
theorem rule_9fc243516b90_36 (e : Evidence) :
    review check_9fc243516b90_36 e = .complete ↔ fulfilled check_9fc243516b90_36 e :=
  complete_iff check_9fc243516b90_36 e
example : tests check_9fc243516b90_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十九条（节选）　自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、常务委员会代表工作委员会应当每年分别向自治区人民代表大会常务委员会会议报告代表建议、批评和意见的办理情况，
逐年办理
-/
def check_9fc243516b90_39 : Rule := ⟨.period, "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、常务委员会代表工作委员会", "每年", "分别向自治区人民代表大会常务委员会会议报告代表建议、批评和意见的办理情况"⟩
theorem rule_9fc243516b90_39 (e : Evidence) :
    review check_9fc243516b90_39 e = .complete ↔ fulfilled check_9fc243516b90_39 e :=
  complete_iff check_9fc243516b90_39 e
example : tests check_9fc243516b90_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十三条（节选）　常务委员会会议通过的决定代理和任免、辞职和撤职的议案，应当书面通知提请机关。
书面方式
-/
def check_297a9f0ac344_33 : Rule := ⟨.written, "常务委员会会议通过的决定代理和任免、辞职和撤职的议案，", "书面", "通知提请机关"⟩
theorem rule_297a9f0ac344_33 (e : Evidence) :
    review check_297a9f0ac344_33 e = .complete ↔ fulfilled check_297a9f0ac344_33 e :=
  complete_iff check_297a9f0ac344_33 e
example : tests check_297a9f0ac344_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十一条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_b034799a37f9_11 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_b034799a37f9_11 (e : Evidence) :
    review check_b034799a37f9_11 e = .complete ↔ fulfilled check_b034799a37f9_11 e :=
  complete_iff check_b034799a37f9_11 e
example : tests check_b034799a37f9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况的报告。
及时办理
-/
def check_b034799a37f9_30 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况的报告"⟩
theorem rule_b034799a37f9_30 (e : Evidence) :
    review check_b034799a37f9_30 e = .complete ↔ fulfilled check_b034799a37f9_30 e :=
  complete_iff check_b034799a37f9_30 e
example : tests check_b034799a37f9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十八条（节选）　通过的地方性法规，经批准的自治条例、单行条例，应当及时在《内蒙古自治区人民代表大会常务委员会公报》和《内蒙古日报》以及内蒙古人大网上刊载。
及时办理
-/
def check_f3c0ede61e6b_78 : Rule := ⟨.time, "通过的地方性法规，经批准的自治条例、单行条例，", "及时", "在《内蒙古自治区人民代表大会常务委员会公报》和《内蒙古日报》以及内蒙古人大网上刊载"⟩
theorem rule_f3c0ede61e6b_78 (e : Evidence) :
    review check_f3c0ede61e6b_78 e = .complete ↔ fulfilled check_f3c0ede61e6b_78 e :=
  complete_iff check_f3c0ede61e6b_78 e
example : tests check_f3c0ede61e6b_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十七条（节选）　自治区人民政府每五年召开一次民族团结进步表彰大会，盟行政公署、设区的市人民政府和旗县级人民政府应当定期开展民族团结进步表彰活动，
周期办理
-/
def check_097263a8fa0a_47 : Rule := ⟨.period, "自治区人民政府每五年召开一次民族团结进步表彰大会，盟行政公署、设区的市人民政府和旗县级人民政府", "定期", "开展民族团结进步表彰活动"⟩
theorem rule_097263a8fa0a_47 (e : Evidence) :
    review check_097263a8fa0a_47 e = .complete ↔ fulfilled check_097263a8fa0a_47 e :=
  complete_iff check_097263a8fa0a_47 e
example : tests check_097263a8fa0a_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十条（节选）　在元上都遗址保护范围内进行文物考古调查、勘探和发掘以及开展相关科学研究项目，应当按照《中华人民共和国文物保护法》的相关规定履行报批手续，
依指定依据办理
-/
def check_853764cc5acd_20 : Rule := ⟨.basis, "在元上都遗址保护范围内进行文物考古调查、勘探和发掘以及开展相关科学研究项目，", "按照《中华人民共和国文物保护法》的相关规定", "履行报批手续"⟩
theorem rule_853764cc5acd_20 (e : Evidence) :
    review check_853764cc5acd_20 e = .complete ↔ fulfilled check_853764cc5acd_20 e :=
  complete_iff check_853764cc5acd_20 e
example : tests check_853764cc5acd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十八条（节选）　在发生危及元上都遗址安全的突发事件或者发现元上都遗址存在严重安全隐患时，元上都文化遗产管理机构应当立即启动应急预案，
立即办理
-/
def check_853764cc5acd_28 : Rule := ⟨.time, "在发生危及元上都遗址安全的突发事件或者发现元上都遗址存在严重安全隐患时，元上都文化遗产管理机构", "立即", "启动应急预案"⟩
theorem rule_853764cc5acd_28 (e : Evidence) :
    review check_853764cc5acd_28 e = .complete ↔ fulfilled check_853764cc5acd_28 e :=
  complete_iff check_853764cc5acd_28 e
example : tests check_853764cc5acd_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二十四条（节选）　健身活动的组织者应当按照有关规定制定突发事件应急预案，
依指定依据办理
-/
def check_1ed447b22618_24 : Rule := ⟨.basis, "健身活动的组织者", "按照有关规定", "制定突发事件应急预案"⟩
theorem rule_1ed447b22618_24 (e : Evidence) :
    review check_1ed447b22618_24 e = .complete ↔ fulfilled check_1ed447b22618_24 e :=
  complete_iff check_1ed447b22618_24 e
example : tests check_1ed447b22618_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第七条（节选）　公共图书馆的设立、变更、终止应当按照国家有关规定办理登记手续。
依指定依据办理
-/
def check_f58708f0fc6f_7 : Rule := ⟨.basis, "公共图书馆的设立、变更、终止", "按照国家有关规定", "办理登记手续"⟩
theorem rule_f58708f0fc6f_7 (e : Evidence) :
    review check_f58708f0fc6f_7 e = .complete ↔ fulfilled check_f58708f0fc6f_7 e :=
  complete_iff check_f58708f0fc6f_7 e
example : tests check_f58708f0fc6f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十二条（节选）　出版单位应当按照国家有关规定向国家图书馆和内蒙古自治区图书馆交存正式出版物。
依指定依据办理
-/
def check_f58708f0fc6f_12 : Rule := ⟨.basis, "出版单位", "按照国家有关规定", "向国家图书馆和内蒙古自治区图书馆交存正式出版物"⟩
theorem rule_f58708f0fc6f_12 (e : Evidence) :
    review check_f58708f0fc6f_12 e = .complete ↔ fulfilled check_f58708f0fc6f_12 e :=
  complete_iff check_f58708f0fc6f_12 e
example : tests check_f58708f0fc6f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十六条（节选）　建设单位对符合交工验收条件的公路工程应当及时组织项目交工验收，
及时办理
-/
def check_a1c634755d37_16 : Rule := ⟨.time, "建设单位对符合交工验收条件的公路工程", "及时", "组织项目交工验收"⟩
theorem rule_a1c634755d37_16 (e : Evidence) :
    review check_a1c634755d37_16 e = .complete ↔ fulfilled check_a1c634755d37_16 e :=
  complete_iff check_a1c634755d37_16 e
example : tests check_a1c634755d37_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十七条（节选）　建设单位在工程质量缺陷责任期满，应当按照国家、自治区有关规定向交通运输主管部门提交竣工验收申请，
依指定依据办理
-/
def check_a1c634755d37_17 : Rule := ⟨.basis, "建设单位在工程质量缺陷责任期满，", "按照国家、自治区有关规定", "向交通运输主管部门提交竣工验收申请"⟩
theorem rule_a1c634755d37_17 (e : Evidence) :
    review check_a1c634755d37_17 e = .complete ↔ fulfilled check_a1c634755d37_17 e :=
  complete_iff check_a1c634755d37_17 e
example : tests check_a1c634755d37_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十八条（节选）　公路建设项目勘察、设计、施工、监理和试验检测等单位，应当按照国家有关规定建立健全质量保证体系，
依指定依据办理
-/
def check_4efbf2d4673e_18 : Rule := ⟨.basis, "公路建设项目勘察、设计、施工、监理和试验检测等单位，", "按照国家有关规定", "建立健全质量保证体系"⟩
theorem rule_4efbf2d4673e_18 (e : Evidence) :
    review check_4efbf2d4673e_18 e = .complete ↔ fulfilled check_4efbf2d4673e_18 e :=
  complete_iff check_4efbf2d4673e_18 e
example : tests check_4efbf2d4673e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第九条（节选）　旗县级以上人民政府对在养老服务中做出突出贡献的组织和个人，应当按照国家和自治区有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_91f81fe3da07_9 : Rule := ⟨.basis, "旗县级以上人民政府对在养老服务中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", "给予表彰或者奖励"⟩
theorem rule_91f81fe3da07_9 (e : Evidence) :
    review check_91f81fe3da07_9 e = .complete ↔ fulfilled check_91f81fe3da07_9 e :=
  complete_iff check_91f81fe3da07_9 e
example : tests check_91f81fe3da07_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十四条（节选）　旗县级以上人民政府水行政、农牧行政主管部门应当定期组织从事农业节水灌溉工程规划、设计、施工和管理人员进行专业技术培训。
周期办理
-/
def check_39abc3102604_24 : Rule := ⟨.period, "旗县级以上人民政府水行政、农牧行政主管部门", "定期", "组织从事农业节水灌溉工程规划、设计、施工和管理人员进行专业技术培训"⟩
theorem rule_39abc3102604_24 (e : Evidence) :
    review check_39abc3102604_24 e = .complete ↔ fulfilled check_39abc3102604_24 e :=
  complete_iff check_39abc3102604_24 e
example : tests check_39abc3102604_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十六条（节选）　农业节水灌溉水源工程的新建、改建与扩建，必须按照国家规定申请取水许可，
依指定依据办理
-/
def check_39abc3102604_26 : Rule := ⟨.basis, "农业节水灌溉水源工程的新建、改建与扩建，", "按照国家规定", "申请取水许可"⟩
theorem rule_39abc3102604_26 (e : Evidence) :
    review check_39abc3102604_26 e = .complete ↔ fulfilled check_39abc3102604_26 e :=
  complete_iff check_39abc3102604_26 e
example : tests check_39abc3102604_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十四条（节选）　自治区人民政府农牧主管部门应当及时发布引种备案公告。
及时办理
-/
def check_f5708e579131_14 : Rule := ⟨.time, "自治区人民政府农牧主管部门", "及时", "发布引种备案公告"⟩
theorem rule_f5708e579131_14 (e : Evidence) :
    review check_f5708e579131_14 e = .complete ↔ fulfilled check_f5708e579131_14 e :=
  complete_iff check_f5708e579131_14 e
example : tests check_f5708e579131_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十七条（节选）　农村牧区公路的建设用地应当按照国家土地管理有关法律、法规的规定办理审批手续。
依指定依据办理
-/
def check_96b796410faf_17 : Rule := ⟨.basis, "农村牧区公路的建设用地", "按照国家土地管理有关法律、法规的规定", "办理审批手续"⟩
theorem rule_96b796410faf_17 (e : Evidence) :
    review check_96b796410faf_17 e = .complete ↔ fulfilled check_96b796410faf_17 e :=
  complete_iff check_96b796410faf_17 e
example : tests check_96b796410faf_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十六条（节选）　水行政主管部门应当及时通报生态环境、疾病预防控制等有关部门，
及时办理
-/
def check_0448ab8b6778_16 : Rule := ⟨.time, "水行政主管部门", "及时", "通报生态环境、疾病预防控制等有关部门"⟩
theorem rule_0448ab8b6778_16 (e : Evidence) :
    review check_0448ab8b6778_16 e = .complete ↔ fulfilled check_0448ab8b6778_16 e :=
  complete_iff check_0448ab8b6778_16 e
example : tests check_0448ab8b6778_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十八条（节选）　实行登记管理的农牧业机械，应当按照相关规定定期进行安全技术检验。
依指定依据办理
-/
def check_f030eb92fbd2_38 : Rule := ⟨.basis, "实行登记管理的农牧业机械，", "按照相关规定", "定期进行安全技术检验"⟩
theorem rule_f030eb92fbd2_38 (e : Evidence) :
    review check_f030eb92fbd2_38 e = .complete ↔ fulfilled check_f030eb92fbd2_38 e :=
  complete_iff check_f030eb92fbd2_38 e
example : tests check_f030eb92fbd2_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四十一条（节选）　农牧业机械驾驶证，应当按照国家有关规定定期审验。
依指定依据办理
-/
def check_f030eb92fbd2_41 : Rule := ⟨.basis, "农牧业机械驾驶证，", "按照国家有关规定", "定期审验"⟩
theorem rule_f030eb92fbd2_41 (e : Evidence) :
    review check_f030eb92fbd2_41 e = .complete ↔ fulfilled check_f030eb92fbd2_41 e :=
  complete_iff check_f030eb92fbd2_41 e
example : tests check_f030eb92fbd2_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十五条（节选）　无害化处理公共设施运营单位接到报告后应当及时收运病死动物，
及时办理
-/
def check_5ece0de69ede_45 : Rule := ⟨.time, "无害化处理公共设施运营单位接到报告后", "及时", "收运病死动物"⟩
theorem rule_5ece0de69ede_45 (e : Evidence) :
    review check_5ece0de69ede_45 e = .complete ↔ fulfilled check_5ece0de69ede_45 e :=
  complete_iff check_5ece0de69ede_45 e
example : tests check_5ece0de69ede_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十六条（节选）　医疗机构接诊家庭暴力受害人时，应当及时进行救治，
及时办理
-/
def check_ac0b4c0a419e_26 : Rule := ⟨.time, "医疗机构接诊家庭暴力受害人时，", "及时", "进行救治"⟩
theorem rule_ac0b4c0a419e_26 (e : Evidence) :
    review check_ac0b4c0a419e_26 e = .complete ↔ fulfilled check_ac0b4c0a419e_26 e :=
  complete_iff check_ac0b4c0a419e_26 e
example : tests check_ac0b4c0a419e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十五条（节选）　司法鉴定机构应当按照国家规定向当地档案馆移交档案。
依指定依据办理
-/
def check_0db48b5bed72_45 : Rule := ⟨.basis, "司法鉴定机构", "按照国家规定", "向当地档案馆移交档案"⟩
theorem rule_0db48b5bed72_45 (e : Evidence) :
    review check_0db48b5bed72_45 e = .complete ↔ fulfilled check_0db48b5bed72_45 e :=
  complete_iff check_0db48b5bed72_45 e
example : tests check_0db48b5bed72_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十八条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_7af522fa468a_58 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_7af522fa468a_58 (e : Evidence) :
    review check_7af522fa468a_58 e = .complete ↔ fulfilled check_7af522fa468a_58 e :=
  complete_iff check_7af522fa468a_58 e
example : tests check_7af522fa468a_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十一条（节选）　声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围应当及时向社会公布。
及时办理
-/
def check_66d365ca3cf3_11 : Rule := ⟨.time, "声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围", "及时", "向社会公布"⟩
theorem rule_66d365ca3cf3_11 (e : Evidence) :
    review check_66d365ca3cf3_11 e = .complete ↔ fulfilled check_66d365ca3cf3_11 e :=
  complete_iff check_66d365ca3cf3_11 e
example : tests check_66d365ca3cf3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十三条（节选）　对噪声敏感建筑物集中区域的社会生活噪声扰民行为，基层群众性自治组织、业主委员会、物业服务人应当及时劝阻、调解；
及时办理
-/
def check_66d365ca3cf3_33 : Rule := ⟨.time, "对噪声敏感建筑物集中区域的社会生活噪声扰民行为，基层群众性自治组织、业主委员会、物业服务人", "及时", "劝阻、调解"⟩
theorem rule_66d365ca3cf3_33 (e : Evidence) :
    review check_66d365ca3cf3_33 e = .complete ↔ fulfilled check_66d365ca3cf3_33 e :=
  complete_iff check_66d365ca3cf3_33 e
example : tests check_66d365ca3cf3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第十六条（节选）　尾矿、煤矸石、废石、粉煤灰等工业固体废物贮存设施停止使用后，相关企业应当按照国家有关规定进行封场，
依指定依据办理
-/
def check_36263f3e8730_16 : Rule := ⟨.basis, "尾矿、煤矸石、废石、粉煤灰等工业固体废物贮存设施停止使用后，相关企业", "按照国家有关规定", "进行封场"⟩
theorem rule_36263f3e8730_16 (e : Evidence) :
    review check_36263f3e8730_16 e = .complete ↔ fulfilled check_36263f3e8730_16 e :=
  complete_iff check_36263f3e8730_16 e
example : tests check_36263f3e8730_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十六条（节选）　从事规模化畜禽养殖的单位和个人应当及时分类收集、贮存、利用和处置养殖过程中产生的畜禽粪便、垫草垫料等固体废物，
及时办理
-/
def check_36263f3e8730_26 : Rule := ⟨.time, "从事规模化畜禽养殖的单位和个人", "及时", "分类收集、贮存、利用和处置养殖过程中产生的畜禽粪便、垫草垫料等固体废物"⟩
theorem rule_36263f3e8730_26 (e : Evidence) :
    review check_36263f3e8730_26 e = .complete ↔ fulfilled check_36263f3e8730_26 e :=
  complete_iff check_36263f3e8730_26 e
example : tests check_36263f3e8730_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十七条（节选）　从事屠宰加工的单位和个人应当及时分类收集、贮存、利用和处置屠宰加工过程中产生的固体废物，
及时办理
-/
def check_36263f3e8730_27 : Rule := ⟨.time, "从事屠宰加工的单位和个人", "及时", "分类收集、贮存、利用和处置屠宰加工过程中产生的固体废物"⟩
theorem rule_36263f3e8730_27 (e : Evidence) :
    review check_36263f3e8730_27 e = .complete ↔ fulfilled check_36263f3e8730_27 e :=
  complete_iff check_36263f3e8730_27 e
example : tests check_36263f3e8730_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十二条（节选）　产生危险废物的单位，应当按照国家规定制定危险废物管理计划；
依指定依据办理
-/
def check_36263f3e8730_32 : Rule := ⟨.basis, "产生危险废物的单位，", "按照国家规定", "制定危险废物管理计划"⟩
theorem rule_36263f3e8730_32 (e : Evidence) :
    review check_36263f3e8730_32 e = .complete ↔ fulfilled check_36263f3e8730_32 e :=
  complete_iff check_36263f3e8730_32 e
example : tests check_36263f3e8730_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第七条（节选）　接到举报的有关人民政府、房屋征收部门和其他有关部门对举报应当及时核实、处理。
及时办理
-/
def check_ffa789dfe62e_7 : Rule := ⟨.time, "接到举报的有关人民政府、房屋征收部门和其他有关部门对举报", "及时", "核实、处理"⟩
theorem rule_ffa789dfe62e_7 (e : Evidence) :
    review check_ffa789dfe62e_7 e = .complete ↔ fulfilled check_ffa789dfe62e_7 e :=
  complete_iff check_ffa789dfe62e_7 e
example : tests check_ffa789dfe62e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第十八条（节选）　国防动员潜力统计调查人员，应当如实收集、报送统计调查资料，
如实提供
-/
def check_12c85ed2d521_18 : Rule := ⟨.truthful, "国防动员潜力统计调查人员，", "如实", "收集、报送统计调查资料"⟩
theorem rule_12c85ed2d521_18 (e : Evidence) :
    review check_12c85ed2d521_18 e = .complete ↔ fulfilled check_12c85ed2d521_18 e :=
  complete_iff check_12c85ed2d521_18 e
example : tests check_12c85ed2d521_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十六条（节选）　被征用的民用资源使用完毕，旗县级以上人民政府应当及时组织有关部门返还；
及时办理
-/
def check_12c85ed2d521_36 : Rule := ⟨.time, "被征用的民用资源使用完毕，旗县级以上人民政府", "及时", "组织有关部门返还"⟩
theorem rule_12c85ed2d521_36 (e : Evidence) :
    review check_12c85ed2d521_36 e = .complete ↔ fulfilled check_12c85ed2d521_36 e :=
  complete_iff check_12c85ed2d521_36 e
example : tests check_12c85ed2d521_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十二条（节选）　生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。
及时办理
-/
def check_9e57b1f6a8cd_12 : Rule := ⟨.time, "生态环境主管部门发现土壤污染重点监管单位监测数据异常，", "及时", "进行调查"⟩
theorem rule_9e57b1f6a8cd_12 (e : Evidence) :
    review check_9e57b1f6a8cd_12 e = .complete ↔ fulfilled check_9e57b1f6a8cd_12 e :=
  complete_iff check_9e57b1f6a8cd_12 e
example : tests check_9e57b1f6a8cd_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十九条（节选）　建设和运行生活垃圾处置设施，应当按照有关规定建设渗滤液收集和处理处置设施并保障其稳定运行。
依指定依据办理
-/
def check_9e57b1f6a8cd_19 : Rule := ⟨.basis, "建设和运行生活垃圾处置设施，", "按照有关规定", "建设渗滤液收集和处理处置设施并保障其稳定运行"⟩
theorem rule_9e57b1f6a8cd_19 (e : Evidence) :
    review check_9e57b1f6a8cd_19 e = .complete ↔ fulfilled check_9e57b1f6a8cd_19 e :=
  complete_iff check_9e57b1f6a8cd_19 e
example : tests check_9e57b1f6a8cd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十条（节选）　生态环境主管部门应当会同农牧、水行政主管部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_9e57b1f6a8cd_20 : Rule := ⟨.joint, "生态环境主管部门", "会同农牧、水行政主管部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_9e57b1f6a8cd_20 (e : Evidence) :
    review check_9e57b1f6a8cd_20 e = .complete ↔ fulfilled check_9e57b1f6a8cd_20 e :=
  complete_iff check_9e57b1f6a8cd_20 e
example : tests check_9e57b1f6a8cd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十三条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_9e57b1f6a8cd_23 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_9e57b1f6a8cd_23 (e : Evidence) :
    review check_9e57b1f6a8cd_23 e = .complete ↔ fulfilled check_9e57b1f6a8cd_23 e :=
  complete_iff check_9e57b1f6a8cd_23 e
example : tests check_9e57b1f6a8cd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十九条（节选）　自治区人民政府农牧、林业草原主管部门应当会同生态环境、自然资源主管部门根据土壤污染状况调查和风险评估结果，
会同办理
-/
def check_9e57b1f6a8cd_29 : Rule := ⟨.joint, "自治区人民政府农牧、林业草原主管部门", "会同生态环境、自然资源主管部门", "根据土壤污染状况调查和风险评估结果"⟩
theorem rule_9e57b1f6a8cd_29 (e : Evidence) :
    review check_9e57b1f6a8cd_29 e = .complete ↔ fulfilled check_9e57b1f6a8cd_29 e :=
  complete_iff check_9e57b1f6a8cd_29 e
example : tests check_9e57b1f6a8cd_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十七条（节选）　负有地方病防治职责的部门应当及时向同级卫生健康主管部门通报地方病防治情况，
及时办理
-/
def check_d67b3554f5c8_17 : Rule := ⟨.time, "负有地方病防治职责的部门", "及时", "向同级卫生健康主管部门通报地方病防治情况"⟩
theorem rule_d67b3554f5c8_17 (e : Evidence) :
    review check_d67b3554f5c8_17 e = .complete ↔ fulfilled check_d67b3554f5c8_17 e :=
  complete_iff check_d67b3554f5c8_17 e
example : tests check_d67b3554f5c8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二十条（节选）　旗县级以上人民政府卫生健康主管部门、医疗机构等应当定期对其工作人员进行地方病防治知识、技能的培训。
周期办理
-/
def check_d67b3554f5c8_20 : Rule := ⟨.period, "旗县级以上人民政府卫生健康主管部门、医疗机构等", "定期", "对其工作人员进行地方病防治知识、技能的培训"⟩
theorem rule_d67b3554f5c8_20 (e : Evidence) :
    review check_d67b3554f5c8_20 e = .complete ↔ fulfilled check_d67b3554f5c8_20 e :=
  complete_iff check_d67b3554f5c8_20 e
example : tests check_d67b3554f5c8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十一条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_e14b1fca1121_21 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_e14b1fca1121_21 (e : Evidence) :
    review check_e14b1fca1121_21 e = .complete ↔ fulfilled check_e14b1fca1121_21 e :=
  complete_iff check_e14b1fca1121_21 e
example : tests check_e14b1fca1121_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五十八条（节选）　城乡规划主管部门或者其他有关部门对举报或者控告，应当及时予以受理并组织核查、处理；
及时办理
-/
def check_cb61adabdd67_58 : Rule := ⟨.time, "城乡规划主管部门或者其他有关部门对举报或者控告，", "及时", "予以受理并组织核查、处理"⟩
theorem rule_cb61adabdd67_58 (e : Evidence) :
    review check_cb61adabdd67_58 e = .complete ↔ fulfilled check_cb61adabdd67_58 e :=
  complete_iff check_cb61adabdd67_58 e
example : tests check_cb61adabdd67_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十三条（节选）　不可抗力情形消除后，应当及时向医疗保险经办机构报告，
及时办理
-/
def check_0900a18a86fb_23 : Rule := ⟨.time, "不可抗力情形消除后，", "及时", "向医疗保险经办机构报告"⟩
theorem rule_0900a18a86fb_23 (e : Evidence) :
    review check_0900a18a86fb_23 e = .complete ↔ fulfilled check_0900a18a86fb_23 e :=
  complete_iff check_0900a18a86fb_23 e
example : tests check_0900a18a86fb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十二条（节选）　财政部门应当会同医疗保险行政部门加强基金管理，
会同办理
-/
def check_0900a18a86fb_32 : Rule := ⟨.joint, "财政部门", "会同医疗保险行政部门", "加强基金管理"⟩
theorem rule_0900a18a86fb_32 (e : Evidence) :
    review check_0900a18a86fb_32 e = .complete ↔ fulfilled check_0900a18a86fb_32 e :=
  complete_iff check_0900a18a86fb_32 e
example : tests check_0900a18a86fb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位、社会组织应当按照有关规定组织本单位人员履行植树或者其他绿化义务。
依指定依据办理
-/
def check_06852a159302_7 : Rule := ⟨.basis, "国家机关、人民团体、企业事业单位、社会组织", "按照有关规定", "组织本单位人员履行植树或者其他绿化义务"⟩
theorem rule_06852a159302_7 (e : Evidence) :
    review check_06852a159302_7 e = .complete ↔ fulfilled check_06852a159302_7 e :=
  complete_iff check_06852a159302_7 e
example : tests check_06852a159302_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十条（节选）　旗县级以上人民政府对在城镇绿化工作中做出显著成绩的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_06852a159302_10 : Rule := ⟨.basis, "旗县级以上人民政府对在城镇绿化工作中做出显著成绩的单位和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_06852a159302_10 (e : Evidence) :
    review check_06852a159302_10 e = .complete ↔ fulfilled check_06852a159302_10 e :=
  complete_iff check_06852a159302_10 e
example : tests check_06852a159302_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十一条（节选）　设区的市、旗县级人民政府城镇绿化主管部门应当会同自然资源主管部门组织编制本行政区域绿地系统规划，
会同办理
-/
def check_06852a159302_11 : Rule := ⟨.joint, "设区的市、旗县级人民政府城镇绿化主管部门", "会同自然资源主管部门", "组织编制本行政区域绿地系统规划"⟩
theorem rule_06852a159302_11 (e : Evidence) :
    review check_06852a159302_11 e = .complete ↔ fulfilled check_06852a159302_11 e :=
  complete_iff check_06852a159302_11 e
example : tests check_06852a159302_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十二条（节选）　绿地系统规划报批前，组织编制部门应当向社会公示规划草案，
社会公开
-/
def check_06852a159302_12 : Rule := ⟨.publicNotice, "绿地系统规划报批前，组织编制部门", "向社会", "公示规划草案"⟩
theorem rule_06852a159302_12 (e : Evidence) :
    review check_06852a159302_12 e = .complete ↔ fulfilled check_06852a159302_12 e :=
  complete_iff check_06852a159302_12 e
example : tests check_06852a159302_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十三条（节选）　设区的市、旗县级人民政府自然资源主管部门应当会同城镇绿化主管部门根据绿地系统规划、控制性详细规划和城镇绿化现状，
会同办理
-/
def check_06852a159302_13 : Rule := ⟨.joint, "设区的市、旗县级人民政府自然资源主管部门", "会同城镇绿化主管部门", "根据绿地系统规划、控制性详细规划和城镇绿化现状"⟩
theorem rule_06852a159302_13 (e : Evidence) :
    review check_06852a159302_13 e = .complete ↔ fulfilled check_06852a159302_13 e :=
  complete_iff check_06852a159302_13 e
example : tests check_06852a159302_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十六条（节选）　确实无法避让的，相关单位在施工前应当会同城镇绿化主管部门确定施工方案和保护措施。
会同办理
-/
def check_06852a159302_26 : Rule := ⟨.joint, "确实无法避让的，相关单位在施工前", "会同城镇绿化主管部门", "确定施工方案和保护措施"⟩
theorem rule_06852a159302_26 (e : Evidence) :
    review check_06852a159302_26 e = .complete ↔ fulfilled check_06852a159302_26 e :=
  complete_iff check_06852a159302_26 e
example : tests check_06852a159302_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十条（节选）　任何单位和个人发现受伤、病弱、饥饿、受困、迷途的国家和自治区重点保护野生动物时，应当及时报告当地林业草原行政主管部门或者保护区管理机构，
及时办理
-/
def check_f312c8f03281_20 : Rule := ⟨.time, "任何单位和个人发现受伤、病弱、饥饿、受困、迷途的国家和自治区重点保护野生动物时，", "及时", "报告当地林业草原行政主管部门或者保护区管理机构"⟩
theorem rule_f312c8f03281_20 (e : Evidence) :
    review check_f312c8f03281_20 e = .complete ↔ fulfilled check_f312c8f03281_20 e :=
  complete_iff check_f312c8f03281_20 e
example : tests check_f312c8f03281_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十七条（节选）　经依法批准占用保护区自然资源的项目，应当按照国家和自治区有关规定缴纳保护区生态环境恢复治理补偿费。
依指定依据办理
-/
def check_f312c8f03281_27 : Rule := ⟨.basis, "经依法批准占用保护区自然资源的项目，", "按照国家和自治区有关规定", "缴纳保护区生态环境恢复治理补偿费"⟩
theorem rule_f312c8f03281_27 (e : Evidence) :
    review check_f312c8f03281_27 e = .complete ↔ fulfilled check_f312c8f03281_27 e :=
  complete_iff check_f312c8f03281_27 e
example : tests check_f312c8f03281_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十四条（节选）　现金收入应当及时存入单位银行结算账户，
及时办理
-/
def check_2e018201071f_54 : Rule := ⟨.time, "现金收入", "及时", "存入单位银行结算账户"⟩
theorem rule_2e018201071f_54 (e : Evidence) :
    review check_2e018201071f_54 e = .complete ↔ fulfilled check_2e018201071f_54 e :=
  complete_iff check_2e018201071f_54 e
example : tests check_2e018201071f_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十五条（节选）　宗教团体、宗教院校、宗教活动场所应当定期以适当方式向信教公民公布财务收支情况和接受、使用捐赠情况，
周期办理
-/
def check_2e018201071f_55 : Rule := ⟨.period, "宗教团体、宗教院校、宗教活动场所", "定期", "以适当方式向信教公民公布财务收支情况和接受、使用捐赠情况"⟩
theorem rule_2e018201071f_55 (e : Evidence) :
    review check_2e018201071f_55 e = .complete ↔ fulfilled check_2e018201071f_55 e :=
  complete_iff check_2e018201071f_55 e
example : tests check_2e018201071f_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十六条（节选）　对人民防空通信、警报等设施的建设与平时开发利用，旗县级以上人民政府应当按照国家和自治区有关规定给予优惠。
依指定依据办理
-/
def check_1ea174deb3c7_26 : Rule := ⟨.basis, "对人民防空通信、警报等设施的建设与平时开发利用，旗县级以上人民政府", "按照国家和自治区有关规定", "给予优惠"⟩
theorem rule_1ea174deb3c7_26 (e : Evidence) :
    review check_1ea174deb3c7_26 e = .complete ↔ fulfilled check_1ea174deb3c7_26 e :=
  complete_iff check_1ea174deb3c7_26 e
example : tests check_1ea174deb3c7_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十三条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_527de15b9cc5_33 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_527de15b9cc5_33 (e : Evidence) :
    review check_527de15b9cc5_33 e = .complete ↔ fulfilled check_527de15b9cc5_33 e :=
  complete_iff check_527de15b9cc5_33 e
example : tests check_527de15b9cc5_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十一条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_527de15b9cc5_41 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_527de15b9cc5_41 (e : Evidence) :
    review check_527de15b9cc5_41 e = .complete ↔ fulfilled check_527de15b9cc5_41 e :=
  complete_iff check_527de15b9cc5_41 e
example : tests check_527de15b9cc5_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十九条（节选）　旗县级以上的各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_527de15b9cc5_49 : Rule := ⟨.time, "旗县级以上的各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_527de15b9cc5_49 (e : Evidence) :
    review check_527de15b9cc5_49 e = .complete ↔ fulfilled check_527de15b9cc5_49 e :=
  complete_iff check_527de15b9cc5_49 e
example : tests check_527de15b9cc5_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十七条（节选）　建设单位或者个人应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用国有土地。
依指定依据办理
-/
def check_6e04ed47fe64_47 : Rule := ⟨.basis, "建设单位或者个人", "按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定", "使用国有土地"⟩
theorem rule_6e04ed47fe64_47 (e : Evidence) :
    review check_6e04ed47fe64_47 e = .complete ↔ fulfilled check_6e04ed47fe64_47 e :=
  complete_iff check_6e04ed47fe64_47 e
example : tests check_6e04ed47fe64_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五十一条（节选）　盟行政公署、设区的市人民政府、旗县级人民政府应当依照国家和自治区有关规定建立国有建设用地使用权转让、出租、抵押交易市场，
依指定依据办理
-/
def check_6e04ed47fe64_51 : Rule := ⟨.basis, "盟行政公署、设区的市人民政府、旗县级人民政府", "依照国家和自治区有关规定", "建立国有建设用地使用权转让、出租、抵押交易市场"⟩
theorem rule_6e04ed47fe64_51 (e : Evidence) :
    review check_6e04ed47fe64_51 e = .complete ↔ fulfilled check_6e04ed47fe64_51 e :=
  complete_iff check_6e04ed47fe64_51 e
example : tests check_6e04ed47fe64_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十条（节选）　盟行政公署、设区的市人民政府、旗县级人民政府应当按照国家和自治区有关规定建立以基准地价、标定地价为主体的城乡统一建设用地地价体系和地价定期更新制度。
依指定依据办理
-/
def check_6e04ed47fe64_60 : Rule := ⟨.basis, "盟行政公署、设区的市人民政府、旗县级人民政府", "按照国家和自治区有关规定", "建立以基准地价、标定地价为主体的城乡统一建设用地地价体系和地价定期更新制度"⟩
theorem rule_6e04ed47fe64_60 (e : Evidence) :
    review check_6e04ed47fe64_60 e = .complete ↔ fulfilled check_6e04ed47fe64_60 e :=
  complete_iff check_6e04ed47fe64_60 e
example : tests check_6e04ed47fe64_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十七条（节选）　企业、事业单位、社会组织发生停工、怠工事件，工会应当及时反映职工意见，
及时办理
-/
def check_f543a1a9dfc6_27 : Rule := ⟨.time, "企业、事业单位、社会组织发生停工、怠工事件，工会", "及时", "反映职工意见"⟩
theorem rule_f543a1a9dfc6_27 (e : Evidence) :
    review check_f543a1a9dfc6_27 e = .complete ↔ fulfilled check_f543a1a9dfc6_27 e :=
  complete_iff check_f543a1a9dfc6_27 e
example : tests check_f543a1a9dfc6_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十条（节选）　归侨、侨眷在自治区内投资兴办各类产业，特别是兴办高新技术企业，所在地人民政府及其有关部门应当根据国家和自治区有关规定给予支持，
依指定依据办理
-/
def check_a6b2de6fe3bb_10 : Rule := ⟨.basis, "归侨、侨眷在自治区内投资兴办各类产业，特别是兴办高新技术企业，所在地人民政府及其有关部门", "根据国家和自治区有关规定", "给予支持"⟩
theorem rule_a6b2de6fe3bb_10 (e : Evidence) :
    review check_a6b2de6fe3bb_10 e = .complete ↔ fulfilled check_a6b2de6fe3bb_10 e :=
  complete_iff check_a6b2de6fe3bb_10 e
example : tests check_a6b2de6fe3bb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五十七条（节选）　嘎查村务监督机构应当定期查阅审核有关财务账目，
周期办理
-/
def check_701d4899eb57_57 : Rule := ⟨.period, "嘎查村务监督机构", "定期", "查阅审核有关财务账目"⟩
theorem rule_701d4899eb57_57 (e : Evidence) :
    review check_701d4899eb57_57 e = .complete ↔ fulfilled check_701d4899eb57_57 e :=
  complete_iff check_701d4899eb57_57 e
example : tests check_701d4899eb57_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十七条（节选）　占用林地的单位应当按照国家有关规定缴纳森林植被恢复费。
依指定依据办理
-/
def check_b5fc6387a56f_17 : Rule := ⟨.basis, "占用林地的单位", "按照国家有关规定", "缴纳森林植被恢复费"⟩
theorem rule_b5fc6387a56f_17 (e : Evidence) :
    review check_b5fc6387a56f_17 e = .complete ↔ fulfilled check_b5fc6387a56f_17 e :=
  complete_iff check_b5fc6387a56f_17 e
example : tests check_b5fc6387a56f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十条（节选）　供水经营管理单位应当定期向用水户公开用水量和用水价。
周期办理
-/
def check_f3810f119ebd_30 : Rule := ⟨.period, "供水经营管理单位", "定期", "向用水户公开用水量和用水价"⟩
theorem rule_f3810f119ebd_30 (e : Evidence) :
    review check_f3810f119ebd_30 e = .complete ↔ fulfilled check_f3810f119ebd_30 e :=
  complete_iff check_f3810f119ebd_30 e
example : tests check_f3810f119ebd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十一条（节选）　经营者迟延运送的，应当及时告知消费者，
及时办理
-/
def check_ea70e8b522a3_21 : Rule := ⟨.time, "经营者迟延运送的，", "及时", "告知消费者"⟩
theorem rule_ea70e8b522a3_21 (e : Evidence) :
    review check_ea70e8b522a3_21 e = .complete ↔ fulfilled check_ea70e8b522a3_21 e :=
  complete_iff check_ea70e8b522a3_21 e
example : tests check_ea70e8b522a3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十八条（节选）　从事食品、药品以及其他行业的经营者，应当按照法律、法规的规定提供商品或者服务，
依指定依据办理
-/
def check_ea70e8b522a3_38 : Rule := ⟨.basis, "从事食品、药品以及其他行业的经营者，", "按照法律、法规的规定", "提供商品或者服务"⟩
theorem rule_ea70e8b522a3_38 (e : Evidence) :
    review check_ea70e8b522a3_38 e = .complete ↔ fulfilled check_ea70e8b522a3_38 e :=
  complete_iff check_ea70e8b522a3_38 e
example : tests check_ea70e8b522a3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第十一条（节选）　口头申请的，行政复议机关应当当场制作口头申请行政复议笔录，
当场办理
-/
def check_87f5d04844de_11 : Rule := ⟨.time, "口头申请的，行政复议机关", "当场", "制作口头申请行政复议笔录"⟩
theorem rule_87f5d04844de_11 (e : Evidence) :
    review check_87f5d04844de_11 e = .complete ↔ fulfilled check_87f5d04844de_11 e :=
  complete_iff check_87f5d04844de_11 e
example : tests check_87f5d04844de_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十五条（节选）　符合自行协商处理条件的交通事故，当事人应当立即向保险公司报案，
立即办理
-/
def check_01492ff1935c_45 : Rule := ⟨.time, "符合自行协商处理条件的交通事故，当事人", "立即", "向保险公司报案"⟩
theorem rule_01492ff1935c_45 (e : Evidence) :
    review check_01492ff1935c_45 e = .complete ↔ fulfilled check_01492ff1935c_45 e :=
  complete_iff check_01492ff1935c_45 e
example : tests check_01492ff1935c_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十七条（节选）　涉及保险理赔的，应当及时通知保险公司，
及时办理
-/
def check_01492ff1935c_47 : Rule := ⟨.time, "涉及保险理赔的，", "及时", "通知保险公司"⟩
theorem rule_01492ff1935c_47 (e : Evidence) :
    review check_01492ff1935c_47 e = .complete ↔ fulfilled check_01492ff1935c_47 e :=
  complete_iff check_01492ff1935c_47 e
example : tests check_01492ff1935c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十九条（节选）　工程设施竣工后，建设单位应当及时清理现场，
及时办理
-/
def check_0f110ce352aa_19 : Rule := ⟨.time, "工程设施竣工后，建设单位", "及时", "清理现场"⟩
theorem rule_0f110ce352aa_19 (e : Evidence) :
    review check_0f110ce352aa_19 e = .complete ↔ fulfilled check_0f110ce352aa_19 e :=
  complete_iff check_0f110ce352aa_19 e
example : tests check_0f110ce352aa_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第五条（节选）　用人单位和个人应当如实提供调查统计和登记所需要的情况。
如实提供
-/
def check_2f69495977ac_5 : Rule := ⟨.truthful, "用人单位和个人", "如实", "提供调查统计和登记所需要的情况"⟩
theorem rule_2f69495977ac_5 (e : Evidence) :
    review check_2f69495977ac_5 e = .complete ↔ fulfilled check_2f69495977ac_5 e :=
  complete_iff check_2f69495977ac_5 e
example : tests check_2f69495977ac_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第十八条（节选）　工会劳动法律监督委员会或者工会劳动法律监督员发现用人单位有违反劳动法律法规行为的，或者接到投诉举报的，应当及时受理并进行登记；
及时办理
-/
def check_2def0354ec73_18 : Rule := ⟨.time, "工会劳动法律监督委员会或者工会劳动法律监督员发现用人单位有违反劳动法律法规行为的，或者接到投诉举报的，", "及时", "受理并进行登记"⟩
theorem rule_2def0354ec73_18 (e : Evidence) :
    review check_2def0354ec73_18 e = .complete ↔ fulfilled check_2def0354ec73_18 e :=
  complete_iff check_2def0354ec73_18 e
example : tests check_2def0354ec73_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十一条（节选）　旗县级人民政府征兵办公室应当按照国家有关规定组织召开会议集体审定新兵，
依指定依据办理
-/
def check_d6f02c8458f9_21 : Rule := ⟨.basis, "旗县级人民政府征兵办公室", "按照国家有关规定", "组织召开会议集体审定新兵"⟩
theorem rule_d6f02c8458f9_21 (e : Evidence) :
    review check_d6f02c8458f9_21 e = .complete ↔ fulfilled check_d6f02c8458f9_21 e :=
  complete_iff check_d6f02c8458f9_21 e
example : tests check_d6f02c8458f9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十六条（节选）　志愿者因提供志愿服务受伤、致残或者死亡，导致其家庭基本生活陷入困境的，旗县级以上人民政府及其有关部门应当依照国家和自治区有关规定给予社会救助。
依指定依据办理
-/
def check_14c79919037a_46 : Rule := ⟨.basis, "志愿者因提供志愿服务受伤、致残或者死亡，导致其家庭基本生活陷入困境的，旗县级以上人民政府及其有关部门", "依照国家和自治区有关规定", "给予社会救助"⟩
theorem rule_14c79919037a_46 (e : Evidence) :
    review check_14c79919037a_46 e = .complete ↔ fulfilled check_14c79919037a_46 e :=
  complete_iff check_14c79919037a_46 e
example : tests check_14c79919037a_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百零五条（节选）　校外培训机构应当按照国家有关规定收取培训费用，
依指定依据办理
-/
def check_b3f9693070ff_105 : Rule := ⟨.basis, "校外培训机构", "按照国家有关规定", "收取培训费用"⟩
theorem rule_b3f9693070ff_105 (e : Evidence) :
    review check_b3f9693070ff_105 e = .complete ↔ fulfilled check_b3f9693070ff_105 e :=
  complete_iff check_b3f9693070ff_105 e
example : tests check_b3f9693070ff_105 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第六十条（节选）　发生或者可能发生数据泄露、篡改、丢失的，应当及时采取补救措施，
及时办理
-/
def check_dcd531c30732_60 : Rule := ⟨.time, "发生或者可能发生数据泄露、篡改、丢失的，", "及时", "采取补救措施"⟩
theorem rule_dcd531c30732_60 (e : Evidence) :
    review check_dcd531c30732_60 e = .complete ↔ fulfilled check_dcd531c30732_60 e :=
  complete_iff check_dcd531c30732_60 e
example : tests check_dcd531c30732_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十四条（节选）　旗县级以上精神文明建设委员会及其工作机构应当定期组织召开文明行为促进工作联席会议，
周期办理
-/
def check_65c2a0754ffb_34 : Rule := ⟨.period, "旗县级以上精神文明建设委员会及其工作机构", "定期", "组织召开文明行为促进工作联席会议"⟩
theorem rule_65c2a0754ffb_34 (e : Evidence) :
    review check_65c2a0754ffb_34 e = .complete ↔ fulfilled check_65c2a0754ffb_34 e :=
  complete_iff check_65c2a0754ffb_34 e
example : tests check_65c2a0754ffb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十二条（节选）　行政执法部门对不文明行为实施处罚时，当事人应当如实提供姓名、住址、联系方式等身份证明信息，
如实提供
-/
def check_65c2a0754ffb_42 : Rule := ⟨.truthful, "行政执法部门对不文明行为实施处罚时，当事人", "如实", "提供姓名、住址、联系方式等身份证明信息"⟩
theorem rule_65c2a0754ffb_42 (e : Evidence) :
    review check_65c2a0754ffb_42 e = .complete ↔ fulfilled check_65c2a0754ffb_42 e :=
  complete_iff check_65c2a0754ffb_42 e
example : tests check_65c2a0754ffb_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第二十五条（节选）　旗县级以上人民政府有关部门审批旅游建设项目，应当书面征求同级旅游主管部门的意见。
书面方式
-/
def check_0a3696357db0_25 : Rule := ⟨.written, "旗县级以上人民政府有关部门审批旅游建设项目，", "书面", "征求同级旅游主管部门的意见"⟩
theorem rule_0a3696357db0_25 (e : Evidence) :
    review check_0a3696357db0_25 e = .complete ↔ fulfilled check_0a3696357db0_25 e :=
  complete_iff check_0a3696357db0_25 e
example : tests check_0a3696357db0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十五条（节选）　利用公共资源建设的景区应当按照有关规定对残疾人、老年人、未成年人、军人、全日制在校学生等实行门票及相关服务费用减免；
依指定依据办理
-/
def check_0a3696357db0_45 : Rule := ⟨.basis, "利用公共资源建设的景区", "按照有关规定", "对残疾人、老年人、未成年人、军人、全日制在校学生等实行门票及相关服务费用减免"⟩
theorem rule_0a3696357db0_45 (e : Evidence) :
    review check_0a3696357db0_45 e = .complete ↔ fulfilled check_0a3696357db0_45 e :=
  complete_iff check_0a3696357db0_45 e
example : tests check_0a3696357db0_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第六条（节选）　临时召集的人民代表大会会议日期和建议审议的主要事项，人民代表大会常务委员会应当及时通知代表。
及时办理
-/
def check_b0bcb7d13d80_6 : Rule := ⟨.time, "临时召集的人民代表大会会议日期和建议审议的主要事项，人民代表大会常务委员会", "及时", "通知代表"⟩
theorem rule_b0bcb7d13d80_6 (e : Evidence) :
    review check_b0bcb7d13d80_6 e = .complete ↔ fulfilled check_b0bcb7d13d80_6 e :=
  complete_iff check_b0bcb7d13d80_6 e
example : tests check_b0bcb7d13d80_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十条（节选）　广播电视、铁路、民航、公众移动通信等设置、使用无线电台（站）较多的单位，应当定期自检本单位无线电台（站）的工作状态和设备技术指标，
周期办理
-/
def check_d214ececace4_20 : Rule := ⟨.period, "广播电视、铁路、民航、公众移动通信等设置、使用无线电台（站）较多的单位，", "定期", "自检本单位无线电台（站）的工作状态和设备技术指标"⟩
theorem rule_d214ececace4_20 (e : Evidence) :
    review check_d214ececace4_20 e = .complete ↔ fulfilled check_d214ececace4_20 e :=
  complete_iff check_d214ececace4_20 e
example : tests check_d214ececace4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十四条（节选）　无线电管理机构应当定期对已经设置、使用的无线电发射设备进行检测。
周期办理
-/
def check_d214ececace4_24 : Rule := ⟨.period, "无线电管理机构", "定期", "对已经设置、使用的无线电发射设备进行检测"⟩
theorem rule_d214ececace4_24 (e : Evidence) :
    review check_d214ececace4_24 e = .complete ↔ fulfilled check_d214ececace4_24 e :=
  complete_iff check_d214ececace4_24 e
example : tests check_d214ececace4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第四十一条（节选）　有关行政主管部门接到涉及无障碍环境建设的投诉和举报，应当及时处理并予以答复。
及时办理
-/
def check_98fb0441b9e6_41 : Rule := ⟨.time, "有关行政主管部门接到涉及无障碍环境建设的投诉和举报，", "及时", "处理并予以答复"⟩
theorem rule_98fb0441b9e6_41 (e : Evidence) :
    review check_98fb0441b9e6_41 e = .complete ↔ fulfilled check_98fb0441b9e6_41 e :=
  complete_iff check_98fb0441b9e6_41 e
example : tests check_98fb0441b9e6_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十三条（节选）　接到有关单位关于未成年人心理、行为异常的通知后，应当及时了解情况并分析原因，
及时办理
-/
def check_061993441a02_13 : Rule := ⟨.time, "接到有关单位关于未成年人心理、行为异常的通知后，", "及时", "了解情况并分析原因"⟩
theorem rule_061993441a02_13 (e : Evidence) :
    review check_061993441a02_13 e = .complete ↔ fulfilled check_061993441a02_13 e :=
  complete_iff check_061993441a02_13 e
example : tests check_061993441a02_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十八条（节选）　劝返无效的，应当及时向教育行政部门报告，
及时办理
-/
def check_061993441a02_18 : Rule := ⟨.time, "劝返无效的，", "及时", "向教育行政部门报告"⟩
theorem rule_061993441a02_18 (e : Evidence) :
    review check_061993441a02_18 e = .complete ↔ fulfilled check_061993441a02_18 e :=
  complete_iff check_061993441a02_18 e
example : tests check_061993441a02_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十九条（节选）　学校、幼儿园应当定期对教师开展心理健康评估，
周期办理
-/
def check_061993441a02_19 : Rule := ⟨.period, "学校、幼儿园", "定期", "对教师开展心理健康评估"⟩
theorem rule_061993441a02_19 (e : Evidence) :
    review check_061993441a02_19 e = .complete ↔ fulfilled check_061993441a02_19 e :=
  complete_iff check_061993441a02_19 e
example : tests check_061993441a02_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十六条（节选）　学校应当按照国家和自治区的有关规定开展教育教学活动，
依指定依据办理
-/
def check_061993441a02_26 : Rule := ⟨.basis, "学校", "按照国家和自治区的有关规定", "开展教育教学活动"⟩
theorem rule_061993441a02_26 (e : Evidence) :
    review check_061993441a02_26 e = .complete ↔ fulfilled check_061993441a02_26 e :=
  complete_iff check_061993441a02_26 e
example : tests check_061993441a02_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十条（节选）　学校、幼儿园发现未成年人遭受性侵害、性骚扰的，应当立即采取保护措施，
立即办理
-/
def check_061993441a02_30 : Rule := ⟨.time, "学校、幼儿园发现未成年人遭受性侵害、性骚扰的，", "立即", "采取保护措施"⟩
theorem rule_061993441a02_30 (e : Evidence) :
    review check_061993441a02_30 e = .complete ↔ fulfilled check_061993441a02_30 e :=
  complete_iff check_061993441a02_30 e
example : tests check_061993441a02_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第六十条（节选）　嘎查村民委员会、居民委员会、学校、医疗机构、妇女联合会、残疾人联合会、未成年人保护组织、民政部门等发现未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯被监护的未成年人合法权益的，应当及时向人民法院提出人身安全保护令或者撤销监护人资格的申请。
及时办理
-/
def check_061993441a02_60 : Rule := ⟨.time, "嘎查村民委员会、居民委员会、学校、医疗机构、妇女联合会、残疾人联合会、未成年人保护组织、民政部门等发现未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯被监护的未成年人合法权益的，", "及时", "向人民法院提出人身安全保护令或者撤销监护人资格的申请"⟩
theorem rule_061993441a02_60 (e : Evidence) :
    review check_061993441a02_60 e = .complete ↔ fulfilled check_061993441a02_60 e :=
  complete_iff check_061993441a02_60 e
example : tests check_061993441a02_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十九条（节选）　盟行政公署、设区的市以上人民政府标准化行政主管部门应当免费向社会公开地方标准目录及其文本。
免费办理
-/
def check_b8d13eb8ca14_19 : Rule := ⟨.free, "盟行政公署、设区的市以上人民政府标准化行政主管部门", "免费", "向社会公开地方标准目录及其文本"⟩
theorem rule_b8d13eb8ca14_19 (e : Evidence) :
    review check_b8d13eb8ca14_19 e = .complete ↔ fulfilled check_b8d13eb8ca14_19 e :=
  complete_iff check_b8d13eb8ca14_19 e
example : tests check_b8d13eb8ca14_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十六条（节选）　经过复审，对不适应经济社会发展需要和技术进步的应当及时修订或者废止。
及时办理
-/
def check_b8d13eb8ca14_26 : Rule := ⟨.time, "经过复审，对不适应经济社会发展需要和技术进步的", "及时", "修订或者废止"⟩
theorem rule_b8d13eb8ca14_26 (e : Evidence) :
    review check_b8d13eb8ca14_26 e = .complete ↔ fulfilled check_b8d13eb8ca14_26 e :=
  complete_iff check_b8d13eb8ca14_26 e
example : tests check_b8d13eb8ca14_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十九条（节选）　地方国家档案馆应当按照国家有关规定制定档案收集范围细则和工作方案，
依指定依据办理
-/
def check_83290b3f8b79_19 : Rule := ⟨.basis, "地方国家档案馆", "按照国家有关规定", "制定档案收集范围细则和工作方案"⟩
theorem rule_83290b3f8b79_19 (e : Evidence) :
    review check_83290b3f8b79_19 e = .complete ↔ fulfilled check_83290b3f8b79_19 e :=
  complete_iff check_83290b3f8b79_19 e
example : tests check_83290b3f8b79_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十二条（节选）　地方国家档案馆应当按照国家有关规定向社会开放档案。
依指定依据办理
-/
def check_83290b3f8b79_32 : Rule := ⟨.basis, "地方国家档案馆", "按照国家有关规定", "向社会开放档案"⟩
theorem rule_83290b3f8b79_32 (e : Evidence) :
    review check_83290b3f8b79_32 e = .complete ↔ fulfilled check_83290b3f8b79_32 e :=
  complete_iff check_83290b3f8b79_32 e
example : tests check_83290b3f8b79_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十四条（节选）　机关、团体、企业事业单位以及其他组织形成的电子档案，列入档案馆收集范围或者具有其他重要价值的，应当按照国家有关规定向有关档案馆移交；
依指定依据办理
-/
def check_83290b3f8b79_44 : Rule := ⟨.basis, "机关、团体、企业事业单位以及其他组织形成的电子档案，列入档案馆收集范围或者具有其他重要价值的，", "按照国家有关规定", "向有关档案馆移交"⟩
theorem rule_83290b3f8b79_44 (e : Evidence) :
    review check_83290b3f8b79_44 e = .complete ↔ fulfilled check_83290b3f8b79_44 e :=
  complete_iff check_83290b3f8b79_44 e
example : tests check_83290b3f8b79_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十九条（节选）　档案馆和机关、人民团体、国有企业事业单位应当根据国家有关规定向同级档案主管部门或者相关主管部门报送本单位年度档案工作情况。
依指定依据办理
-/
def check_83290b3f8b79_49 : Rule := ⟨.basis, "档案馆和机关、人民团体、国有企业事业单位", "根据国家有关规定", "向同级档案主管部门或者相关主管部门报送本单位年度档案工作情况"⟩
theorem rule_83290b3f8b79_49 (e : Evidence) :
    review check_83290b3f8b79_49 e = .complete ↔ fulfilled check_83290b3f8b79_49 e :=
  complete_iff check_83290b3f8b79_49 e
example : tests check_83290b3f8b79_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十四条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理,并将处理结果告知举报人。
及时办理
-/
def check_83290b3f8b79_54 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "依法处理,并将处理结果告知举报人"⟩
theorem rule_83290b3f8b79_54 (e : Evidence) :
    review check_83290b3f8b79_54 e = .complete ↔ fulfilled check_83290b3f8b79_54 e :=
  complete_iff check_83290b3f8b79_54 e
example : tests check_83290b3f8b79_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十九条（节选）　任何单位和个人发现森林草原火情，应当立即向所在地人民政府森林草原防火指挥机构报告。
立即办理
-/
def check_462d6246078b_39 : Rule := ⟨.time, "任何单位和个人发现森林草原火情，", "立即", "向所在地人民政府森林草原防火指挥机构报告"⟩
theorem rule_462d6246078b_39 (e : Evidence) :
    review check_462d6246078b_39 e = .complete ↔ fulfilled check_462d6246078b_39 e :=
  complete_iff check_462d6246078b_39 e
example : tests check_462d6246078b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十九条（节选）　森林草原火灾发生后，旗县级以上人民政府林业主管部门应当及时会同有关部门和单位，
及时办理
-/
def check_462d6246078b_49 : Rule := ⟨.time, "森林草原火灾发生后，旗县级以上人民政府林业主管部门", "及时", "会同有关部门和单位"⟩
theorem rule_462d6246078b_49 (e : Evidence) :
    review check_462d6246078b_49 e = .complete ↔ fulfilled check_462d6246078b_49 e :=
  complete_iff check_462d6246078b_49 e
example : tests check_462d6246078b_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十一条（节选）　因扑救森林草原火灾负伤、致残或者死亡的人员，旗县级以上人民政府应当按照国家和自治区有关规定给予医疗、抚恤。
依指定依据办理
-/
def check_462d6246078b_51 : Rule := ⟨.basis, "因扑救森林草原火灾负伤、致残或者死亡的人员，旗县级以上人民政府", "按照国家和自治区有关规定", "给予医疗、抚恤"⟩
theorem rule_462d6246078b_51 (e : Evidence) :
    review check_462d6246078b_51 e = .complete ↔ fulfilled check_462d6246078b_51 e :=
  complete_iff check_462d6246078b_51 e
example : tests check_462d6246078b_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十三条（节选）　对气象台站发布的具有重大影响的气象预报、灾害性天气警报或者其补充、订正，应当及时增播或者插播。
及时办理
-/
def check_eb56db333575_13 : Rule := ⟨.time, "对气象台站发布的具有重大影响的气象预报、灾害性天气警报或者其补充、订正，", "及时", "增播或者插播"⟩
theorem rule_eb56db333575_13 (e : Evidence) :
    review check_eb56db333575_13 e = .complete ↔ fulfilled check_eb56db333575_13 e :=
  complete_iff check_eb56db333575_13 e
example : tests check_eb56db333575_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十六条（节选）　其他有关部门所属的气象台站和与灾害性天气监测、预报有关的单位应当及时向气象主管机构提供监测、预报气象灾害所需要的气象探测信息和有关的大风、水情、雪情、旱情以及森林草原火情等监测信息。
及时办理
-/
def check_eb56db333575_16 : Rule := ⟨.time, "其他有关部门所属的气象台站和与灾害性天气监测、预报有关的单位", "及时", "向气象主管机构提供监测、预报气象灾害所需要的气象探测信息和有关的大风、水情、雪情、旱情以及森林草原火情等监测信息"⟩
theorem rule_eb56db333575_16 (e : Evidence) :
    review check_eb56db333575_16 e = .complete ↔ fulfilled check_eb56db333575_16 e :=
  complete_iff check_eb56db333575_16 e
example : tests check_eb56db333575_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十四条（节选）　旗县级以上人民政府发展改革、自然资源、住房和城乡建设等有关部门应当会同气象主管机构开展城市通风廊道规划设计，
会同办理
-/
def check_eb56db333575_24 : Rule := ⟨.joint, "旗县级以上人民政府发展改革、自然资源、住房和城乡建设等有关部门", "会同气象主管机构", "开展城市通风廊道规划设计"⟩
theorem rule_eb56db333575_24 (e : Evidence) :
    review check_eb56db333575_24 e = .complete ↔ fulfilled check_eb56db333575_24 e :=
  complete_iff check_eb56db333575_24 e
example : tests check_eb56db333575_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第十四条（节选）　气象灾害防御设施因不可抗力遭受破坏时，当地人民政府应当及时组织力量恢复，
及时办理
-/
def check_4fe28eddcb00_14 : Rule := ⟨.time, "气象灾害防御设施因不可抗力遭受破坏时，当地人民政府", "及时", "组织力量恢复"⟩
theorem rule_4fe28eddcb00_14 (e : Evidence) :
    review check_4fe28eddcb00_14 e = .complete ↔ fulfilled check_4fe28eddcb00_14 e :=
  complete_iff check_4fe28eddcb00_14 e
example : tests check_4fe28eddcb00_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第十五条（节选）　抢险救灾等紧急情况下确需在上述区域抢修铁路、公路、水工程等应急项目，进行取土、挖砂、采石的，建设单位事后应当及时采取水土保持措施，
及时办理
-/
def check_5119914f213f_15 : Rule := ⟨.time, "抢险救灾等紧急情况下确需在上述区域抢修铁路、公路、水工程等应急项目，进行取土、挖砂、采石的，建设单位事后", "及时", "采取水土保持措施"⟩
theorem rule_5119914f213f_15 (e : Evidence) :
    review check_5119914f213f_15 e = .complete ↔ fulfilled check_5119914f213f_15 e :=
  complete_iff check_5119914f213f_15 e
example : tests check_5119914f213f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十条（节选）　生产建设活动结束后，生产建设单位应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被，
及时办理
-/
def check_5119914f213f_30 : Rule := ⟨.time, "生产建设活动结束后，生产建设单位", "及时", "在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被"⟩
theorem rule_5119914f213f_30 (e : Evidence) :
    review check_5119914f213f_30 e = .complete ↔ fulfilled check_5119914f213f_30 e :=
  complete_iff check_5119914f213f_30 e
example : tests check_5119914f213f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十条（节选）　工业园区的工业企业排放的废水应当按照国家有关规定进行预处理，
依指定依据办理
-/
def check_1e405dbf05f4_20 : Rule := ⟨.basis, "工业园区的工业企业排放的废水", "按照国家有关规定", "进行预处理"⟩
theorem rule_1e405dbf05f4_20 (e : Evidence) :
    review check_1e405dbf05f4_20 e = .complete ↔ fulfilled check_1e405dbf05f4_20 e :=
  complete_iff check_1e405dbf05f4_20 e
example : tests check_1e405dbf05f4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第五十三条（节选）　突发水污染事件应急处置工作结束后，有关旗县级以上人民政府应当立即组织有关部门开展突发水污染事件调查，
立即办理
-/
def check_1e405dbf05f4_53 : Rule := ⟨.time, "突发水污染事件应急处置工作结束后，有关旗县级以上人民政府", "立即", "组织有关部门开展突发水污染事件调查"⟩
theorem rule_1e405dbf05f4_53 (e : Evidence) :
    review check_1e405dbf05f4_53 e = .complete ↔ fulfilled check_1e405dbf05f4_53 e :=
  complete_iff check_1e405dbf05f4_53 e
example : tests check_1e405dbf05f4_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十七条（节选）　公共交通工具驾驶员及其他工作人员，在火灾等突发事件发生时，应当及时采取应对措施并引导乘客疏散。
及时办理
-/
def check_f1006d1b24f5_37 : Rule := ⟨.time, "公共交通工具驾驶员及其他工作人员，在火灾等突发事件发生时，", "及时", "采取应对措施并引导乘客疏散"⟩
theorem rule_f1006d1b24f5_37 (e : Evidence) :
    review check_f1006d1b24f5_37 e = .complete ↔ fulfilled check_f1006d1b24f5_37 e :=
  complete_iff check_f1006d1b24f5_37 e
example : tests check_f1006d1b24f5_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第三十四条（节选）　发生污染事故或者其他突发事件，造成或者可能造成湿地污染的，有关单位和个人应当立即采取必要的处置措施，
立即办理
-/
def check_a1bf5b9fc344_34 : Rule := ⟨.time, "发生污染事故或者其他突发事件，造成或者可能造成湿地污染的，有关单位和个人", "立即", "采取必要的处置措施"⟩
theorem rule_a1bf5b9fc344_34 (e : Evidence) :
    review check_a1bf5b9fc344_34 e = .complete ↔ fulfilled check_a1bf5b9fc344_34 e :=
  complete_iff check_a1bf5b9fc344_34 e
example : tests check_a1bf5b9fc344_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第八条（节选）　煤炭发展规划、煤炭矿区总体规划应当定期组织评估，
周期办理
-/
def check_907ec407a9dd_8 : Rule := ⟨.period, "煤炭发展规划、煤炭矿区总体规划", "定期", "组织评估"⟩
theorem rule_907ec407a9dd_8 (e : Evidence) :
    review check_907ec407a9dd_8 e = .complete ↔ fulfilled check_907ec407a9dd_8 e :=
  complete_iff check_907ec407a9dd_8 e
example : tests check_907ec407a9dd_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二十三条（节选）　对从事、接触职业病危害作业的劳动者应当按照有关规定组织上岗前、在岗期间和离岗时的职业健康检查，
依指定依据办理
-/
def check_907ec407a9dd_23 : Rule := ⟨.basis, "对从事、接触职业病危害作业的劳动者", "按照有关规定", "组织上岗前、在岗期间和离岗时的职业健康检查"⟩
theorem rule_907ec407a9dd_23 (e : Evidence) :
    review check_907ec407a9dd_23 e = .complete ↔ fulfilled check_907ec407a9dd_23 e :=
  complete_iff check_907ec407a9dd_23 e
example : tests check_907ec407a9dd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第十一条（节选）　旗县级以上人民政府对在爱国卫生活动中做出突出贡献的组织和个人，应当按照国家和自治区有关规定给予表彰、奖励。
依指定依据办理
-/
def check_4cac192cc90b_11 : Rule := ⟨.basis, "旗县级以上人民政府对在爱国卫生活动中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", "给予表彰、奖励"⟩
theorem rule_4cac192cc90b_11 (e : Evidence) :
    review check_4cac192cc90b_11 e = .complete ↔ fulfilled check_4cac192cc90b_11 e :=
  complete_iff check_4cac192cc90b_11 e
example : tests check_4cac192cc90b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二十三条（节选）　病媒生物预防控制服务机构应当按照国家和自治区有关规定提供符合质量安全要求、收费合理的病媒生物预防控制服务，
依指定依据办理
-/
def check_4cac192cc90b_23 : Rule := ⟨.basis, "病媒生物预防控制服务机构", "按照国家和自治区有关规定", "提供符合质量安全要求、收费合理的病媒生物预防控制服务"⟩
theorem rule_4cac192cc90b_23 (e : Evidence) :
    review check_4cac192cc90b_23 e = .complete ↔ fulfilled check_4cac192cc90b_23 e :=
  complete_iff check_4cac192cc90b_23 e
example : tests check_4cac192cc90b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十二条（节选）　劝阻、制止无效的，及时报告有关管理单位，有关管理单位应当及时依法处理。
及时办理
-/
def check_3a4804a65aff_62 : Rule := ⟨.time, "劝阻、制止无效的，及时报告有关管理单位，有关管理单位", "及时", "依法处理"⟩
theorem rule_3a4804a65aff_62 (e : Evidence) :
    review check_3a4804a65aff_62 e = .complete ↔ fulfilled check_3a4804a65aff_62 e :=
  complete_iff check_3a4804a65aff_62 e
example : tests check_3a4804a65aff_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十三条（节选）　物业存在安全隐患，危及公共利益及其他业主合法权益的，责任人应当及时维修养护，
及时办理
-/
def check_3a4804a65aff_63 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及其他业主合法权益的，责任人", "及时", "维修养护"⟩
theorem rule_3a4804a65aff_63 (e : Evidence) :
    review check_3a4804a65aff_63 e = .complete ↔ fulfilled check_3a4804a65aff_63 e :=
  complete_iff check_3a4804a65aff_63 e
example : tests check_3a4804a65aff_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十八条（节选）　对于长期废弃并严重影响消防通道的车辆，物业服务人应当及时报告物业项目所在地公安机关、消防救援等相关部门和机构。
及时办理
-/
def check_3a4804a65aff_68 : Rule := ⟨.time, "对于长期废弃并严重影响消防通道的车辆，物业服务人", "及时", "报告物业项目所在地公安机关、消防救援等相关部门和机构"⟩
theorem rule_3a4804a65aff_68 (e : Evidence) :
    review check_3a4804a65aff_68 e = .complete ↔ fulfilled check_3a4804a65aff_68 e :=
  complete_iff check_3a4804a65aff_68 e
example : tests check_3a4804a65aff_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第八条（节选）　取得许可的特种设备生产单位应当每年向所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门报送特种设备安全生产情况。
逐年办理
-/
def check_9e1afc177b30_8 : Rule := ⟨.period, "取得许可的特种设备生产单位", "每年", "向所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门报送特种设备安全生产情况"⟩
theorem rule_9e1afc177b30_8 (e : Evidence) :
    review check_9e1afc177b30_8 e = .complete ↔ fulfilled check_9e1afc177b30_8 e :=
  complete_iff check_9e1afc177b30_8 e
example : tests check_9e1afc177b30_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十条（节选）　特种设备制造单位发现制造的特种设备因设计、工艺、材料等原因存在危及人身安全的同一性缺陷的，制造单位应当立即停止生产和交付使用，
立即办理
-/
def check_9e1afc177b30_10 : Rule := ⟨.time, "特种设备制造单位发现制造的特种设备因设计、工艺、材料等原因存在危及人身安全的同一性缺陷的，制造单位", "立即", "停止生产和交付使用"⟩
theorem rule_9e1afc177b30_10 (e : Evidence) :
    review check_9e1afc177b30_10 e = .complete ↔ fulfilled check_9e1afc177b30_10 e :=
  complete_iff check_9e1afc177b30_10 e
example : tests check_9e1afc177b30_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十五条（节选）　特种设备事故发生后，事故发生单位应当立即启动事故应急预案，
立即办理
-/
def check_9e1afc177b30_45 : Rule := ⟨.time, "特种设备事故发生后，事故发生单位", "立即", "启动事故应急预案"⟩
theorem rule_9e1afc177b30_45 (e : Evidence) :
    review check_9e1afc177b30_45 e = .complete ↔ fulfilled check_9e1afc177b30_45 e :=
  complete_iff check_9e1afc177b30_45 e
example : tests check_9e1afc177b30_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第九条（节选）　旗县级以上人民政府对在生态环境保护工作中做出显著成绩的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_9dc84a2dd00b_9 : Rule := ⟨.basis, "旗县级以上人民政府对在生态环境保护工作中做出显著成绩的单位和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_9dc84a2dd00b_9 (e : Evidence) :
    review check_9dc84a2dd00b_9 e = .complete ↔ fulfilled check_9dc84a2dd00b_9 e :=
  complete_iff check_9dc84a2dd00b_9 e
example : tests check_9dc84a2dd00b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第四十二条（节选）　未达到国家大气环境质量标准的地区所在盟行政公署、设区的市和旗县级人民政府，应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_9dc84a2dd00b_42 : Rule := ⟨.time, "未达到国家大气环境质量标准的地区所在盟行政公署、设区的市和旗县级人民政府，", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_9dc84a2dd00b_42 (e : Evidence) :
    review check_9dc84a2dd00b_42 e = .complete ↔ fulfilled check_9dc84a2dd00b_42 e :=
  complete_iff check_9dc84a2dd00b_42 e
example : tests check_9dc84a2dd00b_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第四十八条（节选）　自治区人民政府生态环境主管部门应当会同有关部门研究建立新污染物调查、监测、筛查、评估、管控制度和标准。
会同办理
-/
def check_9dc84a2dd00b_48 : Rule := ⟨.joint, "自治区人民政府生态环境主管部门", "会同有关部门", "研究建立新污染物调查、监测、筛查、评估、管控制度和标准"⟩
theorem rule_9dc84a2dd00b_48 (e : Evidence) :
    review check_9dc84a2dd00b_48 e = .complete ↔ fulfilled check_9dc84a2dd00b_48 e :=
  complete_iff check_9dc84a2dd00b_48 e
example : tests check_9dc84a2dd00b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十四条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_9dc84a2dd00b_54 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_9dc84a2dd00b_54 (e : Evidence) :
    review check_9dc84a2dd00b_54 e = .complete ↔ fulfilled check_9dc84a2dd00b_54 e :=
  complete_iff check_9dc84a2dd00b_54 e
example : tests check_9dc84a2dd00b_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十五条（节选）　旗县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_9dc84a2dd00b_65 : Rule := ⟨.period, "旗县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_9dc84a2dd00b_65 (e : Evidence) :
    review check_9dc84a2dd00b_65 e = .complete ↔ fulfilled check_9dc84a2dd00b_65 e :=
  complete_iff check_9dc84a2dd00b_65 e
example : tests check_9dc84a2dd00b_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十二条（节选）　充换电设施运营管理单位、物业服务人应当定期检查、维修电动自行车充换电设施。
周期办理
-/
def check_9139632c2e46_32 : Rule := ⟨.period, "充换电设施运营管理单位、物业服务人", "定期", "检查、维修电动自行车充换电设施"⟩
theorem rule_9139632c2e46_32 (e : Evidence) :
    review check_9139632c2e46_32 e = .complete ↔ fulfilled check_9139632c2e46_32 e :=
  complete_iff check_9139632c2e46_32 e
example : tests check_9139632c2e46_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第七条（节选）　自治区人民政府人力资源社会保障行政部门应当会同有关部门编制自治区一卡通应用事项目录，
会同办理
-/
def check_a74ae414596f_7 : Rule := ⟨.joint, "自治区人民政府人力资源社会保障行政部门", "会同有关部门", "编制自治区一卡通应用事项目录"⟩
theorem rule_a74ae414596f_7 (e : Evidence) :
    review check_a74ae414596f_7 e = .complete ↔ fulfilled check_a74ae414596f_7 e :=
  complete_iff check_a74ae414596f_7 e
example : tests check_a74ae414596f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第九条（节选）　旗县级以上人民政府对在社会信用体系建设工作中做出显著成绩的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_e5e4a3629762_9 : Rule := ⟨.basis, "旗县级以上人民政府对在社会信用体系建设工作中做出显著成绩的单位和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_e5e4a3629762_9 (e : Evidence) :
    review check_e5e4a3629762_9 e = .complete ↔ fulfilled check_e5e4a3629762_9 e :=
  complete_iff check_e5e4a3629762_9 e
example : tests check_e5e4a3629762_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十四条（节选）　上级人民政府应当定期对下一级人民政府进行政务诚信监督检查，
周期办理
-/
def check_e5e4a3629762_14 : Rule := ⟨.period, "上级人民政府", "定期", "对下一级人民政府进行政务诚信监督检查"⟩
theorem rule_e5e4a3629762_14 (e : Evidence) :
    review check_e5e4a3629762_14 e = .complete ↔ fulfilled check_e5e4a3629762_14 e :=
  complete_iff check_e5e4a3629762_14 e
example : tests check_e5e4a3629762_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十一条（节选）　科协应当及时反映科学技术工作者的建议、意见和诉求,依法维护科学技术工作者的合法权益。
及时办理
-/
def check_f5fc88e3f300_11 : Rule := ⟨.time, "科协", "及时", "反映科学技术工作者的建议、意见和诉求,依法维护科学技术工作者的合法权益"⟩
theorem rule_f5fc88e3f300_11 (e : Evidence) :
    review check_f5fc88e3f300_11 e = .complete ↔ fulfilled check_f5fc88e3f300_11 e :=
  complete_iff check_f5fc88e3f300_11 e
example : tests check_f5fc88e3f300_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
