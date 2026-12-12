import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十三条（节选）　各级人民政府应当建立健全片区组团发展工作机制，推动具有互补互促条件的乡村通过多村合作、跨区组团等方式组成片区，实现资源要素优化配置，发挥产业集聚效应。
各级职责
-/
def check_d8a1775960fc_33 : Rule := ⟨.localLevels, "各级人民政府", "建立健全片区组团发展工作机制，推动具有互补互促条件的乡村通过多村合作、跨区组团等方式组成片区，实现资源要素优化配置，发挥产业集聚效应", false⟩
theorem rule_d8a1775960fc_33 (xs : List Entry) :
    review check_d8a1775960fc_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8a1775960fc_33 x :=
  witness _ _
example : tests check_d8a1775960fc_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十九条（节选）　各级人民政府及生态环境、水利主管部门应当加强农村供水水源地保护和水质保障工作，定期对农村供水水源水质、水量进行监测，保证水源安全。
各级职责
-/
def check_d8a1775960fc_39 : Rule := ⟨.localLevels, "各级人民政府及生态环境、水利主管部门", "加强农村供水水源地保护和水质保障工作，定期对农村供水水源水质、水量进行监测，保证水源安全", false⟩
theorem rule_d8a1775960fc_39 (xs : List Entry) :
    review check_d8a1775960fc_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8a1775960fc_39 x :=
  witness _ _
example : tests check_d8a1775960fc_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十三条（节选）　县级以上人民政府及其卫生健康等部门应当加强婴幼儿照护服务，建立健全普惠托育服务体系，依托乡镇卫生院建设农村儿童健康管理中心，提供儿童保健、预防接种、疾病诊治、育儿指导等一站式服务。
县级以上职责
-/
def check_d8a1775960fc_43 : Rule := ⟨.countyUp, "县级以上人民政府及其卫生健康等部门", "加强婴幼儿照护服务，建立健全普惠托育服务体系，依托乡镇卫生院建设农村儿童健康管理中心，提供儿童保健、预防接种、疾病诊治、育儿指导等一站式服务", false⟩
theorem rule_d8a1775960fc_43 (xs : List Entry) :
    review check_d8a1775960fc_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8a1775960fc_43 x :=
  witness _ _
example : tests check_d8a1775960fc_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好中医药管理相关工作。
乡镇和街道职责
-/
def check_baf7d672ccde_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好中医药管理相关工作", false⟩
theorem rule_baf7d672ccde_4 (xs : List Entry) :
    review check_baf7d672ccde_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baf7d672ccde_4 x :=
  witness _ _
example : tests check_baf7d672ccde_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第三十三条（节选）　县级以上人民政府应当加大对畲族等少数民族医药传承创新、科学研究和资源保护的扶持力度，推动畲族等少数民族医药发展。
县级以上职责
-/
def check_baf7d672ccde_33 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对畲族等少数民族医药传承创新、科学研究和资源保护的扶持力度，推动畲族等少数民族医药发展", false⟩
theorem rule_baf7d672ccde_33 (xs : List Entry) :
    review check_baf7d672ccde_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baf7d672ccde_33 x :=
  witness _ _
example : tests check_baf7d672ccde_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定的职责做好义务教育实施工作。
乡镇和街道职责
-/
def check_741d521c1464_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定的职责做好义务教育实施工作", false⟩
theorem rule_741d521c1464_4 (xs : List Entry) :
    review check_741d521c1464_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741d521c1464_4 x :=
  witness _ _
example : tests check_741d521c1464_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当与县级人民政府教育主管部门、学校采取措施，共同做好适龄儿童、少年入学和辍学学生复学工作。
乡镇和街道职责
-/
def check_741d521c1464_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "与县级人民政府教育主管部门、学校采取措施，共同做好适龄儿童、少年入学和辍学学生复学工作", false⟩
theorem rule_741d521c1464_13 (xs : List Entry) :
    review check_741d521c1464_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741d521c1464_13 x :=
  witness _ _
example : tests check_741d521c1464_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十七条（节选）　县级以上人民政府住房和城乡建设等有关部门应当加强对学校工程设计和工程质量的监督管理。
县级以上职责
-/
def check_741d521c1464_17 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设等有关部门", "加强对学校工程设计和工程质量的监督管理", false⟩
theorem rule_741d521c1464_17 (xs : List Entry) :
    review check_741d521c1464_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741d521c1464_17 x :=
  witness _ _
example : tests check_741d521c1464_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第二十二条（节选）　县级以上人民政府教育主管部门应当统筹规划本行政区域内各学校之间教育教学设施设备的均衡配置。
县级以上职责
-/
def check_741d521c1464_22 : Rule := ⟨.countyUp, "县级以上人民政府教育主管部门", "统筹规划本行政区域内各学校之间教育教学设施设备的均衡配置", false⟩
theorem rule_741d521c1464_22 (xs : List Entry) :
    review check_741d521c1464_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741d521c1464_22 x :=
  witness _ _
example : tests check_741d521c1464_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第四十二条（节选）　县级以上人民政府应当设立专项资金，扶持农村地区、民族地区实施义务教育。
县级以上职责
-/
def check_741d521c1464_42 : Rule := ⟨.countyUp, "县级以上人民政府", "设立专项资金，扶持农村地区、民族地区实施义务教育", false⟩
theorem rule_741d521c1464_42 (xs : List Entry) :
    review check_741d521c1464_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_741d521c1464_42 x :=
  witness _ _
example : tests check_741d521c1464_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第四条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度，并依法向人民代表大会或者其常务委员会报告乡村振兴促进工作情况。
各级职责
-/
def check_5ed8b659626d_4 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度，并依法向人民代表大会或者其常务委员会报告乡村振兴促进工作情况", false⟩
theorem rule_5ed8b659626d_4 (xs : List Entry) :
    review check_5ed8b659626d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ed8b659626d_4 x :=
  witness _ _
example : tests check_5ed8b659626d_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第五十三条（节选）　各级人民政府应当于每年年底前统计用地指标需求，编制村民住宅建设用地指标需求计划，并逐级上报。
各级职责
-/
def check_5ed8b659626d_53 : Rule := ⟨.localLevels, "各级人民政府", "于每年年底前统计用地指标需求，编制村民住宅建设用地指标需求计划，并逐级上报", false⟩
theorem rule_5ed8b659626d_53 (xs : List Entry) :
    review check_5ed8b659626d_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ed8b659626d_53 x :=
  witness _ _
example : tests check_5ed8b659626d_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好交通建设工程质量和安全生产监督管理的相关工作。
县级以上职责
-/
def check_a0174035763a_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好交通建设工程质量和安全生产监督管理的相关工作", false⟩
theorem rule_a0174035763a_4 (xs : List Entry) :
    review check_a0174035763a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0174035763a_4 x :=
  witness _ _
example : tests check_a0174035763a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四条（节选）　县级以上人民政府应当加强产品质量工作的规划，建立健全产品质量奖励制度和著名品牌保护制度，积极实施名牌发展战略。
县级以上职责
-/
def check_1987789056d3_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强产品质量工作的规划，建立健全产品质量奖励制度和著名品牌保护制度，积极实施名牌发展战略", false⟩
theorem rule_1987789056d3_4 (xs : List Entry) :
    review check_1987789056d3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1987789056d3_4 x :=
  witness _ _
example : tests check_1987789056d3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当将人口与计划生育工作作为基层社会事务工作的重要内容，落实人员具体负责本管辖区域内的人口与计划生育工作。
乡镇和街道职责
-/
def check_d62b7261030a_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将人口与计划生育工作作为基层社会事务工作的重要内容，落实人员具体负责本管辖区域内的人口与计划生育工作", false⟩
theorem rule_d62b7261030a_10 (xs : List Entry) :
    review check_d62b7261030a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d62b7261030a_10 x :=
  witness _ _
example : tests check_d62b7261030a_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第二十二条（节选）　县级以上人民政府、人民法院应当建立企业破产处置协调联动机制，统筹协调解决企业破产过程中涉及的资产处置、风险防范、职工和债权人权益保护等问题。
县级以上职责
-/
def check_fd3f4ddfd8a6_22 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立企业破产处置协调联动机制，统筹协调解决企业破产过程中涉及的资产处置、风险防范、职工和债权人权益保护等问题", false⟩
theorem rule_fd3f4ddfd8a6_22 (xs : List Entry) :
    review check_fd3f4ddfd8a6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd3f4ddfd8a6_22 x :=
  witness _ _
example : tests check_fd3f4ddfd8a6_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当根据不同风险等级实行差异化审批和监管。
县级以上职责
-/
def check_fd3f4ddfd8a6_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "根据不同风险等级实行差异化审批和监管", false⟩
theorem rule_fd3f4ddfd8a6_30 (xs : List Entry) :
    review check_fd3f4ddfd8a6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd3f4ddfd8a6_30 x :=
  witness _ _
example : tests check_fd3f4ddfd8a6_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第六十八条（节选）　任何单位和个人不得违法对外商投资设置准入限制或者歧视性条件。
普遍禁止
-/
def check_fd3f4ddfd8a6_68 : Rule := ⟨.publicActors, "任何单位和个人", "违法对外商投资设置准入限制或者歧视性条件", true⟩
theorem rule_fd3f4ddfd8a6_68 (xs : List Entry) :
    review check_fd3f4ddfd8a6_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd3f4ddfd8a6_68 x :=
  witness _ _
