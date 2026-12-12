import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十三条（节选）　片区管理机构应当按照国家和省有关规定向社会公布政务服务事项清单，
依指定依据办理
-/
def check_3add263d9e0c_13 : Rule := ⟨.basis, "片区管理机构", "按照国家和省有关规定", "向社会公布政务服务事项清单"⟩
theorem rule_3add263d9e0c_13 (e : Evidence) :
    review check_3add263d9e0c_13 e = .complete ↔ fulfilled check_3add263d9e0c_13 e :=
  complete_iff check_3add263d9e0c_13 e
example : tests check_3add263d9e0c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十五条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的，有关机关应当及时提出建议，
及时办理
-/
def check_3add263d9e0c_65 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的，有关机关", "及时", "提出建议"⟩
theorem rule_3add263d9e0c_65 (e : Evidence) :
    review check_3add263d9e0c_65 e = .complete ↔ fulfilled check_3add263d9e0c_65 e :=
  complete_iff check_3add263d9e0c_65 e
example : tests check_3add263d9e0c_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第九条（节选）　诉求人应当如实表达诉求事项，
如实提供
-/
def check_aa13687ab1fb_9 : Rule := ⟨.truthful, "诉求人", "如实", "表达诉求事项"⟩
theorem rule_aa13687ab1fb_9 (e : Evidence) :
    review check_aa13687ab1fb_9 e = .complete ↔ fulfilled check_aa13687ab1fb_9 e :=
  complete_iff check_aa13687ab1fb_9 e
example : tests check_aa13687ab1fb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十条（节选）　异议登记期间，不动产登记簿上记载的权利人以及第三人因处分权利申请登记的，不动产登记机构应当书面告知申请人该权利已经存在异议登记的有关事项。
书面方式
-/
def check_4b6702646b86_90 : Rule := ⟨.written, "异议登记期间，不动产登记簿上记载的权利人以及第三人因处分权利申请登记的，不动产登记机构", "书面", "告知申请人该权利已经存在异议登记的有关事项"⟩
theorem rule_4b6702646b86_90 (e : Evidence) :
    review check_4b6702646b86_90 e = .complete ↔ fulfilled check_4b6702646b86_90 e :=
  complete_iff check_4b6702646b86_90 e
example : tests check_4b6702646b86_90 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第十八条（节选）　继续教育培训机构从事继续教育活动，应当如实向社会公示其培训范围、收费项目和标准、培训教师、培训地点及设施等情况。
如实提供
-/
def check_f57fb986f099_18 : Rule := ⟨.truthful, "继续教育培训机构从事继续教育活动，", "如实", "向社会公示其培训范围、收费项目和标准、培训教师、培训地点及设施等情况"⟩
theorem rule_f57fb986f099_18 (e : Evidence) :
    review check_f57fb986f099_18 e = .complete ↔ fulfilled check_f57fb986f099_18 e :=
  complete_iff check_f57fb986f099_18 e
example : tests check_f57fb986f099_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十条（节选）　政府采购中的采购人和大型企业应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_9d2013bf8d66_20 : Rule := ⟨.time, "政府采购中的采购人和大型企业", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_9d2013bf8d66_20 (e : Evidence) :
    review check_9d2013bf8d66_20 e = .complete ↔ fulfilled check_9d2013bf8d66_20 e :=
  complete_iff check_9d2013bf8d66_20 e
example : tests check_9d2013bf8d66_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第五十五条（节选）　有关部门应当及时向涉企政策一站式发布平台推送促进中小企业发展的相关惠企政策，
及时办理
-/
def check_9d2013bf8d66_55 : Rule := ⟨.time, "有关部门", "及时", "向涉企政策一站式发布平台推送促进中小企业发展的相关惠企政策"⟩
theorem rule_9d2013bf8d66_55 (e : Evidence) :
    review check_9d2013bf8d66_55 e = .complete ↔ fulfilled check_9d2013bf8d66_55 e :=
  complete_iff check_9d2013bf8d66_55 e
example : tests check_9d2013bf8d66_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第五十九条（节选）　制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业生产经营活动密切相关的规章、规范性文件和其他政策措施，应当按照国家和省有关规定进行公平竞争审查。
依指定依据办理
-/
def check_9d2013bf8d66_59 : Rule := ⟨.basis, "制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业生产经营活动密切相关的规章、规范性文件和其他政策措施，", "按照国家和省有关规定", "进行公平竞争审查"⟩
theorem rule_9d2013bf8d66_59 (e : Evidence) :
    review check_9d2013bf8d66_59 e = .complete ↔ fulfilled check_9d2013bf8d66_59 e :=
  complete_iff check_9d2013bf8d66_59 e
example : tests check_9d2013bf8d66_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十条（节选）　自然资源、水行政主管部门应当会同教育行政部门对学校及其周边区域的危及学校建筑物、活动场所、通道等安全的山体、水流进行定期测评，
会同办理
-/
def check_14effadbe613_10 : Rule := ⟨.joint, "自然资源、水行政主管部门", "会同教育行政部门", "对学校及其周边区域的危及学校建筑物、活动场所、通道等安全的山体、水流进行定期测评"⟩
theorem rule_14effadbe613_10 (e : Evidence) :
    review check_14effadbe613_10 e = .complete ↔ fulfilled check_14effadbe613_10 e :=
  complete_iff check_14effadbe613_10 e
example : tests check_14effadbe613_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十条（节选）　发生学生伤害事故，学校应当立即采取救助措施，
立即办理
-/
def check_14effadbe613_20 : Rule := ⟨.time, "发生学生伤害事故，学校", "立即", "采取救助措施"⟩
theorem rule_14effadbe613_20 (e : Evidence) :
    review check_14effadbe613_20 e = .complete ↔ fulfilled check_14effadbe613_20 e :=
  complete_iff check_14effadbe613_20 e
example : tests check_14effadbe613_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第七十二条（节选）　县级以上地方人民政府设立的专项资金、政府投资基金，应当按照国家和省有关规定加强对乡村振兴的支持，
依指定依据办理
-/
def check_5137605e8517_72 : Rule := ⟨.basis, "县级以上地方人民政府设立的专项资金、政府投资基金，", "按照国家和省有关规定", "加强对乡村振兴的支持"⟩
theorem rule_5137605e8517_72 (e : Evidence) :
    review check_5137605e8517_72 e = .complete ↔ fulfilled check_5137605e8517_72 e :=
  complete_iff check_5137605e8517_72 e
example : tests check_5137605e8517_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二十三条（节选）　建设项目竣工后，建设单位应当及时清理场地，
及时办理
-/
def check_e5b45b057b67_23 : Rule := ⟨.time, "建设项目竣工后，建设单位", "及时", "清理场地"⟩
theorem rule_e5b45b057b67_23 (e : Evidence) :
    review check_e5b45b057b67_23 e = .complete ↔ fulfilled check_e5b45b057b67_23 e :=
  complete_iff check_e5b45b057b67_23 e
example : tests check_e5b45b057b67_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十八条（节选）　交通建设工程发生质量和生产安全事故，从业单位应当按照国家有关规定向交通运输主管部门或者交通建设工程监督机构报告；
依指定依据办理
-/
def check_9b3bd28c1598_28 : Rule := ⟨.basis, "交通建设工程发生质量和生产安全事故，从业单位", "按照国家有关规定", "向交通运输主管部门或者交通建设工程监督机构报告"⟩
theorem rule_9b3bd28c1598_28 (e : Evidence) :
    review check_9b3bd28c1598_28 e = .complete ↔ fulfilled check_9b3bd28c1598_28 e :=
  complete_iff check_9b3bd28c1598_28 e
example : tests check_9b3bd28c1598_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十二条（节选）　求职者应当如实向用人单位或者人力资源服务机构提供本人基本信息，
如实提供
-/
def check_4ca68e2d3199_32 : Rule := ⟨.truthful, "求职者", "如实", "向用人单位或者人力资源服务机构提供本人基本信息"⟩
theorem rule_4ca68e2d3199_32 (e : Evidence) :
    review check_4ca68e2d3199_32 e = .complete ↔ fulfilled check_4ca68e2d3199_32 e :=
  complete_iff check_4ca68e2d3199_32 e
example : tests check_4ca68e2d3199_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十一条（节选）　有关的专门委员会的审议意见，应当及时印发会议。
及时办理
-/
def check_294b2a91c307_31 : Rule := ⟨.time, "有关的专门委员会的审议意见，", "及时", "印发会议"⟩
theorem rule_294b2a91c307_31 (e : Evidence) :
    review check_294b2a91c307_31 e = .complete ↔ fulfilled check_294b2a91c307_31 e :=
  complete_iff check_294b2a91c307_31 e
example : tests check_294b2a91c307_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十条（节选）　有关的专门委员会的审查意见，应当及时印发会议。
及时办理
-/
def check_294b2a91c307_40 : Rule := ⟨.time, "有关的专门委员会的审查意见，", "及时", "印发会议"⟩
theorem rule_294b2a91c307_40 (e : Evidence) :
    review check_294b2a91c307_40 e = .complete ↔ fulfilled check_294b2a91c307_40 e :=
  complete_iff check_294b2a91c307_40 e
example : tests check_294b2a91c307_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十四条（节选）　提名人应当如实介绍候选人的情况。
如实提供
-/
def check_294b2a91c307_44 : Rule := ⟨.truthful, "提名人", "如实", "介绍候选人的情况"⟩
theorem rule_294b2a91c307_44 (e : Evidence) :
    review check_294b2a91c307_44 e = .complete ↔ fulfilled check_294b2a91c307_44 e :=
  complete_iff check_294b2a91c307_44 e
example : tests check_294b2a91c307_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十八条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，县级以上地方人民政府应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，
及时办理
-/
def check_db1269d466ad_28 : Rule := ⟨.time, "因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，县级以上地方人民政府", "及时", "制定推动经济循环畅通和稳定持续发展的扶持政策"⟩
theorem rule_db1269d466ad_28 (e : Evidence) :
    review check_db1269d466ad_28 e = .complete ↔ fulfilled check_db1269d466ad_28 e :=
  complete_iff check_db1269d466ad_28 e
