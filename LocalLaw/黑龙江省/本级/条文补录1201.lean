import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十五条（节选）　经专利管理部门审查，证明当事人未构成专利违法的，应当及时解封或者返还暂扣物品，
及时办理
-/
def check_5798946539f6_25 : Rule := ⟨.time, "经专利管理部门审查，证明当事人未构成专利违法的，", "及时", "解封或者返还暂扣物品"⟩
theorem rule_5798946539f6_25 (e : Evidence) :
    review check_5798946539f6_25 e = .complete ↔ fulfilled check_5798946539f6_25 e :=
  complete_iff check_5798946539f6_25 e
example : tests check_5798946539f6_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十八条（节选）　乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即报告乡镇人民代表大会；
立即办理
-/
def check_a5e50f10c443_28 : Rule := ⟨.time, "乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "报告乡镇人民代表大会"⟩
theorem rule_a5e50f10c443_28 (e : Evidence) :
    review check_a5e50f10c443_28 e = .complete ↔ fulfilled check_a5e50f10c443_28 e :=
  complete_iff check_a5e50f10c443_28 e
example : tests check_a5e50f10c443_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十一条（节选）　设在地质公园内的火山地震、地质环境、环境保护等监测机构，应当定期向管委会通报有关地质公园的监测结果。
周期办理
-/
def check_c8471662bcb3_31 : Rule := ⟨.period, "设在地质公园内的火山地震、地质环境、环境保护等监测机构，", "定期", "向管委会通报有关地质公园的监测结果"⟩
theorem rule_c8471662bcb3_31 (e : Evidence) :
    review check_c8471662bcb3_31 e = .complete ↔ fulfilled check_c8471662bcb3_31 e :=
  complete_iff check_c8471662bcb3_31 e
example : tests check_c8471662bcb3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十九条（节选）　代表建议、批评和意见办理结束后，省人大人事委员会和省人民政府办公厅应当及时向有关代表征询对承办单位办理答复的意见。
及时办理
-/
def check_9ec88050963a_19 : Rule := ⟨.time, "代表建议、批评和意见办理结束后，省人大人事委员会和省人民政府办公厅", "及时", "向有关代表征询对承办单位办理答复的意见"⟩
theorem rule_9ec88050963a_19 (e : Evidence) :
    review check_9ec88050963a_19 e = .complete ↔ fulfilled check_9ec88050963a_19 e :=
  complete_iff check_9ec88050963a_19 e
example : tests check_9ec88050963a_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十条（节选）　省人民政府法制工作机构应当及时跟踪了解省人民政府各部门落实立法计划的情况，
及时办理
-/
def check_56ec4f7d4708_30 : Rule := ⟨.time, "省人民政府法制工作机构", "及时", "跟踪了解省人民政府各部门落实立法计划的情况"⟩
theorem rule_56ec4f7d4708_30 (e : Evidence) :
    review check_56ec4f7d4708_30 e = .complete ↔ fulfilled check_56ec4f7d4708_30 e :=
  complete_iff check_56ec4f7d4708_30 e
example : tests check_56ec4f7d4708_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十三条（节选）　省人大常委会任命的国家机关工作人员，应当按照有关规定进行宪法宣誓。
依指定依据办理
-/
def check_95416d903dba_23 : Rule := ⟨.basis, "省人大常委会任命的国家机关工作人员，", "按照有关规定", "进行宪法宣誓"⟩
theorem rule_95416d903dba_23 (e : Evidence) :
    review check_95416d903dba_23 e = .complete ↔ fulfilled check_95416d903dba_23 e :=
  complete_iff check_95416d903dba_23 e
example : tests check_95416d903dba_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_7e6495edd671_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_7e6495edd671_13 (e : Evidence) :
    review check_7e6495edd671_13 e = .complete ↔ fulfilled check_7e6495edd671_13 e :=
  complete_iff check_7e6495edd671_13 e
example : tests check_7e6495edd671_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十二条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_7e6495edd671_42 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_7e6495edd671_42 (e : Evidence) :
    review check_7e6495edd671_42 e = .complete ↔ fulfilled check_7e6495edd671_42 e :=
  complete_iff check_7e6495edd671_42 e
example : tests check_7e6495edd671_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十四条（节选）　有关的专门委员会的审议意见，应当及时印发会议。
及时办理
-/
def check_812790524f39_34 : Rule := ⟨.time, "有关的专门委员会的审议意见，", "及时", "印发会议"⟩
theorem rule_812790524f39_34 (e : Evidence) :
    review check_812790524f39_34 e = .complete ↔ fulfilled check_812790524f39_34 e :=
  complete_iff check_812790524f39_34 e
example : tests check_812790524f39_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第七条（节选）　遇有重大事项，经单位法定代表人或者主要负责人、工会委员会或者三分之一以上职工代表提议，应当及时召开职工代表大会会议。
及时办理
-/
def check_6093593b1cdf_7 : Rule := ⟨.time, "遇有重大事项，经单位法定代表人或者主要负责人、工会委员会或者三分之一以上职工代表提议，", "及时", "召开职工代表大会会议"⟩
theorem rule_6093593b1cdf_7 (e : Evidence) :
    review check_6093593b1cdf_7 e = .complete ↔ fulfilled check_6093593b1cdf_7 e :=
  complete_iff check_6093593b1cdf_7 e
example : tests check_6093593b1cdf_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十七条（节选）　省人民政府科学技术行政部门应当会同有关部门建立健全科研设施与仪器开放共享机制。
会同办理
-/
def check_d525f3e32ae3_37 : Rule := ⟨.joint, "省人民政府科学技术行政部门", "会同有关部门", "建立健全科研设施与仪器开放共享机制"⟩
theorem rule_d525f3e32ae3_37 (e : Evidence) :
    review check_d525f3e32ae3_37 e = .complete ↔ fulfilled check_d525f3e32ae3_37 e :=
  complete_iff check_d525f3e32ae3_37 e
example : tests check_d525f3e32ae3_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十一条（节选）　住宅物业建设工程质量保修期满后，需要对物业共用部位、共用设施设备进行维修、更新和改造的，应当按照国家有关规定申请使用维修资金。
依指定依据办理
-/
def check_e2ed5c52b1e0_61 : Rule := ⟨.basis, "住宅物业建设工程质量保修期满后，需要对物业共用部位、共用设施设备进行维修、更新和改造的，", "按照国家有关规定", "申请使用维修资金"⟩
theorem rule_e2ed5c52b1e0_61 (e : Evidence) :
    review check_e2ed5c52b1e0_61 e = .complete ↔ fulfilled check_e2ed5c52b1e0_61 e :=
  complete_iff check_e2ed5c52b1e0_61 e
example : tests check_e2ed5c52b1e0_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第二十条（节选）　学校应当按照国家规定组织学生定期进行体格健康检查，
依指定依据办理
-/
def check_bb38994544c2_20 : Rule := ⟨.basis, "学校", "按照国家规定", "组织学生定期进行体格健康检查"⟩
theorem rule_bb38994544c2_20 (e : Evidence) :
    review check_bb38994544c2_20 e = .complete ↔ fulfilled check_bb38994544c2_20 e :=
  complete_iff check_bb38994544c2_20 e
example : tests check_bb38994544c2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十八条（节选）　省科学技术行政部门应当会同人力资源和社会保障、教育、文化等部门制定科技成果评价的具体办法，
会同办理
-/
def check_579466a734db_28 : Rule := ⟨.joint, "省科学技术行政部门", "会同人力资源和社会保障、教育、文化等部门", "制定科技成果评价的具体办法"⟩
theorem rule_579466a734db_28 (e : Evidence) :
    review check_579466a734db_28 e = .complete ↔ fulfilled check_579466a734db_28 e :=
  complete_iff check_579466a734db_28 e
example : tests check_579466a734db_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十三条（节选）　应收账款的付款方应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_579466a734db_43 : Rule := ⟨.time, "应收账款的付款方", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_579466a734db_43 (e : Evidence) :
    review check_579466a734db_43 e = .complete ↔ fulfilled check_579466a734db_43 e :=
  complete_iff check_579466a734db_43 e
example : tests check_579466a734db_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十八条（节选）　县级以上人民政府旅游主管部门、行业组织应当会同有关部门建立旅游志愿服务体系，
会同办理
-/
def check_1d49744e4d96_48 : Rule := ⟨.joint, "县级以上人民政府旅游主管部门、行业组织", "会同有关部门", "建立旅游志愿服务体系"⟩
theorem rule_1d49744e4d96_48 (e : Evidence) :
    review check_1d49744e4d96_48 e = .complete ↔ fulfilled check_1d49744e4d96_48 e :=
  complete_iff check_1d49744e4d96_48 e
example : tests check_1d49744e4d96_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十五条（节选）　公共场所和特种行业的法定代表人、负责人、从业人员在经营过程中，发现治安违法行为或者涉嫌犯罪的行为、违禁物品和公安机关通报协查的人员或者物品的，应当立即向公安机关报告。
立即办理
-/
def check_864f6caba34a_15 : Rule := ⟨.time, "公共场所和特种行业的法定代表人、负责人、从业人员在经营过程中，发现治安违法行为或者涉嫌犯罪的行为、违禁物品和公安机关通报协查的人员或者物品的，", "立即", "向公安机关报告"⟩
theorem rule_864f6caba34a_15 (e : Evidence) :
    review check_864f6caba34a_15 e = .complete ↔ fulfilled check_864f6caba34a_15 e :=
  complete_iff check_864f6caba34a_15 e
example : tests check_864f6caba34a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十九条（节选）　内部审计机构或者人员对已办结的审计事项，应当按照国家档案管理规定建立审计档案。
依指定依据办理
-/
def check_b8a8b0246b34_29 : Rule := ⟨.basis, "内部审计机构或者人员对已办结的审计事项，", "按照国家档案管理规定", "建立审计档案"⟩
theorem rule_b8a8b0246b34_29 (e : Evidence) :
    review check_b8a8b0246b34_29 e = .complete ↔ fulfilled check_b8a8b0246b34_29 e :=
  complete_iff check_b8a8b0246b34_29 e