example : tests check_fd3f4ddfd8a6_68 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第七十七条（节选）　各级人民政府及有关部门应当畅通政企沟通和联系渠道，主动听取市场主体的建议和诉求，依法协调解决市场主体的困难，调整优化有关政策措施。
各级职责
-/
def check_fd3f4ddfd8a6_77 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "畅通政企沟通和联系渠道，主动听取市场主体的建议和诉求，依法协调解决市场主体的困难，调整优化有关政策措施", false⟩
theorem rule_fd3f4ddfd8a6_77 (xs : List Entry) :
    review check_fd3f4ddfd8a6_77 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd3f4ddfd8a6_77 x :=
  witness _ _
example : tests check_fd3f4ddfd8a6_77 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十四条（节选）　县级以上人民政府及其有关部门应当全面落实行政执法公示、行政执法全过程记录和重大行政执法决定法制审核制度，实现行政执法信息及时准确公示、行政执法全过程留痕和可回溯管理、重大行政执法决定法制审核全覆盖。
县级以上职责
-/
def check_fd3f4ddfd8a6_84 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "全面落实行政执法公示、行政执法全过程记录和重大行政执法决定法制审核制度，实现行政执法信息及时准确公示、行政执法全过程留痕和可回溯管理、重大行政执法决定法制审核全覆盖", false⟩
theorem rule_fd3f4ddfd8a6_84 (xs : List Entry) :
    review check_fd3f4ddfd8a6_84 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd3f4ddfd8a6_84 x :=
  witness _ _
example : tests check_fd3f4ddfd8a6_84 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十条（节选）　县级以上人民政府及其市场监督管理、商务、经济和信息化等部门应当完善品牌建设激励机制，引导和支持中小微企业建立健全品牌培育管理体系，培育自主品牌。
县级以上职责
-/
def check_11feac31dc92_30 : Rule := ⟨.countyUp, "县级以上人民政府及其市场监督管理、商务、经济和信息化等部门", "完善品牌建设激励机制，引导和支持中小微企业建立健全品牌培育管理体系，培育自主品牌", false⟩
theorem rule_11feac31dc92_30 (xs : List Entry) :
    review check_11feac31dc92_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11feac31dc92_30 x :=
  witness _ _
example : tests check_11feac31dc92_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当将区域性股权市场作为促进中小微企业合规能力建设的基础平台，开展优质中小微企业梯度培育，推动建立现代企业制度。
县级以上职责
-/
def check_11feac31dc92_40 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将区域性股权市场作为促进中小微企业合规能力建设的基础平台，开展优质中小微企业梯度培育，推动建立现代企业制度", false⟩
theorem rule_11feac31dc92_40 (xs : List Entry) :
    review check_11feac31dc92_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11feac31dc92_40 x :=
  witness _ _
example : tests check_11feac31dc92_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十四条（节选）　任何单位和个人不得侵犯中小微企业及其经营者的合法权益。
普遍禁止
-/
def check_11feac31dc92_54 : Rule := ⟨.publicActors, "任何单位和个人", "侵犯中小微企业及其经营者的合法权益", true⟩
theorem rule_11feac31dc92_54 (xs : List Entry) :
    review check_11feac31dc92_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11feac31dc92_54 x :=
  witness _ _
example : tests check_11feac31dc92_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门落实散装水泥、预拌混凝土和预拌砂浆发展和应用的有关措施。
乡镇和街道职责
-/
def check_dfafabc849dc_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门落实散装水泥、预拌混凝土和预拌砂浆发展和应用的有关措施", false⟩
theorem rule_dfafabc849dc_5 (xs : List Entry) :
    review check_dfafabc849dc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfafabc849dc_5 x :=
  witness _ _
example : tests check_dfafabc849dc_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当将全民健身工作纳入公共服务体系建设，加强乡村文体俱乐部、文体活动室等农村体育社会组织和全民健身场所的建设，配备相应的工作人员，组织开展辖区内的全民健身活动。
乡镇和街道职责
-/
def check_b7d210d21da6_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将全民健身工作纳入公共服务体系建设，加强乡村文体俱乐部、文体活动室等农村体育社会组织和全民健身场所的建设，配备相应的工作人员，组织开展辖区内的全民健身活动", false⟩
theorem rule_b7d210d21da6_11 (xs : List Entry) :
    review check_b7d210d21da6_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7d210d21da6_11 x :=
  witness _ _
example : tests check_b7d210d21da6_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十七条（节选）　县级以上人民政府体育行政部门应当根据国家有关规定和本地区实际，制定本行政区域的国民体质监测方案，并会同统计、教育、卫生等部门组织实施，定期向社会公布监测结果。
县级以上职责
-/
def check_b7d210d21da6_27 : Rule := ⟨.countyUp, "县级以上人民政府体育行政部门", "根据国家有关规定和本地区实际，制定本行政区域的国民体质监测方案，并会同统计、教育、卫生等部门组织实施，定期向社会公布监测结果", false⟩
theorem rule_b7d210d21da6_27 (xs : List Entry) :
    review check_b7d210d21da6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7d210d21da6_27 x :=
  witness _ _
example : tests check_b7d210d21da6_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十九条（节选）　县级以上人民政府体育行政部门应当根据国家制定的社会体育指导员技术等级制度的要求，有计划地开展公益社会体育指导员培训工作。
县级以上职责
-/
def check_b7d210d21da6_29 : Rule := ⟨.countyUp, "县级以上人民政府体育行政部门", "根据国家制定的社会体育指导员技术等级制度的要求，有计划地开展公益社会体育指导员培训工作", false⟩
theorem rule_b7d210d21da6_29 (xs : List Entry) :
    review check_b7d210d21da6_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7d210d21da6_29 x :=
  witness _ _
example : tests check_b7d210d21da6_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第五条（节选）　村（居）民委员会应当根据居民的需求开展群众性文化体育活动，协助有关部门开展公共文化服务工作。
村居委员会职责
-/
def check_32640ccc1c9a_5 : Rule := ⟨.committees, "村（居）民委员会", "根据居民的需求开展群众性文化体育活动，协助有关部门开展公共文化服务工作", false⟩
theorem rule_32640ccc1c9a_5 (xs : List Entry) :
    review check_32640ccc1c9a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32640ccc1c9a_5 x :=
  witness _ _
example : tests check_32640ccc1c9a_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十九条（节选）　县级以上人民政府及文化、人力资源社会保障等部门应当加强民营文化企业、民间文化团体的人才队伍建设，重视发现和培养民间文化人才，在职称评定、学习培训、项目申报、表彰奖励等方面与国有文化单位实行同一标准，积极探索有利于促进民间文化人才发展的培养、评价机制。
县级以上职责
-/
def check_32640ccc1c9a_29 : Rule := ⟨.countyUp, "县级以上人民政府及文化、人力资源社会保障等部门", "加强民营文化企业、民间文化团体的人才队伍建设，重视发现和培养民间文化人才，在职称评定、学习培训、项目申报、表彰奖励等方面与国有文化单位实行同一标准，积极探索有利于促进民间文化人才发展的培养、评价机制", false⟩
theorem rule_32640ccc1c9a_29 (xs : List Entry) :
    review check_32640ccc1c9a_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32640ccc1c9a_29 x :=
  witness _ _
example : tests check_32640ccc1c9a_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第六条（节选）　各级人民政府、有关部门应当梳理共性高频的公共法律服务需求，推进多个公共法律服务事项按照一件事集成提供服务。
各级职责
-/
def check_27f7e175cdb4_6 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "梳理共性高频的公共法律服务需求，推进多个公共法律服务事项按照一件事集成提供服务", false⟩
theorem rule_27f7e175cdb4_6 (xs : List Entry) :
    review check_27f7e175cdb4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27f7e175cdb4_6 x :=
  witness _ _
example : tests check_27f7e175cdb4_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第十一条（节选）　各级人民政府应当加强统筹协调，完善城乡基本公共法律服务供给机制，推动基本公共法律服务均衡发展。
各级职责
-/
def check_27f7e175cdb4_11 : Rule := ⟨.localLevels, "各级人民政府", "加强统筹协调，完善城乡基本公共法律服务供给机制，推动基本公共法律服务均衡发展", false⟩
theorem rule_27f7e175cdb4_11 (xs : List Entry) :
    review check_27f7e175cdb4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27f7e175cdb4_11 x :=
  witness _ _
example : tests check_27f7e175cdb4_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十七条（节选）　县级以上人民政府及其人力资源社会保障、司法行政等部门应当加强公共法律服务人才队伍建设，充实基层公共法律服务力量，健全法律服务人员职称评审等制度，制定法律服务人才分类标准，并将法律服务人才纳入人才目录。
县级以上职责
-/
def check_27f7e175cdb4_37 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源社会保障、司法行政等部门", "加强公共法律服务人才队伍建设，充实基层公共法律服务力量，健全法律服务人员职称评审等制度，制定法律服务人才分类标准，并将法律服务人才纳入人才目录", false⟩
theorem rule_27f7e175cdb4_37 (xs : List Entry) :
    review check_27f7e175cdb4_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27f7e175cdb4_37 x :=
  witness _ _
example : tests check_27f7e175cdb4_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第十七条（节选）　任何单位和个人不得挪用、截留森林生态效益补偿资金。
普遍禁止
-/
def check_2aee70f4b30d_17 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、截留森林生态效益补偿资金", true⟩
theorem rule_2aee70f4b30d_17 (xs : List Entry) :
    review check_2aee70f4b30d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aee70f4b30d_17 x :=
  witness _ _
example : tests check_2aee70f4b30d_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第二十一条（节选）　县级以上人民政府应当加大对农村公路养护资金的投入。
县级以上职责
-/
def check_d18ec3078464_21 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对农村公路养护资金的投入", false⟩
theorem rule_d18ec3078464_21 (xs : List Entry) :
    review check_d18ec3078464_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d18ec3078464_21 x :=
  witness _ _