example : tests check_db1269d466ad_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十八条（节选）　制定涉及市场主体权利义务的规范性文件，应当按照国家和省规定对文件的制定主体、程序、有关内容等进行合法性审核。
依指定依据办理
-/
def check_db1269d466ad_68 : Rule := ⟨.basis, "制定涉及市场主体权利义务的规范性文件，", "按照国家和省规定", "对文件的制定主体、程序、有关内容等进行合法性审核"⟩
theorem rule_db1269d466ad_68 (e : Evidence) :
    review check_db1269d466ad_68 e = .complete ↔ fulfilled check_db1269d466ad_68 e :=
  complete_iff check_db1269d466ad_68 e
example : tests check_db1269d466ad_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十九条（节选）　商务部门应当会同外事部门对本地在境外开展的外商投资促进活动进行统筹、指导和服务。
会同办理
-/
def check_1c670f310d5c_19 : Rule := ⟨.joint, "商务部门", "会同外事部门", "对本地在境外开展的外商投资促进活动进行统筹、指导和服务"⟩
theorem rule_1c670f310d5c_19 (e : Evidence) :
    review check_1c670f310d5c_19 e = .complete ↔ fulfilled check_1c670f310d5c_19 e :=
  complete_iff check_1c670f310d5c_19 e
example : tests check_1c670f310d5c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三十二条（节选）　发展改革、商务部门应当会同有关部门建立健全重大外商投资项目服务制度。
会同办理
-/
def check_1c670f310d5c_32 : Rule := ⟨.joint, "发展改革、商务部门", "会同有关部门", "建立健全重大外商投资项目服务制度"⟩
theorem rule_1c670f310d5c_32 (e : Evidence) :
    review check_1c670f310d5c_32 e = .complete ↔ fulfilled check_1c670f310d5c_32 e :=
  complete_iff check_1c670f310d5c_32 e
example : tests check_1c670f310d5c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十条（节选）　政务服务管理部门应当会同有关部门编制政务服务事项标准化工作流程和办事指南，
会同办理
-/
def check_7f9882335c0b_10 : Rule := ⟨.joint, "政务服务管理部门", "会同有关部门", "编制政务服务事项标准化工作流程和办事指南"⟩
theorem rule_7f9882335c0b_10 (e : Evidence) :
    review check_7f9882335c0b_10 e = .complete ↔ fulfilled check_7f9882335c0b_10 e :=
  complete_iff check_7f9882335c0b_10 e
example : tests check_7f9882335c0b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十四条（节选）　研究开发机构、高等学校等单位应当按照国家有关规定建立完善有利于创新的科技成果分类评价制度，
依指定依据办理
-/
def check_dffa907e08c8_54 : Rule := ⟨.basis, "研究开发机构、高等学校等单位", "按照国家有关规定", "建立完善有利于创新的科技成果分类评价制度"⟩
theorem rule_dffa907e08c8_54 (e : Evidence) :
    review check_dffa907e08c8_54 e = .complete ↔ fulfilled check_dffa907e08c8_54 e :=
  complete_iff check_dffa907e08c8_54 e
example : tests check_dffa907e08c8_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十一条（节选）　设区的市、县（市）人民政府侨务主管部门应当按照国家和省有关规定予以认定。
依指定依据办理
-/
def check_1787c6279cac_11 : Rule := ⟨.basis, "设区的市、县（市）人民政府侨务主管部门", "按照国家和省有关规定", "予以认定"⟩
theorem rule_1787c6279cac_11 (e : Evidence) :
    review check_1787c6279cac_11 e = .complete ↔ fulfilled check_1787c6279cac_11 e :=
  complete_iff check_1787c6279cac_11 e
example : tests check_1787c6279cac_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十九条（节选）　国家机关办理检举控告类信访事项，应当按照国家有关规定组织调查、核实，
依指定依据办理
-/
def check_b6b5b679d27a_39 : Rule := ⟨.basis, "国家机关办理检举控告类信访事项，", "按照国家有关规定", "组织调查、核实"⟩
theorem rule_b6b5b679d27a_39 (e : Evidence) :
    review check_b6b5b679d27a_39 e = .complete ↔ fulfilled check_b6b5b679d27a_39 e :=
  complete_iff check_b6b5b679d27a_39 e
example : tests check_b6b5b679d27a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十六条（节选）　信访人经接待完毕，应当及时离开信访接待场所。
及时办理
-/
def check_b6b5b679d27a_66 : Rule := ⟨.time, "信访人经接待完毕，", "及时", "离开信访接待场所"⟩
theorem rule_b6b5b679d27a_66 (e : Evidence) :
    review check_b6b5b679d27a_66 e = .complete ↔ fulfilled check_b6b5b679d27a_66 e :=
  complete_iff check_b6b5b679d27a_66 e
example : tests check_b6b5b679d27a_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十三条（节选）　政府设立的公共图书馆应当定期对馆藏文献信息进行清点，
周期办理
-/
def check_4e288de2f90d_23 : Rule := ⟨.period, "政府设立的公共图书馆", "定期", "对馆藏文献信息进行清点"⟩
theorem rule_4e288de2f90d_23 (e : Evidence) :
    review check_4e288de2f90d_23 e = .complete ↔ fulfilled check_4e288de2f90d_23 e :=
  complete_iff check_4e288de2f90d_23 e
example : tests check_4e288de2f90d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十三条（节选）　公共图书馆应当定期将服务情况、年度报告等重要事项和信息向社会公开。
周期办理
-/
def check_4e288de2f90d_43 : Rule := ⟨.period, "公共图书馆", "定期", "将服务情况、年度报告等重要事项和信息向社会公开"⟩
theorem rule_4e288de2f90d_43 (e : Evidence) :
    review check_4e288de2f90d_43 e = .complete ↔ fulfilled check_4e288de2f90d_43 e :=
  complete_iff check_4e288de2f90d_43 e
example : tests check_4e288de2f90d_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第十二条（节选）　政府投资建设的公共图书馆、博物馆、文化馆、纪念馆、美术馆、综合文化站等应当免费向社会开放。
免费办理
-/
def check_17f09cc88a5e_12 : Rule := ⟨.free, "政府投资建设的公共图书馆、博物馆、文化馆、纪念馆、美术馆、综合文化站等", "免费", "向社会开放"⟩
theorem rule_17f09cc88a5e_12 (e : Evidence) :
    review check_17f09cc88a5e_12 e = .complete ↔ fulfilled check_17f09cc88a5e_12 e :=
  complete_iff check_17f09cc88a5e_12 e
example : tests check_17f09cc88a5e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第十五条（节选）　政府享有著作权的文化产品应当无偿用于公共文化服务。
无偿办理
-/
def check_17f09cc88a5e_15 : Rule := ⟨.free, "政府享有著作权的文化产品", "无偿", "用于公共文化服务"⟩
theorem rule_17f09cc88a5e_15 (e : Evidence) :
    review check_17f09cc88a5e_15 e = .complete ↔ fulfilled check_17f09cc88a5e_15 e :=
  complete_iff check_17f09cc88a5e_15 e
example : tests check_17f09cc88a5e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十二条（节选）　文化行政主管部门应当会同有关部门建立和完善公共文化服务志愿者注册招募、服务记录、管理评价和激励保障机制，
会同办理
-/
def check_17f09cc88a5e_42 : Rule := ⟨.joint, "文化行政主管部门", "会同有关部门", "建立和完善公共文化服务志愿者注册招募、服务记录、管理评价和激励保障机制"⟩
theorem rule_17f09cc88a5e_42 (e : Evidence) :
    review check_17f09cc88a5e_42 e = .complete ↔ fulfilled check_17f09cc88a5e_42 e :=
  complete_iff check_17f09cc88a5e_42 e
example : tests check_17f09cc88a5e_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十五条（节选）　省司法行政部门应当会同有关部门建立公共法律服务应急保障机制。
会同办理
-/
def check_0c30386814eb_25 : Rule := ⟨.joint, "省司法行政部门", "会同有关部门", "建立公共法律服务应急保障机制"⟩
theorem rule_0c30386814eb_25 (e : Evidence) :
    review check_0c30386814eb_25 e = .complete ↔ fulfilled check_0c30386814eb_25 e :=
  complete_iff check_0c30386814eb_25 e
example : tests check_0c30386814eb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十九条（节选）　对经同级人民政府司法行政部门移送的案件，有关部门不予受理或者立案的，应当书面说明理由。
书面方式
-/
def check_0b7b3c3720a4_39 : Rule := ⟨.written, "对经同级人民政府司法行政部门移送的案件，有关部门不予受理或者立案的，", "书面", "说明理由"⟩
theorem rule_0b7b3c3720a4_39 (e : Evidence) :
    review check_0b7b3c3720a4_39 e = .complete ↔ fulfilled check_0b7b3c3720a4_39 e :=
  complete_iff check_0b7b3c3720a4_39 e
example : tests check_0b7b3c3720a4_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三十一条（节选）　因严重自然灾害等突发事件致使公路交通中断难以及时修复时，沿线地方人民政府应当及时组织力量进行抢修，
及时办理
-/
def check_e1ae4f51926f_31 : Rule := ⟨.time, "因严重自然灾害等突发事件致使公路交通中断难以及时修复时，沿线地方人民政府", "及时", "组织力量进行抢修"⟩
theorem rule_e1ae4f51926f_31 (e : Evidence) :
    review check_e1ae4f51926f_31 e = .complete ↔ fulfilled check_e1ae4f51926f_31 e :=
  complete_iff check_e1ae4f51926f_31 e
example : tests check_e1ae4f51926f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十三条（节选）　省交通运输主管部门应当会同公安等有关部门建立健全公路超限超载运输治理信用管理制度，
会同办理
-/
def check_e1ae4f51926f_53 : Rule := ⟨.joint, "省交通运输主管部门", "会同公安等有关部门", "建立健全公路超限超载运输治理信用管理制度"⟩
theorem rule_e1ae4f51926f_53 (e : Evidence) :
    review check_e1ae4f51926f_53 e = .complete ↔ fulfilled check_e1ae4f51926f_53 e :=
  complete_iff check_e1ae4f51926f_53 e
example : tests check_e1ae4f51926f_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十一条（节选）　从事居家社区养老服务的组织，应当按照国家和省有关规定建立健全规章制度，
依指定依据办理
-/
def check_56e31841522b_31 : Rule := ⟨.basis, "从事居家社区养老服务的组织，", "按照国家和省有关规定", "建立健全规章制度"⟩
theorem rule_56e31841522b_31 (e : Evidence) :
    review check_56e31841522b_31 e = .complete ↔ fulfilled check_56e31841522b_31 e :=
  complete_iff check_56e31841522b_31 e
