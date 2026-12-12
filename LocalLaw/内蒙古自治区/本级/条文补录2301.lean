import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十六条（节选）　旗县级以上人民政府绿化委员会办公室应当对义务植树完成情况进行检查验收，并将检查验收结果报本级人民政府绿化委员会和上一级人民政府绿化委员会。
并列行为核对
-/
def check_8070c128766c_16 : Rule := ⟨"旗县级以上人民政府绿化委员会办公室", "对义务植树完成情况进行检查验收", .none, "将检查验收结果报本级人民政府绿化委员会和上一级人民政府绿化委员会"⟩
theorem rule_8070c128766c_16 (e : Evidence) :
    review check_8070c128766c_16 e = .met ↔ fulfilled check_8070c128766c_16 e :=
  met_iff check_8070c128766c_16 e
example : tests check_8070c128766c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十七条（节选）　代表视察经费应当列入自治区财政预算，并予以保障。
并列行为核对
-/
def check_353ec9772371_17 : Rule := ⟨"代表视察经费", "列入自治区财政预算", .none, "予以保障"⟩
theorem rule_353ec9772371_17 (e : Evidence) :
    review check_353ec9772371_17 e = .met ↔ fulfilled check_353ec9772371_17 e :=
  met_iff check_353ec9772371_17 e
example : tests check_353ec9772371_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十一条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_da16ed88b4cb_71 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_da16ed88b4cb_71 (e : Evidence) :
    review check_da16ed88b4cb_71 e = .met ↔ fulfilled check_da16ed88b4cb_71 e :=
  met_iff check_da16ed88b4cb_71 e
example : tests check_da16ed88b4cb_71 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十八条（节选）　盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院对盟工作委员会提出的工作建议和意见应当认真办理，并在规定期限内报告办理结果。
并列行为核对
-/
def check_74bbc57e69f8_18 : Rule := ⟨"盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院对盟工作委员会提出的工作建议和意见", "认真办理", .none, "在规定期限内报告办理结果"⟩
theorem rule_74bbc57e69f8_18 (e : Evidence) :
    review check_74bbc57e69f8_18 e = .met ↔ fulfilled check_74bbc57e69f8_18 e :=
  met_iff check_74bbc57e69f8_18 e
example : tests check_74bbc57e69f8_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第二十条（节选）　对盟工作委员会交办的人民群众的申诉和意见应当认真办理，并在规定期限内报告办理结果。
并列行为核对
-/
def check_74bbc57e69f8_20 : Rule := ⟨"对盟工作委员会交办的人民群众的申诉和意见", "认真办理", .none, "在规定期限内报告办理结果"⟩
theorem rule_74bbc57e69f8_20 (e : Evidence) :
    review check_74bbc57e69f8_20 e = .met ↔ fulfilled check_74bbc57e69f8_20 e :=
  met_iff check_74bbc57e69f8_20 e
example : tests check_74bbc57e69f8_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十九条（节选）　协商代表因故不能履行职责的，其所在方应当按照程序及时更换，并通知对方。
并列行为核对
-/
def check_4a1dbb6d9782_19 : Rule := ⟨"协商代表因故不能履行职责的，其所在方", "按照程序及时更换", .none, "通知对方"⟩
theorem rule_4a1dbb6d9782_19 (e : Evidence) :
    review check_4a1dbb6d9782_19 e = .met ↔ fulfilled check_4a1dbb6d9782_19 e :=
  met_iff check_4a1dbb6d9782_19 e
example : tests check_4a1dbb6d9782_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第五条（节选）　旗县级以上地方工会、产业工会应当指导和帮助企业实行民主管理，并依法进行监督。
并列依据核对
-/
def check_29dc5e47fe27_5 : Rule := ⟨"旗县级以上地方工会、产业工会", "指导和帮助企业实行民主管理", .legalBasis "依法", "进行监督"⟩
theorem rule_29dc5e47fe27_5 (e : Evidence) :
    review check_29dc5e47fe27_5 e = .met ↔ fulfilled check_29dc5e47fe27_5 e :=
  met_iff check_29dc5e47fe27_5 e
example : tests check_29dc5e47fe27_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十六条（节选）　区域性、行业性集体合同草案应当征得区域、行业内半数以上企业同意，并提交区域、行业职工代表大会审议通过；
并列行为核对
-/
def check_71cb23cbecdd_26 : Rule := ⟨"区域性、行业性集体合同草案", "征得区域、行业内半数以上企业同意", .none, "提交区域、行业职工代表大会审议通过"⟩
theorem rule_71cb23cbecdd_26 (e : Evidence) :
    review check_71cb23cbecdd_26 e = .met ↔ fulfilled check_71cb23cbecdd_26 e :=
  met_iff check_71cb23cbecdd_26 e
example : tests check_71cb23cbecdd_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十五条（节选）　旗县级人民政府人力资源社会保障行政部门、相关行业工程建设主管部门应当按照职责，在施工期间分别安排专门工作人员每月对工程建设项目工资支付和保障农民工工资支付制度落实情况进行实地检查，并将检查日志上传至农民工工资支付监控预警平台。
并列行为核对
-/
def check_fc13c1e6f29c_35 : Rule := ⟨"旗县级人民政府人力资源社会保障行政部门、相关行业工程建设主管部门", "按照职责，在施工期间分别安排专门工作人员每月对工程建设项目工资支付和保障农民工工资支付制度落实情况进行实地检查", .none, "将检查日志上传至农民工工资支付监控预警平台"⟩
theorem rule_fc13c1e6f29c_35 (e : Evidence) :
    review check_fc13c1e6f29c_35 e = .met ↔ fulfilled check_fc13c1e6f29c_35 e :=
  met_iff check_fc13c1e6f29c_35 e