example : tests check_d18ec3078464_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十五条（节选）　县级以上人民政府应当向社会公布重点货运源头名录。
县级以上职责
-/
def check_d18ec3078464_35 : Rule := ⟨.countyUp, "县级以上人民政府", "向社会公布重点货运源头名录", false⟩
theorem rule_d18ec3078464_35 (xs : List Entry) :
    review check_d18ec3078464_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d18ec3078464_35 x :=
  witness _ _
example : tests check_d18ec3078464_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好农业机械化促进和农业机械安全监督管理的相关工作。
县级以上职责
-/
def check_a49a5e793ab8_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好农业机械化促进和农业机械安全监督管理的相关工作", false⟩
theorem rule_a49a5e793ab8_4 (xs : List Entry) :
    review check_a49a5e793ab8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a49a5e793ab8_4 x :=
  witness _ _
example : tests check_a49a5e793ab8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第十三条（节选）　县级以上人民政府应当逐步将农业生产作业拖拉机、联合收割机、粮食烘干机以及设施农业装备等纳入保险费用补贴范围。
县级以上职责
-/
def check_a49a5e793ab8_13 : Rule := ⟨.countyUp, "县级以上人民政府", "逐步将农业生产作业拖拉机、联合收割机、粮食烘干机以及设施农业装备等纳入保险费用补贴范围", false⟩
theorem rule_a49a5e793ab8_13 (xs : List Entry) :
    review check_a49a5e793ab8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a49a5e793ab8_13 x :=
  witness _ _
example : tests check_a49a5e793ab8_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第十七条（节选）　县级以上人民政府审计部门应当加强对农业机械财政补贴资金使用情况的审计监督。
县级以上职责
-/
def check_a49a5e793ab8_17 : Rule := ⟨.countyUp, "县级以上人民政府审计部门", "加强对农业机械财政补贴资金使用情况的审计监督", false⟩
theorem rule_a49a5e793ab8_17 (xs : List Entry) :
    review check_a49a5e793ab8_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a49a5e793ab8_17 x :=
  witness _ _
example : tests check_a49a5e793ab8_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十一条（节选）　县级以上人民政府应当根据本地实际，组织建立布局合理的农用薄膜、农药包装等废弃物回收网络，并按照国家和省有关规定进行资源化、无害化处理。
县级以上职责
-/
def check_4523d33a27a3_11 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本地实际，组织建立布局合理的农用薄膜、农药包装等废弃物回收网络，并按照国家和省有关规定进行资源化、无害化处理", false⟩
theorem rule_4523d33a27a3_11 (xs : List Entry) :
    review check_4523d33a27a3_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4523d33a27a3_11 x :=
  witness _ _
example : tests check_4523d33a27a3_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当为农产品生产者免费提供农产品快速检测服务。
乡镇和街道职责
-/
def check_4523d33a27a3_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为农产品生产者免费提供农产品快速检测服务", false⟩
theorem rule_4523d33a27a3_18 (xs : List Entry) :
    review check_4523d33a27a3_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4523d33a27a3_18 x :=
  witness _ _
example : tests check_4523d33a27a3_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第七条（节选）　县级以上人民政府民政、财政、审计、自然资源、水利、林业、文化旅游等部门应当按照各自职责，共同做好对农村集体资产管理的监督工作。
县级以上职责
-/
def check_5d5bd3105c82_7 : Rule := ⟨.countyUp, "县级以上人民政府民政、财政、审计、自然资源、水利、林业、文化旅游等部门", "按照各自职责，共同做好对农村集体资产管理的监督工作", false⟩
theorem rule_5d5bd3105c82_7 (xs : List Entry) :
    review check_5d5bd3105c82_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5bd3105c82_7 x :=
  witness _ _
example : tests check_5d5bd3105c82_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十六条（节选）　任何单位和个人不得强制村集体经济组织捐款捐助或者向村集体经济组织摊派。
普遍禁止
-/
def check_5d5bd3105c82_16 : Rule := ⟨.publicActors, "任何单位和个人", "强制村集体经济组织捐款捐助或者向村集体经济组织摊派", true⟩
theorem rule_5d5bd3105c82_16 (xs : List Entry) :
    review check_5d5bd3105c82_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5bd3105c82_16 x :=
  witness _ _
example : tests check_5d5bd3105c82_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三十八条（节选）　县级以上人民政府审计机关应当加强审计业务指导。
县级以上职责
-/
def check_5d5bd3105c82_38 : Rule := ⟨.countyUp, "县级以上人民政府审计机关", "加强审计业务指导", false⟩
theorem rule_5d5bd3105c82_38 (xs : List Entry) :
    review check_5d5bd3105c82_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5bd3105c82_38 x :=
  witness _ _
example : tests check_5d5bd3105c82_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第四条（节选）　任何单位和个人不得侵犯合作社的合法财产和经营自主权。
普遍禁止
-/
def check_8f538e7242cf_4 : Rule := ⟨.publicActors, "任何单位和个人", "侵犯合作社的合法财产和经营自主权", true⟩
theorem rule_8f538e7242cf_4 (xs : List Entry) :
    review check_8f538e7242cf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f538e7242cf_4 x :=
  witness _ _
example : tests check_8f538e7242cf_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当支持乡镇（街道）劳动人事争议调解组织依法履行职责，保障必要的条件和经费。
乡镇和街道职责
-/
def check_ab03911eb670_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持乡镇（街道）劳动人事争议调解组织依法履行职责，保障必要的条件和经费", false⟩
theorem rule_ab03911eb670_7 (xs : List Entry) :
    review check_ab03911eb670_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab03911eb670_7 x :=
  witness _ _
example : tests check_ab03911eb670_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府规定做好医疗保障相关工作。
乡镇和街道职责
-/
def check_52971fd3a364_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府规定做好医疗保障相关工作", false⟩
theorem rule_52971fd3a364_5 (xs : List Entry) :
    review check_52971fd3a364_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52971fd3a364_5 x :=
  witness _ _
example : tests check_52971fd3a364_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十七条（节选）　县级以上人民政府医疗保障、财政、税务、审计、卫生健康等部门应当在各自职责范围内依法对医疗保障基金的筹集、存管和使用实施监督检查，建立健全随机抽查、联合检查机制，加强沟通协作和信息共享，避免多头执法、重复检查。
县级以上职责
-/
def check_52971fd3a364_27 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障、财政、税务、审计、卫生健康等部门", "在各自职责范围内依法对医疗保障基金的筹集、存管和使用实施监督检查，建立健全随机抽查、联合检查机制，加强沟通协作和信息共享，避免多头执法、重复检查", false⟩
theorem rule_52971fd3a364_27 (xs : List Entry) :
    review check_52971fd3a364_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52971fd3a364_27 x :=
  witness _ _
example : tests check_52971fd3a364_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第三十二条（节选）　县级以上人民政府医疗保障主管部门应当会同有关部门完善基本医疗保险基金支付与分级诊疗制度相衔接机制，引导参保人员在基层医疗机构诊治常见病、慢性病，鼓励基层医疗机构结合家庭医生签约服务为参保人员提供优质的医疗和健康管理服务。
县级以上职责
-/
def check_52971fd3a364_32 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障主管部门", "会同有关部门完善基本医疗保险基金支付与分级诊疗制度相衔接机制，引导参保人员在基层医疗机构诊治常见病、慢性病，鼓励基层医疗机构结合家庭医生签约服务为参保人员提供优质的医疗和健康管理服务", false⟩
theorem rule_52971fd3a364_32 (xs : List Entry) :
    review check_52971fd3a364_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52971fd3a364_32 x :=
  witness _ _
example : tests check_52971fd3a364_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十八条（节选）　任何组织和个人不得非法截留、扣缴或者以其他方式侵占华侨的土地承包经营权流转收益。
普遍禁止
-/
def check_eeb3a9097f59_28 : Rule := ⟨.publicActors, "任何组织和个人", "非法截留、扣缴或者以其他方式侵占华侨的土地承包经营权流转收益", true⟩
theorem rule_eeb3a9097f59_28 (xs : List Entry) :
    review check_eeb3a9097f59_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eeb3a9097f59_28 x :=
  witness _ _
example : tests check_eeb3a9097f59_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，共同做好历史文化名城、街区、名镇、名村的保护与监督管理工作。
县级以上职责
-/
def check_40b7dda35bc5_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，共同做好历史文化名城、街区、名镇、名村的保护与监督管理工作", false⟩
theorem rule_40b7dda35bc5_5 (xs : List Entry) :
    review check_40b7dda35bc5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40b7dda35bc5_5 x :=
  witness _ _
example : tests check_40b7dda35bc5_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第八条（节选）　各级人民政府应当采取措施，鼓励和支持单位和个人以捐赠、资助、提供技术服务等方式，参与历史文化名城、街区、名镇、名村的保护。
各级职责
-/
def check_40b7dda35bc5_8 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，鼓励和支持单位和个人以捐赠、资助、提供技术服务等方式，参与历史文化名城、街区、名镇、名村的保护", false⟩
theorem rule_40b7dda35bc5_8 (xs : List Entry) :
    review check_40b7dda35bc5_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40b7dda35bc5_8 x :=
  witness _ _
example : tests check_40b7dda35bc5_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十九条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_9ec180083ac7_39 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_9ec180083ac7_39 (xs : List Entry) :
    review check_9ec180083ac7_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ec180083ac7_39 x :=
  witness _ _
example : tests check_9ec180083ac7_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十六条（节选）　任何组织或者个人不得指定选谁或者不选谁。
普遍禁止
-/
def check_9ec180083ac7_46 : Rule := ⟨.publicActors, "任何组织或者个人", "指定选谁或者不选谁", true⟩
theorem rule_9ec180083ac7_46 (xs : List Entry) :
    review check_9ec180083ac7_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ec180083ac7_46 x :=
  witness _ _