example : tests check_56e31841522b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十条（节选）　交通运输主管部门、海事管理机构应当会同有关单位制定辖区重点水域船舶污染事故应急预案，
会同办理
-/
def check_7881c7da7e2e_20 : Rule := ⟨.joint, "交通运输主管部门、海事管理机构", "会同有关单位", "制定辖区重点水域船舶污染事故应急预案"⟩
theorem rule_7881c7da7e2e_20 (e : Evidence) :
    review check_7881c7da7e2e_20 e = .complete ↔ fulfilled check_7881c7da7e2e_20 e :=
  complete_iff check_7881c7da7e2e_20 e
example : tests check_7881c7da7e2e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二十五条（节选）　省农业机械化主管部门应当按照国家规定公布专业岗位的具体范围。
依指定依据办理
-/
def check_911b9463b56c_25 : Rule := ⟨.basis, "省农业机械化主管部门", "按照国家规定", "公布专业岗位的具体范围"⟩
theorem rule_911b9463b56c_25 (e : Evidence) :
    review check_911b9463b56c_25 e = .complete ↔ fulfilled check_911b9463b56c_25 e :=
  complete_iff check_911b9463b56c_25 e
example : tests check_911b9463b56c_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二十九条（节选）　农业机械化主管部门应当及时向公安机关交通管理部门提供上道路行驶的拖拉机登记、检验以及有关操作证件发放的信息，
及时办理
-/
def check_911b9463b56c_29 : Rule := ⟨.time, "农业机械化主管部门", "及时", "向公安机关交通管理部门提供上道路行驶的拖拉机登记、检验以及有关操作证件发放的信息"⟩
theorem rule_911b9463b56c_29 (e : Evidence) :
    review check_911b9463b56c_29 e = .complete ↔ fulfilled check_911b9463b56c_29 e :=
  complete_iff check_911b9463b56c_29 e
example : tests check_911b9463b56c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三十六条（节选）　发生农业机械事故，造成人员伤亡的，应当及时组织救治。
及时办理
-/
def check_911b9463b56c_36 : Rule := ⟨.time, "发生农业机械事故，造成人员伤亡的，", "及时", "组织救治"⟩
theorem rule_911b9463b56c_36 (e : Evidence) :
    review check_911b9463b56c_36 e = .complete ↔ fulfilled check_911b9463b56c_36 e :=
  complete_iff check_911b9463b56c_36 e
example : tests check_911b9463b56c_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十九条（节选）　在维修质量保证期内，发生质量问题的，应当免费重新维修。
免费办理
-/
def check_6b293e4f4efd_19 : Rule := ⟨.free, "在维修质量保证期内，发生质量问题的，", "免费", "重新维修"⟩
theorem rule_6b293e4f4efd_19 (e : Evidence) :
    review check_6b293e4f4efd_19 e = .complete ↔ fulfilled check_6b293e4f4efd_19 e :=
  complete_iff check_6b293e4f4efd_19 e
example : tests check_6b293e4f4efd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第三十九条（节选）　作业质量不符合标准的，应当免费返工作业，
免费办理
-/
def check_6b293e4f4efd_39 : Rule := ⟨.free, "作业质量不符合标准的，", "免费", "返工作业"⟩
theorem rule_6b293e4f4efd_39 (e : Evidence) :
    review check_6b293e4f4efd_39 e = .complete ↔ fulfilled check_6b293e4f4efd_39 e :=
  complete_iff check_6b293e4f4efd_39 e
example : tests check_6b293e4f4efd_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第十九条（节选）　对废旧农用薄膜，农业生产者应当及时清理和回收。
及时办理
-/
def check_65d92ce3a959_19 : Rule := ⟨.time, "对废旧农用薄膜，农业生产者", "及时", "清理和回收"⟩
theorem rule_65d92ce3a959_19 (e : Evidence) :
    review check_65d92ce3a959_19 e = .complete ↔ fulfilled check_65d92ce3a959_19 e :=
  complete_iff check_65d92ce3a959_19 e
example : tests check_65d92ce3a959_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十一条（节选）　生态环境主管部门和农业农村、林业等部门依照有关法律、法规的规定，分别按照各自职责对本行政区域内的农业环境污染和农业资源破坏情况进行检查，被检查的单位和个人应当如实反映情况，
如实提供
-/
def check_65d92ce3a959_31 : Rule := ⟨.truthful, "生态环境主管部门和农业农村、林业等部门依照有关法律、法规的规定，分别按照各自职责对本行政区域内的农业环境污染和农业资源破坏情况进行检查，被检查的单位和个人", "如实", "反映情况"⟩
theorem rule_65d92ce3a959_31 (e : Evidence) :
    review check_65d92ce3a959_31 e = .complete ↔ fulfilled check_65d92ce3a959_31 e :=
  complete_iff check_65d92ce3a959_31 e
example : tests check_65d92ce3a959_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十二条（节选）　因发生突发事件，造成或者可能造成农业环境污染事故的单位和个人，必须立即采取应急措施，
立即办理
-/
def check_65d92ce3a959_32 : Rule := ⟨.time, "因发生突发事件，造成或者可能造成农业环境污染事故的单位和个人，", "立即", "采取应急措施"⟩
theorem rule_65d92ce3a959_32 (e : Evidence) :
    review check_65d92ce3a959_32 e = .complete ↔ fulfilled check_65d92ce3a959_32 e :=
  complete_iff check_65d92ce3a959_32 e
example : tests check_65d92ce3a959_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十四条（节选）　农业综合开发项目应当按照国家和省的规定实行招投标制、工程监理制、资金和项目公示制等制度。
依指定依据办理
-/
def check_10687ce7411d_14 : Rule := ⟨.basis, "农业综合开发项目", "按照国家和省的规定", "实行招投标制、工程监理制、资金和项目公示制等制度"⟩
theorem rule_10687ce7411d_14 (e : Evidence) :
    review check_10687ce7411d_14 e = .complete ↔ fulfilled check_10687ce7411d_14 e :=
  complete_iff check_10687ce7411d_14 e
example : tests check_10687ce7411d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十九条（节选）　农药、兽药、肥料、饲料和饲料添加剂等农业投入品生产经营者，应当依照农药、兽药、肥料、饲料和饲料添加剂等相关法律、法规、规章的规定开展生产经营活动。
依指定依据办理
-/
def check_712c51b3bf79_19 : Rule := ⟨.basis, "农药、兽药、肥料、饲料和饲料添加剂等农业投入品生产经营者，", "依照农药、兽药、肥料、饲料和饲料添加剂等相关法律、法规、规章的规定", "开展生产经营活动"⟩
theorem rule_712c51b3bf79_19 (e : Evidence) :
    review check_712c51b3bf79_19 e = .complete ↔ fulfilled check_712c51b3bf79_19 e :=
  complete_iff check_712c51b3bf79_19 e
example : tests check_712c51b3bf79_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十五条（节选）　农产品生产者发现其生产的农产品不符合农产品质量安全标准或者存在农产品质量安全隐患的，应当立即通知农产品经营者停止销售，
立即办理
-/
def check_712c51b3bf79_45 : Rule := ⟨.time, "农产品生产者发现其生产的农产品不符合农产品质量安全标准或者存在农产品质量安全隐患的，", "立即", "通知农产品经营者停止销售"⟩
theorem rule_712c51b3bf79_45 (e : Evidence) :
    review check_712c51b3bf79_45 e = .complete ↔ fulfilled check_712c51b3bf79_45 e :=
  complete_iff check_712c51b3bf79_45 e
example : tests check_712c51b3bf79_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十八条（节选）　县（市、区）交通运输主管部门应当定期开展农村公路路况检查、检测和评定，
周期办理
-/
def check_d1053381eeca_38 : Rule := ⟨.period, "县（市、区）交通运输主管部门", "定期", "开展农村公路路况检查、检测和评定"⟩
theorem rule_d1053381eeca_38 (e : Evidence) :
    review check_d1053381eeca_38 e = .complete ↔ fulfilled check_d1053381eeca_38 e :=
  complete_iff check_d1053381eeca_38 e
example : tests check_d1053381eeca_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十六条（节选）　列入会议议程后交付表决前要求撤回的，应当书面说明理由，
书面方式
-/
def check_b6c8d2f959a6_66 : Rule := ⟨.written, "列入会议议程后交付表决前要求撤回的，", "书面", "说明理由"⟩
theorem rule_b6c8d2f959a6_66 (e : Evidence) :
    review check_b6c8d2f959a6_66 e = .complete ↔ fulfilled check_b6c8d2f959a6_66 e :=
  complete_iff check_b6c8d2f959a6_66 e
example : tests check_b6c8d2f959a6_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第九十一条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的省有关主管机关应当及时对地方性法规进行清理，
及时办理
-/
def check_b6c8d2f959a6_91 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的省有关主管机关", "及时", "对地方性法规进行清理"⟩
theorem rule_b6c8d2f959a6_91 (e : Evidence) :
    review check_b6c8d2f959a6_91 e = .complete ↔ fulfilled check_b6c8d2f959a6_91 e :=
  complete_iff check_b6c8d2f959a6_91 e
example : tests check_b6c8d2f959a6_91 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十七条（节选）　从省外引进的乳用、种用动物到达输入地后，货主应当按照国家规定对引进的乳用、种用动物进行隔离观察。
依指定依据办理
-/
def check_1328765c49c7_27 : Rule := ⟨.basis, "从省外引进的乳用、种用动物到达输入地后，货主", "按照国家规定", "对引进的乳用、种用动物进行隔离观察"⟩
theorem rule_1328765c49c7_27 (e : Evidence) :
    review check_1328765c49c7_27 e = .complete ↔ fulfilled check_1328765c49c7_27 e :=
  complete_iff check_1328765c49c7_27 e
example : tests check_1328765c49c7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十五条（节选）　从事动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当按照国家有关规定做好病死动物、病害动物产品的无害化处理，
依指定依据办理
-/
def check_1328765c49c7_35 : Rule := ⟨.basis, "从事动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等活动的单位和个人，", "按照国家有关规定", "做好病死动物、病害动物产品的无害化处理"⟩
theorem rule_1328765c49c7_35 (e : Evidence) :
    review check_1328765c49c7_35 e = .complete ↔ fulfilled check_1328765c49c7_35 e :=
  complete_iff check_1328765c49c7_35 e