example : tests check_b8a8b0246b34_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十条（节选）　农村公路建设项目应当按照国家有关法律、法规和规定实行项目法人负责制度、招投标制度、工程监理制度、合同管理制度和工程质量终身负责制度。
依指定依据办理
-/
def check_9f51e910a6a9_10 : Rule := ⟨.basis, "农村公路建设项目", "按照国家有关法律、法规和规定", "实行项目法人负责制度、招投标制度、工程监理制度、合同管理制度和工程质量终身负责制度"⟩
theorem rule_9f51e910a6a9_10 (e : Evidence) :
    review check_9f51e910a6a9_10 e = .complete ↔ fulfilled check_9f51e910a6a9_10 e :=
  complete_iff check_9f51e910a6a9_10 e
example : tests check_9f51e910a6a9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十七条（节选）　县级人民政府应当每年至少组织一次农村公路桥涵安全检查，
逐年办理
-/
def check_9f51e910a6a9_27 : Rule := ⟨.period, "县级人民政府", "每年", "至少组织一次农村公路桥涵安全检查"⟩
theorem rule_9f51e910a6a9_27 (e : Evidence) :
    review check_9f51e910a6a9_27 e = .complete ↔ fulfilled check_9f51e910a6a9_27 e :=
  complete_iff check_9f51e910a6a9_27 e
example : tests check_9f51e910a6a9_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十九条（节选）　市、县人民政府应当按照国家和省的规定安排农村公路养护资金。
依指定依据办理
-/
def check_9f51e910a6a9_39 : Rule := ⟨.basis, "市、县人民政府", "按照国家和省的规定", "安排农村公路养护资金"⟩
theorem rule_9f51e910a6a9_39 (e : Evidence) :
    review check_9f51e910a6a9_39 e = .complete ↔ fulfilled check_9f51e910a6a9_39 e :=
  complete_iff check_9f51e910a6a9_39 e
example : tests check_9f51e910a6a9_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第二十二条（节选）　扶贫开发主管部门在履行监督管理职责时，被检查单位和个人应当如实说明情况，
如实提供
-/
def check_3fe91283670b_22 : Rule := ⟨.truthful, "扶贫开发主管部门在履行监督管理职责时，被检查单位和个人", "如实", "说明情况"⟩
theorem rule_3fe91283670b_22 (e : Evidence) :
    review check_3fe91283670b_22 e = .complete ↔ fulfilled check_3fe91283670b_22 e :=
  complete_iff check_3fe91283670b_22 e
example : tests check_3fe91283670b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十四条（节选）　对于集体资产中的资源性资产、经营性资产和非经营性资产，应当按照国家和省有关规定进行经营管理。
依指定依据办理
-/
def check_dfdb2f762c2a_24 : Rule := ⟨.basis, "对于集体资产中的资源性资产、经营性资产和非经营性资产，", "按照国家和省有关规定", "进行经营管理"⟩
theorem rule_dfdb2f762c2a_24 (e : Evidence) :
    review check_dfdb2f762c2a_24 e = .complete ↔ fulfilled check_dfdb2f762c2a_24 e :=
  complete_iff check_dfdb2f762c2a_24 e
example : tests check_dfdb2f762c2a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十九条（节选）　直接经营的，经营方案以及收益情况应当及时向本集体经济组织成员公开。
及时办理
-/
def check_dfdb2f762c2a_29 : Rule := ⟨.time, "直接经营的，经营方案以及收益情况", "及时", "向本集体经济组织成员公开"⟩
theorem rule_dfdb2f762c2a_29 (e : Evidence) :
    review check_dfdb2f762c2a_29 e = .complete ↔ fulfilled check_dfdb2f762c2a_29 e :=
  complete_iff check_dfdb2f762c2a_29 e
example : tests check_dfdb2f762c2a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第七条（节选）　价格主管部门受理申诉或者收到举报后，应当及时调查核实，
及时办理
-/
def check_5381e953ac77_7 : Rule := ⟨.time, "价格主管部门受理申诉或者收到举报后，", "及时", "调查核实"⟩
theorem rule_5381e953ac77_7 (e : Evidence) :
    review check_5381e953ac77_7 e = .complete ↔ fulfilled check_5381e953ac77_7 e :=
  complete_iff check_5381e953ac77_7 e
example : tests check_5381e953ac77_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第二十六条（节选）　采取查封、扣押措施后，有关单位在规定期限内履行义务的，人力资源和社会保障行政部门应当立即解除查封、扣押；
立即办理
-/
def check_87247e0a3ac6_26 : Rule := ⟨.time, "采取查封、扣押措施后，有关单位在规定期限内履行义务的，人力资源和社会保障行政部门", "立即", "解除查封、扣押"⟩
theorem rule_87247e0a3ac6_26 (e : Evidence) :
    review check_87247e0a3ac6_26 e = .complete ↔ fulfilled check_87247e0a3ac6_26 e :=
  complete_iff check_87247e0a3ac6_26 e
example : tests check_87247e0a3ac6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十四条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_187968d4aeae_14 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_187968d4aeae_14 (e : Evidence) :
    review check_187968d4aeae_14 e = .complete ↔ fulfilled check_187968d4aeae_14 e :=
  complete_iff check_187968d4aeae_14 e
example : tests check_187968d4aeae_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十六条（节选）　被检查的经营者、利害关系人和证明人应当如实提供有关资料或者情况。
如实提供
-/
def check_edfff2d48ad5_26 : Rule := ⟨.truthful, "被检查的经营者、利害关系人和证明人", "如实", "提供有关资料或者情况"⟩
theorem rule_edfff2d48ad5_26 (e : Evidence) :
    review check_edfff2d48ad5_26 e = .complete ↔ fulfilled check_edfff2d48ad5_26 e :=
  complete_iff check_edfff2d48ad5_26 e
example : tests check_edfff2d48ad5_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十条（节选）　居民用电户或者物业管理企业发现用电计量装置损坏、丢失或者发生故障，应当及时告知供电企业。
及时办理
-/
def check_ad98c66443ab_10 : Rule := ⟨.time, "居民用电户或者物业管理企业发现用电计量装置损坏、丢失或者发生故障，", "及时", "告知供电企业"⟩
theorem rule_ad98c66443ab_10 (e : Evidence) :
    review check_ad98c66443ab_10 e = .complete ↔ fulfilled check_ad98c66443ab_10 e :=
  complete_iff check_ad98c66443ab_10 e
example : tests check_ad98c66443ab_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十二条（节选）　供电企业应当按照国家规定向法定计量检定机构申请对用电计量装置进行检定，
依指定依据办理
-/
def check_ad98c66443ab_12 : Rule := ⟨.basis, "供电企业", "按照国家规定", "向法定计量检定机构申请对用电计量装置进行检定"⟩
theorem rule_ad98c66443ab_12 (e : Evidence) :
    review check_ad98c66443ab_12 e = .complete ↔ fulfilled check_ad98c66443ab_12 e :=
  complete_iff check_ad98c66443ab_12 e
example : tests check_ad98c66443ab_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十五条（节选）　机关、人民团体、企业事业组织、其他社会组织和公民，发现有关间谍行为、可疑装置等线索，应当及时通过12339举报电话、国家安全机关举报受理平台、信件等方式向国家安全机关进行举报，
及时办理
-/
def check_1f71c0aa5ab6_15 : Rule := ⟨.time, "机关、人民团体、企业事业组织、其他社会组织和公民，发现有关间谍行为、可疑装置等线索，", "及时", "通过12339举报电话、国家安全机关举报受理平台、信件等方式向国家安全机关进行举报"⟩
theorem rule_1f71c0aa5ab6_15 (e : Evidence) :
    review check_1f71c0aa5ab6_15 e = .complete ↔ fulfilled check_1f71c0aa5ab6_15 e :=
  complete_iff check_1f71c0aa5ab6_15 e
example : tests check_1f71c0aa5ab6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第二十七条（节选）　反间谍安全防范重点单位对涉密涉外等重要岗位人员，应当每年至少进行一次反间谍安全防范培训。
逐年办理
-/
def check_1f71c0aa5ab6_27 : Rule := ⟨.period, "反间谍安全防范重点单位对涉密涉外等重要岗位人员，", "每年", "至少进行一次反间谍安全防范培训"⟩
theorem rule_1f71c0aa5ab6_27 (e : Evidence) :
    review check_1f71c0aa5ab6_27 e = .complete ↔ fulfilled check_1f71c0aa5ab6_27 e :=
  complete_iff check_1f71c0aa5ab6_27 e
example : tests check_1f71c0aa5ab6_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十条（节选）　金融机构应当按照有关规定开展跨境贸易的人民币结算和资本项目外汇收入意愿结汇业务，
依指定依据办理
-/
def check_f25e31399f35_20 : Rule := ⟨.basis, "金融机构", "按照有关规定", "开展跨境贸易的人民币结算和资本项目外汇收入意愿结汇业务"⟩
theorem rule_f25e31399f35_20 (e : Evidence) :
    review check_f25e31399f35_20 e = .complete ↔ fulfilled check_f25e31399f35_20 e :=
  complete_iff check_f25e31399f35_20 e
example : tests check_f25e31399f35_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十八条（节选）　制定机关应当及时答复或者作出相关决定。
及时办理
-/
def check_f25e31399f35_58 : Rule := ⟨.time, "制定机关", "及时", "答复或者作出相关决定"⟩
theorem rule_f25e31399f35_58 (e : Evidence) :
    review check_f25e31399f35_58 e = .complete ↔ fulfilled check_f25e31399f35_58 e :=
  complete_iff check_f25e31399f35_58 e
example : tests check_f25e31399f35_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十条（节选）　开展尾矿充填、回填以及利用尾矿提取有价组分和生产建筑材料等尾矿综合利用单位和其他生产经营者，应当按照国家有关规定采取相应措施，
依指定依据办理
-/
def check_9e85cf7fb87a_20 : Rule := ⟨.basis, "开展尾矿充填、回填以及利用尾矿提取有价组分和生产建筑材料等尾矿综合利用单位和其他生产经营者，", "按照国家有关规定", "采取相应措施"⟩
theorem rule_9e85cf7fb87a_20 (e : Evidence) :
    review check_9e85cf7fb87a_20 e = .complete ↔ fulfilled check_9e85cf7fb87a_20 e :=
  complete_iff check_9e85cf7fb87a_20 e