example : tests check_9ec180083ac7_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责做好反不正当竞争相关工作。
县级以上职责
-/
def check_72fef06329bb_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责做好反不正当竞争相关工作", false⟩
theorem rule_72fef06329bb_4 (xs : List Entry) :
    review check_72fef06329bb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72fef06329bb_4 x :=
  witness _ _
example : tests check_72fef06329bb_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第十条（节选）　任何单位和个人不得收受贿赂，为经营者谋取交易机会或者竞争优势。
普遍禁止
-/
def check_72fef06329bb_10 : Rule := ⟨.publicActors, "任何单位和个人", "收受贿赂，为经营者谋取交易机会或者竞争优势", true⟩
theorem rule_72fef06329bb_10 (xs : List Entry) :
    review check_72fef06329bb_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72fef06329bb_10 x :=
  witness _ _
example : tests check_72fef06329bb_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好可再生能源开发利用的管理工作。
乡镇和街道职责
-/
def check_b1a3141355f3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好可再生能源开发利用的管理工作", false⟩
theorem rule_b1a3141355f3_5 (xs : List Entry) :
    review check_b1a3141355f3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1a3141355f3_5 x :=
  witness _ _
example : tests check_b1a3141355f3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第九条（节选）　县级以上人民政府可再生能源综合管理部门和有关部门、机构应当依法公布经批准的可再生能源开发利用规划及其执行情况，为公众提供咨询服务。
县级以上职责
-/
def check_b1a3141355f3_9 : Rule := ⟨.countyUp, "县级以上人民政府可再生能源综合管理部门和有关部门、机构", "依法公布经批准的可再生能源开发利用规划及其执行情况，为公众提供咨询服务", false⟩
theorem rule_b1a3141355f3_9 (xs : List Entry) :
    review check_b1a3141355f3_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1a3141355f3_9 x :=
  witness _ _
example : tests check_b1a3141355f3_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十二条（节选）　县级以上人民政府有关部门应当加强对台湾同胞投资企业的知识产权保护，依法处理侵犯台湾同胞投资企业知识产权的行为。
县级以上职责
-/
def check_68e78f9bb642_22 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对台湾同胞投资企业的知识产权保护，依法处理侵犯台湾同胞投资企业知识产权的行为", false⟩
theorem rule_68e78f9bb642_22 (xs : List Entry) :
    review check_68e78f9bb642_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68e78f9bb642_22 x :=
  witness _ _
example : tests check_68e78f9bb642_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会利用新时代文明实践场所、农村文化礼堂等基层公共文化场所，开展哲学社会科学普及活动。
乡镇和街道职责
-/
def check_847150fa57fb_21 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村（居）民委员会利用新时代文明实践场所、农村文化礼堂等基层公共文化场所，开展哲学社会科学普及活动", false⟩
theorem rule_847150fa57fb_21 (xs : List Entry) :
    review check_847150fa57fb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_847150fa57fb_21 x :=
  witness _ _
example : tests check_847150fa57fb_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第八条（节选）　任何单位和个人不得在国土空间规划体系之外另设其他空间规划。
普遍禁止
-/
def check_60cad60d0f0b_8 : Rule := ⟨.publicActors, "任何单位和个人", "在国土空间规划体系之外另设其他空间规划", true⟩
theorem rule_60cad60d0f0b_8 (xs : List Entry) :
    review check_60cad60d0f0b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60cad60d0f0b_8 x :=
  witness _ _
example : tests check_60cad60d0f0b_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当根据县（市、区）国防教育委员会制定的国防教育计划，组织所辖区域城乡居民开展国防教育活动。
乡镇和街道职责
-/
def check_f85d4123949c_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据县（市、区）国防教育委员会制定的国防教育计划，组织所辖区域城乡居民开展国防教育活动", false⟩
theorem rule_f85d4123949c_10 (xs : List Entry) :
    review check_f85d4123949c_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f85d4123949c_10 x :=
  witness _ _
example : tests check_f85d4123949c_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十二条（节选）　县级以上人民政府自然资源主管部门应当加强对耕地耕作层剥离工作的管理和指导，建立耕作层管理信息库，为开展耕地耕作层土壤剥离、储存和利用提供信息服务。
县级以上职责
-/
def check_e17812b3f9ad_22 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "加强对耕地耕作层剥离工作的管理和指导，建立耕作层管理信息库，为开展耕地耕作层土壤剥离、储存和利用提供信息服务", false⟩
theorem rule_e17812b3f9ad_22 (xs : List Entry) :
    review check_e17812b3f9ad_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e17812b3f9ad_22 x :=
  witness _ _
example : tests check_e17812b3f9ad_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十四条（节选）　县级以上人民政府农业农村主管部门应当采取措施引导农村集体经济组织及其成员，通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种。
县级以上职责
-/
def check_e17812b3f9ad_24 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "采取措施引导农村集体经济组织及其成员，通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种", false⟩
theorem rule_e17812b3f9ad_24 (xs : List Entry) :
    review check_e17812b3f9ad_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e17812b3f9ad_24 x :=
  witness _ _
example : tests check_e17812b3f9ad_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十条（节选）　县级以上人民政府自然资源、农业农村主管部门应当按照国家和省有关规定，通过合理确定宅基地规模和规划布局、用地指标专项管理、简化用地审批程序等方式加强农村村民建房保障。
县级以上职责
-/
def check_e17812b3f9ad_60 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、农业农村主管部门", "按照国家和省有关规定，通过合理确定宅基地规模和规划布局、用地指标专项管理、简化用地审批程序等方式加强农村村民建房保障", false⟩
theorem rule_e17812b3f9ad_60 (xs : List Entry) :
    review check_e17812b3f9ad_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e17812b3f9ad_60 x :=
  witness _ _
example : tests check_e17812b3f9ad_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第七条（节选）　县级以上人民政府有关部门应当建立健全投诉举报机制，公布统一受理方式，及时处理投诉举报。
县级以上职责
-/
def check_2aa226d2ee0f_7 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "建立健全投诉举报机制，公布统一受理方式，及时处理投诉举报", false⟩
theorem rule_2aa226d2ee0f_7 (xs : List Entry) :
    review check_2aa226d2ee0f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa226d2ee0f_7 x :=
  witness _ _
example : tests check_2aa226d2ee0f_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当协同中央金融管理部门派出机构共同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作，共同做好社会稳定维护工作。
县级以上职责
-/
def check_2aa226d2ee0f_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "协同中央金融管理部门派出机构共同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作，共同做好社会稳定维护工作", false⟩
theorem rule_2aa226d2ee0f_30 (xs : List Entry) :
    review check_2aa226d2ee0f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa226d2ee0f_30 x :=
  witness _ _
example : tests check_2aa226d2ee0f_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十六条（节选）　县级以上人民政府应当推动建立和完善为小型微型企业提供融资担保的政策性融资担保体系，建立健全风险补偿和政府性融资担保公司的资本持续补充机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制。
县级以上职责
-/
def check_2aa226d2ee0f_36 : Rule := ⟨.countyUp, "县级以上人民政府", "推动建立和完善为小型微型企业提供融资担保的政策性融资担保体系，建立健全风险补偿和政府性融资担保公司的资本持续补充机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制", false⟩
theorem rule_2aa226d2ee0f_36 (xs : List Entry) :
    review check_2aa226d2ee0f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa226d2ee0f_36 x :=
  witness _ _
example : tests check_2aa226d2ee0f_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第二十四条（节选）　县级以上人民政府国土资源、交通运输、水利等部门应当按照各自职责加强对交通、水利等基础设施建设工程的监督检查，督促落实地质灾害防治措施，防止地质灾害的发生。
县级以上职责
-/
def check_ae19cd47572f_24 : Rule := ⟨.countyUp, "县级以上人民政府国土资源、交通运输、水利等部门", "按照各自职责加强对交通、水利等基础设施建设工程的监督检查，督促落实地质灾害防治措施，防止地质灾害的发生", false⟩
theorem rule_ae19cd47572f_24 (xs : List Entry) :
    review check_ae19cd47572f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae19cd47572f_24 x :=
  witness _ _
example : tests check_ae19cd47572f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第八条（节选）　县级以上人民政府应当采取措施，确保土地利用总体规划确定的本行政区域内的基本农田数量不减少。
县级以上职责
-/
def check_f3076c6bc4a3_8 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，确保土地利用总体规划确定的本行政区域内的基本农田数量不减少", false⟩
theorem rule_f3076c6bc4a3_8 (xs : List Entry) :
    review check_f3076c6bc4a3_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3076c6bc4a3_8 x :=
  witness _ _
example : tests check_f3076c6bc4a3_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第十条（节选）　县级以上人民政府农业、土地、环境保护等行政主管部门应当按照各自职责，做好基本农田的地力分等定级、土壤肥力长期监测、环境污染监测和评价等工作，并定期向本级人民政府报告。
县级以上职责
-/
def check_f3076c6bc4a3_10 : Rule := ⟨.countyUp, "县级以上人民政府农业、土地、环境保护等行政主管部门", "按照各自职责，做好基本农田的地力分等定级、土壤肥力长期监测、环境污染监测和评价等工作，并定期向本级人民政府报告", false⟩
theorem rule_f3076c6bc4a3_10 (xs : List Entry) :
    review check_f3076c6bc4a3_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3076c6bc4a3_10 x :=
  witness _ _
example : tests check_f3076c6bc4a3_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第五十一条（节选）　县级以上人民政府应当制定重污染天气应急预案，向上一级人民政府生态环境主管部门备案，并向社会公布。
县级以上职责
-/
def check_54f0da2e9810_51 : Rule := ⟨.countyUp, "县级以上人民政府", "制定重污染天气应急预案，向上一级人民政府生态环境主管部门备案，并向社会公布", false⟩
theorem rule_54f0da2e9810_51 (xs : List Entry) :
    review check_54f0da2e9810_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54f0da2e9810_51 x :=
  witness _ _