example : tests check_1328765c49c7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十一条（节选）　用人单位招用劳动者，应当如实向劳动者告知与劳动合同有关的工作内容、岗位要求、工作地点、工作时间、劳动报酬、职业危害和劳动条件等。
如实提供
-/
def check_8878110c6bcf_11 : Rule := ⟨.truthful, "用人单位招用劳动者，", "如实", "向劳动者告知与劳动合同有关的工作内容、岗位要求、工作地点、工作时间、劳动报酬、职业危害和劳动条件等"⟩
theorem rule_8878110c6bcf_11 (e : Evidence) :
    review check_8878110c6bcf_11 e = .complete ↔ fulfilled check_8878110c6bcf_11 e :=
  complete_iff check_8878110c6bcf_11 e
example : tests check_8878110c6bcf_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十六条（节选）　劳动者经用人单位书面通知后，不与用人单位续订劳动合同的，用人单位应当书面通知劳动者终止劳动关系。
书面方式
-/
def check_8878110c6bcf_16 : Rule := ⟨.written, "劳动者经用人单位书面通知后，不与用人单位续订劳动合同的，用人单位", "书面", "通知劳动者终止劳动关系"⟩
theorem rule_8878110c6bcf_16 (e : Evidence) :
    review check_8878110c6bcf_16 e = .complete ↔ fulfilled check_8878110c6bcf_16 e :=
  complete_iff check_8878110c6bcf_16 e
example : tests check_8878110c6bcf_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十一条（节选）　协调劳动关系委员会应当定期召开协调会议，
周期办理
-/
def check_8878110c6bcf_51 : Rule := ⟨.period, "协调劳动关系委员会", "定期", "召开协调会议"⟩
theorem rule_8878110c6bcf_51 (e : Evidence) :
    review check_8878110c6bcf_51 e = .complete ↔ fulfilled check_8878110c6bcf_51 e :=
  complete_iff check_8878110c6bcf_51 e
example : tests check_8878110c6bcf_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第四十一条（节选）　定点医药机构名单应当及时向社会公布。
及时办理
-/
def check_270edf5e71bd_41 : Rule := ⟨.time, "定点医药机构名单", "及时", "向社会公布"⟩
theorem rule_270edf5e71bd_41 (e : Evidence) :
    review check_270edf5e71bd_41 e = .complete ↔ fulfilled check_270edf5e71bd_41 e :=
  complete_iff check_270edf5e71bd_41 e
example : tests check_270edf5e71bd_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十八条（节选）　有关部门和单位的配套资金应当及时拨付到位，
及时办理
-/
def check_920ea95cbe14_18 : Rule := ⟨.time, "有关部门和单位的配套资金", "及时", "拨付到位"⟩
theorem rule_920ea95cbe14_18 (e : Evidence) :
    review check_920ea95cbe14_18 e = .complete ↔ fulfilled check_920ea95cbe14_18 e :=
  complete_iff check_920ea95cbe14_18 e
example : tests check_920ea95cbe14_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十一条（节选）　受赠人应当每年向侨务部门和有关部门报告受赠财产的使用、管理情况，
逐年办理
-/
def check_920ea95cbe14_21 : Rule := ⟨.period, "受赠人", "每年", "向侨务部门和有关部门报告受赠财产的使用、管理情况"⟩
theorem rule_920ea95cbe14_21 (e : Evidence) :
    review check_920ea95cbe14_21 e = .complete ↔ fulfilled check_920ea95cbe14_21 e :=
  complete_iff check_920ea95cbe14_21 e
example : tests check_920ea95cbe14_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十六条（节选）　受害人事后报案的，公安机关应当及时展开调查，
及时办理
-/
def check_dd8c7fba045f_26 : Rule := ⟨.time, "受害人事后报案的，公安机关", "及时", "展开调查"⟩
theorem rule_dd8c7fba045f_26 (e : Evidence) :
    review check_dd8c7fba045f_26 e = .complete ↔ fulfilled check_dd8c7fba045f_26 e :=
  complete_iff check_dd8c7fba045f_26 e
example : tests check_dd8c7fba045f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十条（节选）　居民委员会、村民委员会、基层妇联组织等发现加害人违反告诫书再次实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_dd8c7fba045f_30 : Rule := ⟨.time, "居民委员会、村民委员会、基层妇联组织等发现加害人违反告诫书再次实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_dd8c7fba045f_30 (e : Evidence) :
    review check_dd8c7fba045f_30 e = .complete ↔ fulfilled check_dd8c7fba045f_30 e :=
  complete_iff check_dd8c7fba045f_30 e
example : tests check_dd8c7fba045f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十四条（节选）　相关部门和单位应当及时将受害人安置到临时庇护场所或者提供应急庇护救助服务。
及时办理
-/
def check_dd8c7fba045f_34 : Rule := ⟨.time, "相关部门和单位", "及时", "将受害人安置到临时庇护场所或者提供应急庇护救助服务"⟩
theorem rule_dd8c7fba045f_34 (e : Evidence) :
    review check_dd8c7fba045f_34 e = .complete ↔ fulfilled check_dd8c7fba045f_34 e :=
  complete_iff check_dd8c7fba045f_34 e
example : tests check_dd8c7fba045f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第五条（节选）　国家安全机关应当会同有关部门建立健全反间谍安全防范信息通报和执法协作机制，
会同办理
-/
def check_563c5e062326_5 : Rule := ⟨.joint, "国家安全机关", "会同有关部门", "建立健全反间谍安全防范信息通报和执法协作机制"⟩
theorem rule_563c5e062326_5 (e : Evidence) :
    review check_563c5e062326_5 e = .complete ↔ fulfilled check_563c5e062326_5 e :=
  complete_iff check_563c5e062326_5 e
example : tests check_563c5e062326_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第六条（节选）　省发展改革部门应当会同有关部门制定、完善规划编制标准规范、技术规程。
会同办理
-/
def check_e55bd150b552_6 : Rule := ⟨.joint, "省发展改革部门", "会同有关部门", "制定、完善规划编制标准规范、技术规程"⟩
theorem rule_e55bd150b552_6 (e : Evidence) :
    review check_e55bd150b552_6 e = .complete ↔ fulfilled check_e55bd150b552_6 e :=
  complete_iff check_e55bd150b552_6 e
example : tests check_e55bd150b552_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第二十六条（节选）　发展改革部门应当会同有关部门对发展规划实施情况进行动态监测，
会同办理
-/
def check_e55bd150b552_26 : Rule := ⟨.joint, "发展改革部门", "会同有关部门", "对发展规划实施情况进行动态监测"⟩
theorem rule_e55bd150b552_26 (e : Evidence) :
    review check_e55bd150b552_26 e = .complete ↔ fulfilled check_e55bd150b552_26 e :=
  complete_iff check_e55bd150b552_26 e
example : tests check_e55bd150b552_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十七条（节选）　有关主管部门应当每年从债券发行总额中拨出一定额度给符合发行条件的高新技术企业。
逐年办理
-/
def check_84326c0042c0_37 : Rule := ⟨.period, "有关主管部门", "每年", "从债券发行总额中拨出一定额度给符合发行条件的高新技术企业"⟩
theorem rule_84326c0042c0_37 (e : Evidence) :
    review check_84326c0042c0_37 e = .complete ↔ fulfilled check_84326c0042c0_37 e :=
  complete_iff check_84326c0042c0_37 e
example : tests check_84326c0042c0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十六条（节选）　人大常委会会议表决人事任免、辞职请求和撤销职务等事项的结果，应当书面通知有关机关，
书面方式
-/
def check_b945cfbd49e3_36 : Rule := ⟨.written, "人大常委会会议表决人事任免、辞职请求和撤销职务等事项的结果，", "书面", "通知有关机关"⟩
theorem rule_b945cfbd49e3_36 (e : Evidence) :
    review check_b945cfbd49e3_36 e = .complete ↔ fulfilled check_b945cfbd49e3_36 e :=
  complete_iff check_b945cfbd49e3_36 e
example : tests check_b945cfbd49e3_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十条（节选）　各选区对政党、人民团体和选民依法提出的代表候选人，应当如实汇总报送本级选举委员会，
如实提供
-/
def check_85a0262c198f_40 : Rule := ⟨.truthful, "各选区对政党、人民团体和选民依法提出的代表候选人，", "如实", "汇总报送本级选举委员会"⟩
theorem rule_85a0262c198f_40 (e : Evidence) :
    review check_85a0262c198f_40 e = .complete ↔ fulfilled check_85a0262c198f_40 e :=
  complete_iff check_85a0262c198f_40 e
example : tests check_85a0262c198f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第七十二条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_85a0262c198f_72 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_85a0262c198f_72 (e : Evidence) :
    review check_85a0262c198f_72 e = .complete ↔ fulfilled check_85a0262c198f_72 e :=
  complete_iff check_85a0262c198f_72 e
example : tests check_85a0262c198f_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十一条（节选）　利用财政性资金建设的社会科学普及场所，应当免费向公众开放。
免费办理
-/
def check_2d0a2d9c3018_31 : Rule := ⟨.free, "利用财政性资金建设的社会科学普及场所，", "免费", "向公众开放"⟩
theorem rule_2d0a2d9c3018_31 (e : Evidence) :
    review check_2d0a2d9c3018_31 e = .complete ↔ fulfilled check_2d0a2d9c3018_31 e :=
  complete_iff check_2d0a2d9c3018_31 e
example : tests check_2d0a2d9c3018_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十五条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_b3896a6eb331_15 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_b3896a6eb331_15 (e : Evidence) :
    review check_b3896a6eb331_15 e = .complete ↔ fulfilled check_b3896a6eb331_15 e :=
  complete_iff check_b3896a6eb331_15 e
example : tests check_b3896a6eb331_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第四十二条（节选）　工程施工单位应当及时分类堆放、组织清运工程施工过程中产生的建筑垃圾等固体废物，
及时办理
-/
def check_b3896a6eb331_42 : Rule := ⟨.time, "工程施工单位", "及时", "分类堆放、组织清运工程施工过程中产生的建筑垃圾等固体废物"⟩
theorem rule_b3896a6eb331_42 (e : Evidence) :
    review check_b3896a6eb331_42 e = .complete ↔ fulfilled check_b3896a6eb331_42 e :=
  complete_iff check_b3896a6eb331_42 e