example : tests check_9e85cf7fb87a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_84ad85b43a94_30 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_84ad85b43a94_30 (e : Evidence) :
    review check_84ad85b43a94_30 e = .complete ↔ fulfilled check_84ad85b43a94_30 e :=
  complete_iff check_84ad85b43a94_30 e
example : tests check_84ad85b43a94_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十八条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_84ad85b43a94_38 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_84ad85b43a94_38 (e : Evidence) :
    review check_84ad85b43a94_38 e = .complete ↔ fulfilled check_84ad85b43a94_38 e :=
  complete_iff check_84ad85b43a94_38 e
example : tests check_84ad85b43a94_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十五条（节选）　县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_84ad85b43a94_45 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_84ad85b43a94_45 (e : Evidence) :
    review check_84ad85b43a94_45 e = .complete ↔ fulfilled check_84ad85b43a94_45 e :=
  complete_iff check_84ad85b43a94_45 e
example : tests check_84ad85b43a94_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十六条（节选）　下级城乡规划主管部门应当每年向上一级城乡规划主管部门报告城乡规划行政许可核发和变更情况。
逐年办理
-/
def check_2f5df1a2147b_46 : Rule := ⟨.period, "下级城乡规划主管部门", "每年", "向上一级城乡规划主管部门报告城乡规划行政许可核发和变更情况"⟩
theorem rule_2f5df1a2147b_46 (e : Evidence) :
    review check_2f5df1a2147b_46 e = .complete ↔ fulfilled check_2f5df1a2147b_46 e :=
  complete_iff check_2f5df1a2147b_46 e
example : tests check_2f5df1a2147b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第二十八条（节选）　供热设施发生故障不能正常供热，需停热8小时以上的，热源单位和供热单位应当及时通知用户，
及时办理
-/
def check_4e963ceef32e_28 : Rule := ⟨.time, "供热设施发生故障不能正常供热，需停热8小时以上的，热源单位和供热单位", "及时", "通知用户"⟩
theorem rule_4e963ceef32e_28 (e : Evidence) :
    review check_4e963ceef32e_28 e = .complete ↔ fulfilled check_4e963ceef32e_28 e :=
  complete_iff check_4e963ceef32e_28 e
example : tests check_4e963ceef32e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十七条（节选）　停工场地应当及时整理并做必要覆盖；
及时办理
-/
def check_0de4efdd2590_17 : Rule := ⟨.time, "停工场地", "及时", "整理并做必要覆盖"⟩
theorem rule_0de4efdd2590_17 (e : Evidence) :
    review check_0de4efdd2590_17 e = .complete ↔ fulfilled check_0de4efdd2590_17 e :=
  complete_iff check_0de4efdd2590_17 e
example : tests check_0de4efdd2590_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十二条（节选）　城市园林绿化养护单位应当及时对道路两侧的树木和草坪进行维护和修剪，
及时办理
-/
def check_0de4efdd2590_22 : Rule := ⟨.time, "城市园林绿化养护单位", "及时", "对道路两侧的树木和草坪进行维护和修剪"⟩
theorem rule_0de4efdd2590_22 (e : Evidence) :
    review check_0de4efdd2590_22 e = .complete ↔ fulfilled check_0de4efdd2590_22 e :=
  complete_iff check_0de4efdd2590_22 e
example : tests check_0de4efdd2590_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十九条（节选）　车站、码头、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所应当免费对外开放。
免费办理
-/
def check_0de4efdd2590_29 : Rule := ⟨.free, "车站、码头、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所", "免费", "对外开放"⟩
theorem rule_0de4efdd2590_29 (e : Evidence) :
    review check_0de4efdd2590_29 e = .complete ↔ fulfilled check_0de4efdd2590_29 e :=
  complete_iff check_0de4efdd2590_29 e
example : tests check_0de4efdd2590_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十五条（节选）　工业企业及医疗、科研等单位产生的工业固体废物或者危险废物，应当按照环境保护法律、法规的有关规定管理和处置，
依指定依据办理
-/
def check_0de4efdd2590_35 : Rule := ⟨.basis, "工业企业及医疗、科研等单位产生的工业固体废物或者危险废物，", "按照环境保护法律、法规的有关规定", "管理和处置"⟩
theorem rule_0de4efdd2590_35 (e : Evidence) :
    review check_0de4efdd2590_35 e = .complete ↔ fulfilled check_0de4efdd2590_35 e :=
  complete_iff check_0de4efdd2590_35 e
example : tests check_0de4efdd2590_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十七条（节选）　居民委员会或者物业服务单位应当及时委托环境卫生专业单位，
及时办理
-/
def check_0de4efdd2590_37 : Rule := ⟨.time, "居民委员会或者物业服务单位", "及时", "委托环境卫生专业单位"⟩
theorem rule_0de4efdd2590_37 (e : Evidence) :
    review check_0de4efdd2590_37 e = .complete ↔ fulfilled check_0de4efdd2590_37 e :=
  complete_iff check_0de4efdd2590_37 e
example : tests check_0de4efdd2590_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十二条（节选）　建筑物、构筑物的管护单位或者使用人，应当及时清除因冰雪融化产生的冰溜。
及时办理
-/
def check_b7c3712e1ee0_12 : Rule := ⟨.time, "建筑物、构筑物的管护单位或者使用人，", "及时", "清除因冰雪融化产生的冰溜"⟩
theorem rule_b7c3712e1ee0_12 (e : Evidence) :
    review check_b7c3712e1ee0_12 e = .complete ↔ fulfilled check_b7c3712e1ee0_12 e :=
  complete_iff check_b7c3712e1ee0_12 e
example : tests check_b7c3712e1ee0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十九条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_0a5e361c8c30_39 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_0a5e361c8c30_39 (e : Evidence) :
    review check_0a5e361c8c30_39 e = .complete ↔ fulfilled check_0a5e361c8c30_39 e :=
  complete_iff check_0a5e361c8c30_39 e
example : tests check_0a5e361c8c30_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十三条（节选）　价格主管部门应当及时确定并公布油品质量升级后的车用成品油价格。
及时办理
-/
def check_97badc8bd6e7_43 : Rule := ⟨.time, "价格主管部门", "及时", "确定并公布油品质量升级后的车用成品油价格"⟩
theorem rule_97badc8bd6e7_43 (e : Evidence) :
    review check_97badc8bd6e7_43 e = .complete ↔ fulfilled check_97badc8bd6e7_43 e :=
  complete_iff check_97badc8bd6e7_43 e
example : tests check_97badc8bd6e7_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十八条（节选）　有关单位应当按照相关规定给予政策和资金支持。
依指定依据办理
-/
def check_5fdd8cd342ff_18 : Rule := ⟨.basis, "有关单位", "按照相关规定", "给予政策和资金支持"⟩
theorem rule_5fdd8cd342ff_18 (e : Evidence) :
    review check_5fdd8cd342ff_18 e = .complete ↔ fulfilled check_5fdd8cd342ff_18 e :=
  complete_iff check_5fdd8cd342ff_18 e
example : tests check_5fdd8cd342ff_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十三条（节选）　对属于有关行政管理部门调查处理的事项，应当及时转交有关部门处理。
及时办理
-/
def check_0256bb63654b_43 : Rule := ⟨.time, "对属于有关行政管理部门调查处理的事项，", "及时", "转交有关部门处理"⟩
theorem rule_0256bb63654b_43 (e : Evidence) :
    review check_0256bb63654b_43 e = .complete ↔ fulfilled check_0256bb63654b_43 e :=
  complete_iff check_0256bb63654b_43 e
example : tests check_0256bb63654b_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十二条（节选）　筹备设立宗教活动场所，应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_38e54e2cbd06_22 : Rule := ⟨.basis, "筹备设立宗教活动场所，", "按照国家有关规定", "办理审批手续"⟩
theorem rule_38e54e2cbd06_22 (e : Evidence) :
    review check_38e54e2cbd06_22 e = .complete ↔ fulfilled check_38e54e2cbd06_22 e :=
  complete_iff check_38e54e2cbd06_22 e
example : tests check_38e54e2cbd06_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第九条（节选）　上级人民防空主管部门应当定期对下级人民防空主管部门结合民用建筑修建防空地下室工作进行检查监督，
周期办理
-/
def check_93bd5f27463b_9 : Rule := ⟨.period, "上级人民防空主管部门", "定期", "对下级人民防空主管部门结合民用建筑修建防空地下室工作进行检查监督"⟩
theorem rule_93bd5f27463b_9 (e : Evidence) :
    review check_93bd5f27463b_9 e = .complete ↔ fulfilled check_93bd5f27463b_9 e :=
  complete_iff check_93bd5f27463b_9 e
example : tests check_93bd5f27463b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十七条（节选）　执法检查结束后，检查组应当及时提出执法检查报告，
及时办理
-/
def check_4c1bc09cc0a7_47 : Rule := ⟨.time, "执法检查结束后，检查组", "及时", "提出执法检查报告"⟩
theorem rule_4c1bc09cc0a7_47 (e : Evidence) :
    review check_4c1bc09cc0a7_47 e = .complete ↔ fulfilled check_4c1bc09cc0a7_47 e :=
  complete_iff check_4c1bc09cc0a7_47 e
example : tests check_4c1bc09cc0a7_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十条（节选）　本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院有关负责人员，一般应当当场口头答复询问。
当场办理
-/
def check_4c1bc09cc0a7_50 : Rule := ⟨.time, "本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院有关负责人员，一般", "当场", "口头答复询问"⟩
theorem rule_4c1bc09cc0a7_50 (e : Evidence) :
    review check_4c1bc09cc0a7_50 e = .complete ↔ fulfilled check_4c1bc09cc0a7_50 e :=
  complete_iff check_4c1bc09cc0a7_50 e