example : tests check_54f0da2e9810_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好大运河遗产保护管理的相关工作。
县级以上职责
-/
def check_eba578d8fae2_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好大运河遗产保护管理的相关工作", false⟩
theorem rule_eba578d8fae2_5 (xs : List Entry) :
    review check_eba578d8fae2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eba578d8fae2_5 x :=
  witness _ _
example : tests check_eba578d8fae2_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三条（节选）　县级以上地方各级人民政府应当加强对失业保险工作的领导，把失业保险事业纳入国民经济和社会发展规划，保证失业保险基金的征集和失业保险待遇的给付。
县级以上职责
-/
def check_42b2993ab379_3 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强对失业保险工作的领导，把失业保险事业纳入国民经济和社会发展规划，保证失业保险基金的征集和失业保险待遇的给付", false⟩
theorem rule_42b2993ab379_3 (xs : List Entry) :
    review check_42b2993ab379_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42b2993ab379_3 x :=
  witness _ _
example : tests check_42b2993ab379_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第六条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处做好妇女权益保障工作。
村居委员会职责
-/
def check_a5c2b52a8d2a_6 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处做好妇女权益保障工作", false⟩
theorem rule_a5c2b52a8d2a_6 (xs : List Entry) :
    review check_a5c2b52a8d2a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5c2b52a8d2a_6 x :=
  witness _ _
example : tests check_a5c2b52a8d2a_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当通过统筹开发公益性岗位和开展手工、家政、电商直播等技能培训的方式，帮助女性就业困难人员就地就近就业增收。
县级以上职责
-/
def check_a5c2b52a8d2a_27 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "通过统筹开发公益性岗位和开展手工、家政、电商直播等技能培训的方式，帮助女性就业困难人员就地就近就业增收", false⟩
theorem rule_a5c2b52a8d2a_27 (xs : List Entry) :
    review check_a5c2b52a8d2a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5c2b52a8d2a_27 x :=
  witness _ _
example : tests check_a5c2b52a8d2a_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十五条（节选）　县级以上人民政府应当采取措施，增加幼儿园男性教师的数量。
县级以上职责
-/
def check_0c1cdcfae74b_25 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，增加幼儿园男性教师的数量", false⟩
theorem rule_0c1cdcfae74b_25 (xs : List Entry) :
    review check_0c1cdcfae74b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c1cdcfae74b_25 x :=
  witness _ _
example : tests check_0c1cdcfae74b_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十七条（节选）　县级以上人民政府应当采取措施，逐步改善和提高幼儿园劳动合同制教师、保育员的工资待遇。
县级以上职责
-/
def check_0c1cdcfae74b_27 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，逐步改善和提高幼儿园劳动合同制教师、保育员的工资待遇", false⟩
theorem rule_0c1cdcfae74b_27 (xs : List Entry) :
    review check_0c1cdcfae74b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c1cdcfae74b_27 x :=
  witness _ _
example : tests check_0c1cdcfae74b_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第四条（节选）　任何组织或者个人不得利用宗教干预行政、司法、教育等国家职能的实施。
普遍禁止
-/
def check_438661073c0e_4 : Rule := ⟨.publicActors, "任何组织或者个人", "利用宗教干预行政、司法、教育等国家职能的实施", true⟩
theorem rule_438661073c0e_4 (xs : List Entry) :
    review check_438661073c0e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438661073c0e_4 x :=
  witness _ _
example : tests check_438661073c0e_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十四条（节选）　各级人民政府应当依法妥善处理宗教团体、宗教活动场所的土地使用、房产等历史遗留问题。
各级职责
-/
def check_438661073c0e_14 : Rule := ⟨.localLevels, "各级人民政府", "依法妥善处理宗教团体、宗教活动场所的土地使用、房产等历史遗留问题", false⟩
theorem rule_438661073c0e_14 (xs : List Entry) :
    review check_438661073c0e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438661073c0e_14 x :=
  witness _ _
example : tests check_438661073c0e_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十九条（节选）　村民委员会、居民委员会应当协助乡（镇）人民政府、街道办事处对宗教临时活动地点的活动进行监督管理。
村居委员会职责
-/
def check_438661073c0e_19 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡（镇）人民政府、街道办事处对宗教临时活动地点的活动进行监督管理", false⟩
theorem rule_438661073c0e_19 (xs : List Entry) :
    review check_438661073c0e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438661073c0e_19 x :=
  witness _ _
example : tests check_438661073c0e_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十条（节选）　任何组织或者个人不得在宗教活动场所、宗教临时活动地点内进行不同信仰和不同教派之间的宣传和争执。
普遍禁止
-/
def check_438661073c0e_20 : Rule := ⟨.publicActors, "任何组织或者个人", "在宗教活动场所、宗教临时活动地点内进行不同信仰和不同教派之间的宣传和争执", true⟩
theorem rule_438661073c0e_20 (xs : List Entry) :
    review check_438661073c0e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438661073c0e_20 x :=
  witness _ _
example : tests check_438661073c0e_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第五条（节选）　各级人民政府应当对青年、少年、儿童的体育活动给予特别保障，为老年人、残疾人参加体育活动提供方便。
各级职责
-/
def check_f0cabe18ee21_5 : Rule := ⟨.localLevels, "各级人民政府", "对青年、少年、儿童的体育活动给予特别保障，为老年人、残疾人参加体育活动提供方便", false⟩
theorem rule_f0cabe18ee21_5 (xs : List Entry) :
    review check_f0cabe18ee21_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0cabe18ee21_5 x :=
  witness _ _
example : tests check_f0cabe18ee21_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好农业技术推广的相关工作。
县级以上职责
-/
def check_f05d2daff2d5_3 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好农业技术推广的相关工作", false⟩
theorem rule_f05d2daff2d5_3 (xs : List Entry) :
    review check_f05d2daff2d5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f05d2daff2d5_3 x :=
  witness _ _
example : tests check_f05d2daff2d5_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第十二条（节选）　各级人民政府应当支持各类农业技术协会、研究会、学会等群众性科技组织开展工作，发挥其在推广农业技术中的作用。
各级职责
-/
def check_f05d2daff2d5_12 : Rule := ⟨.localLevels, "各级人民政府", "支持各类农业技术协会、研究会、学会等群众性科技组织开展工作，发挥其在推广农业技术中的作用", false⟩
theorem rule_f05d2daff2d5_12 (xs : List Entry) :
    review check_f05d2daff2d5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f05d2daff2d5_12 x :=
  witness _ _
example : tests check_f05d2daff2d5_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四条（节选）　任何组织和个人不得剥夺和非法限制农村集体经济组织成员承包土地的权利。
普遍禁止
-/
def check_368ae3638870_4 : Rule := ⟨.publicActors, "任何组织和个人", "剥夺和非法限制农村集体经济组织成员承包土地的权利", true⟩
theorem rule_368ae3638870_4 (xs : List Entry) :
    review check_368ae3638870_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_368ae3638870_4 x :=
  witness _ _
example : tests check_368ae3638870_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第五条（节选）　各级人民政府应当根据实际情况和归侨、侨眷的特点，给予适当照顾。
各级职责
-/
def check_964c4b0f9b44_5 : Rule := ⟨.localLevels, "各级人民政府", "根据实际情况和归侨、侨眷的特点，给予适当照顾", false⟩
theorem rule_964c4b0f9b44_5 (xs : List Entry) :
    review check_964c4b0f9b44_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_964c4b0f9b44_5 x :=
  witness _ _
example : tests check_964c4b0f9b44_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十六条（节选）　县级以上人民政府民政部门应当加强对合作开展公开募捐活动的行政指导。
县级以上职责
-/
def check_1d33ab4920b9_16 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "加强对合作开展公开募捐活动的行政指导", false⟩
theorem rule_1d33ab4920b9_16 (xs : List Entry) :
    review check_1d33ab4920b9_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d33ab4920b9_16 x :=
  witness _ _
example : tests check_1d33ab4920b9_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十八条（节选）　县级以上人民政府民政、教育等部门应当采取措施，促进慈善事业的理论研究、组织管理、项目实施、专业服务和宣传推广等方面的人才培养。
县级以上职责
-/
def check_1d33ab4920b9_28 : Rule := ⟨.countyUp, "县级以上人民政府民政、教育等部门", "采取措施，促进慈善事业的理论研究、组织管理、项目实施、专业服务和宣传推广等方面的人才培养", false⟩
theorem rule_1d33ab4920b9_28 (xs : List Entry) :
    review check_1d33ab4920b9_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d33ab4920b9_28 x :=
  witness _ _
example : tests check_1d33ab4920b9_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十九条（节选）　县级以上人民政府应当加大对扶贫济困类慈善活动的支持力度，按照国家有关规定实行特殊的优惠政策。
县级以上职责
-/
def check_1d33ab4920b9_29 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对扶贫济困类慈善活动的支持力度，按照国家有关规定实行特殊的优惠政策", false⟩
theorem rule_1d33ab4920b9_29 (xs : List Entry) :
    review check_1d33ab4920b9_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d33ab4920b9_29 x :=
  witness _ _
example : tests check_1d33ab4920b9_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第四条（节选）　县级以上人民政府及其有关部门应当安排专项经费，用于教师进修院校、教师培训基地的建设和教师培训。
县级以上职责
-/
def check_8862429a8bcc_4 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "安排专项经费，用于教师进修院校、教师培训基地的建设和教师培训", false⟩
theorem rule_8862429a8bcc_4 (xs : List Entry) :
    review check_8862429a8bcc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8862429a8bcc_4 x :=
  witness _ _