example : tests check_b3896a6eb331_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十七条（节选）　产生固体废物的单位对未列入国家危险废物名录和危险废物排除管理清单、可能具有危险特性的固体废物，应当按照国家有关规定开展危险废物鉴别工作，
依指定依据办理
-/
def check_b3896a6eb331_67 : Rule := ⟨.basis, "产生固体废物的单位对未列入国家危险废物名录和危险废物排除管理清单、可能具有危险特性的固体废物，", "按照国家有关规定", "开展危险废物鉴别工作"⟩
theorem rule_b3896a6eb331_67 (e : Evidence) :
    review check_b3896a6eb331_67 e = .complete ↔ fulfilled check_b3896a6eb331_67 e :=
  complete_iff check_b3896a6eb331_67 e
example : tests check_b3896a6eb331_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十八条（节选）　产生、收集、贮存、运输、利用、处置危险废物的单位应当按照国家和省有关规定设置、扫描包含二维码的危险废物标签和危险废物设施标志。
依指定依据办理
-/
def check_b3896a6eb331_68 : Rule := ⟨.basis, "产生、收集、贮存、运输、利用、处置危险废物的单位", "按照国家和省有关规定", "设置、扫描包含二维码的危险废物标签和危险废物设施标志"⟩
theorem rule_b3896a6eb331_68 (e : Evidence) :
    review check_b3896a6eb331_68 e = .complete ↔ fulfilled check_b3896a6eb331_68 e :=
  complete_iff check_b3896a6eb331_68 e
example : tests check_b3896a6eb331_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十一条（节选）　国有土地使用权出让等有偿使用收入应当及时足额缴入地方国库，
及时办理
-/
def check_9ab3ca9b6267_51 : Rule := ⟨.time, "国有土地使用权出让等有偿使用收入", "及时", "足额缴入地方国库"⟩
theorem rule_9ab3ca9b6267_51 (e : Evidence) :
    review check_9ab3ca9b6267_51 e = .complete ↔ fulfilled check_9ab3ca9b6267_51 e :=
  complete_iff check_9ab3ca9b6267_51 e
example : tests check_9ab3ca9b6267_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十四条（节选）　由政府出资实施的土壤污染风险管控、修复活动，属于固定资产投资项目的，应当按照固定资产投资管理有关规定履行审批手续；
依指定依据办理
-/
def check_0a2b1f5bf235_34 : Rule := ⟨.basis, "由政府出资实施的土壤污染风险管控、修复活动，属于固定资产投资项目的，", "按照固定资产投资管理有关规定", "履行审批手续"⟩
theorem rule_0a2b1f5bf235_34 (e : Evidence) :
    review check_0a2b1f5bf235_34 e = .complete ↔ fulfilled check_0a2b1f5bf235_34 e :=
  complete_iff check_0a2b1f5bf235_34 e
example : tests check_0a2b1f5bf235_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十八条（节选）　土壤污染责任人应当及时采取防止污染物扩散等环境风险管控措施。
及时办理
-/
def check_0a2b1f5bf235_48 : Rule := ⟨.time, "土壤污染责任人", "及时", "采取防止污染物扩散等环境风险管控措施"⟩
theorem rule_0a2b1f5bf235_48 (e : Evidence) :
    review check_0a2b1f5bf235_48 e = .complete ↔ fulfilled check_0a2b1f5bf235_48 e :=
  complete_iff check_0a2b1f5bf235_48 e
example : tests check_0a2b1f5bf235_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十八条（节选）　对发生的重大土壤污染事件以及处置情况，应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_0a2b1f5bf235_58 : Rule := ⟨.time, "对发生的重大土壤污染事件以及处置情况，", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_0a2b1f5bf235_58 (e : Evidence) :
    review check_0a2b1f5bf235_58 e = .complete ↔ fulfilled check_0a2b1f5bf235_58 e :=
  complete_iff check_0a2b1f5bf235_58 e
example : tests check_0a2b1f5bf235_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三十三条（节选）　沿海设区的市、县（市、区）水行政主管部门应当会同自然资源主管部门加强对海（咸）水入侵的监测和预防。
会同办理
-/
def check_3aa230e66e8c_33 : Rule := ⟨.joint, "沿海设区的市、县（市、区）水行政主管部门", "会同自然资源主管部门", "加强对海（咸）水入侵的监测和预防"⟩
theorem rule_3aa230e66e8c_33 (e : Evidence) :
    review check_3aa230e66e8c_33 e = .complete ↔ fulfilled check_3aa230e66e8c_33 e :=
  complete_iff check_3aa230e66e8c_33 e
example : tests check_3aa230e66e8c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十八条（节选）　水行政、自然资源、生态环境等主管部门发现地下水取水量、水位、水质等出现异常情况时，应当及时向本级人民政府和上一级主管部门报告，
及时办理
-/
def check_3aa230e66e8c_48 : Rule := ⟨.time, "水行政、自然资源、生态环境等主管部门发现地下水取水量、水位、水质等出现异常情况时，", "及时", "向本级人民政府和上一级主管部门报告"⟩
theorem rule_3aa230e66e8c_48 (e : Evidence) :
    review check_3aa230e66e8c_48 e = .complete ↔ fulfilled check_3aa230e66e8c_48 e :=
  complete_iff check_3aa230e66e8c_48 e
example : tests check_3aa230e66e8c_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第二十二条（节选）　地名标志出现信息错误、指位错误、破损污损等情形，或者存在安全隐患的，地名标志设置、管理单位应当及时更正、维修或者更新。
及时办理
-/
def check_fb58d434371f_22 : Rule := ⟨.time, "地名标志出现信息错误、指位错误、破损污损等情形，或者存在安全隐患的，地名标志设置、管理单位", "及时", "更正、维修或者更新"⟩
theorem rule_fb58d434371f_22 (e : Evidence) :
    review check_fb58d434371f_22 e = .complete ↔ fulfilled check_fb58d434371f_22 e :=
  complete_iff check_fb58d434371f_22 e
example : tests check_fb58d434371f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第七条（节选）　行政区划有重大调整的，应当及时组织编纂已撤销的设区的市、县（市、区）地方志书，
及时办理
-/
def check_d1b8ff1eb0d5_7 : Rule := ⟨.time, "行政区划有重大调整的，", "及时", "组织编纂已撤销的设区的市、县（市、区）地方志书"⟩
theorem rule_d1b8ff1eb0d5_7 (e : Evidence) :
    review check_d1b8ff1eb0d5_7 e = .complete ↔ fulfilled check_d1b8ff1eb0d5_7 e :=
  complete_iff check_d1b8ff1eb0d5_7 e
example : tests check_d1b8ff1eb0d5_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十二条（节选）　发现涉嫌非法金融活动的信息，应当立即停止传输该信息，
立即办理
-/
def check_76758f2bcbd7_42 : Rule := ⟨.time, "发现涉嫌非法金融活动的信息，", "立即", "停止传输该信息"⟩
theorem rule_76758f2bcbd7_42 (e : Evidence) :
    review check_76758f2bcbd7_42 e = .complete ↔ fulfilled check_76758f2bcbd7_42 e :=
  complete_iff check_76758f2bcbd7_42 e
example : tests check_76758f2bcbd7_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十八条（节选）　开采矿产资源引发地质灾害险情或者发生地质灾害的，采矿权人应当立即停止开采活动，
立即办理
-/
def check_e47db444bd04_18 : Rule := ⟨.time, "开采矿产资源引发地质灾害险情或者发生地质灾害的，采矿权人", "立即", "停止开采活动"⟩
theorem rule_e47db444bd04_18 (e : Evidence) :
    review check_e47db444bd04_18 e = .complete ↔ fulfilled check_e47db444bd04_18 e :=
  complete_iff check_e47db444bd04_18 e
example : tests check_e47db444bd04_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十七条（节选）　自然资源主管部门接到报告后，应当立即通知当地公安机关协助保护现场，
立即办理
-/
def check_e47db444bd04_27 : Rule := ⟨.time, "自然资源主管部门接到报告后，", "立即", "通知当地公安机关协助保护现场"⟩
theorem rule_e47db444bd04_27 (e : Evidence) :
    review check_e47db444bd04_27 e = .complete ↔ fulfilled check_e47db444bd04_27 e :=
  complete_iff check_e47db444bd04_27 e
example : tests check_e47db444bd04_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五十五条（节选）　街道办事处对本辖区内的违法建设行为，应当及时予以制止，
及时办理
-/
def check_29cc7912d1b1_55 : Rule := ⟨.time, "街道办事处对本辖区内的违法建设行为，", "及时", "予以制止"⟩
theorem rule_29cc7912d1b1_55 (e : Evidence) :
    review check_29cc7912d1b1_55 e = .complete ↔ fulfilled check_29cc7912d1b1_55 e :=
  complete_iff check_29cc7912d1b1_55 e
example : tests check_29cc7912d1b1_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十七条（节选）　发现井盖等设施丢失、破损或者移位时，应当立即设立警示标志、护栏或者采取其他临时安全防护措施，
立即办理
-/
def check_1761c1f1f33c_17 : Rule := ⟨.time, "发现井盖等设施丢失、破损或者移位时，", "立即", "设立警示标志、护栏或者采取其他临时安全防护措施"⟩
theorem rule_1761c1f1f33c_17 (e : Evidence) :
    review check_1761c1f1f33c_17 e = .complete ↔ fulfilled check_1761c1f1f33c_17 e :=
  complete_iff check_1761c1f1f33c_17 e
example : tests check_1761c1f1f33c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十一条（节选）　停工场地应当及时整理并作必要的覆盖。
及时办理
-/
def check_1761c1f1f33c_31 : Rule := ⟨.time, "停工场地", "及时", "整理并作必要的覆盖"⟩
theorem rule_1761c1f1f33c_31 (e : Evidence) :
    review check_1761c1f1f33c_31 e = .complete ↔ fulfilled check_1761c1f1f33c_31 e :=
  complete_iff check_1761c1f1f33c_31 e
