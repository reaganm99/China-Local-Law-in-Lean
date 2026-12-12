import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十八条（节选）　市12345热线工作机构应当筛选具有代表性、可借鉴性的疑难复杂诉求办理案例，编写典型诉求案例汇编，供承办单位参照处理同类事项，并建立动态更新和清理机制，
并列行为核对
-/
def check_1880feb9a82f_28 : Rule := ⟨"市12345热线工作机构", "筛选具有代表性、可借鉴性的疑难复杂诉求办理案例，编写典型诉求案例汇编，供承办单位参照处理同类事项", .none, "建立动态更新和清理机制"⟩
theorem rule_1880feb9a82f_28 (e : Evidence) :
    review check_1880feb9a82f_28 e = .met ↔ fulfilled check_1880feb9a82f_28 e :=
  met_iff check_1880feb9a82f_28 e
example : tests check_1880feb9a82f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十四条（节选）　农村集体经济组织以参股、联营、股份合作、中外合资、中外合作方式经营集体资产的，应当进行清产核资，清理债权、债务，并依法签订书面合同。
并列依据核对
-/
def check_0ddfff664a6d_14 : Rule := ⟨"农村集体经济组织以参股、联营、股份合作、中外合资、中外合作方式经营集体资产的，", "进行清产核资，清理债权、债务", .legalBasis "依法", "签订书面合同"⟩
theorem rule_0ddfff664a6d_14 (e : Evidence) :
    review check_0ddfff664a6d_14 e = .met ↔ fulfilled check_0ddfff664a6d_14 e :=
  met_iff check_0ddfff664a6d_14 e
example : tests check_0ddfff664a6d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第二十二条（节选）　市、县级人民政府民政部门应当对本行政区域内具有重要历史文化价值、体现中华历史文脉的地名进行普查，做好收集、记录、统计等工作，将符合条件的古县、古镇、古村落、红色地名、历史地名等列入保护名录并向社会公布。
并列公开核对
-/
def check_314aa3062457_22 : Rule := ⟨"市、县级人民政府民政部门", "对本行政区域内具有重要历史文化价值、体现中华历史文脉的地名进行普查，做好收集、记录、统计等工作，将符合条件的古县、古镇、古村落、红色地名、历史地名等列入保护名录", .audience "向社会", "公布"⟩
theorem rule_314aa3062457_22 (e : Evidence) :
    review check_314aa3062457_22 e = .met ↔ fulfilled check_314aa3062457_22 e :=
  met_iff check_314aa3062457_22 e
example : tests check_314aa3062457_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十一条（节选）　编制立法规划、立法计划建议草案应当认真研究代表议案和建议，多方面征求意见和建议，并对立法项目进行立项前论证。
并列行为核对
-/
def check_f42f8f9dbd44_11 : Rule := ⟨"编制立法规划、立法计划建议草案", "认真研究代表议案和建议，多方面征求意见和建议", .none, "对立法项目进行立项前论证"⟩
theorem rule_f42f8f9dbd44_11 (e : Evidence) :
    review check_f42f8f9dbd44_11 e = .met ↔ fulfilled check_f42f8f9dbd44_11 e :=
  met_iff check_f42f8f9dbd44_11 e
example : tests check_f42f8f9dbd44_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十四条（节选）　常委会会议第一次审议法规议案前，有关专门委员会的审议意见报告应当提交主任会议讨论，印发常委会会议并抄送法制委员会。
并列行为核对
-/
def check_f42f8f9dbd44_34 : Rule := ⟨"常委会会议第一次审议法规议案前，有关专门委员会的审议意见报告", "提交主任会议讨论，印发常委会会议", .none, "抄送法制委员会"⟩
theorem rule_f42f8f9dbd44_34 (e : Evidence) :
    review check_f42f8f9dbd44_34 e = .met ↔ fulfilled check_f42f8f9dbd44_34 e :=
  met_iff check_f42f8f9dbd44_34 e
example : tests check_f42f8f9dbd44_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十八条（节选）　法规生效施行后，相关上位法发生变更的，法规的原起草责任单位应当在新的上位法生效施行前，完成相关法规的自查和清理工作，并向常委会法制工作机构提交法规问题的处理建议。
并列行为核对
-/
def check_f42f8f9dbd44_58 : Rule := ⟨"法规生效施行后，相关上位法发生变更的，法规的原起草责任单位", "在新的上位法生效施行前，完成相关法规的自查和清理工作", .none, "向常委会法制工作机构提交法规问题的处理建议"⟩
theorem rule_f42f8f9dbd44_58 (e : Evidence) :
    review check_f42f8f9dbd44_58 e = .met ↔ fulfilled check_f42f8f9dbd44_58 e :=
  met_iff check_f42f8f9dbd44_58 e
example : tests check_f42f8f9dbd44_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十三条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_67ab0d795a1d_23 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_67ab0d795a1d_23 (e : Evidence) :
    review check_67ab0d795a1d_23 e = .met ↔ fulfilled check_67ab0d795a1d_23 e :=
  met_iff check_67ab0d795a1d_23 e
example : tests check_67ab0d795a1d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十三条（节选）　建设工程的分期实施范围应当相对完整，并在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施。
并列行为核对
-/
def check_67ab0d795a1d_63 : Rule := ⟨"建设工程的分期实施范围", "相对完整", .none, "在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施"⟩
theorem rule_67ab0d795a1d_63 (e : Evidence) :
    review check_67ab0d795a1d_63 e = .met ↔ fulfilled check_67ab0d795a1d_63 e :=
  met_iff check_67ab0d795a1d_63 e