example : tests check_fc13c1e6f29c_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十五条（节选）　设计单位在公路工程交工验收前应当对工程建设内容是否满足设计要求、是否达到使用功能等方面进行综合检查和分析评价，并向建设单位出具工程设计符合性评价意见。
并列行为核对
-/
def check_a1c634755d37_25 : Rule := ⟨"设计单位在公路工程交工验收前", "对工程建设内容是否满足设计要求、是否达到使用功能等方面进行综合检查和分析评价", .none, "向建设单位出具工程设计符合性评价意见"⟩
theorem rule_a1c634755d37_25 (e : Evidence) :
    review check_a1c634755d37_25 e = .met ↔ fulfilled check_a1c634755d37_25 e :=
  met_iff check_a1c634755d37_25 e
example : tests check_a1c634755d37_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三十六条（节选）　监理单位在公路工程竣工验收前应当对工程质量、参建单位和建设项目进行综合评价，并对建设项目作出整体性综合评价。
并列行为核对
-/
def check_a1c634755d37_36 : Rule := ⟨"监理单位在公路工程竣工验收前", "对工程质量、参建单位和建设项目进行综合评价", .none, "对建设项目作出整体性综合评价"⟩
theorem rule_a1c634755d37_36 (e : Evidence) :
    review check_a1c634755d37_36 e = .met ↔ fulfilled check_a1c634755d37_36 e :=
  met_iff check_a1c634755d37_36 e
example : tests check_a1c634755d37_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第六十三条（节选）　为老年人提供公共服务时，应当充分尊重老年人的习惯，保留并完善传统服务方式。
并列行为核对
-/
def check_91f81fe3da07_63 : Rule := ⟨"为老年人提供公共服务时，", "充分尊重老年人的习惯，保留", .none, "完善传统服务方式"⟩
theorem rule_91f81fe3da07_63 (e : Evidence) :
    review check_91f81fe3da07_63 e = .met ↔ fulfilled check_91f81fe3da07_63 e :=
  met_iff check_91f81fe3da07_63 e
example : tests check_91f81fe3da07_63 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十一条（节选）　旗县级以上人民政府水行政、农牧行政主管部门应当依据批准的农业节水灌溉规划，会同其他有关部门制定农业节水灌溉年度实施计划，报本级人民政府批准，并报上一级行政主管部门备案。
并列行为核对
-/
def check_39abc3102604_11 : Rule := ⟨"旗县级以上人民政府水行政、农牧行政主管部门", "依据批准的农业节水灌溉规划，会同其他有关部门制定农业节水灌溉年度实施计划，报本级人民政府批准", .none, "报上一级行政主管部门备案"⟩
theorem rule_39abc3102604_11 (e : Evidence) :
    review check_39abc3102604_11 e = .met ↔ fulfilled check_39abc3102604_11 e :=
  met_iff check_39abc3102604_11 e
example : tests check_39abc3102604_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十三条（节选）　编制农村牧区公路规划应当同步建立农村牧区公路建设规划项目库，一并履行批准和备案手续。
并列行为核对
-/
def check_96b796410faf_13 : Rule := ⟨"编制农村牧区公路规划", "同步建立农村牧区公路建设规划项目库，一", .none, "履行批准和备案手续"⟩
theorem rule_96b796410faf_13 (e : Evidence) :
    review check_96b796410faf_13 e = .met ↔ fulfilled check_96b796410faf_13 e :=
  met_iff check_96b796410faf_13 e
example : tests check_96b796410faf_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十六条（节选）　农村牧区公路建设项目应当按照有关标准设置交通安全、防护、排水、标志、标线、候车亭、管理养护站等附属设施，并纳入项目建设成本，
并列行为核对
-/
def check_96b796410faf_26 : Rule := ⟨"农村牧区公路建设项目", "按照有关标准设置交通安全、防护、排水、标志、标线、候车亭、管理养护站等附属设施", .none, "纳入项目建设成本"⟩
theorem rule_96b796410faf_26 (e : Evidence) :
    review check_96b796410faf_26 e = .met ↔ fulfilled check_96b796410faf_26 e :=
  met_iff check_96b796410faf_26 e
example : tests check_96b796410faf_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十四条（节选）　旗县级以上人民政府对分散居住不宜实施集中供水、自备取水水质又达不到生活饮用水卫生标准的用水户，应当推广户用水处理设备，并给予补助。
并列行为核对
-/
def check_0448ab8b6778_14 : Rule := ⟨"旗县级以上人民政府对分散居住不宜实施集中供水、自备取水水质又达不到生活饮用水卫生标准的用水户，", "推广户用水处理设备", .none, "给予补助"⟩
theorem rule_0448ab8b6778_14 (e : Evidence) :
    review check_0448ab8b6778_14 e = .met ↔ fulfilled check_0448ab8b6778_14 e :=
  met_iff check_0448ab8b6778_14 e
example : tests check_0448ab8b6778_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二十九条（节选）　供水单位应当根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报所在地盟行政公署、设区的市人民政府、旗县级人民政府备案，并定期进行演练。
并列时效核对
-/
def check_0448ab8b6778_29 : Rule := ⟨"供水单位", "根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报所在地盟行政公署、设区的市人民政府、旗县级人民政府备案", .timing "定期", "进行演练"⟩
theorem rule_0448ab8b6778_29 (e : Evidence) :
    review check_0448ab8b6778_29 e = .met ↔ fulfilled check_0448ab8b6778_29 e :=
  met_iff check_0448ab8b6778_29 e
example : tests check_0448ab8b6778_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十四条（节选）　从事农牧业机械维修的，应当具备与其业务等级相应的仪器、设备，配备相应的专业技术人员，并取得由旗县级人民政府农牧业机械化主管部门核发的农牧业机械维修技术合格证书。
并列行为核对
-/
def check_f030eb92fbd2_14 : Rule := ⟨"从事农牧业机械维修的，", "具备与其业务等级相应的仪器、设备，配备相应的专业技术人员", .none, "取得由旗县级人民政府农牧业机械化主管部门核发的农牧业机械维修技术合格证书"⟩
theorem rule_f030eb92fbd2_14 (e : Evidence) :
    review check_f030eb92fbd2_14 e = .met ↔ fulfilled check_f030eb92fbd2_14 e :=
  met_iff check_f030eb92fbd2_14 e