example : tests check_8862429a8bcc_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十二条（节选）　县级以上人民政府应当加强血站建设，配备与血站履行工作职责相适应的人员、设施和设备，保障献血服务、血液安全专项经费，保证采供血工作正常运行。
县级以上职责
-/
def check_652dc64df345_12 : Rule := ⟨.countyUp, "县级以上人民政府", "加强血站建设，配备与血站履行工作职责相适应的人员、设施和设备，保障献血服务、血液安全专项经费，保证采供血工作正常运行", false⟩
theorem rule_652dc64df345_12 (xs : List Entry) :
    review check_652dc64df345_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_652dc64df345_12 x :=
  witness _ _
example : tests check_652dc64df345_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十九条（节选）　各级人民政府及其有关部门应当创造条件，发挥老年人的专长和作用。
各级职责
-/
def check_a606f180ae58_29 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "创造条件，发挥老年人的专长和作用", false⟩
theorem rule_a606f180ae58_29 (xs : List Entry) :
    review check_a606f180ae58_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a606f180ae58_29 x :=
  witness _ _
example : tests check_a606f180ae58_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内的节能监督管理工作。
乡镇和街道职责
-/
def check_c8c53797ea94_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内的节能监督管理工作", false⟩
theorem rule_c8c53797ea94_7 (xs : List Entry) :
    review check_c8c53797ea94_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8c53797ea94_7 x :=
  witness _ _
example : tests check_c8c53797ea94_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十三条（节选）　县级以上人民政府应当根据产业结构调整指导目录，加快淘汰落后的耗能过高的用能产品、设备和生产工艺。
县级以上职责
-/
def check_c8c53797ea94_13 : Rule := ⟨.countyUp, "县级以上人民政府", "根据产业结构调整指导目录，加快淘汰落后的耗能过高的用能产品、设备和生产工艺", false⟩
theorem rule_c8c53797ea94_13 (xs : List Entry) :
    review check_c8c53797ea94_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8c53797ea94_13 x :=
  witness _ _
example : tests check_c8c53797ea94_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十五条（节选）　县级以上人民政府应当组织财政、发展改革、住房城乡建设、交通运输、水行政、审计等部门，建立健全对工程造价咨询企业、注册造价工程师参与政府投资项目招标投标活动的信用考核机制，加强对政府投资项目的工程结算审核工作的管理和监督。
县级以上职责
-/
def check_0c47ceb99515_15 : Rule := ⟨.countyUp, "县级以上人民政府", "组织财政、发展改革、住房城乡建设、交通运输、水行政、审计等部门，建立健全对工程造价咨询企业、注册造价工程师参与政府投资项目招标投标活动的信用考核机制，加强对政府投资项目的工程结算审核工作的管理和监督", false⟩
theorem rule_0c47ceb99515_15 (xs : List Entry) :
    review check_0c47ceb99515_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c47ceb99515_15 x :=
  witness _ _
example : tests check_0c47ceb99515_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第十七条（节选）　县级以上人民政府及其教育、人力资源和社会保障等部门应当鼓励高等院校和职业技术学校开设家庭教育相关课程，支持高等院校、职业技术学校、培训机构等开展家庭教育指导人才培训。
县级以上职责
-/
def check_454992841977_17 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、人力资源和社会保障等部门", "鼓励高等院校和职业技术学校开设家庭教育相关课程，支持高等院校、职业技术学校、培训机构等开展家庭教育指导人才培训", false⟩
theorem rule_454992841977_17 (xs : List Entry) :
    review check_454992841977_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_454992841977_17 x :=
  witness _ _
example : tests check_454992841977_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第二十四条（节选）　村民委员会、居民委员会应当利用文化礼堂、名人旧居等场所，组织开展家教家风家训教育活动。
村居委员会职责
-/
def check_454992841977_24 : Rule := ⟨.committees, "村民委员会、居民委员会", "利用文化礼堂、名人旧居等场所，组织开展家教家风家训教育活动", false⟩
theorem rule_454992841977_24 (xs : List Entry) :
    review check_454992841977_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_454992841977_24 x :=
  witness _ _
example : tests check_454992841977_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当采取措施，支持家政服务机构利用社区综合服务中心等现有社区公共服务设施设立服务网点，进驻社区信息平台，提供便捷惠民的家电维修、管道疏通、专业清洗、上门开锁等具有社区特点的家用设施物品维修保养服务。
乡镇和街道职责
-/
def check_78ffd45f68da_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "采取措施，支持家政服务机构利用社区综合服务中心等现有社区公共服务设施设立服务网点，进驻社区信息平台，提供便捷惠民的家电维修、管道疏通、专业清洗、上门开锁等具有社区特点的家用设施物品维修保养服务", false⟩
theorem rule_78ffd45f68da_34 (xs : List Entry) :
    review check_78ffd45f68da_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78ffd45f68da_34 x :=
  witness _ _
example : tests check_78ffd45f68da_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二十九条（节选）　各级人民政府应当在组织领导、工作力量、经费保障、考核考评等方面，加强重点县（市、区）、重点街道、重点社区的城市民族工作。
各级职责
-/
def check_adda88e9c657_29 : Rule := ⟨.localLevels, "各级人民政府", "在组织领导、工作力量、经费保障、考核考评等方面，加强重点县（市、区）、重点街道、重点社区的城市民族工作", false⟩
theorem rule_adda88e9c657_29 (xs : List Entry) :
    review check_adda88e9c657_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_adda88e9c657_29 x :=
  witness _ _
example : tests check_adda88e9c657_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照规定职责，落实促进就业相关政策措施，做好劳动力就业状况和用人单位用工情况调查、就业政策宣传、就业创业培训、就业服务、就业援助等工作。
乡镇和街道职责
-/
def check_14fe127ce9b8_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，落实促进就业相关政策措施，做好劳动力就业状况和用人单位用工情况调查、就业政策宣传、就业创业培训、就业服务、就业援助等工作", false⟩
theorem rule_14fe127ce9b8_6 (xs : List Entry) :
    review check_14fe127ce9b8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14fe127ce9b8_6 x :=
  witness _ _
example : tests check_14fe127ce9b8_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第二十一条（节选）　县级以上人民政府及有关部门应当加强创业服务体系建设，制定支持经营主体设立、融资以及生产经营等方面的扶持措施，提供多层次创业服务。
县级以上职责
-/
def check_14fe127ce9b8_21 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "加强创业服务体系建设，制定支持经营主体设立、融资以及生产经营等方面的扶持措施，提供多层次创业服务", false⟩
theorem rule_14fe127ce9b8_21 (xs : List Entry) :
    review check_14fe127ce9b8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14fe127ce9b8_21 x :=
  witness _ _
example : tests check_14fe127ce9b8_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第三十八条（节选）　县级以上人民政府及有关部门应当在资金、人才等方面给予相应支持。
县级以上职责
-/
def check_14fe127ce9b8_38 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "在资金、人才等方面给予相应支持", false⟩
theorem rule_14fe127ce9b8_38 (xs : List Entry) :
    review check_14fe127ce9b8_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14fe127ce9b8_38 x :=
  witness _ _
example : tests check_14fe127ce9b8_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好工伤保险相关工作。
县级以上职责
-/
def check_01e6c2befb13_3 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好工伤保险相关工作", false⟩
theorem rule_01e6c2befb13_3 (xs : List Entry) :
    review check_01e6c2befb13_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01e6c2befb13_3 x :=
  witness _ _
example : tests check_01e6c2befb13_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三十八条（节选）　各级人民政府及有关部门应当推进自治、法治、德治、智治相融合的基层社会治理体系建设，畅通和规范群众诉求表达、利益协调、权益保障通道，完善正确处理新形势下人民内部矛盾机制，及时把矛盾纠纷化解在基层、消除在萌芽状态。
各级职责
-/
def check_444d655d7443_38 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "推进自治、法治、德治、智治相融合的基层社会治理体系建设，畅通和规范群众诉求表达、利益协调、权益保障通道，完善正确处理新形势下人民内部矛盾机制，及时把矛盾纠纷化解在基层、消除在萌芽状态", false⟩
theorem rule_444d655d7443_38 (xs : List Entry) :
    review check_444d655d7443_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_38 x :=
  witness _ _
example : tests check_444d655d7443_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处应当按照规定划分网格，配备网格管理人员和专职（兼职）网格员，落实管理措施，加强网格日常管理。
乡镇和街道职责
-/
def check_444d655d7443_41 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定划分网格，配备网格管理人员和专职（兼职）网格员，落实管理措施，加强网格日常管理", false⟩
theorem rule_444d655d7443_41 (xs : List Entry) :
    review check_444d655d7443_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_41 x :=
  witness _ _
example : tests check_444d655d7443_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十四条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当建立健全社会矛盾纠纷多元预防调处化解机制，完善人民调解、行政调解、司法调解联动工作体系，推动调解、仲裁、行政裁决、行政复议、诉讼等有机衔接，依法及时化解社会矛盾纠纷。
各级职责
-/
def check_444d655d7443_44 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "建立健全社会矛盾纠纷多元预防调处化解机制，完善人民调解、行政调解、司法调解联动工作体系，推动调解、仲裁、行政裁决、行政复议、诉讼等有机衔接，依法及时化解社会矛盾纠纷", false⟩
theorem rule_444d655d7443_44 (xs : List Entry) :
    review check_444d655d7443_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_44 x :=
  witness _ _
example : tests check_444d655d7443_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五十五条（节选）　县级以上人民政府及公安、住房城乡建设、数据管理、消防救援等部门应当按照职责分工，推进智慧平安社区网络建设，提升智能化安防水平。
县级以上职责
-/
def check_444d655d7443_55 : Rule := ⟨.countyUp, "县级以上人民政府及公安、住房城乡建设、数据管理、消防救援等部门", "按照职责分工，推进智慧平安社区网络建设，提升智能化安防水平", false⟩
theorem rule_444d655d7443_55 (xs : List Entry) :
    review check_444d655d7443_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_55 x :=
  witness _ _