example : tests check_1761c1f1f33c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十九条（节选）　生产、销售、进口依法被列入强制回收目录的产品和包装物的企业，应当按照国家有关规定对该产品和包装物进行回收。
依指定依据办理
-/
def check_1761c1f1f33c_39 : Rule := ⟨.basis, "生产、销售、进口依法被列入强制回收目录的产品和包装物的企业，", "按照国家有关规定", "对该产品和包装物进行回收"⟩
theorem rule_1761c1f1f33c_39 (e : Evidence) :
    review check_1761c1f1f33c_39 e = .complete ↔ fulfilled check_1761c1f1f33c_39 e :=
  complete_iff check_1761c1f1f33c_39 e
example : tests check_1761c1f1f33c_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十三条（节选）　园林绿化垃圾的收集、运输单位应当及时收集、运输园林绿化垃圾，
及时办理
-/
def check_1761c1f1f33c_43 : Rule := ⟨.time, "园林绿化垃圾的收集、运输单位", "及时", "收集、运输园林绿化垃圾"⟩
theorem rule_1761c1f1f33c_43 (e : Evidence) :
    review check_1761c1f1f33c_43 e = .complete ↔ fulfilled check_1761c1f1f33c_43 e :=
  complete_iff check_1761c1f1f33c_43 e
example : tests check_1761c1f1f33c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第五条（节选）　城市中的单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_bb839f39828d_5 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_bb839f39828d_5 (e : Evidence) :
    review check_bb839f39828d_5 e = .complete ↔ fulfilled check_bb839f39828d_5 e :=
  complete_iff check_bb839f39828d_5 e
example : tests check_bb839f39828d_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第二十一条（节选）　符合法律、行政法规规定的情形，依法采取应急处置措施采伐古树名木或者确需移植古树名木的，应当按照法律、行政法规的规定办理相关手续。
依指定依据办理
-/
def check_bb839f39828d_21 : Rule := ⟨.basis, "符合法律、行政法规规定的情形，依法采取应急处置措施采伐古树名木或者确需移植古树名木的，", "按照法律、行政法规的规定", "办理相关手续"⟩
theorem rule_bb839f39828d_21 (e : Evidence) :
    review check_bb839f39828d_21 e = .complete ↔ fulfilled check_bb839f39828d_21 e :=
  complete_iff check_bb839f39828d_21 e
example : tests check_bb839f39828d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五十四条（节选）　被约谈的部门和地方人民政府应当立即采取措施进行整改。
立即办理
-/
def check_cbe0ac9e59a3_54 : Rule := ⟨.time, "被约谈的部门和地方人民政府", "立即", "采取措施进行整改"⟩
theorem rule_cbe0ac9e59a3_54 (e : Evidence) :
    review check_cbe0ac9e59a3_54 e = .complete ↔ fulfilled check_cbe0ac9e59a3_54 e :=
  complete_iff check_cbe0ac9e59a3_54 e
example : tests check_cbe0ac9e59a3_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十五条（节选）　现有大气重污染工业项目在生产过程中排放烟粉尘、硫化物和氮氧化物等大气污染物的，应当按照国家和省有关规定进行大气污染物排放提标改造，
依指定依据办理
-/
def check_30fd59594ff7_35 : Rule := ⟨.basis, "现有大气重污染工业项目在生产过程中排放烟粉尘、硫化物和氮氧化物等大气污染物的，", "按照国家和省有关规定", "进行大气污染物排放提标改造"⟩
theorem rule_30fd59594ff7_35 (e : Evidence) :
    review check_30fd59594ff7_35 e = .complete ↔ fulfilled check_30fd59594ff7_35 e :=
  complete_iff check_30fd59594ff7_35 e
example : tests check_30fd59594ff7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十七条（节选）　省生态环境主管部门应当向社会公布重点控制的挥发性有机物名录。
社会公开
-/
def check_30fd59594ff7_37 : Rule := ⟨.publicNotice, "省生态环境主管部门", "向社会", "公布重点控制的挥发性有机物名录"⟩
theorem rule_30fd59594ff7_37 (e : Evidence) :
    review check_30fd59594ff7_37 e = .complete ↔ fulfilled check_30fd59594ff7_37 e :=
  complete_iff check_30fd59594ff7_37 e
example : tests check_30fd59594ff7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十九条（节选）　施工单位和物料堆放场所经营管理者应当及时清扫和冲洗出口处道路，
及时办理
-/
def check_30fd59594ff7_49 : Rule := ⟨.time, "施工单位和物料堆放场所经营管理者", "及时", "清扫和冲洗出口处道路"⟩
theorem rule_30fd59594ff7_49 (e : Evidence) :
    review check_30fd59594ff7_49 e = .complete ↔ fulfilled check_30fd59594ff7_49 e :=
  complete_iff check_30fd59594ff7_49 e
example : tests check_30fd59594ff7_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十二条（节选）　设区的市、县（市）人民政府市政主管部门应当及时修复破损路面，
及时办理
-/
def check_30fd59594ff7_52 : Rule := ⟨.time, "设区的市、县（市）人民政府市政主管部门", "及时", "修复破损路面"⟩
theorem rule_30fd59594ff7_52 (e : Evidence) :
    review check_30fd59594ff7_52 e = .complete ↔ fulfilled check_30fd59594ff7_52 e :=
  complete_iff check_30fd59594ff7_52 e
example : tests check_30fd59594ff7_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十三条（节选）　绿化施工结束后应当及时清理现场。
及时办理
-/
def check_30fd59594ff7_53 : Rule := ⟨.time, "绿化施工结束后", "及时", "清理现场"⟩
theorem rule_30fd59594ff7_53 (e : Evidence) :
    review check_30fd59594ff7_53 e = .complete ↔ fulfilled check_30fd59594ff7_53 e :=
  complete_iff check_30fd59594ff7_53 e
example : tests check_30fd59594ff7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十四条（节选）　遇有突发性情况，应当及时报告和通报。
及时办理
-/
def check_f5c26ac4078e_14 : Rule := ⟨.time, "遇有突发性情况，", "及时", "报告和通报"⟩
theorem rule_f5c26ac4078e_14 (e : Evidence) :
    review check_f5c26ac4078e_14 e = .complete ↔ fulfilled check_f5c26ac4078e_14 e :=
  complete_iff check_f5c26ac4078e_14 e
example : tests check_f5c26ac4078e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十八条（节选）　发现异常的，应当及时报告省人民政府，
及时办理
-/
def check_f5c26ac4078e_38 : Rule := ⟨.time, "发现异常的，", "及时", "报告省人民政府"⟩
theorem rule_f5c26ac4078e_38 (e : Evidence) :
    review check_f5c26ac4078e_38 e = .complete ↔ fulfilled check_f5c26ac4078e_38 e :=
  complete_iff check_f5c26ac4078e_38 e
example : tests check_f5c26ac4078e_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第五十一条（节选）　因发生事故造成或者可能造成饮用水水源污染的，事故责任者应当立即停止排放污染物，
立即办理
-/
def check_f5c26ac4078e_51 : Rule := ⟨.time, "因发生事故造成或者可能造成饮用水水源污染的，事故责任者", "立即", "停止排放污染物"⟩
theorem rule_f5c26ac4078e_51 (e : Evidence) :
    review check_f5c26ac4078e_51 e = .complete ↔ fulfilled check_f5c26ac4078e_51 e :=
  complete_iff check_f5c26ac4078e_51 e
example : tests check_f5c26ac4078e_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十一条（节选）　市、县管理机构应当会同有关部门对太湖风景名胜区内的人文景观和自然景观进行调查和登记，
会同办理
-/
def check_7cb34833cf75_11 : Rule := ⟨.joint, "市、县管理机构", "会同有关部门", "对太湖风景名胜区内的人文景观和自然景观进行调查和登记"⟩
theorem rule_7cb34833cf75_11 (e : Evidence) :
    review check_7cb34833cf75_11 e = .complete ↔ fulfilled check_7cb34833cf75_11 e :=
  complete_iff check_7cb34833cf75_11 e
example : tests check_7cb34833cf75_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十三条（节选）　省建设主管部门应当定期向省人民政府报告太湖风景名胜区规划实施和资源保护情况。
周期办理
-/
def check_7cb34833cf75_23 : Rule := ⟨.period, "省建设主管部门", "定期", "向省人民政府报告太湖风景名胜区规划实施和资源保护情况"⟩
theorem rule_7cb34833cf75_23 (e : Evidence) :
    review check_7cb34833cf75_23 e = .complete ↔ fulfilled check_7cb34833cf75_23 e :=
  complete_iff check_7cb34833cf75_23 e
example : tests check_7cb34833cf75_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十六条（节选）　对事迹特别突出，有重大影响的见义勇为人员，应当及时授予和申报见义勇为称号。
及时办理
-/
def check_2e4bcff4c1f2_16 : Rule := ⟨.time, "对事迹特别突出，有重大影响的见义勇为人员，", "及时", "授予和申报见义勇为称号"⟩
theorem rule_2e4bcff4c1f2_16 (e : Evidence) :
    review check_2e4bcff4c1f2_16 e = .complete ↔ fulfilled check_2e4bcff4c1f2_16 e :=
  complete_iff check_2e4bcff4c1f2_16 e
example : tests check_2e4bcff4c1f2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十四条（节选）　文化娱乐场所经营者、住宿经营者在经营活动中发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
及时办理
-/
def check_d09616cdb5f5_24 : Rule := ⟨.time, "文化娱乐场所经营者、住宿经营者在经营活动中发现可能侵害妇女权益的违法犯罪行为，", "及时", "向公安机关报告"⟩
theorem rule_d09616cdb5f5_24 (e : Evidence) :
    review check_d09616cdb5f5_24 e = .complete ↔ fulfilled check_d09616cdb5f5_24 e :=
  complete_iff check_d09616cdb5f5_24 e
example : tests check_d09616cdb5f5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十二条（节选）　有关机关应当及时纠正地方性法规、规章和其他规范性文件中违反男女平等基本国策、侵害妇女合法权益的规定。
及时办理
-/
def check_d09616cdb5f5_52 : Rule := ⟨.time, "有关机关", "及时", "纠正地方性法规、规章和其他规范性文件中违反男女平等基本国策、侵害妇女合法权益的规定"⟩
theorem rule_d09616cdb5f5_52 (e : Evidence) :
    review check_d09616cdb5f5_52 e = .complete ↔ fulfilled check_d09616cdb5f5_52 e :=
  complete_iff check_d09616cdb5f5_52 e