example : tests check_f030eb92fbd2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十三条（节选）　从事动物诊疗活动的机构，应当具备法定条件，取得旗县级以上人民政府农牧主管部门核发的动物诊疗许可证，并在规定的诊疗活动范围内开展动物诊疗活动。
并列行为核对
-/
def check_5ece0de69ede_33 : Rule := ⟨"从事动物诊疗活动的机构，", "具备法定条件，取得旗县级以上人民政府农牧主管部门核发的动物诊疗许可证", .none, "在规定的诊疗活动范围内开展动物诊疗活动"⟩
theorem rule_5ece0de69ede_33 (e : Evidence) :
    review check_5ece0de69ede_33 e = .met ↔ fulfilled check_5ece0de69ede_33 e :=
  met_iff check_5ece0de69ede_33 e
example : tests check_5ece0de69ede_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十九条（节选）　司法鉴定意见书出具后，司法鉴定机构、司法鉴定人发现鉴定意见存在错误的，应当主动书面告知委托人，并采取必要补救措施，
并列行为核对
-/
def check_0db48b5bed72_39 : Rule := ⟨"司法鉴定意见书出具后，司法鉴定机构、司法鉴定人发现鉴定意见存在错误的，", "主动书面告知委托人", .none, "采取必要补救措施"⟩
theorem rule_0db48b5bed72_39 (e : Evidence) :
    review check_0db48b5bed72_39 e = .met ↔ fulfilled check_0db48b5bed72_39 e :=
  met_iff check_0db48b5bed72_39 e
example : tests check_0db48b5bed72_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十七条（节选）　幼儿园、学校及其他单位使用广播、音响器材的，应当合理安排时间，并采取降低音量等有效措施，
并列行为核对
-/
def check_66d365ca3cf3_27 : Rule := ⟨"幼儿园、学校及其他单位使用广播、音响器材的，", "合理安排时间", .none, "采取降低音量等有效措施"⟩
theorem rule_66d365ca3cf3_27 (e : Evidence) :
    review check_66d365ca3cf3_27 e = .met ↔ fulfilled check_66d365ca3cf3_27 e :=
  met_iff check_66d365ca3cf3_27 e
example : tests check_66d365ca3cf3_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十条（节选）　旗县级以上人民政府发展和改革部门应当对承担列入目录的建设项目建设和重要产品研究、开发、生产、管理任务的企业事业单位，建立信用记录，纳入自治区社会信用信息平台，并依法予以公开；
并列依据核对
-/
def check_12c85ed2d521_30 : Rule := ⟨"旗县级以上人民政府发展和改革部门", "对承担列入目录的建设项目建设和重要产品研究、开发、生产、管理任务的企业事业单位，建立信用记录，纳入自治区社会信用信息平台", .legalBasis "依法", "予以公开"⟩
theorem rule_12c85ed2d521_30 (e : Evidence) :
    review check_12c85ed2d521_30 e = .met ↔ fulfilled check_12c85ed2d521_30 e :=
  met_iff check_12c85ed2d521_30 e
example : tests check_12c85ed2d521_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五十条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_cb61adabdd67_50 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_cb61adabdd67_50 (e : Evidence) :
    review check_cb61adabdd67_50 e = .met ↔ fulfilled check_cb61adabdd67_50 e :=
  met_iff check_cb61adabdd67_50 e
example : tests check_cb61adabdd67_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十三条（节选）　房地产开发企业预售商品房应当符合有关法律、法规规定的条件，并向旗县级以上人民政府住房和城乡建设主管部门申请办理预售登记，
并列行为核对
-/
def check_d7887108c40f_23 : Rule := ⟨"房地产开发企业预售商品房", "符合有关法律、法规规定的条件", .none, "向旗县级以上人民政府住房和城乡建设主管部门申请办理预售登记"⟩
theorem rule_d7887108c40f_23 (e : Evidence) :
    review check_d7887108c40f_23 e = .met ↔ fulfilled check_d7887108c40f_23 e :=
  met_iff check_d7887108c40f_23 e
example : tests check_d7887108c40f_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十八条（节选）　旗县级人民政府城镇绿化主管部门应当对本行政区域内城镇规划区的绿地建设进行监督检查并给予技术指导。
并列行为核对
-/
def check_06852a159302_18 : Rule := ⟨"旗县级人民政府城镇绿化主管部门", "对本行政区域内城镇规划区的绿地建设进行监督检查", .none, "给予技术指导"⟩
theorem rule_06852a159302_18 (e : Evidence) :
    review check_06852a159302_18 e = .met ↔ fulfilled check_06852a159302_18 e :=
  met_iff check_06852a159302_18 e
example : tests check_06852a159302_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第二十三条（节选）　带班负责人应当掌握现场安全生产情况，及时发现并妥善处置事故隐患；
并列行为核对
-/
def check_fafc701849f9_23 : Rule := ⟨"带班负责人", "掌握现场安全生产情况，及时发现", .none, "妥善处置事故隐患"⟩
theorem rule_fafc701849f9_23 (e : Evidence) :
    review check_fafc701849f9_23 e = .met ↔ fulfilled check_fafc701849f9_23 e :=
  met_iff check_fafc701849f9_23 e
example : tests check_fafc701849f9_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十二条（节选）　以家庭承包方式承包农村牧区土地的，登记机构应当向承包方颁发土地承包经营权证、林权证、草原承包经营权证等（以下统称土地承包经营权证）证书，并登记造册，
并列行为核对
-/
def check_b4e427d19eb2_12 : Rule := ⟨"以家庭承包方式承包农村牧区土地的，登记机构", "向承包方颁发土地承包经营权证、林权证、草原承包经营权证等（以下统称土地承包经营权证）证书", .none, "登记造册"⟩
theorem rule_b4e427d19eb2_12 (e : Evidence) :
    review check_b4e427d19eb2_12 e = .met ↔ fulfilled check_b4e427d19eb2_12 e :=
  met_iff check_b4e427d19eb2_12 e