example : tests check_4c1bc09cc0a7_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十三条（节选）　常务委员会办公厅（室）应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_4c1bc09cc0a7_53 : Rule := ⟨.time, "常务委员会办公厅（室）", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_4c1bc09cc0a7_53 (e : Evidence) :
    review check_4c1bc09cc0a7_53 e = .complete ↔ fulfilled check_4c1bc09cc0a7_53 e :=
  complete_iff check_4c1bc09cc0a7_53 e
example : tests check_4c1bc09cc0a7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十四条（节选）　专题询问中提出的意见交由有关国家机关研究处理，有关国家机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_4c1bc09cc0a7_54 : Rule := ⟨.time, "专题询问中提出的意见交由有关国家机关研究处理，有关国家机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_4c1bc09cc0a7_54 (e : Evidence) :
    review check_4c1bc09cc0a7_54 e = .complete ↔ fulfilled check_4c1bc09cc0a7_54 e :=
  complete_iff check_4c1bc09cc0a7_54 e
example : tests check_4c1bc09cc0a7_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十二条（节选）　使用强制检定工作的计量仪器和人员，应当按照国家和省的有关规定进行计量检定和持证上岗。
依指定依据办理
-/
def check_7e0b5c96dda3_22 : Rule := ⟨.basis, "使用强制检定工作的计量仪器和人员，", "按照国家和省的有关规定", "进行计量检定和持证上岗"⟩
theorem rule_7e0b5c96dda3_22 (e : Evidence) :
    review check_7e0b5c96dda3_22 e = .complete ↔ fulfilled check_7e0b5c96dda3_22 e :=
  complete_iff check_7e0b5c96dda3_22 e
example : tests check_7e0b5c96dda3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十八条（节选）　从事采砂、取土的单位和个人应当及时将机具和设备运出，
及时办理
-/
def check_abb45b412ec9_28 : Rule := ⟨.time, "从事采砂、取土的单位和个人", "及时", "将机具和设备运出"⟩
theorem rule_abb45b412ec9_28 (e : Evidence) :
    review check_abb45b412ec9_28 e = .complete ↔ fulfilled check_abb45b412ec9_28 e :=
  complete_iff check_abb45b412ec9_28 e
example : tests check_abb45b412ec9_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十五条（节选）　突发事件发生后，应当立即启动应急预案，
立即办理
-/
def check_fce799a30c2e_25 : Rule := ⟨.time, "突发事件发生后，", "立即", "启动应急预案"⟩
theorem rule_fce799a30c2e_25 (e : Evidence) :
    review check_fce799a30c2e_25 e = .complete ↔ fulfilled check_fce799a30c2e_25 e :=
  complete_iff check_fce799a30c2e_25 e
example : tests check_fce799a30c2e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四十五条（节选）　建筑市场主体被列入严重失信主体名单的，应当按照国家和省有关规定对其实施惩戒措施，
依指定依据办理
-/
def check_ad3088d52116_45 : Rule := ⟨.basis, "建筑市场主体被列入严重失信主体名单的，", "按照国家和省有关规定", "对其实施惩戒措施"⟩
theorem rule_ad3088d52116_45 (e : Evidence) :
    review check_ad3088d52116_45 e = .complete ↔ fulfilled check_ad3088d52116_45 e :=
  complete_iff check_ad3088d52116_45 e
example : tests check_ad3088d52116_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三十四条（节选）　勘察、设计单位应当按照国家和省有关规定建立健全档案管理制度。
依指定依据办理
-/
def check_c2c080fa5a85_34 : Rule := ⟨.basis, "勘察、设计单位", "按照国家和省有关规定", "建立健全档案管理制度"⟩
theorem rule_c2c080fa5a85_34 (e : Evidence) :
    review check_c2c080fa5a85_34 e = .complete ↔ fulfilled check_c2c080fa5a85_34 e :=
  complete_iff check_c2c080fa5a85_34 e
example : tests check_c2c080fa5a85_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第四条（节选）　专业工程质量监督机构设立应当按照国家有关规定进行考核并向省建设行政主管部门备案。
依指定依据办理
-/
def check_751d72f078e2_4 : Rule := ⟨.basis, "专业工程质量监督机构设立", "按照国家有关规定", "进行考核并向省建设行政主管部门备案"⟩
theorem rule_751d72f078e2_4 (e : Evidence) :
    review check_751d72f078e2_4 e = .complete ↔ fulfilled check_751d72f078e2_4 e :=
  complete_iff check_751d72f078e2_4 e
example : tests check_751d72f078e2_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十条（节选）　建设工程质量检测单位对经检测不合格的检测项目应当立即通知委托检测的单位，
立即办理
-/
def check_751d72f078e2_20 : Rule := ⟨.time, "建设工程质量检测单位对经检测不合格的检测项目", "立即", "通知委托检测的单位"⟩
theorem rule_751d72f078e2_20 (e : Evidence) :
    review check_751d72f078e2_20 e = .complete ↔ fulfilled check_751d72f078e2_20 e :=
  complete_iff check_751d72f078e2_20 e
example : tests check_751d72f078e2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十二条（节选）　投资者按照规定提交书面承诺以及有关材料后，符合当场作出行政审批决定条件的，行政机关应当当场作出行政审批决定。
当场办理
-/
def check_bd7007b3b854_22 : Rule := ⟨.time, "投资者按照规定提交书面承诺以及有关材料后，符合当场作出行政审批决定条件的，行政机关", "当场", "作出行政审批决定"⟩
theorem rule_bd7007b3b854_22 (e : Evidence) :
    review check_bd7007b3b854_22 e = .complete ↔ fulfilled check_bd7007b3b854_22 e :=
  complete_iff check_bd7007b3b854_22 e
example : tests check_bd7007b3b854_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三十二条（节选）　县级以上行政执法机关、司法机关应当按照法律、行政法规和国家有关异地执法的规定开展执法活动，
依指定依据办理
-/
def check_bd7007b3b854_32 : Rule := ⟨.basis, "县级以上行政执法机关、司法机关", "按照法律、行政法规和国家有关异地执法的规定", "开展执法活动"⟩
theorem rule_bd7007b3b854_32 (e : Evidence) :
    review check_bd7007b3b854_32 e = .complete ↔ fulfilled check_bd7007b3b854_32 e :=
  complete_iff check_bd7007b3b854_32 e
example : tests check_bd7007b3b854_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第三十九条（节选）　纪检监察等有关部门应当及时调查并依法处理，
及时办理
-/
def check_48947e66ee34_39 : Rule := ⟨.time, "纪检监察等有关部门", "及时", "调查并依法处理"⟩
theorem rule_48947e66ee34_39 (e : Evidence) :
    review check_48947e66ee34_39 e = .complete ↔ fulfilled check_48947e66ee34_39 e :=
  complete_iff check_48947e66ee34_39 e
example : tests check_48947e66ee34_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第十八条（节选）　国家机关、事业单位、国有企业、公办高等学校，以及公共设施的使用者、管理者，应当按照国家和省有关规定落实支持数字基础设施建设的政策措施，
依指定依据办理
-/
def check_40d861e5aaf1_18 : Rule := ⟨.basis, "国家机关、事业单位、国有企业、公办高等学校，以及公共设施的使用者、管理者，", "按照国家和省有关规定", "落实支持数字基础设施建设的政策措施"⟩
theorem rule_40d861e5aaf1_18 (e : Evidence) :
    review check_40d861e5aaf1_18 e = .complete ↔ fulfilled check_40d861e5aaf1_18 e :=
  complete_iff check_40d861e5aaf1_18 e
example : tests check_40d861e5aaf1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十二条（节选）　发生突发事件时，应当及时启动应急预案，
及时办理
-/
def check_8e306630cda0_32 : Rule := ⟨.time, "发生突发事件时，", "及时", "启动应急预案"⟩
theorem rule_8e306630cda0_32 (e : Evidence) :
    review check_8e306630cda0_32 e = .complete ↔ fulfilled check_8e306630cda0_32 e :=
  complete_iff check_8e306630cda0_32 e
example : tests check_8e306630cda0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十三条（节选）　学校、幼儿园、托儿所在突发事件发生后，应当及时了解未成年人的心理状况，
及时办理
-/
def check_8e306630cda0_33 : Rule := ⟨.time, "学校、幼儿园、托儿所在突发事件发生后，", "及时", "了解未成年人的心理状况"⟩
theorem rule_8e306630cda0_33 (e : Evidence) :
    review check_8e306630cda0_33 e = .complete ↔ fulfilled check_8e306630cda0_33 e :=
  complete_iff check_8e306630cda0_33 e
example : tests check_8e306630cda0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十五条（节选）　各级林长应当按照有关规定开展巡查工作。
依指定依据办理
-/
def check_08e2b34a6958_15 : Rule := ⟨.basis, "各级林长", "按照有关规定", "开展巡查工作"⟩
theorem rule_08e2b34a6958_15 (e : Evidence) :
    review check_08e2b34a6958_15 e = .complete ↔ fulfilled check_08e2b34a6958_15 e :=
  complete_iff check_08e2b34a6958_15 e
example : tests check_08e2b34a6958_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十七条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整文件材料归档范围和档案保管期限，
及时办理
-/
def check_ed81c7c294a7_17 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整文件材料归档范围和档案保管期限"⟩
theorem rule_ed81c7c294a7_17 (e : Evidence) :
    review check_ed81c7c294a7_17 e = .complete ↔ fulfilled check_ed81c7c294a7_17 e :=
  complete_iff check_ed81c7c294a7_17 e
example : tests check_ed81c7c294a7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_ed81c7c294a7_24 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_ed81c7c294a7_24 (e : Evidence) :
    review check_ed81c7c294a7_24 e = .complete ↔ fulfilled check_ed81c7c294a7_24 e :=
  complete_iff check_ed81c7c294a7_24 e