example : tests check_d09616cdb5f5_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十八条（节选）　危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，应当按照国家有关规定配备相关专业的注册安全工程师从事安全生产管理工作。
依指定依据办理
-/
def check_003a0d56f5bc_18 : Rule := ⟨.basis, "危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，", "按照国家有关规定", "配备相关专业的注册安全工程师从事安全生产管理工作"⟩
theorem rule_003a0d56f5bc_18 (e : Evidence) :
    review check_003a0d56f5bc_18 e = .complete ↔ fulfilled check_003a0d56f5bc_18 e :=
  complete_iff check_003a0d56f5bc_18 e
example : tests check_003a0d56f5bc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第六十三条（节选）　发生生产安全事故，县级以上地方人民政府应当按照有关规定组织事故调查组开展事故调查。
依指定依据办理
-/
def check_003a0d56f5bc_63 : Rule := ⟨.basis, "发生生产安全事故，县级以上地方人民政府", "按照有关规定", "组织事故调查组开展事故调查"⟩
theorem rule_003a0d56f5bc_63 (e : Evidence) :
    review check_003a0d56f5bc_63 e = .complete ↔ fulfilled check_003a0d56f5bc_63 e :=
  complete_iff check_003a0d56f5bc_63 e
example : tests check_003a0d56f5bc_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第七条（节选）　宗教团体的成立、变更和注销，应当依照国家社会团体管理的有关规定办理登记。
依指定依据办理
-/
def check_35d9f85b351c_7 : Rule := ⟨.basis, "宗教团体的成立、变更和注销，", "依照国家社会团体管理的有关规定", "办理登记"⟩
theorem rule_35d9f85b351c_7 (e : Evidence) :
    review check_35d9f85b351c_7 e = .complete ↔ fulfilled check_35d9f85b351c_7 e :=
  complete_iff check_35d9f85b351c_7 e
example : tests check_35d9f85b351c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第十六条（节选）　设立宗教活动场所，应当按照国家有关规定办理筹备设立、登记手续。
依指定依据办理
-/
def check_35d9f85b351c_16 : Rule := ⟨.basis, "设立宗教活动场所，", "按照国家有关规定", "办理筹备设立、登记手续"⟩
theorem rule_35d9f85b351c_16 (e : Evidence) :
    review check_35d9f85b351c_16 e = .complete ↔ fulfilled check_35d9f85b351c_16 e :=
  complete_iff check_35d9f85b351c_16 e
example : tests check_35d9f85b351c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十一条（节选）　发生突发事件时，宗教活动场所应当立即启动应急预案。
立即办理
-/
def check_35d9f85b351c_21 : Rule := ⟨.time, "发生突发事件时，宗教活动场所", "立即", "启动应急预案"⟩
theorem rule_35d9f85b351c_21 (e : Evidence) :
    review check_35d9f85b351c_21 e = .complete ↔ fulfilled check_35d9f85b351c_21 e :=
  complete_iff check_35d9f85b351c_21 e
example : tests check_35d9f85b351c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十八条（节选）　从事互联网宗教信息服务，应当按照国家有关规定办理许可、备案等相关手续。
依指定依据办理
-/
def check_35d9f85b351c_38 : Rule := ⟨.basis, "从事互联网宗教信息服务，", "按照国家有关规定", "办理许可、备案等相关手续"⟩
theorem rule_35d9f85b351c_38 (e : Evidence) :
    review check_35d9f85b351c_38 e = .complete ↔ fulfilled check_35d9f85b351c_38 e :=
  complete_iff check_35d9f85b351c_38 e
example : tests check_35d9f85b351c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十一条（节选）　宗教团体、宗教院校、宗教活动场所和宗教教职人员应邀出访或者境外宗教组织、宗教人士应邀来访，应当按照有关规定办理手续。
依指定依据办理
-/
def check_35d9f85b351c_51 : Rule := ⟨.basis, "宗教团体、宗教院校、宗教活动场所和宗教教职人员应邀出访或者境外宗教组织、宗教人士应邀来访，", "按照有关规定", "办理手续"⟩
theorem rule_35d9f85b351c_51 (e : Evidence) :
    review check_35d9f85b351c_51 e = .complete ↔ fulfilled check_35d9f85b351c_51 e :=
  complete_iff check_35d9f85b351c_51 e
example : tests check_35d9f85b351c_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十条（节选）　设区的市、县（市）人民政府应当每年组织防空警报试鸣，
逐年办理
-/
def check_51d89eaec1fd_20 : Rule := ⟨.period, "设区的市、县（市）人民政府", "每年", "组织防空警报试鸣"⟩
theorem rule_51d89eaec1fd_20 (e : Evidence) :
    review check_51d89eaec1fd_20 e = .complete ↔ fulfilled check_51d89eaec1fd_20 e :=
  complete_iff check_51d89eaec1fd_20 e
example : tests check_51d89eaec1fd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十九条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_082aca1a2496_29 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_082aca1a2496_29 (e : Evidence) :
    review check_082aca1a2496_29 e = .complete ↔ fulfilled check_082aca1a2496_29 e :=
  complete_iff check_082aca1a2496_29 e
example : tests check_082aca1a2496_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十八条（节选）　承办案件的机关应当及时将法律文书送交相关的人民代表大会常务委员会或者乡级人民代表大会代表资格审查委员会，
及时办理
-/
def check_082aca1a2496_48 : Rule := ⟨.time, "承办案件的机关", "及时", "将法律文书送交相关的人民代表大会常务委员会或者乡级人民代表大会代表资格审查委员会"⟩
theorem rule_082aca1a2496_48 (e : Evidence) :
    review check_082aca1a2496_48 e = .complete ↔ fulfilled check_082aca1a2496_48 e :=
  complete_iff check_082aca1a2496_48 e
example : tests check_082aca1a2496_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十七条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和知情人应当如实提供有关资料或者情况，
如实提供
-/
def check_25d9b6c42f86_17 : Rule := ⟨.truthful, "监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和知情人", "如实", "提供有关资料或者情况"⟩
theorem rule_25d9b6c42f86_17 (e : Evidence) :
    review check_25d9b6c42f86_17 e = .complete ↔ fulfilled check_25d9b6c42f86_17 e :=
  complete_iff check_25d9b6c42f86_17 e
example : tests check_25d9b6c42f86_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十七条（节选）　县级以上地方人民政府其他有关部门在各自职责范围内管理和监督本行政区域内国家通用语言文字的使用，发现不按照规定使用国家通用语言文字的行为，应当及时制止和纠正。
及时办理
-/
def check_19eec91bc319_17 : Rule := ⟨.time, "县级以上地方人民政府其他有关部门在各自职责范围内管理和监督本行政区域内国家通用语言文字的使用，发现不按照规定使用国家通用语言文字的行为，", "及时", "制止和纠正"⟩
theorem rule_19eec91bc319_17 (e : Evidence) :
    review check_19eec91bc319_17 e = .complete ↔ fulfilled check_19eec91bc319_17 e :=
  complete_iff check_19eec91bc319_17 e
example : tests check_19eec91bc319_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十九条（节选）　国家机关、学校以及其他教育机构、新闻媒体、公共服务行业应当按照国家有关规定组织相关人员进行国家通用语言文字的培训和测试。
依指定依据办理
-/
def check_19eec91bc319_19 : Rule := ⟨.basis, "国家机关、学校以及其他教育机构、新闻媒体、公共服务行业", "按照国家有关规定", "组织相关人员进行国家通用语言文字的培训和测试"⟩
theorem rule_19eec91bc319_19 (e : Evidence) :
    review check_19eec91bc319_19 e = .complete ↔ fulfilled check_19eec91bc319_19 e :=
  complete_iff check_19eec91bc319_19 e
example : tests check_19eec91bc319_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十三条（节选）　地方总工会应当按照有关规定建立法律援助组织，
依指定依据办理
-/
def check_7c677d2a6b44_23 : Rule := ⟨.basis, "地方总工会", "按照有关规定", "建立法律援助组织"⟩
theorem rule_7c677d2a6b44_23 (e : Evidence) :
    review check_7c677d2a6b44_23 e = .complete ↔ fulfilled check_7c677d2a6b44_23 e :=
  complete_iff check_7c677d2a6b44_23 e
example : tests check_7c677d2a6b44_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二十三条（节选）　村民小组代行农村集体经济组织职能的，由村民小组会议依照有关法律的规定讨论决定属于村民小组集体所有的土地、企业和其他资产的经营管理以及公益事项的办理，所作决定以及实施情况应当及时向本村民小组的村民公布。
及时办理
-/
def check_390bd60ff713_23 : Rule := ⟨.time, "村民小组代行农村集体经济组织职能的，由村民小组会议依照有关法律的规定讨论决定属于村民小组集体所有的土地、企业和其他资产的经营管理以及公益事项的办理，所作决定以及实施情况", "及时", "向本村民小组的村民公布"⟩
theorem rule_390bd60ff713_23 (e : Evidence) :
    review check_390bd60ff713_23 e = .complete ↔ fulfilled check_390bd60ff713_23 e :=
  complete_iff check_390bd60ff713_23 e
example : tests check_390bd60ff713_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十六条（节选）　国家投资或者以国家投资为主的造林绿化项目，应当按照国家规定使用林木良种；
依指定依据办理
-/
def check_00d744c7fbe9_16 : Rule := ⟨.basis, "国家投资或者以国家投资为主的造林绿化项目，", "按照国家规定", "使用林木良种"⟩
theorem rule_00d744c7fbe9_16 (e : Evidence) :
    review check_00d744c7fbe9_16 e = .complete ↔ fulfilled check_00d744c7fbe9_16 e :=
  complete_iff check_00d744c7fbe9_16 e
example : tests check_00d744c7fbe9_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十条（节选）　确因突然发生的事件，临时要求举行集会、游行、示威的，必须立即书面报告主管机关并填写申请登记表。
立即办理
-/
def check_222e627e9f62_10 : Rule := ⟨.time, "确因突然发生的事件，临时要求举行集会、游行、示威的，", "立即", "书面报告主管机关并填写申请登记表"⟩
theorem rule_222e627e9f62_10 (e : Evidence) :
    review check_222e627e9f62_10 e = .complete ↔ fulfilled check_222e627e9f62_10 e :=
  complete_iff check_222e627e9f62_10 e