example : tests check_b4e427d19eb2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十七条（节选）　为了公共利益的需要，确需征收集体所有土地的，旗县级以上人民政府应当发布征收土地预公告，开展拟征收土地现状调查和社会稳定风险评估，拟定并公告征地补偿安置方案、组织征地补偿安置方案听证、补偿登记、签订征地补偿安置协议，
并列行为核对
-/
def check_6e04ed47fe64_27 : Rule := ⟨"为了公共利益的需要，确需征收集体所有土地的，旗县级以上人民政府", "发布征收土地预公告，开展拟征收土地现状调查和社会稳定风险评估，拟定", .none, "公告征地补偿安置方案、组织征地补偿安置方案听证、补偿登记、签订征地补偿安置协议"⟩
theorem rule_6e04ed47fe64_27 (e : Evidence) :
    review check_6e04ed47fe64_27 e = .met ↔ fulfilled check_6e04ed47fe64_27 e :=
  met_iff check_6e04ed47fe64_27 e
example : tests check_6e04ed47fe64_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十条（节选）　政府相关部门应当向统计部门提供有关妇女发展状况和权益保障的数据，健全妇女发展统计监测数据库，并协助进行数据监测和分析。
并列行为核对
-/
def check_f4b089e6a679_10 : Rule := ⟨"政府相关部门", "向统计部门提供有关妇女发展状况和权益保障的数据，健全妇女发展统计监测数据库", .none, "协助进行数据监测和分析"⟩
theorem rule_f4b089e6a679_10 (e : Evidence) :
    review check_f4b089e6a679_10 e = .met ↔ fulfilled check_f4b089e6a679_10 e :=
  met_iff check_f4b089e6a679_10 e
example : tests check_f4b089e6a679_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十五条（节选）　自治区各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并依法逐步提高妇女代表的比例。
并列依据核对
-/
def check_f4b089e6a679_15 : Rule := ⟨"自治区各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .legalBasis "依法", "逐步提高妇女代表的比例"⟩
theorem rule_f4b089e6a679_15 (e : Evidence) :
    review check_f4b089e6a679_15 e = .met ↔ fulfilled check_f4b089e6a679_15 e :=
  met_iff check_f4b089e6a679_15 e
example : tests check_f4b089e6a679_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三十一条（节选）　国家机关、社会团体、企业事业单位及其他组织应当关注妇女心理健康，加强妇女心理健康教育并提供相关服务，
并列行为核对
-/
def check_f4b089e6a679_31 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "关注妇女心理健康，加强妇女心理健康教育", .none, "提供相关服务"⟩
theorem rule_f4b089e6a679_31 (e : Evidence) :
    review check_f4b089e6a679_31 e = .met ↔ fulfilled check_f4b089e6a679_31 e :=
  met_iff check_f4b089e6a679_31 e
example : tests check_f4b089e6a679_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十九条（节选）　非专职主席、副主席和工作人员所在企业、事业单位、社会组织应当保证其履行职责所需要的时间和条件，并给予适当补贴。
并列行为核对
-/
def check_f543a1a9dfc6_39 : Rule := ⟨"非专职主席、副主席和工作人员所在企业、事业单位、社会组织", "保证其履行职责所需要的时间和条件", .none, "给予适当补贴"⟩
theorem rule_f543a1a9dfc6_39 (e : Evidence) :
    review check_f543a1a9dfc6_39 e = .met ↔ fulfilled check_f543a1a9dfc6_39 e :=
  met_iff check_f543a1a9dfc6_39 e
example : tests check_f543a1a9dfc6_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十一条（节选）　罢免要求应当以书面形式向嘎查村民委员会提出，并向所在苏木、乡、民族乡、镇人民政府备案，
并列行为核对
-/
def check_701d4899eb57_41 : Rule := ⟨"罢免要求", "以书面形式向嘎查村民委员会提出", .none, "向所在苏木、乡、民族乡、镇人民政府备案"⟩
theorem rule_701d4899eb57_41 (e : Evidence) :
    review check_701d4899eb57_41 e = .met ↔ fulfilled check_701d4899eb57_41 e :=
  met_iff check_701d4899eb57_41 e
example : tests check_701d4899eb57_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十二条（节选）　依法取得采伐许可证的组织和个人，应当按照采伐许可证规定的地点、时限、数量、树种、方式等实施采伐，并按照有关规定完成更新造林任务。
并列行为核对
-/
def check_b5fc6387a56f_42 : Rule := ⟨"依法取得采伐许可证的组织和个人，", "按照采伐许可证规定的地点、时限、数量、树种、方式等实施采伐", .none, "按照有关规定完成更新造林任务"⟩
theorem rule_b5fc6387a56f_42 (e : Evidence) :
    review check_b5fc6387a56f_42 e = .met ↔ fulfilled check_b5fc6387a56f_42 e :=
  met_iff check_b5fc6387a56f_42 e
example : tests check_b5fc6387a56f_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十九条（节选）　需要取水的地热能开发利用项目的单位，应当依法办理取水许可证和采矿许可证，并按照确定的开采限量和节水方案开采。
并列行为核对
-/
def check_f3810f119ebd_19 : Rule := ⟨"需要取水的地热能开发利用项目的单位，", "依法办理取水许可证和采矿许可证", .none, "按照确定的开采限量和节水方案开采"⟩
theorem rule_f3810f119ebd_19 (e : Evidence) :
    review check_f3810f119ebd_19 e = .met ↔ fulfilled check_f3810f119ebd_19 e :=
  met_iff check_f3810f119ebd_19 e
