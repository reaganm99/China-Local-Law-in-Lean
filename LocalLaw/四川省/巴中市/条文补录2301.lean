import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十三条（节选）　常务委员会制定年度立法计划应当加强与省人民代表大会常务委员会法制工作机构的沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_a86a5b2b49ea_13 : Rule := ⟨"常务委员会制定年度立法计划", "加强与省人民代表大会常务委员会法制工作机构的沟通", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_a86a5b2b49ea_13 (e : Evidence) :
    review check_a86a5b2b49ea_13 e = .met ↔ fulfilled check_a86a5b2b49ea_13 e :=
  met_iff check_a86a5b2b49ea_13 e
example : tests check_a86a5b2b49ea_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十五条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请常务委员会审议的时间。
并列行为核对
-/
def check_a86a5b2b49ea_15 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请常务委员会审议的时间"⟩
theorem rule_a86a5b2b49ea_15 (e : Evidence) :
    review check_a86a5b2b49ea_15 e = .met ↔ fulfilled check_a86a5b2b49ea_15 e :=
  met_iff check_a86a5b2b49ea_15 e
example : tests check_a86a5b2b49ea_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十二条（节选）　起草地方性法规草案时，应当深入调查研究，广泛听取有关机关、组织、市人民代表大会代表和社会公众的意见，并按照有关规定，
并列行为核对
-/
def check_a86a5b2b49ea_22 : Rule := ⟨"起草地方性法规草案时，", "深入调查研究，广泛听取有关机关、组织、市人民代表大会代表和社会公众的意见", .none, "按照有关规定"⟩
theorem rule_a86a5b2b49ea_22 (e : Evidence) :
    review check_a86a5b2b49ea_22 e = .met ↔ fulfilled check_a86a5b2b49ea_22 e :=
  met_iff check_a86a5b2b49ea_22 e
example : tests check_a86a5b2b49ea_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_a86a5b2b49ea_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_a86a5b2b49ea_32 (e : Evidence) :
    review check_a86a5b2b49ea_32 e = .met ↔ fulfilled check_a86a5b2b49ea_32 e :=
  met_iff check_a86a5b2b49ea_32 e
example : tests check_a86a5b2b49ea_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第六条（节选）　市、县（区）人民政府制定的产业政策应当依法向社会公开，并开展政策措施的简明化、易懂式宣传解读。
并列行为核对
-/
def check_d43d648e1cc1_6 : Rule := ⟨"市、县（区）人民政府制定的产业政策", "依法向社会公开", .none, "开展政策措施的简明化、易懂式宣传解读"⟩
theorem rule_d43d648e1cc1_6 (e : Evidence) :
    review check_d43d648e1cc1_6 e = .met ↔ fulfilled check_d43d648e1cc1_6 e :=
  met_iff check_d43d648e1cc1_6 e
example : tests check_d43d648e1cc1_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十二条（节选）　市、县（区）人民政府确定的产业园区新增工业用地，应当在相关国有建设用地上完成地质灾害危险性评估、环境影响评价等区域评估，并明确固定资产投资强度、亩均税收、开发强度等指标后依法出让，
并列行为核对
-/
def check_d43d648e1cc1_12 : Rule := ⟨"市、县（区）人民政府确定的产业园区新增工业用地，", "在相关国有建设用地上完成地质灾害危险性评估、环境影响评价等区域评估", .none, "明确固定资产投资强度、亩均税收、开发强度等指标后依法出让"⟩
theorem rule_d43d648e1cc1_12 (e : Evidence) :
    review check_d43d648e1cc1_12 e = .met ↔ fulfilled check_d43d648e1cc1_12 e :=
  met_iff check_d43d648e1cc1_12 e