example : tests check_ed81c7c294a7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十五条（节选）　因林木生长危及电线、电缆或者其他管线安全，产生森林火灾隐患的，其森林防火责任单位应当及时采取消除措施。
及时办理
-/
def check_ca5fde6b4452_25 : Rule := ⟨.time, "因林木生长危及电线、电缆或者其他管线安全，产生森林火灾隐患的，其森林防火责任单位", "及时", "采取消除措施"⟩
theorem rule_ca5fde6b4452_25 (e : Evidence) :
    review check_ca5fde6b4452_25 e = .complete ↔ fulfilled check_ca5fde6b4452_25 e :=
  complete_iff check_ca5fde6b4452_25 e
example : tests check_ca5fde6b4452_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十六条（节选）　森林火灾发生后，县级以上森林公安机关应当立即赶赴火场，
立即办理
-/
def check_ca5fde6b4452_36 : Rule := ⟨.time, "森林火灾发生后，县级以上森林公安机关", "立即", "赶赴火场"⟩
theorem rule_ca5fde6b4452_36 (e : Evidence) :
    review check_ca5fde6b4452_36 e = .complete ↔ fulfilled check_ca5fde6b4452_36 e :=
  complete_iff check_ca5fde6b4452_36 e
example : tests check_ca5fde6b4452_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第三十六条（节选）　民办学校在招生时，应当向社会公示学校的收费项目、收费标准等相关内容，
社会公开
-/
def check_22f965fc617c_36 : Rule := ⟨.publicNotice, "民办学校在招生时，", "向社会", "公示学校的收费项目、收费标准等相关内容"⟩
theorem rule_22f965fc617c_36 (e : Evidence) :
    review check_22f965fc617c_36 e = .complete ↔ fulfilled check_22f965fc617c_36 e :=
  complete_iff check_22f965fc617c_36 e
example : tests check_22f965fc617c_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十三条（节选）　新建、扩建民办学校，县级以上人民政府应当按照公益事业建设的有关规定给予优惠。
依指定依据办理
-/
def check_22f965fc617c_43 : Rule := ⟨.basis, "新建、扩建民办学校，县级以上人民政府", "按照公益事业建设的有关规定", "给予优惠"⟩
theorem rule_22f965fc617c_43 (e : Evidence) :
    review check_22f965fc617c_43 e = .complete ↔ fulfilled check_22f965fc617c_43 e :=
  complete_iff check_22f965fc617c_43 e
example : tests check_22f965fc617c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十九条（节选）　因自然灾害、事故灾难、公共卫生事件、社会安全事件造成包括民营经济组织在内的各类经济组织普遍性经营困难的，县级以上人民政府及有关部门应当及时制定针对性政策，
及时办理
-/
def check_ed5cd00fb3b2_59 : Rule := ⟨.time, "因自然灾害、事故灾难、公共卫生事件、社会安全事件造成包括民营经济组织在内的各类经济组织普遍性经营困难的，县级以上人民政府及有关部门", "及时", "制定针对性政策"⟩
theorem rule_ed5cd00fb3b2_59 (e : Evidence) :
    review check_ed5cd00fb3b2_59 e = .complete ↔ fulfilled check_ed5cd00fb3b2_59 e :=
  complete_iff check_ed5cd00fb3b2_59 e
example : tests check_ed5cd00fb3b2_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第十条（节选）　从事气候资源探测活动的单位，应当按照国家规定向省气象主管机构汇交气候资源探测资料，
依指定依据办理
-/
def check_3fdf289c8f88_10 : Rule := ⟨.basis, "从事气候资源探测活动的单位，", "按照国家规定", "向省气象主管机构汇交气候资源探测资料"⟩
theorem rule_3fdf289c8f88_10 (e : Evidence) :
    review check_3fdf289c8f88_10 e = .complete ↔ fulfilled check_3fdf289c8f88_10 e :=
  complete_iff check_3fdf289c8f88_10 e
example : tests check_3fdf289c8f88_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十八条（节选）　向本省行政区域内用户传播公众气象信息的互联网信息服务提供者，应当及时向受气象灾害影响区域的群体传播灾害性天气警报和气象灾害预警信号。
及时办理
-/
def check_c50aadf5543a_18 : Rule := ⟨.time, "向本省行政区域内用户传播公众气象信息的互联网信息服务提供者，", "及时", "向受气象灾害影响区域的群体传播灾害性天气警报和气象灾害预警信号"⟩
theorem rule_c50aadf5543a_18 (e : Evidence) :
    review check_c50aadf5543a_18 e = .complete ↔ fulfilled check_c50aadf5543a_18 e :=
  complete_iff check_c50aadf5543a_18 e
example : tests check_c50aadf5543a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十七条（节选）　各级人民政府和设立气象灾害预警信号播发设施的单位，在收到气象主管机构所属的气象台（站）发布的灾害性天气警报后，应当立即采取措施向本辖区公众广泛传播。
立即办理
-/
def check_4d08e0b01843_17 : Rule := ⟨.time, "各级人民政府和设立气象灾害预警信号播发设施的单位，在收到气象主管机构所属的气象台（站）发布的灾害性天气警报后，", "立即", "采取措施向本辖区公众广泛传播"⟩
theorem rule_4d08e0b01843_17 (e : Evidence) :
    review check_4d08e0b01843_17 e = .complete ↔ fulfilled check_4d08e0b01843_17 e :=
  complete_iff check_4d08e0b01843_17 e
example : tests check_4d08e0b01843_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十八条（节选）　水上搜救指挥中心接到险情报告后，应当立即组织救助，
立即办理
-/
def check_918676760e8d_18 : Rule := ⟨.time, "水上搜救指挥中心接到险情报告后，", "立即", "组织救助"⟩
theorem rule_918676760e8d_18 (e : Evidence) :
    review check_918676760e8d_18 e = .complete ↔ fulfilled check_918676760e8d_18 e :=
  complete_iff check_918676760e8d_18 e
example : tests check_918676760e8d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十一条（节选）　接到水上搜寻救助指令的单位、人员、船舶、浮动设施和航空器应当立即执行指令；
立即办理
-/
def check_918676760e8d_21 : Rule := ⟨.time, "接到水上搜寻救助指令的单位、人员、船舶、浮动设施和航空器", "立即", "执行指令"⟩
theorem rule_918676760e8d_21 (e : Evidence) :
    review check_918676760e8d_21 e = .complete ↔ fulfilled check_918676760e8d_21 e :=
  complete_iff check_918676760e8d_21 e
example : tests check_918676760e8d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十八条（节选）　搜寻救助行动结束后，负责指挥的水上搜救指挥中心应当及时对搜寻救助行动进行评估，
及时办理
-/
def check_918676760e8d_28 : Rule := ⟨.time, "搜寻救助行动结束后，负责指挥的水上搜救指挥中心", "及时", "对搜寻救助行动进行评估"⟩
theorem rule_918676760e8d_28 (e : Evidence) :
    review check_918676760e8d_28 e = .complete ↔ fulfilled check_918676760e8d_28 e :=
  complete_iff check_918676760e8d_28 e
example : tests check_918676760e8d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十一条（节选）　水上搜救指挥中心应当定期组织开展应对不同险情的水上搜寻救助训练和演习。
周期办理
-/
def check_918676760e8d_31 : Rule := ⟨.period, "水上搜救指挥中心", "定期", "组织开展应对不同险情的水上搜寻救助训练和演习"⟩
theorem rule_918676760e8d_31 (e : Evidence) :
    review check_918676760e8d_31 e = .complete ↔ fulfilled check_918676760e8d_31 e :=
  complete_iff check_918676760e8d_31 e
example : tests check_918676760e8d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十六条（节选）　生产建设活动结束后，应当及时回覆表土，
及时办理
-/
def check_6a7349b3b443_36 : Rule := ⟨.time, "生产建设活动结束后，", "及时", "回覆表土"⟩
theorem rule_6a7349b3b443_36 (e : Evidence) :
    review check_6a7349b3b443_36 e = .complete ↔ fulfilled check_6a7349b3b443_36 e :=
  complete_iff check_6a7349b3b443_36 e
example : tests check_6a7349b3b443_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第四十五条（节选）　县级以上水行政主管部门应当向社会公布举报方式，
社会公开
-/
def check_6a7349b3b443_45 : Rule := ⟨.publicNotice, "县级以上水行政主管部门", "向社会", "公布举报方式"⟩
theorem rule_6a7349b3b443_45 (e : Evidence) :
    review check_6a7349b3b443_45 e = .complete ↔ fulfilled check_6a7349b3b443_45 e :=
  complete_iff check_6a7349b3b443_45 e
example : tests check_6a7349b3b443_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十条（节选）　突发水污染事故应急处置工作结束后，履行统一领导职责的人民政府应当立即组织有关部门开展突发水污染事故调查，
立即办理
-/
def check_2c25f6946a96_40 : Rule := ⟨.time, "突发水污染事故应急处置工作结束后，履行统一领导职责的人民政府", "立即", "组织有关部门开展突发水污染事故调查"⟩
theorem rule_2c25f6946a96_40 (e : Evidence) :
    review check_2c25f6946a96_40 e = .complete ↔ fulfilled check_2c25f6946a96_40 e :=
  complete_iff check_2c25f6946a96_40 e
example : tests check_2c25f6946a96_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十八条（节选）　山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，县级以上人民政府水行政主管部门应当会同自然资源、交通运输等部门加强监测。
会同办理
-/
def check_e30c4a30459d_18 : Rule := ⟨.joint, "山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，县级以上人民政府水行政主管部门", "会同自然资源、交通运输等部门", "加强监测"⟩
theorem rule_e30c4a30459d_18 (e : Evidence) :
    review check_e30c4a30459d_18 e = .complete ↔ fulfilled check_e30c4a30459d_18 e :=
  complete_iff check_e30c4a30459d_18 e
example : tests check_e30c4a30459d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十六条（节选）　建设项目施工结束后，施工单位应当及时清理现场，
及时办理
-/
def check_e30c4a30459d_26 : Rule := ⟨.time, "建设项目施工结束后，施工单位", "及时", "清理现场"⟩
theorem rule_e30c4a30459d_26 (e : Evidence) :
    review check_e30c4a30459d_26 e = .complete ↔ fulfilled check_e30c4a30459d_26 e :=
  complete_iff check_e30c4a30459d_26 e