example : tests check_444d655d7443_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五十七条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当严格规范公正文明执法和司法，全面落实行政执法责任制和司法责任制，完善综合行政执法体系，建立健全执法司法制约监督机制，提升执法司法的质量、效率和公信力。
各级职责
-/
def check_444d655d7443_57 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "严格规范公正文明执法和司法，全面落实行政执法责任制和司法责任制，完善综合行政执法体系，建立健全执法司法制约监督机制，提升执法司法的质量、效率和公信力", false⟩
theorem rule_444d655d7443_57 (xs : List Entry) :
    review check_444d655d7443_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_57 x :=
  witness _ _
example : tests check_444d655d7443_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五十九条（节选）　各级人民政府及有关部门应当建立健全志愿服务组织和志愿者参与平安建设工作的机制和渠道，完善相应培训、激励和管理制度，为志愿服务提供保障。
各级职责
-/
def check_444d655d7443_59 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "建立健全志愿服务组织和志愿者参与平安建设工作的机制和渠道，完善相应培训、激励和管理制度，为志愿服务提供保障", false⟩
theorem rule_444d655d7443_59 (xs : List Entry) :
    review check_444d655d7443_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444d655d7443_59 x :=
  witness _ _
example : tests check_444d655d7443_59 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第三条（节选）　县级以上人民政府及其有关部门应当采取措施，促进监理市场的培育和规范。
县级以上职责
-/
def check_7de2d199d388_3 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "采取措施，促进监理市场的培育和规范", false⟩
theorem rule_7de2d199d388_3 (xs : List Entry) :
    review check_7de2d199d388_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7de2d199d388_3 x :=
  witness _ _
example : tests check_7de2d199d388_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十七条（节选）　县级以上人民政府应当规范开发区政府债务管理，加强全口径债务风险监测。
县级以上职责
-/
def check_5c1378a6bab0_17 : Rule := ⟨.countyUp, "县级以上人民政府", "规范开发区政府债务管理，加强全口径债务风险监测", false⟩
theorem rule_5c1378a6bab0_17 (xs : List Entry) :
    review check_5c1378a6bab0_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c1378a6bab0_17 x :=
  witness _ _
example : tests check_5c1378a6bab0_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处应当根据县（市、区）兵役机关的安排和要求，设立兵役登记站，并告示和书面通知户籍在本辖区的适龄公民按时履行兵役登记手续。
乡镇和街道职责
-/
def check_639556777e20_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据县（市、区）兵役机关的安排和要求，设立兵役登记站，并告示和书面通知户籍在本辖区的适龄公民按时履行兵役登记手续", false⟩
theorem rule_639556777e20_12 (xs : List Entry) :
    review check_639556777e20_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_639556777e20_12 x :=
  witness _ _
example : tests check_639556777e20_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处应当将批准服现役的应征公民名单张榜公布，接受社会监督。
乡镇和街道职责
-/
def check_639556777e20_24 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将批准服现役的应征公民名单张榜公布，接受社会监督", false⟩
theorem rule_639556777e20_24 (xs : List Entry) :
    review check_639556777e20_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_639556777e20_24 x :=
  witness _ _
example : tests check_639556777e20_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助民政部门以及其他有关部门做好与志愿服务有关的工作。
乡镇和街道职责
-/
def check_9333a2f21fd9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助民政部门以及其他有关部门做好与志愿服务有关的工作", false⟩
theorem rule_9333a2f21fd9_5 (xs : List Entry) :
    review check_9333a2f21fd9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9333a2f21fd9_5 x :=
  witness _ _
example : tests check_9333a2f21fd9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十五条（节选）　任何组织和个人不得私分、挪用、截留或者侵占志愿服务组织和用于志愿服务活动的财物。
普遍禁止
-/
def check_9333a2f21fd9_25 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占志愿服务组织和用于志愿服务活动的财物", true⟩
theorem rule_9333a2f21fd9_25 (xs : List Entry) :
    review check_9333a2f21fd9_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9333a2f21fd9_25 x :=
  witness _ _
example : tests check_9333a2f21fd9_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第六条（节选）　县级以上人民政府应当将乡村寄递物流体系建设纳入公共基础设施建设范围，落实财政支出责任，推进乡村寄递物流综合服务站建设。
县级以上职责
-/
def check_8621638f3179_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将乡村寄递物流体系建设纳入公共基础设施建设范围，落实财政支出责任，推进乡村寄递物流综合服务站建设", false⟩
theorem rule_8621638f3179_6 (xs : List Entry) :
    review check_8621638f3179_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8621638f3179_6 x :=
  witness _ _
example : tests check_8621638f3179_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门、邮政管理机构应当加快培育数字快递新业态和新模式，支持企业应用数字化技术推动快件收寄、分拣、运输、投递等作业链和上下游产业链、供应链的标准化、网络化、智能化，支持企业按照规定探索无人机、无人车等运载工具在快递作业场景的应用，推动快递业数字化发展。
县级以上职责
-/
def check_8621638f3179_21 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、邮政管理机构", "加快培育数字快递新业态和新模式，支持企业应用数字化技术推动快件收寄、分拣、运输、投递等作业链和上下游产业链、供应链的标准化、网络化、智能化，支持企业按照规定探索无人机、无人车等运载工具在快递作业场景的应用，推动快递业数字化发展", false⟩
theorem rule_8621638f3179_21 (xs : List Entry) :
    review check_8621638f3179_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8621638f3179_21 x :=
  witness _ _
example : tests check_8621638f3179_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门、邮政管理机构应当推动快递业数据资源的汇聚整合以及与公共数据的融合应用，引导和鼓励快递经营企业建设产业链、供应链服务平台，支持平台经营者共建共享、融合创新。
县级以上职责
-/
def check_8621638f3179_22 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、邮政管理机构", "推动快递业数据资源的汇聚整合以及与公共数据的融合应用，引导和鼓励快递经营企业建设产业链、供应链服务平台，支持平台经营者共建共享、融合创新", false⟩
theorem rule_8621638f3179_22 (xs : List Entry) :
    review check_8621638f3179_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8621638f3179_22 x :=
  witness _ _
example : tests check_8621638f3179_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当协助、配合住房城乡建设主管部门做好房屋使用安全监督管理工作。
县级以上职责
-/
def check_3386188d33d6_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "协助、配合住房城乡建设主管部门做好房屋使用安全监督管理工作", false⟩
theorem rule_3386188d33d6_4 (xs : List Entry) :
    review check_3386188d33d6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3386188d33d6_4 x :=
  witness _ _
example : tests check_3386188d33d6_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第六条（节选）　县级以上人民政府应当建立健全长三角一卡通服务管理机制，督促和指导相关部门做好相关工作。
县级以上职责
-/
def check_5b730631ccdc_6 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全长三角一卡通服务管理机制，督促和指导相关部门做好相关工作", false⟩
theorem rule_5b730631ccdc_6 (xs : List Entry) :
    review check_5b730631ccdc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b730631ccdc_6 x :=
  witness _ _
example : tests check_5b730631ccdc_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十八条（节选）　县级以上人民政府财政部门应当将代收政府非税收入的商业银行、非银行支付机构名单向社会公布。
县级以上职责
-/
def check_bfbeabfd8dc9_18 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "将代收政府非税收入的商业银行、非银行支付机构名单向社会公布", false⟩
theorem rule_bfbeabfd8dc9_18 (xs : List Entry) :
    review check_bfbeabfd8dc9_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfbeabfd8dc9_18 x :=
  witness _ _
example : tests check_bfbeabfd8dc9_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二十条（节选）　任何单位和个人不得擅自决定缓收、减收、免收政府非税收入。
普遍禁止
-/
def check_bfbeabfd8dc9_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自决定缓收、减收、免收政府非税收入", true⟩
theorem rule_bfbeabfd8dc9_20 (xs : List Entry) :
    review check_bfbeabfd8dc9_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfbeabfd8dc9_20 x :=
  witness _ _
example : tests check_bfbeabfd8dc9_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二十一条（节选）　县级以上人民政府财政部门应当根据政府非税收入的不同性质、特点实行分类管理，建立健全管理制度。
县级以上职责
-/
def check_bfbeabfd8dc9_21 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "根据政府非税收入的不同性质、特点实行分类管理，建立健全管理制度", false⟩
theorem rule_bfbeabfd8dc9_21 (xs : List Entry) :
    review check_bfbeabfd8dc9_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfbeabfd8dc9_21 x :=
  witness _ _
example : tests check_bfbeabfd8dc9_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第三十三条（节选）　县级以上人民政府及其财政、价格部门应当加强对政府非税收入管理情况的监督检查，定期组织开展政府非税收入情况的评估和项目、标准的清理，及时制止和纠正违法执收政府非税收入的行为。
县级以上职责
-/
def check_bfbeabfd8dc9_33 : Rule := ⟨.countyUp, "县级以上人民政府及其财政、价格部门", "加强对政府非税收入管理情况的监督检查，定期组织开展政府非税收入情况的评估和项目、标准的清理，及时制止和纠正违法执收政府非税收入的行为", false⟩
theorem rule_bfbeabfd8dc9_33 (xs : List Entry) :
    review check_bfbeabfd8dc9_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfbeabfd8dc9_33 x :=
  witness _ _