example : tests check_f3810f119ebd_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十七条（节选）　在河道管理范围内采砂、淘金、取土必须服从河道整治规划，保障行洪安全，按照《中华人民共和国河道管理条例》有关规定办理许可证，并依法交纳管理费。
并列依据核对
-/
def check_0f110ce352aa_17 : Rule := ⟨"在河道管理范围内采砂、淘金、取土", "服从河道整治规划，保障行洪安全，按照《中华人民共和国河道管理条例》有关规定办理许可证", .legalBasis "依法", "交纳管理费"⟩
theorem rule_0f110ce352aa_17 (e : Evidence) :
    review check_0f110ce352aa_17 e = .met ↔ fulfilled check_0f110ce352aa_17 e :=
  met_iff check_0f110ce352aa_17 e
example : tests check_0f110ce352aa_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第八条（节选）　依照法律规定需要申请的集会、游行、示威，其负责人必须持本人居民身份证，在举行集会、游行、示威的五日前向主管机关当面递交集会游行示威申请书，并填写《集会游行示威申请登记表》。
并列行为核对
-/
def check_c1c170cfee18_8 : Rule := ⟨"依照法律规定需要申请的集会、游行、示威，其负责人", "持本人居民身份证，在举行集会、游行、示威的五日前向主管机关当面递交集会游行示威申请书", .none, "填写《集会游行示威申请登记表》"⟩
theorem rule_c1c170cfee18_8 (e : Evidence) :
    review check_c1c170cfee18_8 e = .met ↔ fulfilled check_c1c170cfee18_8 e :=
  met_iff check_c1c170cfee18_8 e
example : tests check_c1c170cfee18_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十八条（节选）　政府补贴的职业技能培训项目全部向具备资质的职业学校、职业培训机构开放，自治区相关部门应当合理确定培训补贴方式和补贴标准，并定期向社会公布。
并列时效核对
-/
def check_2f69495977ac_38 : Rule := ⟨"政府补贴的职业技能培训项目全部向具备资质的职业学校、职业培训机构开放，自治区相关部门", "合理确定培训补贴方式和补贴标准", .timing "定期", "向社会公布"⟩
theorem rule_2f69495977ac_38 (e : Evidence) :
    review check_2f69495977ac_38 e = .met ↔ fulfilled check_2f69495977ac_38 e :=
  met_iff check_2f69495977ac_38 e
example : tests check_2f69495977ac_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十三条（节选）　民办幼儿园每年应当向当地教育行政部门和登记机关提交经审计的财务报告，并公布审计结果。
并列行为核对
-/
def check_b3f9693070ff_23 : Rule := ⟨"民办幼儿园每年", "向当地教育行政部门和登记机关提交经审计的财务报告", .none, "公布审计结果"⟩
theorem rule_b3f9693070ff_23 (e : Evidence) :
    review check_b3f9693070ff_23 e = .met ↔ fulfilled check_b3f9693070ff_23 e :=
  met_iff check_b3f9693070ff_23 e
example : tests check_b3f9693070ff_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十四条（节选）　博物馆、图书馆和其他文物收藏单位对其收藏的文物（以下称馆藏文物）应当按照国家有关规定区分文物等级，设置档案，建立严格的管理制度，并报主管的文物行政部门备案，
并列行为核对
-/
def check_7a8372014cb8_34 : Rule := ⟨"博物馆、图书馆和其他文物收藏单位对其收藏的文物（以下称馆藏文物）", "按照国家有关规定区分文物等级，设置档案，建立严格的管理制度", .none, "报主管的文物行政部门备案"⟩
theorem rule_7a8372014cb8_34 (e : Evidence) :
    review check_7a8372014cb8_34 e = .met ↔ fulfilled check_7a8372014cb8_34 e :=
  met_iff check_7a8372014cb8_34 e
example : tests check_7a8372014cb8_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第二十六条（节选）　重点旅游城镇的新区建设和旧区改造，应当突出文化特色并对旅游功能统筹规划，
并列行为核对
-/
def check_0a3696357db0_26 : Rule := ⟨"重点旅游城镇的新区建设和旧区改造，", "突出文化特色", .none, "对旅游功能统筹规划"⟩
theorem rule_0a3696357db0_26 (e : Evidence) :
    review check_0a3696357db0_26 e = .met ↔ fulfilled check_0a3696357db0_26 e :=
  met_iff check_0a3696357db0_26 e
example : tests check_0a3696357db0_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十四条（节选）　盟行政公署、设区的市以上人民政府标准化行政主管部门应当对地方标准立项申请组织开展立项论证，编制地方标准立项计划并向社会公布。
并列公开核对
-/
def check_b8d13eb8ca14_14 : Rule := ⟨"盟行政公署、设区的市以上人民政府标准化行政主管部门", "对地方标准立项申请组织开展立项论证，编制地方标准立项计划", .audience "向社会", "公布"⟩
theorem rule_b8d13eb8ca14_14 (e : Evidence) :
    review check_b8d13eb8ca14_14 e = .met ↔ fulfilled check_b8d13eb8ca14_14 e :=
  met_iff check_b8d13eb8ca14_14 e
example : tests check_b8d13eb8ca14_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十二条（节选）　盟行政公署、设区的市以上人民政府标准化行政主管部门应当督促专业标准化技术委员会完成本领域内相关标准化工作，实行动态管理，并定期综合考核评估。
并列时效核对
-/
def check_b8d13eb8ca14_32 : Rule := ⟨"盟行政公署、设区的市以上人民政府标准化行政主管部门", "督促专业标准化技术委员会完成本领域内相关标准化工作，实行动态管理", .timing "定期", "综合考核评估"⟩
theorem rule_b8d13eb8ca14_32 (e : Evidence) :
    review check_b8d13eb8ca14_32 e = .met ↔ fulfilled check_b8d13eb8ca14_32 e :=
  met_iff check_b8d13eb8ca14_32 e