example : tests check_e30c4a30459d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二十四条（节选）　使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目，有关部门在批准立项前应当书面征求本级人民政府测绘地理信息主管部门的意见；
书面方式
-/
def check_e6885318f8d5_24 : Rule := ⟨.written, "使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目，有关部门在批准立项前", "书面", "征求本级人民政府测绘地理信息主管部门的意见"⟩
theorem rule_e6885318f8d5_24 (e : Evidence) :
    review check_e6885318f8d5_24 e = .complete ↔ fulfilled check_e6885318f8d5_24 e :=
  complete_iff check_e6885318f8d5_24 e
example : tests check_e6885318f8d5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十八条（节选）　在发生或者可能发生泄露、丢失的情况时，经营者应当立即采取补救措施。
立即办理
-/
def check_5f56872ff003_18 : Rule := ⟨.time, "在发生或者可能发生泄露、丢失的情况时，经营者", "立即", "采取补救措施"⟩
theorem rule_5f56872ff003_18 (e : Evidence) :
    review check_5f56872ff003_18 e = .complete ↔ fulfilled check_5f56872ff003_18 e :=
  complete_iff check_5f56872ff003_18 e
example : tests check_5f56872ff003_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十四条（节选）　机动车售出后主要部件出现安全性能故障的，销售者应当立即告知消费者，
立即办理
-/
def check_5f56872ff003_34 : Rule := ⟨.time, "机动车售出后主要部件出现安全性能故障的，销售者", "立即", "告知消费者"⟩
theorem rule_5f56872ff003_34 (e : Evidence) :
    review check_5f56872ff003_34 e = .complete ↔ fulfilled check_5f56872ff003_34 e :=
  complete_iff check_5f56872ff003_34 e
example : tests check_5f56872ff003_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十五条（节选）　街道办事处、居民委员会、村民委员会应当定期组织所属辖区内的单位和居民进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动，
周期办理
-/
def check_7ef417de5629_15 : Rule := ⟨.period, "街道办事处、居民委员会、村民委员会", "定期", "组织所属辖区内的单位和居民进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动"⟩
theorem rule_7ef417de5629_15 (e : Evidence) :
    review check_7ef417de5629_15 e = .complete ↔ fulfilled check_7ef417de5629_15 e :=
  complete_iff check_7ef417de5629_15 e
example : tests check_7ef417de5629_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十七条（节选）　在公路两侧建筑控制区内已建的电力线路杆塔，因国家和省另行规划和建设替代线路的，电力设施所有人或者其委托的管理人应当及时拆除原有电力线路杆塔。
及时办理
-/
def check_6609f2a8cf6b_17 : Rule := ⟨.time, "在公路两侧建筑控制区内已建的电力线路杆塔，因国家和省另行规划和建设替代线路的，电力设施所有人或者其委托的管理人", "及时", "拆除原有电力线路杆塔"⟩
theorem rule_6609f2a8cf6b_17 (e : Evidence) :
    review check_6609f2a8cf6b_17 e = .complete ↔ fulfilled check_6609f2a8cf6b_17 e :=
  complete_iff check_6609f2a8cf6b_17 e
example : tests check_6609f2a8cf6b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十一条（节选）　电力设施突发事件处置过程中，县级以上人民政府征用单位或者个人所有的交通工具、房屋、设施、设备的，使用后应当及时返还并支付补偿费用，
及时办理
-/
def check_6609f2a8cf6b_41 : Rule := ⟨.time, "电力设施突发事件处置过程中，县级以上人民政府征用单位或者个人所有的交通工具、房屋、设施、设备的，使用后", "及时", "返还并支付补偿费用"⟩
theorem rule_6609f2a8cf6b_41 (e : Evidence) :
    review check_6609f2a8cf6b_41 e = .complete ↔ fulfilled check_6609f2a8cf6b_41 e :=
  complete_iff check_6609f2a8cf6b_41 e
example : tests check_6609f2a8cf6b_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十六条（节选）　新建、改建、扩建城市道路，应当按照国家有关规定设置非机动车道。
依指定依据办理
-/
def check_687c4032369b_16 : Rule := ⟨.basis, "新建、改建、扩建城市道路，", "按照国家有关规定", "设置非机动车道"⟩
theorem rule_687c4032369b_16 (e : Evidence) :
    review check_687c4032369b_16 e = .complete ↔ fulfilled check_687c4032369b_16 e :=
  complete_iff check_687c4032369b_16 e
example : tests check_687c4032369b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十二条（节选）　气井测试放喷有毒有害气体时，应当及时采取处理措施，
及时办理
-/
def check_e1b3c5ba3ab0_22 : Rule := ⟨.time, "气井测试放喷有毒有害气体时，", "及时", "采取处理措施"⟩
theorem rule_e1b3c5ba3ab0_22 (e : Evidence) :
    review check_e1b3c5ba3ab0_22 e = .complete ↔ fulfilled check_e1b3c5ba3ab0_22 e :=
  complete_iff check_e1b3c5ba3ab0_22 e
example : tests check_e1b3c5ba3ab0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十七条（节选）　县级以上人民政府地质矿产主管部门应当定期对本行政区域内探矿权人、采矿权人履行法定义务的情况依法进行监督检查，
周期办理
-/
def check_0ec45ceee83f_37 : Rule := ⟨.period, "县级以上人民政府地质矿产主管部门", "定期", "对本行政区域内探矿权人、采矿权人履行法定义务的情况依法进行监督检查"⟩
theorem rule_0ec45ceee83f_37 (e : Evidence) :
    review check_0ec45ceee83f_37 e = .complete ↔ fulfilled check_0ec45ceee83f_37 e :=
  complete_iff check_0ec45ceee83f_37 e
example : tests check_0ec45ceee83f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十八条（节选）　探矿权人、采矿权人应当按照有关规定向当地地质矿产主管部门提交矿产资源勘查和开发利用情况年度报告，
依指定依据办理
-/
def check_0ec45ceee83f_38 : Rule := ⟨.basis, "探矿权人、采矿权人", "按照有关规定", "向当地地质矿产主管部门提交矿产资源勘查和开发利用情况年度报告"⟩
theorem rule_0ec45ceee83f_38 (e : Evidence) :
    review check_0ec45ceee83f_38 e = .complete ↔ fulfilled check_0ec45ceee83f_38 e :=
  complete_iff check_0ec45ceee83f_38 e
example : tests check_0ec45ceee83f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十七条（节选）　调解组织和调解人员对不适宜调解，或者调解不成的纠纷，应当及时告知当事人依法向有关行政机关申请处理、向仲裁机构申请仲裁或者向人民法院起诉。
及时办理
-/
def check_982cf178c284_37 : Rule := ⟨.time, "调解组织和调解人员对不适宜调解，或者调解不成的纠纷，", "及时", "告知当事人依法向有关行政机关申请处理、向仲裁机构申请仲裁或者向人民法院起诉"⟩
theorem rule_982cf178c284_37 (e : Evidence) :
    review check_982cf178c284_37 e = .complete ↔ fulfilled check_982cf178c284_37 e :=
  complete_iff check_982cf178c284_37 e
example : tests check_982cf178c284_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第二十一条（节选）　文化、科技和农业等有关部门应当每年根据农民需要，
逐年办理
-/
def check_5fb3084b58f7_21 : Rule := ⟨.period, "文化、科技和农业等有关部门", "每年", "根据农民需要"⟩
theorem rule_5fb3084b58f7_21 (e : Evidence) :
    review check_5fb3084b58f7_21 e = .complete ↔ fulfilled check_5fb3084b58f7_21 e :=
  complete_iff check_5fb3084b58f7_21 e
example : tests check_5fb3084b58f7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第二十九条（节选）　各级领导干部应当每年参加一次以上的现代科技知识、科学思想和科学方法的科普学习讲座。
逐年办理
-/
def check_5fb3084b58f7_29 : Rule := ⟨.period, "各级领导干部", "每年", "参加一次以上的现代科技知识、科学思想和科学方法的科普学习讲座"⟩
theorem rule_5fb3084b58f7_29 (e : Evidence) :
    review check_5fb3084b58f7_29 e = .complete ↔ fulfilled check_5fb3084b58f7_29 e :=
  complete_iff check_5fb3084b58f7_29 e
example : tests check_5fb3084b58f7_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十一条（节选）　科技活动周期间及重大科普宣传日应当免费向社会开放；
免费办理
-/
def check_5fb3084b58f7_41 : Rule := ⟨.free, "科技活动周期间及重大科普宣传日", "免费", "向社会开放"⟩
theorem rule_5fb3084b58f7_41 (e : Evidence) :
    review check_5fb3084b58f7_41 e = .complete ↔ fulfilled check_5fb3084b58f7_41 e :=
  complete_iff check_5fb3084b58f7_41 e
example : tests check_5fb3084b58f7_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第二十九条（节选）　地方政府粮食储备管理应当按照有关规定实行储备与商业性经营业务分开。
依指定依据办理
-/
def check_7a7488f3677f_29 : Rule := ⟨.basis, "地方政府粮食储备管理", "按照有关规定", "实行储备与商业性经营业务分开"⟩
theorem rule_7a7488f3677f_29 (e : Evidence) :
    review check_7a7488f3677f_29 e = .complete ↔ fulfilled check_7a7488f3677f_29 e :=
  complete_iff check_7a7488f3677f_29 e
example : tests check_7a7488f3677f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第三十八条（节选）　从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，应当按照国家有关规定建立粮食经营台账，
依指定依据办理
-/
def check_7a7488f3677f_38 : Rule := ⟨.basis, "从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，", "按照国家有关规定", "建立粮食经营台账"⟩
theorem rule_7a7488f3677f_38 (e : Evidence) :
    review check_7a7488f3677f_38 e = .complete ↔ fulfilled check_7a7488f3677f_38 e :=
  complete_iff check_7a7488f3677f_38 e