example : tests check_d43d648e1cc1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第八条（节选）　市、县级人民政府污水处理主管部门应当会同本级人民政府发展和改革、自然资源和规划、生态环境、农业农村、经济和信息化、水利等有关部门，编制本行政区域污水处理规划，报本级人民政府批准后组织实施，并报上一级人民政府污水处理主管部门备案。
并列行为核对
-/
def check_fde7b61664bb_8 : Rule := ⟨"市、县级人民政府污水处理主管部门", "会同本级人民政府发展和改革、自然资源和规划、生态环境、农业农村、经济和信息化、水利等有关部门，编制本行政区域污水处理规划，报本级人民政府批准后组织实施", .none, "报上一级人民政府污水处理主管部门备案"⟩
theorem rule_fde7b61664bb_8 (e : Evidence) :
    review check_fde7b61664bb_8 e = .met ↔ fulfilled check_fde7b61664bb_8 e :=
  met_iff check_fde7b61664bb_8 e
example : tests check_fde7b61664bb_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十九条（节选）　垃圾中转和集中处理场所应当建设垃圾渗滤液收集、处理设施，并保证设施正常运行，
并列行为核对
-/
def check_fde7b61664bb_19 : Rule := ⟨"垃圾中转和集中处理场所", "建设垃圾渗滤液收集、处理设施", .none, "保证设施正常运行"⟩
theorem rule_fde7b61664bb_19 (e : Evidence) :
    review check_fde7b61664bb_19 e = .met ↔ fulfilled check_fde7b61664bb_19 e :=
  met_iff check_fde7b61664bb_19 e
example : tests check_fde7b61664bb_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十二条（节选）　城市、县城、乡镇、工业集聚区污水集中处理设施竣工验收合格后，市、县级人民政府污水处理主管部门应当通过招标、委托等方式确定符合条件的维护运营单位对污水集中处理设施进行维护运营，并签订运营服务合同，
并列行为核对
-/
def check_fde7b61664bb_22 : Rule := ⟨"城市、县城、乡镇、工业集聚区污水集中处理设施竣工验收合格后，市、县级人民政府污水处理主管部门", "通过招标、委托等方式确定符合条件的维护运营单位对污水集中处理设施进行维护运营", .none, "签订运营服务合同"⟩
theorem rule_fde7b61664bb_22 (e : Evidence) :
    review check_fde7b61664bb_22 e = .met ↔ fulfilled check_fde7b61664bb_22 e :=
  met_iff check_fde7b61664bb_22 e
example : tests check_fde7b61664bb_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十二条（节选）　市、县级人民政府污水处理主管部门应当对城市、县城、乡镇、工业集聚区污水集中处理设施运行维护、处理工艺、成本核算、污泥处理处置等进行全过程监管，并对进出水质、污泥泥质进行监督性监测，
并列行为核对
-/
def check_fde7b61664bb_32 : Rule := ⟨"市、县级人民政府污水处理主管部门", "对城市、县城、乡镇、工业集聚区污水集中处理设施运行维护、处理工艺、成本核算、污泥处理处置等进行全过程监管", .none, "对进出水质、污泥泥质进行监督性监测"⟩
theorem rule_fde7b61664bb_32 (e : Evidence) :
    review check_fde7b61664bb_32 e = .met ↔ fulfilled check_fde7b61664bb_32 e :=
  met_iff check_fde7b61664bb_32 e
example : tests check_fde7b61664bb_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十八条（节选）　污水处理主管部门应当采用在线监测设备对污水集中处理设施的进出水水质和处理水量进行检测和计量，会同本级人民政府生态环境主管部门根据污水集中处理设施运营服务合同和核查后的污水处理水量水质按月核定污水处理设施运营服务费，并将污水处理设施运营服务费核定结果通报财政部门。
并列行为核对
-/
def check_fde7b61664bb_38 : Rule := ⟨"污水处理主管部门", "采用在线监测设备对污水集中处理设施的进出水水质和处理水量进行检测和计量，会同本级人民政府生态环境主管部门根据污水集中处理设施运营服务合同和核查后的污水处理水量水质按月核定污水处理设施运营服务费", .none, "将污水处理设施运营服务费核定结果通报财政部门"⟩
theorem rule_fde7b61664bb_38 (e : Evidence) :
    review check_fde7b61664bb_38 e = .met ↔ fulfilled check_fde7b61664bb_38 e :=
  met_iff check_fde7b61664bb_38 e
example : tests check_fde7b61664bb_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