example : tests check_b8d13eb8ca14_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十三条（节选）　机关、团体、企业事业单位和其他组织应当推进与办公自动化系统、业务系统等相互衔接的电子档案管理系统建设，确保电子档案来源可靠、程序规范、要素合规，并符合长期有效的保存要求。
并列行为核对
-/
def check_83290b3f8b79_43 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "推进与办公自动化系统、业务系统等相互衔接的电子档案管理系统建设，确保电子档案来源可靠、程序规范、要素合规", .none, "符合长期有效的保存要求"⟩
theorem rule_83290b3f8b79_43 (e : Evidence) :
    review check_83290b3f8b79_43 e = .met ↔ fulfilled check_83290b3f8b79_43 e :=
  met_iff check_83290b3f8b79_43 e
example : tests check_83290b3f8b79_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正，并将整改情况书面报告档案主管部门。
并列行为核对
-/
def check_83290b3f8b79_52 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正", .none, "将整改情况书面报告档案主管部门"⟩
theorem rule_83290b3f8b79_52 (e : Evidence) :
    review check_83290b3f8b79_52 e = .met ↔ fulfilled check_83290b3f8b79_52 e :=
  met_iff check_83290b3f8b79_52 e
example : tests check_83290b3f8b79_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第十七条（节选）　专业、半专业森林草原消防队伍和群众扑火队伍应当配备扑救工具和装备，并定期进行防扑火培训和演练。
并列时效核对
-/
def check_462d6246078b_17 : Rule := ⟨"专业、半专业森林草原消防队伍和群众扑火队伍", "配备扑救工具和装备", .timing "定期", "进行防扑火培训和演练"⟩
theorem rule_462d6246078b_17 (e : Evidence) :
    review check_462d6246078b_17 e = .met ↔ fulfilled check_462d6246078b_17 e :=
  met_iff check_462d6246078b_17 e
example : tests check_462d6246078b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十二条（节选）　新建12层以下的居住建筑和医院、学校、宾馆、游泳池、公共浴室等公共建筑，建设单位应当将太阳能系统与建筑同时设计，并按照相关规定和技术标准配置太阳能系统。
并列行为核对
-/
def check_10b765ff0dd5_22 : Rule := ⟨"新建12层以下的居住建筑和医院、学校、宾馆、游泳池、公共浴室等公共建筑，建设单位", "将太阳能系统与建筑同时设计", .none, "按照相关规定和技术标准配置太阳能系统"⟩
theorem rule_10b765ff0dd5_22 (e : Evidence) :
    review check_10b765ff0dd5_22 e = .met ↔ fulfilled check_10b765ff0dd5_22 e :=
  met_iff check_10b765ff0dd5_22 e
example : tests check_10b765ff0dd5_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十九条（节选）　设计单位提供的建筑设计方案和施工图设计文件应当包含民用建筑节能的内容，明确材料、构件、设备的技术指标和节能措施、构造等，并符合民用建筑节能强制性标准。
并列行为核对
-/
def check_10b765ff0dd5_29 : Rule := ⟨"设计单位提供的建筑设计方案和施工图设计文件", "包含民用建筑节能的内容，明确材料、构件、设备的技术指标和节能措施、构造等", .none, "符合民用建筑节能强制性标准"⟩
theorem rule_10b765ff0dd5_29 (e : Evidence) :
    review check_10b765ff0dd5_29 e = .met ↔ fulfilled check_10b765ff0dd5_29 e :=
  met_iff check_10b765ff0dd5_29 e
example : tests check_10b765ff0dd5_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十四条（节选）　从事民用建筑能效测评的机构，应当符合法定条件，具备国家规定的专业技术人员和检测装备，并对测评报告的真实性和准确性负责。
并列行为核对
-/
def check_10b765ff0dd5_34 : Rule := ⟨"从事民用建筑能效测评的机构，", "符合法定条件，具备国家规定的专业技术人员和检测装备", .none, "对测评报告的真实性和准确性负责"⟩
theorem rule_10b765ff0dd5_34 (e : Evidence) :
    review check_10b765ff0dd5_34 e = .met ↔ fulfilled check_10b765ff0dd5_34 e :=
  met_iff check_10b765ff0dd5_34 e
example : tests check_10b765ff0dd5_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十五条（节选）　从事防雷装置检测的单位，应当取得自治区气象主管机构颁发的资质证书，并在资质等级范围内从事防雷检测。
并列行为核对
-/
def check_4fe28eddcb00_35 : Rule := ⟨"从事防雷装置检测的单位，", "取得自治区气象主管机构颁发的资质证书", .none, "在资质等级范围内从事防雷检测"⟩
theorem rule_4fe28eddcb00_35 (e : Evidence) :
    review check_4fe28eddcb00_35 e = .met ↔ fulfilled check_4fe28eddcb00_35 e :=
  met_iff check_4fe28eddcb00_35 e
example : tests check_4fe28eddcb00_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第十三条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、开发区建设、旅游景区开发、土地整治等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
并列行为核对
-/
def check_5119914f213f_13 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、开发区建设、旅游景区开发、土地整治等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", "在规划中提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_5119914f213f_13 (e : Evidence) :
    review check_5119914f213f_13 e = .met ↔ fulfilled check_5119914f213f_13 e :=
  met_iff check_5119914f213f_13 e
example : tests check_5119914f213f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十二条（节选）　财政资金扶持建设的水土保持工程竣工后，水行政主管部门应当按照国家和自治区有关技术规范组织验收，并设立标志，
并列行为核对
-/
def check_5119914f213f_32 : Rule := ⟨"财政资金扶持建设的水土保持工程竣工后，水行政主管部门", "按照国家和自治区有关技术规范组织验收", .none, "设立标志"⟩
theorem rule_5119914f213f_32 (e : Evidence) :
    review check_5119914f213f_32 e = .met ↔ fulfilled check_5119914f213f_32 e :=
  met_iff check_5119914f213f_32 e