example : tests check_7a7488f3677f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第二十条（节选）　村（居）民委员会（社区）和老年人组织发现对老年人实施家庭暴力的，应当及时向公安机关报案，
及时办理
-/
def check_73a0691bbe17_20 : Rule := ⟨.time, "村（居）民委员会（社区）和老年人组织发现对老年人实施家庭暴力的，", "及时", "向公安机关报案"⟩
theorem rule_73a0691bbe17_20 (e : Evidence) :
    review check_73a0691bbe17_20 e = .complete ↔ fulfilled check_73a0691bbe17_20 e :=
  complete_iff check_73a0691bbe17_20 e
example : tests check_73a0691bbe17_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第二十九条（节选）　耕地使用者应当及时捡拾其在农业生产过程中使用后的废旧非降解地膜，
及时办理
-/
def check_cb770fcd9e39_29 : Rule := ⟨.time, "耕地使用者", "及时", "捡拾其在农业生产过程中使用后的废旧非降解地膜"⟩
theorem rule_cb770fcd9e39_29 (e : Evidence) :
    review check_cb770fcd9e39_29 e = .complete ↔ fulfilled check_cb770fcd9e39_29 e :=
  complete_iff check_cb770fcd9e39_29 e
example : tests check_cb770fcd9e39_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三十条（节选）　县级以上生态环境行政主管部门应当会同农业农村、水行政主管部门对农田灌溉用水水质进行监测和监督检查，
会同办理
-/
def check_cb770fcd9e39_30 : Rule := ⟨.joint, "县级以上生态环境行政主管部门", "会同农业农村、水行政主管部门", "对农田灌溉用水水质进行监测和监督检查"⟩
theorem rule_cb770fcd9e39_30 (e : Evidence) :
    review check_cb770fcd9e39_30 e = .complete ↔ fulfilled check_cb770fcd9e39_30 e :=
  complete_iff check_cb770fcd9e39_30 e
example : tests check_cb770fcd9e39_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十二条（节选）　航行船舶在枯水期应当及时了解航道水深。
及时办理
-/
def check_05babb19b552_22 : Rule := ⟨.time, "航行船舶在枯水期", "及时", "了解航道水深"⟩
theorem rule_05babb19b552_22 (e : Evidence) :
    review check_05babb19b552_22 e = .complete ↔ fulfilled check_05babb19b552_22 e :=
  complete_iff check_05babb19b552_22 e
example : tests check_05babb19b552_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十五条（节选）　有关单位和个人应当如实反映情况，
如实提供
-/
def check_05babb19b552_25 : Rule := ⟨.truthful, "有关单位和个人", "如实", "反映情况"⟩
theorem rule_05babb19b552_25 (e : Evidence) :
    review check_05babb19b552_25 e = .complete ↔ fulfilled check_05babb19b552_25 e :=
  complete_iff check_05babb19b552_25 e
example : tests check_05babb19b552_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第七条（节选）　接到举报后应当及时调查处理，
及时办理
-/
def check_98188cfec13d_7 : Rule := ⟨.time, "接到举报后", "及时", "调查处理"⟩
theorem rule_98188cfec13d_7 (e : Evidence) :
    review check_98188cfec13d_7 e = .complete ↔ fulfilled check_98188cfec13d_7 e :=
  complete_iff check_98188cfec13d_7 e
example : tests check_98188cfec13d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十八条（节选）　发现领导干部违法违规干预行政执法活动的行为，行政执法人员和当事人应当及时向监察机关报告，
及时办理
-/
def check_ab04127999c6_38 : Rule := ⟨.time, "发现领导干部违法违规干预行政执法活动的行为，行政执法人员和当事人", "及时", "向监察机关报告"⟩
theorem rule_ab04127999c6_38 (e : Evidence) :
    review check_ab04127999c6_38 e = .complete ↔ fulfilled check_ab04127999c6_38 e :=
  complete_iff check_ab04127999c6_38 e
example : tests check_ab04127999c6_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十七条（节选）　调解组织应当按照国家有关规定配备专职调解员。
依指定依据办理
-/
def check_018ffe94b876_37 : Rule := ⟨.basis, "调解组织", "按照国家有关规定", "配备专职调解员"⟩
theorem rule_018ffe94b876_37 (e : Evidence) :
    review check_018ffe94b876_37 e = .complete ↔ fulfilled check_018ffe94b876_37 e :=
  complete_iff check_018ffe94b876_37 e
example : tests check_018ffe94b876_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十三条（节选）　调解员发现矛盾纠纷，应当及时劝导当事人调解解决，
及时办理
-/
def check_018ffe94b876_43 : Rule := ⟨.time, "调解员发现矛盾纠纷，", "及时", "劝导当事人调解解决"⟩
theorem rule_018ffe94b876_43 (e : Evidence) :
    review check_018ffe94b876_43 e = .complete ↔ fulfilled check_018ffe94b876_43 e :=
  complete_iff check_018ffe94b876_43 e
example : tests check_018ffe94b876_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十四条（节选）　采用口头形式的，调解员应当如实记录调解内容。
如实提供
-/
def check_018ffe94b876_54 : Rule := ⟨.truthful, "采用口头形式的，调解员", "如实", "记录调解内容"⟩
theorem rule_018ffe94b876_54 (e : Evidence) :
    review check_018ffe94b876_54 e = .complete ↔ fulfilled check_018ffe94b876_54 e :=
  complete_iff check_018ffe94b876_54 e
example : tests check_018ffe94b876_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十三条（节选）　任何组织或者个人发现非法越界人员，应当及时向所在地公安机关、移民管理机构或者解放军边防部队报告，
及时办理
-/
def check_745591c921d2_13 : Rule := ⟨.time, "任何组织或者个人发现非法越界人员，", "及时", "向所在地公安机关、移民管理机构或者解放军边防部队报告"⟩
theorem rule_745591c921d2_13 (e : Evidence) :
    review check_745591c921d2_13 e = .complete ↔ fulfilled check_745591c921d2_13 e :=
  complete_iff check_745591c921d2_13 e
example : tests check_745591c921d2_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十七条（节选）　公安机关交通管理部门发现已经投入使用的道路存在交通事故频发路段或者其他交通安全隐患的，应当及时报告当地人民政府或者通知道路养护部门、管理部门，
及时办理
-/
def check_d3f68cd1e21b_47 : Rule := ⟨.time, "公安机关交通管理部门发现已经投入使用的道路存在交通事故频发路段或者其他交通安全隐患的，", "及时", "报告当地人民政府或者通知道路养护部门、管理部门"⟩
theorem rule_d3f68cd1e21b_47 (e : Evidence) :
    review check_d3f68cd1e21b_47 e = .complete ↔ fulfilled check_d3f68cd1e21b_47 e :=
  complete_iff check_d3f68cd1e21b_47 e
example : tests check_d3f68cd1e21b_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零六条（节选）　车辆驾驶人、乘车人、行人遇有交通事故受伤人员，应当及时报告医疗急救单位和公安机关交通管理部门，
及时办理
-/
def check_d3f68cd1e21b_106 : Rule := ⟨.time, "车辆驾驶人、乘车人、行人遇有交通事故受伤人员，", "及时", "报告医疗急救单位和公安机关交通管理部门"⟩
theorem rule_d3f68cd1e21b_106 (e : Evidence) :
    review check_d3f68cd1e21b_106 e = .complete ↔ fulfilled check_d3f68cd1e21b_106 e :=
  complete_iff check_d3f68cd1e21b_106 e
example : tests check_d3f68cd1e21b_106 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十条（节选）　交通警察对交通违法行为人当场作出行政处罚决定的，应当立即发还驾驶证、行驶证等证件，
立即办理
-/
def check_d3f68cd1e21b_120 : Rule := ⟨.time, "交通警察对交通违法行为人当场作出行政处罚决定的，", "立即", "发还驾驶证、行驶证等证件"⟩
theorem rule_d3f68cd1e21b_120 (e : Evidence) :
    review check_d3f68cd1e21b_120 e = .complete ↔ fulfilled check_d3f68cd1e21b_120 e :=
  complete_iff check_d3f68cd1e21b_120 e
example : tests check_d3f68cd1e21b_120 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十九条（节选）　公安机关交通管理部门进行执法监督检查时，对发现的违法执法行为应当立即给予纠正，
立即办理
-/
def check_d3f68cd1e21b_129 : Rule := ⟨.time, "公安机关交通管理部门进行执法监督检查时，对发现的违法执法行为", "立即", "给予纠正"⟩
theorem rule_d3f68cd1e21b_129 (e : Evidence) :
    review check_d3f68cd1e21b_129 e = .complete ↔ fulfilled check_d3f68cd1e21b_129 e :=
  complete_iff check_d3f68cd1e21b_129 e
example : tests check_d3f68cd1e21b_129 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五十八条（节选）　道路运输经营者应当按照有关规定建立或者接入卫星定位系统监控平台，
依指定依据办理
-/
def check_12453068b92d_58 : Rule := ⟨.basis, "道路运输经营者", "按照有关规定", "建立或者接入卫星定位系统监控平台"⟩
theorem rule_12453068b92d_58 (e : Evidence) :
    review check_12453068b92d_58 e = .complete ↔ fulfilled check_12453068b92d_58 e :=
  complete_iff check_12453068b92d_58 e
example : tests check_12453068b92d_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二十五条（节选）　邮政业务代办单位、住宅区或者单位收发室的工作人员应当及时传递邮件，
及时办理
-/
def check_1189bf0ba1b8_25 : Rule := ⟨.time, "邮政业务代办单位、住宅区或者单位收发室的工作人员", "及时", "传递邮件"⟩
theorem rule_1189bf0ba1b8_25 (e : Evidence) :
    review check_1189bf0ba1b8_25 e = .complete ↔ fulfilled check_1189bf0ba1b8_25 e :=
  complete_iff check_1189bf0ba1b8_25 e