example : tests check_222e627e9f62_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十一条（节选）　学校发现未成年人辍学的，应当及时告知其父母或者其他监护人，
及时办理
-/
def check_fe8beeab724c_31 : Rule := ⟨.time, "学校发现未成年人辍学的，", "及时", "告知其父母或者其他监护人"⟩
theorem rule_fe8beeab724c_31 (e : Evidence) :
    review check_fe8beeab724c_31 e = .complete ↔ fulfilled check_fe8beeab724c_31 e :=
  complete_iff check_fe8beeab724c_31 e
example : tests check_fe8beeab724c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十二条（节选）　学校发现未成年人违纪、违法，有不良行为的，应当及时告知其父母或者其他监护人并提供有针对性的家庭教育指导和帮助。
及时办理
-/
def check_fe8beeab724c_32 : Rule := ⟨.time, "学校发现未成年人违纪、违法，有不良行为的，", "及时", "告知其父母或者其他监护人并提供有针对性的家庭教育指导和帮助"⟩
theorem rule_fe8beeab724c_32 (e : Evidence) :
    review check_fe8beeab724c_32 e = .complete ↔ fulfilled check_fe8beeab724c_32 e :=
  complete_iff check_fe8beeab724c_32 e
example : tests check_fe8beeab724c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十二条（节选）　公安机关接到报案后应当及时依法处理，
及时办理
-/
def check_fe8beeab724c_42 : Rule := ⟨.time, "公安机关接到报案后", "及时", "依法处理"⟩
theorem rule_fe8beeab724c_42 (e : Evidence) :
    review check_fe8beeab724c_42 e = .complete ↔ fulfilled check_fe8beeab724c_42 e :=
  complete_iff check_fe8beeab724c_42 e
example : tests check_fe8beeab724c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第三十六条（节选）　用人单位聘用外国人才，应当按照国家有关规定办理外国人来华工作许可。
依指定依据办理
-/
def check_496d2491ef89_36 : Rule := ⟨.basis, "用人单位聘用外国人才，", "按照国家有关规定", "办理外国人来华工作许可"⟩
theorem rule_496d2491ef89_36 (e : Evidence) :
    review check_496d2491ef89_36 e = .complete ↔ fulfilled check_496d2491ef89_36 e :=
  complete_iff check_496d2491ef89_36 e
example : tests check_496d2491ef89_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十八条（节选）　用人单位应当及时采取措施，
及时办理
-/
def check_3a48a7636af6_48 : Rule := ⟨.time, "用人单位", "及时", "采取措施"⟩
theorem rule_3a48a7636af6_48 (e : Evidence) :
    review check_3a48a7636af6_48 e = .complete ↔ fulfilled check_3a48a7636af6_48 e :=
  complete_iff check_3a48a7636af6_48 e
example : tests check_3a48a7636af6_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第三十一条（节选）　气象部门发布台风、暴雨等灾害性天气预警时，设置者应当及时对户外广告设施进行安全检查，
及时办理
-/
def check_48cf6f57df5d_31 : Rule := ⟨.time, "气象部门发布台风、暴雨等灾害性天气预警时，设置者", "及时", "对户外广告设施进行安全检查"⟩
theorem rule_48cf6f57df5d_31 (e : Evidence) :
    review check_48cf6f57df5d_31 e = .complete ↔ fulfilled check_48cf6f57df5d_31 e :=
  complete_iff check_48cf6f57df5d_31 e
example : tests check_48cf6f57df5d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十四条（节选）　设置和使用卫星电视广播地面接收设施接收境内卫星电视节目，应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_5d84512d94fc_14 : Rule := ⟨.basis, "设置和使用卫星电视广播地面接收设施接收境内卫星电视节目，", "按照国家有关规定", "办理审批手续"⟩
theorem rule_5d84512d94fc_14 (e : Evidence) :
    review check_5d84512d94fc_14 e = .complete ↔ fulfilled check_5d84512d94fc_14 e :=
  complete_iff check_5d84512d94fc_14 e
example : tests check_5d84512d94fc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十六条（节选）　从事卫星电视广播地面接收设施安装服务，应当按照国家有关规定向省广播电视行政部门申请取得安装服务许可，
依指定依据办理
-/
def check_5d84512d94fc_16 : Rule := ⟨.basis, "从事卫星电视广播地面接收设施安装服务，", "按照国家有关规定", "向省广播电视行政部门申请取得安装服务许可"⟩
theorem rule_5d84512d94fc_16 (e : Evidence) :
    review check_5d84512d94fc_16 e = .complete ↔ fulfilled check_5d84512d94fc_16 e :=
  complete_iff check_5d84512d94fc_16 e
example : tests check_5d84512d94fc_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十三条（节选）　发现非法信息侵入的，应当立即停止播放，
立即办理
-/
def check_5d84512d94fc_33 : Rule := ⟨.time, "发现非法信息侵入的，", "立即", "停止播放"⟩
theorem rule_5d84512d94fc_33 (e : Evidence) :
    review check_5d84512d94fc_33 e = .complete ↔ fulfilled check_5d84512d94fc_33 e :=
  complete_iff check_5d84512d94fc_33 e
example : tests check_5d84512d94fc_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十四条（节选）　广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位应当按照国家规定建立广告业务的登记、审核、档案管理制度，
依指定依据办理
-/
def check_5d84512d94fc_34 : Rule := ⟨.basis, "广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位", "按照国家规定", "建立广告业务的登记、审核、档案管理制度"⟩
theorem rule_5d84512d94fc_34 (e : Evidence) :
    review check_5d84512d94fc_34 e = .complete ↔ fulfilled check_5d84512d94fc_34 e :=
  complete_iff check_5d84512d94fc_34 e
example : tests check_5d84512d94fc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十八条（节选）　从事广播电视节目播放、传送业务的机构应当按照国家和省有关规定履行提供广播电视公共服务的职责和义务，
依指定依据办理
-/
def check_5d84512d94fc_38 : Rule := ⟨.basis, "从事广播电视节目播放、传送业务的机构", "按照国家和省有关规定", "履行提供广播电视公共服务的职责和义务"⟩
theorem rule_5d84512d94fc_38 (e : Evidence) :
    review check_5d84512d94fc_38 e = .complete ↔ fulfilled check_5d84512d94fc_38 e :=
  complete_iff check_5d84512d94fc_38 e
example : tests check_5d84512d94fc_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十五条（节选）　勘察设计承包人应当按照国家有关规定编制勘察设计文件，
依指定依据办理
-/
def check_1c8035c2d78a_15 : Rule := ⟨.basis, "勘察设计承包人", "按照国家有关规定", "编制勘察设计文件"⟩
theorem rule_1c8035c2d78a_15 (e : Evidence) :
    review check_1c8035c2d78a_15 e = .complete ↔ fulfilled check_1c8035c2d78a_15 e :=
  complete_iff check_1c8035c2d78a_15 e
example : tests check_1c8035c2d78a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十五条（节选）　省人民政府民政部门应当会同有关部门制定并公布志愿服务协议示范文本。
会同办理
-/
def check_1baaeea07f40_25 : Rule := ⟨.joint, "省人民政府民政部门", "会同有关部门", "制定并公布志愿服务协议示范文本"⟩
theorem rule_1baaeea07f40_25 (e : Evidence) :
    review check_1baaeea07f40_25 e = .complete ↔ fulfilled check_1baaeea07f40_25 e :=
  complete_iff check_1baaeea07f40_25 e
example : tests check_1baaeea07f40_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十七条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当及时将志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等相关信息录入国务院民政部门指定的志愿服务信息系统。
及时办理
-/
def check_1baaeea07f40_27 : Rule := ⟨.time, "志愿服务组织安排志愿者参与志愿服务活动，", "及时", "将志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等相关信息录入国务院民政部门指定的志愿服务信息系统"⟩
theorem rule_1baaeea07f40_27 (e : Evidence) :
    review check_1baaeea07f40_27 e = .complete ↔ fulfilled check_1baaeea07f40_27 e :=
  complete_iff check_1baaeea07f40_27 e
example : tests check_1baaeea07f40_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第九条（节选）　项目审批、核准部门应当及时将审批、核准确定的招标范围、招标方式、招标组织形式通报有关招标投标行政监督部门。
及时办理
-/
def check_1f012bf1d8d5_9 : Rule := ⟨.time, "项目审批、核准部门", "及时", "将审批、核准确定的招标范围、招标方式、招标组织形式通报有关招标投标行政监督部门"⟩
theorem rule_1f012bf1d8d5_9 (e : Evidence) :
    review check_1f012bf1d8d5_9 e = .complete ↔ fulfilled check_1f012bf1d8d5_9 e :=
  complete_iff check_1f012bf1d8d5_9 e
example : tests check_1f012bf1d8d5_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十四条（节选）　招标人应当及时向通过资格预审的申请人发出资格预审合格通知书，
及时办理
-/
def check_1f012bf1d8d5_24 : Rule := ⟨.time, "招标人", "及时", "向通过资格预审的申请人发出资格预审合格通知书"⟩
theorem rule_1f012bf1d8d5_24 (e : Evidence) :
    review check_1f012bf1d8d5_24 e = .complete ↔ fulfilled check_1f012bf1d8d5_24 e :=
  complete_iff check_1f012bf1d8d5_24 e
example : tests check_1f012bf1d8d5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十九条（节选）　因不可抗力或者异议、投诉处理等特殊情况，导致未能在招标文件规定的投标有效期内确定中标人的，招标人应当及时书面通知所有投标人延长投标有效期。
及时办理
-/
def check_1f012bf1d8d5_59 : Rule := ⟨.time, "因不可抗力或者异议、投诉处理等特殊情况，导致未能在招标文件规定的投标有效期内确定中标人的，招标人", "及时", "书面通知所有投标人延长投标有效期"⟩
theorem rule_1f012bf1d8d5_59 (e : Evidence) :
    review check_1f012bf1d8d5_59 e = .complete ↔ fulfilled check_1f012bf1d8d5_59 e :=
  complete_iff check_1f012bf1d8d5_59 e
example : tests check_1f012bf1d8d5_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