example : tests check_5119914f213f_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第十三条（节选）　按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，应当按照规定取得排污许可证，并按照排污许可证载明要求排放水污染物。
并列行为核对
-/
def check_1e405dbf05f4_13 : Rule := ⟨"按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，", "按照规定取得排污许可证", .none, "按照排污许可证载明要求排放水污染物"⟩
theorem rule_1e405dbf05f4_13 (e : Evidence) :
    review check_1e405dbf05f4_13 e = .met ↔ fulfilled check_1e405dbf05f4_13 e :=
  met_iff check_1e405dbf05f4_13 e
example : tests check_1e405dbf05f4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十九条（节选）　从事测绘活动的单位和人员从事测绘活动时，应当依法取得测绘资质，持有测绘作业证件，并接受旗县级以上人民政府测绘行政主管部门的监督检查。
并列行为核对
-/
def check_4b2772e0d3f8_19 : Rule := ⟨"从事测绘活动的单位和人员从事测绘活动时，", "依法取得测绘资质，持有测绘作业证件", .none, "接受旗县级以上人民政府测绘行政主管部门的监督检查"⟩
theorem rule_4b2772e0d3f8_19 (e : Evidence) :
    review check_4b2772e0d3f8_19 e = .met ↔ fulfilled check_4b2772e0d3f8_19 e :=
  met_iff check_4b2772e0d3f8_19 e
example : tests check_4b2772e0d3f8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十条（节选）　林业草原主管部门和其他有关部门应当公布举报、控告方式，对举报、控告依法及时处理，并依法保护举报人、控告人的合法权益。
并列依据核对
-/
def check_a1bf5b9fc344_10 : Rule := ⟨"林业草原主管部门和其他有关部门", "公布举报、控告方式，对举报、控告依法及时处理", .legalBasis "依法", "保护举报人、控告人的合法权益"⟩
theorem rule_a1bf5b9fc344_10 (e : Evidence) :
    review check_a1bf5b9fc344_10 e = .met ↔ fulfilled check_a1bf5b9fc344_10 e :=
  met_iff check_a1bf5b9fc344_10 e
example : tests check_a1bf5b9fc344_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十六条（节选）　在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，应当充分考虑湿地资源承载能力，严格遵循水禽迁徙和湿地植物生长规律，避免改变湿地的自然状况和野生动物栖息环境，并采取措施减轻对湿地生态功能的不利影响。
并列行为核对
-/
def check_a1bf5b9fc344_26 : Rule := ⟨"在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，", "充分考虑湿地资源承载能力，严格遵循水禽迁徙和湿地植物生长规律，避免改变湿地的自然状况和野生动物栖息环境", .none, "采取措施减轻对湿地生态功能的不利影响"⟩
theorem rule_a1bf5b9fc344_26 (e : Evidence) :
    review check_a1bf5b9fc344_26 e = .met ↔ fulfilled check_a1bf5b9fc344_26 e :=
  met_iff check_a1bf5b9fc344_26 e
example : tests check_a1bf5b9fc344_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十四条（节选）　从事燃气工程勘察、设计、施工和监理活动的单位应当具有相应的资质，并严格执行有关法律、法规和工程建设强制标准。
并列行为核对
-/
def check_ef5ac17367ca_14 : Rule := ⟨"从事燃气工程勘察、设计、施工和监理活动的单位", "具有相应的资质", .none, "严格执行有关法律、法规和工程建设强制标准"⟩
theorem rule_ef5ac17367ca_14 (e : Evidence) :
    review check_ef5ac17367ca_14 e = .met ↔ fulfilled check_ef5ac17367ca_14 e :=
  met_iff check_ef5ac17367ca_14 e
example : tests check_ef5ac17367ca_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十三条（节选）　学校、幼儿园、车站、客运码头、机场、商场、体育场馆、展览馆、公园等人员密集场所使用特种设备的，应当配备专职安全管理人员进行现场安全管理，设置安全隔离区和明显的警示标志，并采取必要的防范措施，
并列行为核对
-/
def check_9e1afc177b30_23 : Rule := ⟨"学校、幼儿园、车站、客运码头、机场、商场、体育场馆、展览馆、公园等人员密集场所使用特种设备的，", "配备专职安全管理人员进行现场安全管理，设置安全隔离区和明显的警示标志", .none, "采取必要的防范措施"⟩
theorem rule_9e1afc177b30_23 (e : Evidence) :
    review check_9e1afc177b30_23 e = .met ↔ fulfilled check_9e1afc177b30_23 e :=
  met_iff check_9e1afc177b30_23 e
example : tests check_9e1afc177b30_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十条（节选）　旗县级以上人民政府特种设备安全监督管理部门，应当对本行政区域内特种设备检验检测机构的检验检测结果、鉴定结论进行监督抽查，并将监督抽查结果向社会公布。
并列行为核对
-/
def check_9e1afc177b30_40 : Rule := ⟨"旗县级以上人民政府特种设备安全监督管理部门，", "对本行政区域内特种设备检验检测机构的检验检测结果、鉴定结论进行监督抽查", .none, "将监督抽查结果向社会公布"⟩
theorem rule_9e1afc177b30_40 (e : Evidence) :
    review check_9e1afc177b30_40 e = .met ↔ fulfilled check_9e1afc177b30_40 e :=
  met_iff check_9e1afc177b30_40 e
example : tests check_9e1afc177b30_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十条（节选）　电信设施的建设应当依法开展环境影响评价，并符合国家电磁辐射防护标准。
并列行为核对
-/
def check_4ec95f7c3ceb_10 : Rule := ⟨"电信设施的建设", "依法开展环境影响评价", .none, "符合国家电磁辐射防护标准"⟩
theorem rule_4ec95f7c3ceb_10 (e : Evidence) :
    review check_4ec95f7c3ceb_10 e = .met ↔ fulfilled check_4ec95f7c3ceb_10 e :=
  met_iff check_4ec95f7c3ceb_10 e