example : tests check_1189bf0ba1b8_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十七条（节选）　为保障邮政普遍服务和特殊服务补贴资金的正常使用，邮政管理机构应当按照国家规定加强对邮政企业使用邮政普遍服务、特殊服务补贴资金的监管。
依指定依据办理
-/
def check_1189bf0ba1b8_47 : Rule := ⟨.basis, "为保障邮政普遍服务和特殊服务补贴资金的正常使用，邮政管理机构", "按照国家规定", "加强对邮政企业使用邮政普遍服务、特殊服务补贴资金的监管"⟩
theorem rule_1189bf0ba1b8_47 (e : Evidence) :
    review check_1189bf0ba1b8_47 e = .complete ↔ fulfilled check_1189bf0ba1b8_47 e :=
  complete_iff check_1189bf0ba1b8_47 e
example : tests check_1189bf0ba1b8_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十九条（节选）　县级以上林业或者其他有关行政主管部门，应当定期对管辖区域内土地的沙化程度和发展趋势进行监测，
周期办理
-/
def check_f772b2d3d01d_19 : Rule := ⟨.period, "县级以上林业或者其他有关行政主管部门，", "定期", "对管辖区域内土地的沙化程度和发展趋势进行监测"⟩
theorem rule_f772b2d3d01d_19 (e : Evidence) :
    review check_f772b2d3d01d_19 e = .complete ↔ fulfilled check_f772b2d3d01d_19 e :=
  complete_iff check_f772b2d3d01d_19 e
example : tests check_f772b2d3d01d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十一条（节选）　核电站、油田、水库、大型矿山、石油化工、特大桥梁、发射塔、地铁等重大建设工程的建设单位，应当按照国家规定建设专用地震监测台网或者设置强震动监测设施。
依指定依据办理
-/
def check_8120980145dc_11 : Rule := ⟨.basis, "核电站、油田、水库、大型矿山、石油化工、特大桥梁、发射塔、地铁等重大建设工程的建设单位，", "按照国家规定", "建设专用地震监测台网或者设置强震动监测设施"⟩
theorem rule_8120980145dc_11 (e : Evidence) :
    review check_8120980145dc_11 e = .complete ↔ fulfilled check_8120980145dc_11 e :=
  complete_iff check_8120980145dc_11 e
example : tests check_8120980145dc_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十六条（节选）　记录员应当如实记录和保守秘密。
如实提供
-/
def check_13379cd1c1cf_16 : Rule := ⟨.truthful, "记录员", "如实", "记录和保守秘密"⟩
theorem rule_13379cd1c1cf_16 (e : Evidence) :
    review check_13379cd1c1cf_16 e = .complete ↔ fulfilled check_13379cd1c1cf_16 e :=
  complete_iff check_13379cd1c1cf_16 e
example : tests check_13379cd1c1cf_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十九条（节选）　职工一方和用人单位一般应当每年就职工年度工资水平、年度工资调整办法等通过平等协商，
逐年办理
-/
def check_13379cd1c1cf_19 : Rule := ⟨.period, "职工一方和用人单位一般", "每年", "就职工年度工资水平、年度工资调整办法等通过平等协商"⟩
theorem rule_13379cd1c1cf_19 (e : Evidence) :
    review check_13379cd1c1cf_19 e = .complete ↔ fulfilled check_13379cd1c1cf_19 e :=
  complete_iff check_13379cd1c1cf_19 e
example : tests check_13379cd1c1cf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十七条（节选）　县级以上人民政府文化主管部门应当会同有关部门制定濒临消失的代表性项目抢救保护方案，
会同办理
-/
def check_6ca64c738f2d_27 : Rule := ⟨.joint, "县级以上人民政府文化主管部门", "会同有关部门", "制定濒临消失的代表性项目抢救保护方案"⟩
theorem rule_6ca64c738f2d_27 (e : Evidence) :
    review check_6ca64c738f2d_27 e = .complete ↔ fulfilled check_6ca64c738f2d_27 e :=
  complete_iff check_6ca64c738f2d_27 e
example : tests check_6ca64c738f2d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第四十一条（节选）　省人民代表大会常务委员会和革命老区所在地的市（地）、县（市、区）人民代表大会常务委员会（工委），应当定期听取和审议本级人民政府（行署）促进革命老区振兴发展的专项工作报告。
周期办理
-/
def check_1c689c164d0a_41 : Rule := ⟨.period, "省人民代表大会常务委员会和革命老区所在地的市（地）、县（市、区）人民代表大会常务委员会（工委），", "定期", "听取和审议本级人民政府（行署）促进革命老区振兴发展的专项工作报告"⟩
theorem rule_1c689c164d0a_41 (e : Evidence) :
    review check_1c689c164d0a_41 e = .complete ↔ fulfilled check_1c689c164d0a_41 e :=
  complete_iff check_1c689c164d0a_41 e
example : tests check_1c689c164d0a_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第九条（节选）　各级人民政府、使用财政资金的部门和单位应当及时在本级人民政府预算决算公开统一平台上公开预算决算等信息。
及时办理
-/
def check_8cc466d56f62_9 : Rule := ⟨.time, "各级人民政府、使用财政资金的部门和单位", "及时", "在本级人民政府预算决算公开统一平台上公开预算决算等信息"⟩
theorem rule_8cc466d56f62_9 (e : Evidence) :
    review check_8cc466d56f62_9 e = .complete ↔ fulfilled check_8cc466d56f62_9 e :=
  complete_iff check_8cc466d56f62_9 e
example : tests check_8cc466d56f62_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十二条（节选）　县级以上人民政府财政部门编制本级预算，应当及时向本级人民代表大会常务委员会预算审查监督工作机构通报本年度预算执行情况和下一年度预算编制情况，
及时办理
-/
def check_8cc466d56f62_12 : Rule := ⟨.time, "县级以上人民政府财政部门编制本级预算，", "及时", "向本级人民代表大会常务委员会预算审查监督工作机构通报本年度预算执行情况和下一年度预算编制情况"⟩
theorem rule_8cc466d56f62_12 (e : Evidence) :
    review check_8cc466d56f62_12 e = .complete ↔ fulfilled check_8cc466d56f62_12 e :=
  complete_iff check_8cc466d56f62_12 e
example : tests check_8cc466d56f62_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四十条（节选）　食品生产者暂时停止生产活动两个月以上的，在复产前应当如实向设区的市级或者县级人民政府市场监督管理部门报告准备复产的情况；
如实提供
-/
def check_0060519ef94d_40 : Rule := ⟨.truthful, "食品生产者暂时停止生产活动两个月以上的，在复产前", "如实", "向设区的市级或者县级人民政府市场监督管理部门报告准备复产的情况"⟩
theorem rule_0060519ef94d_40 (e : Evidence) :
    review check_0060519ef94d_40 e = .complete ↔ fulfilled check_0060519ef94d_40 e :=
  complete_iff check_0060519ef94d_40 e
example : tests check_0060519ef94d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十四条（节选）　高速公路管理机构、高速公路经营企业应当及时修剪影响交通安全和遮挡公路标志的树木。
及时办理
-/
def check_41a05fc83c29_14 : Rule := ⟨.time, "高速公路管理机构、高速公路经营企业", "及时", "修剪影响交通安全和遮挡公路标志的树木"⟩
theorem rule_41a05fc83c29_14 (e : Evidence) :
    review check_41a05fc83c29_14 e = .complete ↔ fulfilled check_41a05fc83c29_14 e :=
  complete_iff check_41a05fc83c29_14 e
example : tests check_41a05fc83c29_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十九条（节选）　对已建成的高速公路的标志、标线，公安机关交通管理部门根据道路交通安全需要提出变更的，高速公路管理机构、高速公路经营企业应当及时予以变更。
及时办理
-/
def check_41a05fc83c29_39 : Rule := ⟨.time, "对已建成的高速公路的标志、标线，公安机关交通管理部门根据道路交通安全需要提出变更的，高速公路管理机构、高速公路经营企业", "及时", "予以变更"⟩
theorem rule_41a05fc83c29_39 (e : Evidence) :
    review check_41a05fc83c29_39 e = .complete ↔ fulfilled check_41a05fc83c29_39 e :=
  complete_iff check_41a05fc83c29_39 e
example : tests check_41a05fc83c29_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十二条（节选）　因高速公路严重损毁、自然灾害、恶劣气象条件或者重大交通事故、道路施工作业、突发事件等严重影响行车安全的，高速公路管理机构、高速公路经营企业和公安机关交通管理部门应当及时互相通报情况，
及时办理
-/
def check_41a05fc83c29_42 : Rule := ⟨.time, "因高速公路严重损毁、自然灾害、恶劣气象条件或者重大交通事故、道路施工作业、突发事件等严重影响行车安全的，高速公路管理机构、高速公路经营企业和公安机关交通管理部门", "及时", "互相通报情况"⟩
theorem rule_41a05fc83c29_42 (e : Evidence) :
    review check_41a05fc83c29_42 e = .complete ↔ fulfilled check_41a05fc83c29_42 e :=
  complete_iff check_41a05fc83c29_42 e
example : tests check_41a05fc83c29_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十七条（节选）　驾驶车辆故意堵塞收费道口的，高速公路管理机构、高速公路经营企业应当及时将车辆拖移，
及时办理
-/
def check_41a05fc83c29_47 : Rule := ⟨.time, "驾驶车辆故意堵塞收费道口的，高速公路管理机构、高速公路经营企业", "及时", "将车辆拖移"⟩
theorem rule_41a05fc83c29_47 (e : Evidence) :
    review check_41a05fc83c29_47 e = .complete ↔ fulfilled check_41a05fc83c29_47 e :=
  complete_iff check_41a05fc83c29_47 e
example : tests check_41a05fc83c29_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十一条（节选）　下级人民政府应当每年向上一级人民政府报告黑土地保护情况和黑土地保护资金使用情况。
逐年办理
-/
def check_66727f392d76_61 : Rule := ⟨.period, "下级人民政府", "每年", "向上一级人民政府报告黑土地保护情况和黑土地保护资金使用情况"⟩
theorem rule_66727f392d76_61 (e : Evidence) :
    review check_66727f392d76_61 e = .complete ↔ fulfilled check_66727f392d76_61 e :=
  complete_iff check_66727f392d76_61 e
example : tests check_66727f392d76_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