example : tests check_bfbeabfd8dc9_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第九条（节选）　县级以上人民政府应当按照长三角区域一体化发展等国家战略要求，加强数字经济发展跨省域合作，推动重大数字基础设施共建共享、公共数据标准统一、公共数据资源共享开放、智能制造协同发展，以及区域一体化协同治理和治理数字化应用。
县级以上职责
-/
def check_8874c67ea657_9 : Rule := ⟨.countyUp, "县级以上人民政府", "按照长三角区域一体化发展等国家战略要求，加强数字经济发展跨省域合作，推动重大数字基础设施共建共享、公共数据标准统一、公共数据资源共享开放、智能制造协同发展，以及区域一体化协同治理和治理数字化应用", false⟩
theorem rule_8874c67ea657_9 (xs : List Entry) :
    review check_8874c67ea657_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8874c67ea657_9 x :=
  witness _ _
example : tests check_8874c67ea657_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第三十六条（节选）　县级以上人民政府应当推动建立政府监管、平台自治、行业自律、公众参与的多元共治体系，通过治理数字化促进数字经济发展。
县级以上职责
-/
def check_8874c67ea657_36 : Rule := ⟨.countyUp, "县级以上人民政府", "推动建立政府监管、平台自治、行业自律、公众参与的多元共治体系，通过治理数字化促进数字经济发展", false⟩
theorem rule_8874c67ea657_36 (xs : List Entry) :
    review check_8874c67ea657_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8874c67ea657_36 x :=
  witness _ _
example : tests check_8874c67ea657_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第三十九条（节选）　县级以上人民政府应当推进经济调节、市场监管、社会治理、生态环境保护、政府自身运行等领域的数字化应用体系建设，逐步实现政府履职全业务、全流程数字化，提高政府科学决策、高效监管、精准治理水平。
县级以上职责
-/
def check_8874c67ea657_39 : Rule := ⟨.countyUp, "县级以上人民政府", "推进经济调节、市场监管、社会治理、生态环境保护、政府自身运行等领域的数字化应用体系建设，逐步实现政府履职全业务、全流程数字化，提高政府科学决策、高效监管、精准治理水平", false⟩
theorem rule_8874c67ea657_39 (xs : List Entry) :
    review check_8874c67ea657_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8874c67ea657_39 x :=
  witness _ _
example : tests check_8874c67ea657_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第四十条（节选）　县级以上人民政府应当加强乡村数字基础设施建设，促进现代信息技术在乡村产业发展、公共服务、农村集体资产管理等领域的综合应用，提升乡村治理水平。
县级以上职责
-/
def check_8874c67ea657_40 : Rule := ⟨.countyUp, "县级以上人民政府", "加强乡村数字基础设施建设，促进现代信息技术在乡村产业发展、公共服务、农村集体资产管理等领域的综合应用，提升乡村治理水平", false⟩
theorem rule_8874c67ea657_40 (xs : List Entry) :
    review check_8874c67ea657_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8874c67ea657_40 x :=
  witness _ _
example : tests check_8874c67ea657_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第四十七条（节选）　县级以上人民政府应当完善产业投资基金投资融资机制，引导社会资本投资数字经济领域重大项目，拓宽数字经济企业融资渠道。
县级以上职责
-/
def check_8874c67ea657_47 : Rule := ⟨.countyUp, "县级以上人民政府", "完善产业投资基金投资融资机制，引导社会资本投资数字经济领域重大项目，拓宽数字经济企业融资渠道", false⟩
theorem rule_8874c67ea657_47 (xs : List Entry) :
    review check_8874c67ea657_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8874c67ea657_47 x :=
  witness _ _
example : tests check_8874c67ea657_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十一条（节选）　任何单位或者个人不得为他人非法设置、使用无线电台（站）提供场所、设备等便利条件。
普遍禁止
-/
def check_733d5bc98035_11 : Rule := ⟨.publicActors, "任何单位或者个人", "为他人非法设置、使用无线电台（站）提供场所、设备等便利条件", true⟩
theorem rule_733d5bc98035_11 (xs : List Entry) :
    review check_733d5bc98035_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_733d5bc98035_11 x :=
  witness _ _
example : tests check_733d5bc98035_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第三十条（节选）　县级以上人民政府应当采取措施，鼓励、引导水污染事故易发的区域和企业实行环境污染责任保险制度。
县级以上职责
-/
def check_cd402b52b1fa_30 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，鼓励、引导水污染事故易发的区域和企业实行环境污染责任保险制度", false⟩
theorem rule_cd402b52b1fa_30 (xs : List Entry) :
    review check_cd402b52b1fa_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd402b52b1fa_30 x :=
  witness _ _
example : tests check_cd402b52b1fa_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当通过政府购买服务、补助补贴、奖励激励等方式，支持社会工作服务机构、社会工作者参与未成年人保护工作，开展家庭教育指导服务，为未成年人提供心理辅导、行为干预、教育转化、社会调查、社会观护、康复救助、监护及收养评估等专业服务。
县级以上职责
-/
def check_ccccba7c81f0_31 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "通过政府购买服务、补助补贴、奖励激励等方式，支持社会工作服务机构、社会工作者参与未成年人保护工作，开展家庭教育指导服务，为未成年人提供心理辅导、行为干预、教育转化、社会调查、社会观护、康复救助、监护及收养评估等专业服务", false⟩
theorem rule_ccccba7c81f0_31 (xs : List Entry) :
    review check_ccccba7c81f0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccccba7c81f0_31 x :=
  witness _ _
example : tests check_ccccba7c81f0_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第十一条（节选）　县级以上人民政府机关事务主管部门以及发展改革、财政、自然资源主管部门应当会同有关部门，结合人员编制、办公与业务需要等情况，编制本级机关办公用房配置保障规划，优化办公用房布局，共享配套附属设施。
县级以上职责
-/
def check_85e494e48f28_11 : Rule := ⟨.countyUp, "县级以上人民政府机关事务主管部门以及发展改革、财政、自然资源主管部门", "会同有关部门，结合人员编制、办公与业务需要等情况，编制本级机关办公用房配置保障规划，优化办公用房布局，共享配套附属设施", false⟩
theorem rule_85e494e48f28_11 (xs : List Entry) :
    review check_85e494e48f28_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85e494e48f28_11 x :=
  witness _ _
example : tests check_85e494e48f28_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三条（节选）　各级人民政府应当加强档案工作，建立健全档案机构，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_d499ecdbddb1_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，建立健全档案机构，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_d499ecdbddb1_3 (xs : List Entry) :
    review check_d499ecdbddb1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d499ecdbddb1_3 x :=
  witness _ _
example : tests check_d499ecdbddb1_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当指定人员负责管理本单位的档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_d499ecdbddb1_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员负责管理本单位的档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导", false⟩
theorem rule_d499ecdbddb1_9 (xs : List Entry) :
    review check_d499ecdbddb1_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d499ecdbddb1_9 x :=
  witness _ _
example : tests check_d499ecdbddb1_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十六条（节选）　县级以上人民政府应当按照国家规定和有关标准，建设、更新本行政区域的国家档案馆馆舍，提供档案长久安全保管场所和设施，满足档案收集、整理、保护和利用等工作需要。
县级以上职责
-/
def check_d499ecdbddb1_26 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定和有关标准，建设、更新本行政区域的国家档案馆馆舍，提供档案长久安全保管场所和设施，满足档案收集、整理、保护和利用等工作需要", false⟩
theorem rule_d499ecdbddb1_26 (xs : List Entry) :
    review check_d499ecdbddb1_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d499ecdbddb1_26 x :=
  witness _ _
example : tests check_d499ecdbddb1_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十二条（节选）　各级人民政府、森林消防指挥部（所）以及林业行政主管部门应当组织开展经常性的森林消防宣传工作，普及森林消防的法律法规知识和安全避险知识，提高全社会的森林防火意识。
各级职责
-/
def check_d5c92af4539d_12 : Rule := ⟨.localLevels, "各级人民政府、森林消防指挥部（所）以及林业行政主管部门", "组织开展经常性的森林消防宣传工作，普及森林消防的法律法规知识和安全避险知识，提高全社会的森林防火意识", false⟩
theorem rule_d5c92af4539d_12 (xs : List Entry) :
    review check_d5c92af4539d_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5c92af4539d_12 x :=
  witness _ _
example : tests check_d5c92af4539d_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十三条（节选）　各级人民政府、森林消防指挥部（所）以及林业行政主管部门应当组织开展经常性的森林消防安全检查，做好全年森林消防预防和扑救工作。
各级职责
-/
def check_d5c92af4539d_13 : Rule := ⟨.localLevels, "各级人民政府、森林消防指挥部（所）以及林业行政主管部门", "组织开展经常性的森林消防安全检查，做好全年森林消防预防和扑救工作", false⟩
theorem rule_d5c92af4539d_13 (xs : List Entry) :
    review check_d5c92af4539d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5c92af4539d_13 x :=
  witness _ _
example : tests check_d5c92af4539d_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十四条（节选）　任何单位、个人应当无偿为报警提供便利。
普遍义务
-/
def check_d5c92af4539d_24 : Rule := ⟨.publicActors, "任何单位、个人", "无偿为报警提供便利", false⟩
theorem rule_d5c92af4539d_24 (xs : List Entry) :
    review check_d5c92af4539d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5c92af4539d_24 x :=
  witness _ _
example : tests check_d5c92af4539d_24 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三条（节选）　各级人民政府应当制订本行政区域内的林业发展规划和实施计划，实行林业建设目标管理。
各级职责
-/
def check_1c112990b7c6_3 : Rule := ⟨.localLevels, "各级人民政府", "制订本行政区域内的林业发展规划和实施计划，实行林业建设目标管理", false⟩
theorem rule_1c112990b7c6_3 (xs : List Entry) :
    review check_1c112990b7c6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c112990b7c6_3 x :=
  witness _ _
example : tests check_1c112990b7c6_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