example : tests check_4ec95f7c3ceb_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三十条（节选）　开采矿产资源应当根据地质背景、资源赋存、生态环境特征等条件，因地制宜采取合理的开采顺序、开采方法，并采取有效措施确保矿产资源开采回采率、选矿回收率和综合利用率达到有关国家标准的要求。
并列行为核对
-/
def check_4b2c6d067d90_30 : Rule := ⟨"开采矿产资源", "根据地质背景、资源赋存、生态环境特征等条件，因地制宜采取合理的开采顺序、开采方法", .none, "采取有效措施确保矿产资源开采回采率、选矿回收率和综合利用率达到有关国家标准的要求"⟩
theorem rule_4b2c6d067d90_30 (e : Evidence) :
    review check_4b2c6d067d90_30 e = .met ↔ fulfilled check_4b2c6d067d90_30 e :=
  met_iff check_4b2c6d067d90_30 e
example : tests check_4b2c6d067d90_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十七条（节选）　旗县级以上人民政府发展改革、农牧、粮食和储备、自然资源、水行政、生态环境、市场监督管理、工业和信息化等有关部门，应当依照职责对粮食生产、储备、流通、加工等环节实施监督检查，并建立健全粮食安全监管协调机制和信息共享机制，
并列行为核对
-/
def check_feef28811da8_57 : Rule := ⟨"旗县级以上人民政府发展改革、农牧、粮食和储备、自然资源、水行政、生态环境、市场监督管理、工业和信息化等有关部门，", "依照职责对粮食生产、储备、流通、加工等环节实施监督检查", .none, "建立健全粮食安全监管协调机制和信息共享机制"⟩
theorem rule_feef28811da8_57 (e : Evidence) :
    review check_feef28811da8_57 e = .met ↔ fulfilled check_feef28811da8_57 e :=
  met_iff check_feef28811da8_57 e
example : tests check_feef28811da8_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十条（节选）　涉及国家秘密的统计资料必须确定密级，并按照《中华人民共和国保守国家秘密法》的规定提供和公布。
并列行为核对
-/
def check_1ff5b670963e_20 : Rule := ⟨"涉及国家秘密的统计资料", "确定密级", .none, "按照《中华人民共和国保守国家秘密法》的规定提供和公布"⟩
theorem rule_1ff5b670963e_20 (e : Evidence) :
    review check_1ff5b670963e_20 e = .met ↔ fulfilled check_1ff5b670963e_20 e :=
  met_iff check_1ff5b670963e_20 e
example : tests check_1ff5b670963e_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第二十五条（节选）　为老年人提供优惠待遇服务的场所和设施，应当设置老年人优惠待遇窗口、等候专区、老年人坐席等助老设施，并在醒目处设置优惠待遇标识，
并列行为核对
-/
def check_bbafc62abd6b_25 : Rule := ⟨"为老年人提供优惠待遇服务的场所和设施，", "设置老年人优惠待遇窗口、等候专区、老年人坐席等助老设施", .none, "在醒目处设置优惠待遇标识"⟩
theorem rule_bbafc62abd6b_25 (e : Evidence) :
    review check_bbafc62abd6b_25 e = .met ↔ fulfilled check_bbafc62abd6b_25 e :=
  met_iff check_bbafc62abd6b_25 e
example : tests check_bbafc62abd6b_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十七条（节选）　草原经营权流转的，当事人双方应当签订书面流转合同，并依法向发包方备案。
并列依据核对
-/
def check_f8399a4da9b8_17 : Rule := ⟨"草原经营权流转的，当事人双方", "签订书面流转合同", .legalBasis "依法", "向发包方备案"⟩
theorem rule_f8399a4da9b8_17 (e : Evidence) :
    review check_f8399a4da9b8_17 e = .met ↔ fulfilled check_f8399a4da9b8_17 e :=
  met_iff check_f8399a4da9b8_17 e
example : tests check_f8399a4da9b8_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十九条（节选）　在封禁保护区以外的沙化土地，从事种植业、养殖业、加工业、旅游业、新能源产业和其他沙产业的，应当遵守有关法律、法规，并采取必要的防护措施，
并列行为核对
-/
def check_25760ed43daa_29 : Rule := ⟨"在封禁保护区以外的沙化土地，从事种植业、养殖业、加工业、旅游业、新能源产业和其他沙产业的，", "遵守有关法律、法规", .none, "采取必要的防护措施"⟩
theorem rule_25760ed43daa_29 (e : Evidence) :
    review check_25760ed43daa_29 e = .met ↔ fulfilled check_25760ed43daa_29 e :=
  met_iff check_25760ed43daa_29 e
example : tests check_25760ed43daa_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第二十一条（节选）　新建、改建、扩建饮用水水源工程应当进行建设项目水资源论证，并依法办理取水许可审批手续。
并列依据核对
-/
def check_c8d78feeb680_21 : Rule := ⟨"新建、改建、扩建饮用水水源工程", "进行建设项目水资源论证", .legalBasis "依法", "办理取水许可审批手续"⟩
theorem rule_c8d78feeb680_21 (e : Evidence) :
    review check_c8d78feeb680_21 e = .met ↔ fulfilled check_c8d78feeb680_21 e :=
  met_iff check_c8d78feeb680_21 e
example : tests check_c8d78feeb680_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第八条（节选）　国有农场应当对其经营管理范围内的黑土地加强保护，充分发挥示范作用，并依法接受监督检查。
并列依据核对
-/
def check_25dcaf5699e7_8 : Rule := ⟨"国有农场", "对其经营管理范围内的黑土地加强保护，充分发挥示范作用", .legalBasis "依法", "接受监督检查"⟩
theorem rule_25dcaf5699e7_8 (e : Evidence) :
    review check_25dcaf5699e7_8 e = .met ↔ fulfilled check_25dcaf5699e7_8 e :=
  met_iff check_25dcaf5699e7_8 e
example : tests check_25dcaf5699e7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