example : tests check_67ab0d795a1d_63 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十六条（节选）　城市供水工程的勘察、设计、施工及监理，应当由具有相应资质的单位承担，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_8f7c494d0a49_16 : Rule := ⟨"城市供水工程的勘察、设计、施工及监理，", "由具有相应资质的单位承担", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_8f7c494d0a49_16 (e : Evidence) :
    review check_8f7c494d0a49_16 e = .met ↔ fulfilled check_8f7c494d0a49_16 e :=
  met_iff check_8f7c494d0a49_16 e
example : tests check_8f7c494d0a49_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十七条（节选）　城市绿化工程的设计和施工，应当由具有相应资质的设计单位和相应施工能力的单位承担，并按照国家有关规定实行公开招投标。
并列行为核对
-/
def check_5a6112abb562_17 : Rule := ⟨"城市绿化工程的设计和施工，", "由具有相应资质的设计单位和相应施工能力的单位承担", .none, "按照国家有关规定实行公开招投标"⟩
theorem rule_5a6112abb562_17 (e : Evidence) :
    review check_5a6112abb562_17 e = .met ↔ fulfilled check_5a6112abb562_17 e :=
  met_iff check_5a6112abb562_17 e
example : tests check_5a6112abb562_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三十五条（节选）　房地产开发企业应当将抵押房源明细及抵押情况一并在销售现场显著位置公示。
并列行为核对
-/
def check_988c0010ec3c_35 : Rule := ⟨"房地产开发企业", "将抵押房源明细及抵押情况一", .none, "在销售现场显著位置公示"⟩
theorem rule_988c0010ec3c_35 (e : Evidence) :
    review check_988c0010ec3c_35 e = .met ↔ fulfilled check_988c0010ec3c_35 e :=
  met_iff check_988c0010ec3c_35 e
example : tests check_988c0010ec3c_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十二条（节选）　从事房地产中介服务的机构（含分支机构）和个体工商户，应当在从业所在地市场监管部门注册登记并取得营业执照。
并列行为核对
-/
def check_988c0010ec3c_42 : Rule := ⟨"从事房地产中介服务的机构（含分支机构）和个体工商户，", "在从业所在地市场监管部门注册登记", .none, "取得营业执照"⟩
theorem rule_988c0010ec3c_42 (e : Evidence) :
    review check_988c0010ec3c_42 e = .met ↔ fulfilled check_988c0010ec3c_42 e :=
  met_iff check_988c0010ec3c_42 e
example : tests check_988c0010ec3c_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十九条（节选）　市、县级人民政府应当依照国家、省、市有关规定，对见义勇为人员予以褒奖，并给予相关保障待遇；
并列行为核对
-/
def check_0630051f09c8_39 : Rule := ⟨"市、县级人民政府", "依照国家、省、市有关规定，对见义勇为人员予以褒奖", .none, "给予相关保障待遇"⟩
theorem rule_0630051f09c8_39 (e : Evidence) :
    review check_0630051f09c8_39 e = .met ↔ fulfilled check_0630051f09c8_39 e :=
  met_iff check_0630051f09c8_39 e
example : tests check_0630051f09c8_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第五条（节选）　乡（镇）人民政府和城市街道办事处应当配备专（兼）职档案工作人员负责管理本机关的档案，并对所属单位和行政村的档案工作实行监督和指导。
并列行为核对
-/
def check_1ee9238dac74_5 : Rule := ⟨"乡（镇）人民政府和城市街道办事处", "配备专（兼）职档案工作人员负责管理本机关的档案", .none, "对所属单位和行政村的档案工作实行监督和指导"⟩
theorem rule_1ee9238dac74_5 (e : Evidence) :
    review check_1ee9238dac74_5 e = .met ↔ fulfilled check_1ee9238dac74_5 e :=
  met_iff check_1ee9238dac74_5 e
example : tests check_1ee9238dac74_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十六条（节选）　港口建设项目及相关配套设施的建设应当优化平面布置，集约使用土地海洋资源，依法办理审批手续，并符合国家有关标准和技术规范。
并列行为核对
-/
def check_931d96bd138a_16 : Rule := ⟨"港口建设项目及相关配套设施的建设", "优化平面布置，集约使用土地海洋资源，依法办理审批手续", .none, "符合国家有关标准和技术规范"⟩
theorem rule_931d96bd138a_16 (e : Evidence) :
    review check_931d96bd138a_16 e = .met ↔ fulfilled check_931d96bd138a_16 e :=
  met_iff check_931d96bd138a_16 e
example : tests check_931d96bd138a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十条（节选）　物业服务行业协会应当在住房城乡建设主管部门的指导下，监测并定期发布物业服务成本信息和计价规则，
并列时效核对
-/
def check_25c00395baee_50 : Rule := ⟨"物业服务行业协会", "在住房城乡建设主管部门的指导下，监测", .timing "定期", "发布物业服务成本信息和计价规则"⟩
theorem rule_25c00395baee_50 (e : Evidence) :
    review check_25c00395baee_50 e = .met ↔ fulfilled check_25c00395baee_50 e :=
  met_iff check_25c00395baee_50 e
example : tests check_25c00395baee_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
