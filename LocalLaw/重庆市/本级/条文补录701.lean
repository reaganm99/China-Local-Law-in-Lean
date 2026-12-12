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

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十五条（节选）　各级人民政府应当根据经济社会发展状况和继续教育需要，逐步增加继续教育经费投入。
各级职责
-/
def check_a0da3fb73045_15 : Rule := ⟨.localLevels, "各级人民政府", "根据经济社会发展状况和继续教育需要，逐步增加继续教育经费投入", false⟩
theorem rule_a0da3fb73045_15 (xs : List Entry) :
    review check_a0da3fb73045_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0da3fb73045_15 x :=
  witness _ _
example : tests check_a0da3fb73045_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当为辖区内中医药的推广、应用提供支持，发挥中医药在基本医疗卫生服务中的作用。
乡镇和街道职责
-/
def check_d630eb2dfddc_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为辖区内中医药的推广、应用提供支持，发挥中医药在基本医疗卫生服务中的作用", false⟩
theorem rule_d630eb2dfddc_4 (xs : List Entry) :
    review check_d630eb2dfddc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d630eb2dfddc_4 x :=
  witness _ _
example : tests check_d630eb2dfddc_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十一条（节选）　任何单位或者个人不得伪造、变造或者通过购买、租借等非法手段获取《中医诊所备案证》开展中医诊疗活动。
普遍禁止
-/
def check_d630eb2dfddc_21 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造或者通过购买、租借等非法手段获取《中医诊所备案证》开展中医诊疗活动", true⟩
theorem rule_d630eb2dfddc_21 (xs : List Entry) :
    review check_d630eb2dfddc_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d630eb2dfddc_21 x :=
  witness _ _
example : tests check_d630eb2dfddc_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责做好相关义务教育实施工作。
乡镇和街道职责
-/
def check_309203bf7c3a_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好相关义务教育实施工作", false⟩
theorem rule_309203bf7c3a_3 (xs : List Entry) :
    review check_309203bf7c3a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_309203bf7c3a_3 x :=
  witness _ _
example : tests check_309203bf7c3a_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四条（节选）　各级人民政府应当将乡村振兴工作纳入国民经济和社会发展规划，建立健全考核评价制度、工作年度报告制度和监督检查制度，组织推进乡村振兴战略的实施。
各级职责
-/
def check_50f12768379e_4 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴工作纳入国民经济和社会发展规划，建立健全考核评价制度、工作年度报告制度和监督检查制度，组织推进乡村振兴战略的实施", false⟩
theorem rule_50f12768379e_4 (xs : List Entry) :
    review check_50f12768379e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_4 x :=
  witness _ _
example : tests check_50f12768379e_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第七条（节选）　各级人民政府及有关部门应当广泛宣传乡村振兴法律法规和政策，弘扬乡村振兴先进经验、先进事迹，鼓励媒体积极开展对乡村振兴战略的公益宣传，营造实施乡村振兴战略的良好社会氛围。
各级职责
-/
def check_50f12768379e_7 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "广泛宣传乡村振兴法律法规和政策，弘扬乡村振兴先进经验、先进事迹，鼓励媒体积极开展对乡村振兴战略的公益宣传，营造实施乡村振兴战略的良好社会氛围", false⟩
theorem rule_50f12768379e_7 (xs : List Entry) :
    review check_50f12768379e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_7 x :=
  witness _ _
example : tests check_50f12768379e_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十一条（节选）　各级人民政府应当依法保护耕地和永久基本农田，根据农用地分类管理制度，建设粮食生产功能区和重要农产品生产保护区，加强撂荒地监管和利用。
各级职责
-/
def check_50f12768379e_11 : Rule := ⟨.localLevels, "各级人民政府", "依法保护耕地和永久基本农田，根据农用地分类管理制度，建设粮食生产功能区和重要农产品生产保护区，加强撂荒地监管和利用", false⟩
theorem rule_50f12768379e_11 (xs : List Entry) :
    review check_50f12768379e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_11 x :=
  witness _ _
example : tests check_50f12768379e_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十二条（节选）　各级人民政府应当健全农民种粮收益保障机制，加快发展农业社会化服务，支持农业服务公司、农民合作社、农村集体经济组织、基层供销合作社等发展生产托管服务，开展订单农业、加工物流、产品营销等，提高种粮综合效益。
各级职责
-/
def check_50f12768379e_12 : Rule := ⟨.localLevels, "各级人民政府", "健全农民种粮收益保障机制，加快发展农业社会化服务，支持农业服务公司、农民合作社、农村集体经济组织、基层供销合作社等发展生产托管服务，开展订单农业、加工物流、产品营销等，提高种粮综合效益", false⟩
theorem rule_50f12768379e_12 (xs : List Entry) :
    review check_50f12768379e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_12 x :=
  witness _ _
example : tests check_50f12768379e_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十八条（节选）　各级人民政府应当结合本地实际，优化农产品结构，统筹农产品生产、加工、流通、服务等全产业链布局，重点发展现代山地特色高效农业产业，培育壮大优势特色产业集群。
各级职责
-/
def check_50f12768379e_18 : Rule := ⟨.localLevels, "各级人民政府", "结合本地实际，优化农产品结构，统筹农产品生产、加工、流通、服务等全产业链布局，重点发展现代山地特色高效农业产业，培育壮大优势特色产业集群", false⟩
theorem rule_50f12768379e_18 (xs : List Entry) :
    review check_50f12768379e_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_18 x :=
  witness _ _
example : tests check_50f12768379e_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十九条（节选）　各级人民政府应当支持乡村邮政、快递、物流体系和农产品仓储保鲜冷链设施建设，完善设施层级和网络布局，推动物流集聚，建立健全覆盖城乡的冷链物流配送体系。
各级职责
-/
def check_50f12768379e_19 : Rule := ⟨.localLevels, "各级人民政府", "支持乡村邮政、快递、物流体系和农产品仓储保鲜冷链设施建设，完善设施层级和网络布局，推动物流集聚，建立健全覆盖城乡的冷链物流配送体系", false⟩
theorem rule_50f12768379e_19 (xs : List Entry) :
    review check_50f12768379e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_19 x :=
  witness _ _
example : tests check_50f12768379e_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十三条（节选）　各级人民政府应当加强乡村医疗卫生队伍建设，建立完善乡村医疗卫生人员待遇保障机制，推进紧密型县域医疗卫生共同体建设，支持市、区县医疗卫生机构与乡村医疗卫生机构开展对口帮扶，提高乡村医疗卫生服务能力。
各级职责
-/
def check_50f12768379e_23 : Rule := ⟨.localLevels, "各级人民政府", "加强乡村医疗卫生队伍建设，建立完善乡村医疗卫生人员待遇保障机制，推进紧密型县域医疗卫生共同体建设，支持市、区县医疗卫生机构与乡村医疗卫生机构开展对口帮扶，提高乡村医疗卫生服务能力", false⟩
theorem rule_50f12768379e_23 (xs : List Entry) :
    review check_50f12768379e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_23 x :=
  witness _ _
example : tests check_50f12768379e_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十条（节选）　各级人民政府及其相关部门应当加强对乡村文物古迹、历史文化名镇名村、传统村落、少数民族特色村寨、历史建筑、农业文化遗产、灌溉工程遗产、非物质文化遗产、地名文化遗产、红色遗址等文化资源的调查、监测和评估，落实保护、传承措施。
各级职责
-/
def check_50f12768379e_30 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "加强对乡村文物古迹、历史文化名镇名村、传统村落、少数民族特色村寨、历史建筑、农业文化遗产、灌溉工程遗产、非物质文化遗产、地名文化遗产、红色遗址等文化资源的调查、监测和评估，落实保护、传承措施", false⟩
theorem rule_50f12768379e_30 (xs : List Entry) :
    review check_50f12768379e_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_30 x :=
  witness _ _
example : tests check_50f12768379e_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十一条（节选）　各级人民政府应当整合乡村文化资源，鼓励培育乡村文化品牌，建设义务教育阶段劳动实践基地，发挥乡村学校对乡村精神文明建设的促进作用，推进乡村文化产业与乡村旅游、康养等产业融合发展。
各级职责
-/
def check_50f12768379e_31 : Rule := ⟨.localLevels, "各级人民政府", "整合乡村文化资源，鼓励培育乡村文化品牌，建设义务教育阶段劳动实践基地，发挥乡村学校对乡村精神文明建设的促进作用，推进乡村文化产业与乡村旅游、康养等产业融合发展", false⟩
theorem rule_50f12768379e_31 (xs : List Entry) :
    review check_50f12768379e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_31 x :=
  witness _ _
example : tests check_50f12768379e_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十三条（节选）　各级人民政府应当实施国土综合整治和生态修复，建立耕地养护、修复、休耕和森林河流湖泊休养生息制度，开展荒漠化、石漠化、水土流失综合治理，加强农业、林业有害生物防治和长江上游生态保护带、大巴山区、武陵山区、大娄山区等重要生态系统的保护、修复。
各级职责
-/
def check_50f12768379e_33 : Rule := ⟨.localLevels, "各级人民政府", "实施国土综合整治和生态修复，建立耕地养护、修复、休耕和森林河流湖泊休养生息制度，开展荒漠化、石漠化、水土流失综合治理，加强农业、林业有害生物防治和长江上游生态保护带、大巴山区、武陵山区、大娄山区等重要生态系统的保护、修复", false⟩
theorem rule_50f12768379e_33 (xs : List Entry) :
    review check_50f12768379e_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_33 x :=
  witness _ _
example : tests check_50f12768379e_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十五条（节选）　各级人民政府应当加强生态环境保护宣传，普及法律法规和科学知识，增强村民节约意识、环保意识、生态意识。
各级职责
-/
def check_50f12768379e_35 : Rule := ⟨.localLevels, "各级人民政府", "加强生态环境保护宣传，普及法律法规和科学知识，增强村民节约意识、环保意识、生态意识", false⟩
theorem rule_50f12768379e_35 (xs : List Entry) :
    review check_50f12768379e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_35 x :=
  witness _ _
example : tests check_50f12768379e_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十七条（节选）　各级人民政府应当加强乡村住房建设管理和服务，建立农村住房安全动态监测机制，落实农村住房质量安全管理制度和相关技术标准，引导农民建设功能现代、结构安全、成本经济、绿色环保，与乡村环境相协调、相对集中的宜居住房。
各级职责
-/
def check_50f12768379e_37 : Rule := ⟨.localLevels, "各级人民政府", "加强乡村住房建设管理和服务，建立农村住房安全动态监测机制，落实农村住房质量安全管理制度和相关技术标准，引导农民建设功能现代、结构安全、成本经济、绿色环保，与乡村环境相协调、相对集中的宜居住房", false⟩
theorem rule_50f12768379e_37 (xs : List Entry) :
    review check_50f12768379e_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_37 x :=
  witness _ _
example : tests check_50f12768379e_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十条（节选）　各级人民政府应当引导和支持农村集体经济组织发挥依法管理集体资产、合理开发集体资源、发展集体经济、服务集体成员等方面的作用，优化利益分配机制，推动实现农村集体资产保值增值，保障农村集体经济组织的独立运营和发展壮大。
各级职责
-/
def check_50f12768379e_40 : Rule := ⟨.localLevels, "各级人民政府", "引导和支持农村集体经济组织发挥依法管理集体资产、合理开发集体资源、发展集体经济、服务集体成员等方面的作用，优化利益分配机制，推动实现农村集体资产保值增值，保障农村集体经济组织的独立运营和发展壮大", false⟩
theorem rule_50f12768379e_40 (xs : List Entry) :
    review check_50f12768379e_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_40 x :=
  witness _ _
example : tests check_50f12768379e_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十二条（节选）　各级人民政府应当加大乡村法治宣传教育力度，培育法治文化，增强农村基层干部法治观念，引导农村居民尊法学法守法用法。
各级职责
-/
def check_50f12768379e_42 : Rule := ⟨.localLevels, "各级人民政府", "加大乡村法治宣传教育力度，培育法治文化，增强农村基层干部法治观念，引导农村居民尊法学法守法用法", false⟩
theorem rule_50f12768379e_42 (xs : List Entry) :
    review check_50f12768379e_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_42 x :=
  witness _ _
example : tests check_50f12768379e_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十六条（节选）　各级人民政府应当坚持优势互补、错位发展、有序竞争、相互融合，围绕推动农业高质量发展、强化农业科技支撑、拓展农产品市场等方面深化成渝地区农业合作，建设成渝现代高效特色农业带。
各级职责
-/
def check_50f12768379e_46 : Rule := ⟨.localLevels, "各级人民政府", "坚持优势互补、错位发展、有序竞争、相互融合，围绕推动农业高质量发展、强化农业科技支撑、拓展农产品市场等方面深化成渝地区农业合作，建设成渝现代高效特色农业带", false⟩
theorem rule_50f12768379e_46 (xs : List Entry) :
    review check_50f12768379e_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_46 x :=
  witness _ _
example : tests check_50f12768379e_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十二条（节选）　各级人民政府应当建立健全乡村便民服务体系，促进政务服务信息化智能化发展，提升乡村政务服务水平和村民办事便捷程度。
各级职责
-/
def check_50f12768379e_52 : Rule := ⟨.localLevels, "各级人民政府", "建立健全乡村便民服务体系，促进政务服务信息化智能化发展，提升乡村政务服务水平和村民办事便捷程度", false⟩
theorem rule_50f12768379e_52 (xs : List Entry) :
    review check_50f12768379e_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_52 x :=
  witness _ _
example : tests check_50f12768379e_52 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十四条（节选）　各级人民政府应当采取措施促进农村人才、土地、资金、产业、信息等要素的城乡融合，畅通流通渠道，重点引导城市生产要素向乡村流动。
各级职责
-/
def check_50f12768379e_54 : Rule := ⟨.localLevels, "各级人民政府", "采取措施促进农村人才、土地、资金、产业、信息等要素的城乡融合，畅通流通渠道，重点引导城市生产要素向乡村流动", false⟩
theorem rule_50f12768379e_54 (xs : List Entry) :
    review check_50f12768379e_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_54 x :=
  witness _ _
example : tests check_50f12768379e_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十五条（节选）　各级人民政府应当推动形成平等竞争、规范有序、城乡统一的人力资源市场，健全城乡均等的公共就业创业服务体系，落实城乡劳动者平等就业、同工同酬制度，依法保障农民工工资支付、社会保障等合法权益。
各级职责
-/
def check_50f12768379e_55 : Rule := ⟨.localLevels, "各级人民政府", "推动形成平等竞争、规范有序、城乡统一的人力资源市场，健全城乡均等的公共就业创业服务体系，落实城乡劳动者平等就业、同工同酬制度，依法保障农民工工资支付、社会保障等合法权益", false⟩
theorem rule_50f12768379e_55 (xs : List Entry) :
    review check_50f12768379e_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_55 x :=
  witness _ _
example : tests check_50f12768379e_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十七条（节选）　各级人民政府应当按照国家有关规定调整完善土地使用权出让收入使用范围，逐步提高农业农村投入比例，集中支持乡村振兴重点任务。
各级职责
-/
def check_50f12768379e_57 : Rule := ⟨.localLevels, "各级人民政府", "按照国家有关规定调整完善土地使用权出让收入使用范围，逐步提高农业农村投入比例，集中支持乡村振兴重点任务", false⟩
theorem rule_50f12768379e_57 (xs : List Entry) :
    review check_50f12768379e_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50f12768379e_57 x :=
  witness _ _
example : tests check_50f12768379e_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好人力资源市场培育、服务和监督管理等基础性工作。
乡镇和街道职责
-/
def check_36aa6ed1d30c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好人力资源市场培育、服务和监督管理等基础性工作", false⟩
theorem rule_36aa6ed1d30c_5 (xs : List Entry) :
    review check_36aa6ed1d30c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36aa6ed1d30c_5 x :=
  witness _ _
example : tests check_36aa6ed1d30c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十八条（节选）　任何单位和个人不得擅自拆除、损毁人民防空工程和原有设备设施。
普遍禁止
-/
def check_5bd3ef40f0e4_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、损毁人民防空工程和原有设备设施", true⟩
theorem rule_5bd3ef40f0e4_28 (xs : List Entry) :
    review check_5bd3ef40f0e4_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bd3ef40f0e4_28 x :=
  witness _ _
example : tests check_5bd3ef40f0e4_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六条（节选）　任何组织和个人不得利用营商环境评价谋取利益。
普遍禁止
-/
def check_f5a18c8da102_6 : Rule := ⟨.publicActors, "任何组织和个人", "利用营商环境评价谋取利益", true⟩
theorem rule_f5a18c8da102_6 (xs : List Entry) :
    review check_f5a18c8da102_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5a18c8da102_6 x :=
  witness _ _
example : tests check_f5a18c8da102_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十三条（节选）　各级人民政府及有关部门应当按照普法责任制的要求，将涉及市场主体的法律、法规、规章、规范性文件等主动精准向市场主体进行法治宣传教育解读，引导市场主体合法经营、依法维护自身合法权益。
各级职责
-/
def check_f5a18c8da102_73 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "按照普法责任制的要求，将涉及市场主体的法律、法规、规章、规范性文件等主动精准向市场主体进行法治宣传教育解读，引导市场主体合法经营、依法维护自身合法权益", false⟩
theorem rule_f5a18c8da102_73 (xs : List Entry) :
    review check_f5a18c8da102_73 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5a18c8da102_73 x :=
  witness _ _
example : tests check_f5a18c8da102_73 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持基层供销合作社加强与农村集体经济组织和农民的利益联结，完善市场运作机制，发挥为农服务作用。
乡镇和街道职责
-/
def check_b6d4c568f101_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持基层供销合作社加强与农村集体经济组织和农民的利益联结，完善市场运作机制，发挥为农服务作用", false⟩
theorem rule_b6d4c568f101_4 (xs : List Entry) :
    review check_b6d4c568f101_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b6d4c568f101_4 x :=
  witness _ _
example : tests check_b6d4c568f101_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十八条（节选）　任何单位和个人不得侵占投资者财产及其合法收益。
普遍禁止
-/
def check_6021afe05ab6_38 : Rule := ⟨.publicActors, "任何单位和个人", "侵占投资者财产及其合法收益", true⟩
theorem rule_6021afe05ab6_38 (xs : List Entry) :
    review check_6021afe05ab6_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6021afe05ab6_38 x :=
  witness _ _
example : tests check_6021afe05ab6_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当将全民健身工作纳入基层公共文化服务体系，组织、协调本辖区的全民健身活动，指导、支持村（居）民委员会开展全民健身活动。
乡镇和街道职责
-/
def check_324ff434fc20_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将全民健身工作纳入基层公共文化服务体系，组织、协调本辖区的全民健身活动，指导、支持村（居）民委员会开展全民健身活动", false⟩
theorem rule_324ff434fc20_5 (xs : List Entry) :
    review check_324ff434fc20_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_324ff434fc20_5 x :=
  witness _ _
example : tests check_324ff434fc20_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十九条（节选）　任何单位或者个人不得侵占公共体育设施建设预留地或者改变其用途。
普遍禁止
-/
def check_324ff434fc20_19 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占公共体育设施建设预留地或者改变其用途", true⟩
theorem rule_324ff434fc20_19 (xs : List Entry) :
    review check_324ff434fc20_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_324ff434fc20_19 x :=
  witness _ _
example : tests check_324ff434fc20_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当对备案的健身社会组织、健身团队开展健身活动给予场地等支持。
乡镇和街道职责
-/
def check_324ff434fc20_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对备案的健身社会组织、健身团队开展健身活动给予场地等支持", false⟩
theorem rule_324ff434fc20_37 (xs : List Entry) :
    review check_324ff434fc20_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_324ff434fc20_37 x :=
  witness _ _
example : tests check_324ff434fc20_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十二条（节选）　任何单位和个人不得侵占公共汽车客运服务设施用地或者违法改变用地使用性质。
普遍禁止
-/
def check_e8bbcef12b25_12 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共汽车客运服务设施用地或者违法改变用地使用性质", true⟩
theorem rule_e8bbcef12b25_12 (xs : List Entry) :
    review check_e8bbcef12b25_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8bbcef12b25_12 x :=
  witness _ _
example : tests check_e8bbcef12b25_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十三条（节选）　任何单位和个人不得擅自占用、迁移、拆除公共汽车客运服务设施或者改变其用途和功能。
普遍禁止
-/
def check_e8bbcef12b25_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、迁移、拆除公共汽车客运服务设施或者改变其用途和功能", true⟩
theorem rule_e8bbcef12b25_13 (xs : List Entry) :
    review check_e8bbcef12b25_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8bbcef12b25_13 x :=
  witness _ _
example : tests check_e8bbcef12b25_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第七条（节选）　村民委员会、居民委员会应当协助有关部门做好养犬管理工作，开展依法养犬、文明养犬宣传教育，收集辖区养犬信息，引导、督促养犬人遵守养犬行为规范。
村居委员会职责
-/
def check_94ba3c592b64_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助有关部门做好养犬管理工作，开展依法养犬、文明养犬宣传教育，收集辖区养犬信息，引导、督促养犬人遵守养犬行为规范", false⟩
theorem rule_94ba3c592b64_7 (xs : List Entry) :
    review check_94ba3c592b64_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ba3c592b64_7 x :=
  witness _ _
example : tests check_94ba3c592b64_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第六条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织作用，协助开展养老服务工作。
村居委员会职责
-/
def check_d1e863f783fb_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织作用，协助开展养老服务工作", false⟩
theorem rule_d1e863f783fb_6 (xs : List Entry) :
    review check_d1e863f783fb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1e863f783fb_6 x :=
  witness _ _
example : tests check_d1e863f783fb_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当根据实际需要，采取定期上门入户、电话视频、远程监测等方式，探访关爱辖区内的独居、失能、重残、高龄等老年人，提供精神慰藉、政策宣讲、需求转介和紧急救援等服务。
乡镇和街道职责
-/
def check_d1e863f783fb_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据实际需要，采取定期上门入户、电话视频、远程监测等方式，探访关爱辖区内的独居、失能、重残、高龄等老年人，提供精神慰藉、政策宣讲、需求转介和紧急救援等服务", false⟩
theorem rule_d1e863f783fb_34 (xs : List Entry) :
    review check_d1e863f783fb_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1e863f783fb_34 x :=
  witness _ _
example : tests check_d1e863f783fb_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当加强对农业机械化促进工作的服务和指导。
乡镇和街道职责
-/
def check_546193f402a3_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对农业机械化促进工作的服务和指导", false⟩
theorem rule_546193f402a3_3 (xs : List Entry) :
    review check_546193f402a3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_546193f402a3_3 x :=
  witness _ _
example : tests check_546193f402a3_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第五条（节选）　村（居）民委员会应当协助做好村道相关工作。
村居委员会职责
-/
def check_ad3359e67892_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好村道相关工作", false⟩
theorem rule_ad3359e67892_5 (xs : List Entry) :
    review check_ad3359e67892_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad3359e67892_5 x :=
  witness _ _
example : tests check_ad3359e67892_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十三条（节选）　各级人民政府应当在农村开展爱国卫生运动，普及健康教育，宣传卫生科学知识，做好农村环境卫生、食品卫生、学校卫生和劳动卫生工作。
各级职责
-/
def check_d6e6436cdffa_13 : Rule := ⟨.localLevels, "各级人民政府", "在农村开展爱国卫生运动，普及健康教育，宣传卫生科学知识，做好农村环境卫生、食品卫生、学校卫生和劳动卫生工作", false⟩
theorem rule_d6e6436cdffa_13 (xs : List Entry) :
    review check_d6e6436cdffa_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6e6436cdffa_13 x :=
  witness _ _
example : tests check_d6e6436cdffa_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十四条（节选）　各级人民政府应当把农村改水、改厕纳入村镇建设规划和农田水利设施建设规划。
各级职责
-/
def check_d6e6436cdffa_14 : Rule := ⟨.localLevels, "各级人民政府", "把农村改水、改厕纳入村镇建设规划和农田水利设施建设规划", false⟩
theorem rule_d6e6436cdffa_14 (xs : List Entry) :
    review check_d6e6436cdffa_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6e6436cdffa_14 x :=
  witness _ _
example : tests check_d6e6436cdffa_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当从扶持老、少、边、穷地区发展的经费中安排一定经费用于老、少、边、穷地区农村合作医疗。
县级以上职责
-/
def check_d6e6436cdffa_17 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "从扶持老、少、边、穷地区发展的经费中安排一定经费用于老、少、边、穷地区农村合作医疗", false⟩
theorem rule_d6e6436cdffa_17 (xs : List Entry) :
    review check_d6e6436cdffa_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6e6436cdffa_17 x :=
  witness _ _
example : tests check_d6e6436cdffa_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第二十二条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_366746c519ba_22 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_366746c519ba_22 (xs : List Entry) :
    review check_366746c519ba_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_366746c519ba_22 x :=
  witness _ _
example : tests check_366746c519ba_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十条（节选）　任何单位或者个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_ddf2fb5a196c_40 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志牌", true⟩
theorem rule_ddf2fb5a196c_40 (xs : List Entry) :
    review check_ddf2fb5a196c_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddf2fb5a196c_40 x :=
  witness _ _
example : tests check_ddf2fb5a196c_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第八条（节选）　任何组织和个人不得收受、承诺收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势。
普遍禁止
-/
def check_1e0c451093a7_8 : Rule := ⟨.publicActors, "任何组织和个人", "收受、承诺收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势", true⟩
theorem rule_1e0c451093a7_8 (xs : List Entry) :
    review check_1e0c451093a7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e0c451093a7_8 x :=
  witness _ _
example : tests check_1e0c451093a7_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合做好辖区内房屋征收与补偿的相关工作。
乡镇和街道职责
-/
def check_5ece454ddfa6_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好辖区内房屋征收与补偿的相关工作", false⟩
theorem rule_5ece454ddfa6_4 (xs : List Entry) :
    review check_5ece454ddfa6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ece454ddfa6_4 x :=
  witness _ _
example : tests check_5ece454ddfa6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十八条（节选）　任何组织或者个人不得违法干预征收评估活动或者评估结果。
普遍禁止
-/
def check_5ece454ddfa6_28 : Rule := ⟨.publicActors, "任何组织或者个人", "违法干预征收评估活动或者评估结果", true⟩
theorem rule_5ece454ddfa6_28 (xs : List Entry) :
    review check_5ece454ddfa6_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ece454ddfa6_28 x :=
  witness _ _
example : tests check_5ece454ddfa6_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当明确人员负责国防教育工作。
乡镇和街道职责
-/
def check_ea413b64fcc3_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确人员负责国防教育工作", false⟩
theorem rule_ea413b64fcc3_7 (xs : List Entry) :
    review check_ea413b64fcc3_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea413b64fcc3_7 x :=
  witness _ _
example : tests check_ea413b64fcc3_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第十四条（节选）　居民委员会、村民委员会应当将国防教育纳入精神文明建设的内容，做好国防教育工作。
村居委员会职责
-/
def check_ea413b64fcc3_14 : Rule := ⟨.committees, "居民委员会、村民委员会", "将国防教育纳入精神文明建设的内容，做好国防教育工作", false⟩
theorem rule_ea413b64fcc3_14 (xs : List Entry) :
    review check_ea413b64fcc3_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea413b64fcc3_14 x :=
  witness _ _
example : tests check_ea413b64fcc3_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照法定职责，做好辖区内的土地管理和监督工作。
乡镇和街道职责
-/
def check_22e4e7aa1373_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照法定职责，做好辖区内的土地管理和监督工作", false⟩
theorem rule_22e4e7aa1373_4 (xs : List Entry) :
    review check_22e4e7aa1373_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e4e7aa1373_4 x :=
  witness _ _
example : tests check_22e4e7aa1373_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十七条（节选）　各级人民政府应当严格执行国土空间规划和土地利用年度计划，确保本行政区域内耕地总量不减少、质量不降低。
各级职责
-/
def check_22e4e7aa1373_17 : Rule := ⟨.localLevels, "各级人民政府", "严格执行国土空间规划和土地利用年度计划，确保本行政区域内耕地总量不减少、质量不降低", false⟩
theorem rule_22e4e7aa1373_17 (xs : List Entry) :
    review check_22e4e7aa1373_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e4e7aa1373_17 x :=
  witness _ _
example : tests check_22e4e7aa1373_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十八条（节选）　乡（镇）人民政府、街道办事处应当按照规定履行相应管理职责。
乡镇和街道职责
-/
def check_22e4e7aa1373_28 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照规定履行相应管理职责", false⟩
theorem rule_22e4e7aa1373_28 (xs : List Entry) :
    review check_22e4e7aa1373_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e4e7aa1373_28 x :=
  witness _ _
example : tests check_22e4e7aa1373_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十三条（节选）　乡（镇）人民政府、街道办事处应当建立宅基地用地建房审批管理台账，归档留存有关资料，定期将审批情况报有关部门备案。
乡镇和街道职责
-/
def check_22e4e7aa1373_63 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立宅基地用地建房审批管理台账，归档留存有关资料，定期将审批情况报有关部门备案", false⟩
theorem rule_22e4e7aa1373_63 (xs : List Entry) :
    review check_22e4e7aa1373_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e4e7aa1373_63 x :=
  witness _ _
example : tests check_22e4e7aa1373_63 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置、拆除、移动、涂改、遮挡、损毁地名标志。
普遍禁止
-/
def check_57ba35863e8a_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、拆除、移动、涂改、遮挡、损毁地名标志", true⟩
theorem rule_57ba35863e8a_22 (xs : List Entry) :
    review check_57ba35863e8a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57ba35863e8a_22 x :=
  witness _ _
example : tests check_57ba35863e8a_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十一条（节选）　任何单位和个人不得妨碍或者阻挠地质灾害防治工作。
普遍禁止
-/
def check_f7dc296989df_11 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍或者阻挠地质灾害防治工作", true⟩
theorem rule_f7dc296989df_11 (xs : List Entry) :
    review check_f7dc296989df_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7dc296989df_11 x :=
  witness _ _
example : tests check_f7dc296989df_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第四条（节选）　各级人民政府应当建立健全最低生活保障工作体系和工作机构，明确工作职责，保障工作经费。
各级职责
-/
def check_5d91112b9b8a_4 : Rule := ⟨.localLevels, "各级人民政府", "建立健全最低生活保障工作体系和工作机构，明确工作职责，保障工作经费", false⟩
theorem rule_5d91112b9b8a_4 (xs : List Entry) :
    review check_5d91112b9b8a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d91112b9b8a_4 x :=
  witness _ _
example : tests check_5d91112b9b8a_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当建立最低生活保障统计台账，执行统计报表制度。
乡镇和街道职责
-/
def check_5d91112b9b8a_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立最低生活保障统计台账，执行统计报表制度", false⟩
theorem rule_5d91112b9b8a_32 (xs : List Entry) :
    review check_5d91112b9b8a_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d91112b9b8a_32 x :=
  witness _ _
example : tests check_5d91112b9b8a_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_be7bfb6ca5d0_3 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_be7bfb6ca5d0_3 (xs : List Entry) :
    review check_be7bfb6ca5d0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be7bfb6ca5d0_3 x :=
  witness _ _
example : tests check_be7bfb6ca5d0_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第五条（节选）　任何组织和个人不得侵害基层法律服务工作者的合法权益。
普遍禁止
-/
def check_6ddbca4bca15_5 : Rule := ⟨.publicActors, "任何组织和个人", "侵害基层法律服务工作者的合法权益", true⟩
theorem rule_6ddbca4bca15_5 (xs : List Entry) :
    review check_6ddbca4bca15_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ddbca4bca15_5 x :=
  witness _ _
example : tests check_6ddbca4bca15_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第五十三条（节选）　乡（镇）人民政府、街道办事处应当加强对辖区内天然气管道建设的巡查，及时将新建、改建、扩建天然气设施的情况报告天然气管理部门。
乡镇和街道职责
-/
def check_bb459f0b56b4_53 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对辖区内天然气管道建设的巡查，及时将新建、改建、扩建天然气设施的情况报告天然气管理部门", false⟩
theorem rule_bb459f0b56b4_53 (xs : List Entry) :
    review check_bb459f0b56b4_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb459f0b56b4_53 x :=
  witness _ _
example : tests check_bb459f0b56b4_53 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十一条（节选）　各级人民政府应当加强妇科疾病和乳腺疾病的普查和预防工作。
各级职责
-/
def check_9d665c54bbbc_31 : Rule := ⟨.localLevels, "各级人民政府", "加强妇科疾病和乳腺疾病的普查和预防工作", false⟩
theorem rule_9d665c54bbbc_31 (xs : List Entry) :
    review check_9d665c54bbbc_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d665c54bbbc_31 x :=
  witness _ _
example : tests check_9d665c54bbbc_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十一条（节选）　任何单位和个人不得压制、打击、报复申诉人、检举人、控告人。
普遍禁止
-/
def check_9d665c54bbbc_51 : Rule := ⟨.publicActors, "任何单位和个人", "压制、打击、报复申诉人、检举人、控告人", true⟩
theorem rule_9d665c54bbbc_51 (xs : List Entry) :
    review check_9d665c54bbbc_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d665c54bbbc_51 x :=
  witness _ _
example : tests check_9d665c54bbbc_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十二条（节选）　本市各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_a75e051f3c19_12 : Rule := ⟨.localLevels, "本市各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_a75e051f3c19_12 (xs : List Entry) :
    review check_a75e051f3c19_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a75e051f3c19_12 x :=
  witness _ _
example : tests check_a75e051f3c19_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六十二条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_2a1150c521ab_62 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_2a1150c521ab_62 (xs : List Entry) :
    review check_2a1150c521ab_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a1150c521ab_62 x :=
  witness _ _
example : tests check_2a1150c521ab_62 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十八条（节选）　各级人民政府应当结合实际，在技术、场地、设备、人员等方面，为公众开展群众性文化活动提供支持和帮助。
各级职责
-/
def check_e5e70d0fa486_38 : Rule := ⟨.localLevels, "各级人民政府", "结合实际，在技术、场地、设备、人员等方面，为公众开展群众性文化活动提供支持和帮助", false⟩
theorem rule_e5e70d0fa486_38 (xs : List Entry) :
    review check_e5e70d0fa486_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5e70d0fa486_38 x :=
  witness _ _
example : tests check_e5e70d0fa486_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十四条（节选）　任何单位和个人不得侵占、挪用公共文化服务资金。
普遍禁止
-/
def check_e5e70d0fa486_44 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、挪用公共文化服务资金", true⟩
theorem rule_e5e70d0fa486_44 (xs : List Entry) :
    review check_e5e70d0fa486_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5e70d0fa486_44 x :=
  witness _ _
example : tests check_e5e70d0fa486_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当组织指导村（居）民委员会、公安派出所、司法所、基层妇联组织等及时排查化解家庭矛盾纠纷，预防家庭暴力的发生。
乡镇和街道职责
-/
def check_dc0456dfb0b0_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织指导村（居）民委员会、公安派出所、司法所、基层妇联组织等及时排查化解家庭矛盾纠纷，预防家庭暴力的发生", false⟩
theorem rule_dc0456dfb0b0_17 (xs : List Entry) :
    review check_dc0456dfb0b0_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc0456dfb0b0_17 x :=
  witness _ _
example : tests check_dc0456dfb0b0_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人大常委会的监督。
各级职责
-/
def check_5da8a2c44507_5 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人大常委会的监督", false⟩
theorem rule_5da8a2c44507_5 (xs : List Entry) :
    review check_5da8a2c44507_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5da8a2c44507_5 x :=
  witness _ _
example : tests check_5da8a2c44507_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第四条（节选）　各级人民政府应当加强教师队伍建设，改善教师的工作、学习和生活条件，保障教师依法享有的权益，提高教师的社会地位。
各级职责
-/
def check_24fccb016346_4 : Rule := ⟨.localLevels, "各级人民政府", "加强教师队伍建设，改善教师的工作、学习和生活条件，保障教师依法享有的权益，提高教师的社会地位", false⟩
theorem rule_24fccb016346_4 (xs : List Entry) :
    review check_24fccb016346_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24fccb016346_4 x :=
  witness _ _
example : tests check_24fccb016346_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第九条（节选）　各级人民政府应当保证教师培训的专项经费。
各级职责
-/
def check_24fccb016346_9 : Rule := ⟨.localLevels, "各级人民政府", "保证教师培训的专项经费", false⟩
theorem rule_24fccb016346_9 (xs : List Entry) :
    review check_24fccb016346_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24fccb016346_9 x :=
  witness _ _
example : tests check_24fccb016346_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十一条（节选）　县级以上地方各级人民政府应当采取措施，为少数民族地区和边远贫困地区定向培养、培训教师。
县级以上职责
-/
def check_24fccb016346_11 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "采取措施，为少数民族地区和边远贫困地区定向培养、培训教师", false⟩
theorem rule_24fccb016346_11 (xs : List Entry) :
    review check_24fccb016346_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24fccb016346_11 x :=
  witness _ _
example : tests check_24fccb016346_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十三条（节选）　任何单位或者个人不得以任何理由克扣、挪用、截留和拖欠教师的工资及国家规定享受的津贴、补贴。
普遍禁止
-/
def check_24fccb016346_13 : Rule := ⟨.publicActors, "任何单位或者个人", "以任何理由克扣、挪用、截留和拖欠教师的工资及国家规定享受的津贴、补贴", true⟩
theorem rule_24fccb016346_13 (xs : List Entry) :
    review check_24fccb016346_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24fccb016346_13 x :=
  witness _ _
example : tests check_24fccb016346_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十五条（节选）　任何单位和个人不得以任何理由挤占教师住房。
普遍禁止
-/
def check_24fccb016346_15 : Rule := ⟨.publicActors, "任何单位和个人", "以任何理由挤占教师住房", true⟩
theorem rule_24fccb016346_15 (xs : List Entry) :
    review check_24fccb016346_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24fccb016346_15 x :=
  witness _ _
example : tests check_24fccb016346_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十一条（节选）　任何单位和个人不得侵占、隐匿和扣押出土文物，阻挠文物移交。
普遍禁止
-/
def check_03ddb6e88d9a_21 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、隐匿和扣押出土文物，阻挠文物移交", true⟩
theorem rule_03ddb6e88d9a_21 (xs : List Entry) :
    review check_03ddb6e88d9a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03ddb6e88d9a_21 x :=
  witness _ _
example : tests check_03ddb6e88d9a_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当明确相应机构承担本辖区内的水土保持日常工作。
乡镇和街道职责
-/
def check_8216a44c56b8_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确相应机构承担本辖区内的水土保持日常工作", false⟩
theorem rule_8216a44c56b8_7 (xs : List Entry) :
    review check_8216a44c56b8_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8216a44c56b8_7 x :=
  witness _ _
example : tests check_8216a44c56b8_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十三条（节选）　任何单位和个人不得在淹没线以下擅自新建、扩建和改建项目。
普遍禁止
-/
def check_540e00300e52_33 : Rule := ⟨.publicActors, "任何单位和个人", "在淹没线以下擅自新建、扩建和改建项目", true⟩
theorem rule_540e00300e52_33 (xs : List Entry) :
    review check_540e00300e52_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_540e00300e52_33 x :=
  witness _ _
example : tests check_540e00300e52_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十一条（节选）　任何单位和个人均不得以任何借口拒绝归档或将移民档案占为己有。
普遍禁止
-/
def check_540e00300e52_41 : Rule := ⟨.publicActors, "任何单位和个人均", "以任何借口拒绝归档或将移民档案占为己有", true⟩
theorem rule_540e00300e52_41 (xs : List Entry) :
    review check_540e00300e52_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_540e00300e52_41 x :=
  witness _ _
example : tests check_540e00300e52_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处应当将家庭教育纳入社区教育工作体系，每年开展四次家庭教育指导活动。
乡镇和街道职责
-/
def check_c88e19429304_40 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将家庭教育纳入社区教育工作体系，每年开展四次家庭教育指导活动", false⟩
theorem rule_c88e19429304_40 (xs : List Entry) :
    review check_c88e19429304_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c88e19429304_40 x :=
  witness _ _
example : tests check_c88e19429304_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好就业促进相关工作。
乡镇和街道职责
-/
def check_e3ea40d64a96_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好就业促进相关工作", false⟩
theorem rule_e3ea40d64a96_7 (xs : List Entry) :
    review check_e3ea40d64a96_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3ea40d64a96_7 x :=
  witness _ _
example : tests check_e3ea40d64a96_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第四条（节选）　任何组织和个人不得指定、委派或者撤换居民委员会成员。
普遍禁止
-/
def check_5dc78122069b_4 : Rule := ⟨.publicActors, "任何组织和个人", "指定、委派或者撤换居民委员会成员", true⟩
theorem rule_5dc78122069b_4 (xs : List Entry) :
    review check_5dc78122069b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dc78122069b_4 x :=
  witness _ _
example : tests check_5dc78122069b_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第八条（节选）　各级人民政府应当建立居民委员会选举观察员制度和重大事项报告制度。
各级职责
-/
def check_5dc78122069b_8 : Rule := ⟨.localLevels, "各级人民政府", "建立居民委员会选举观察员制度和重大事项报告制度", false⟩
theorem rule_5dc78122069b_8 (xs : List Entry) :
    review check_5dc78122069b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dc78122069b_8 x :=
  witness _ _
example : tests check_5dc78122069b_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第十二条（节选）　任何组织或者个人不得指定、委派或者撤换居民选举委员会成员。
普遍禁止
-/
def check_5dc78122069b_12 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换居民选举委员会成员", true⟩
theorem rule_5dc78122069b_12 (xs : List Entry) :
    review check_5dc78122069b_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dc78122069b_12 x :=
  witness _ _
example : tests check_5dc78122069b_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_bbaa37f8d789_3 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_bbaa37f8d789_3 (xs : List Entry) :
    review check_bbaa37f8d789_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbaa37f8d789_3 x :=
  witness _ _
example : tests check_bbaa37f8d789_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十二条（节选）　任何组织和个人不得随意撤销、合并工会。
普遍禁止
-/
def check_bbaa37f8d789_12 : Rule := ⟨.publicActors, "任何组织和个人", "随意撤销、合并工会", true⟩
theorem rule_bbaa37f8d789_12 (xs : List Entry) :
    review check_bbaa37f8d789_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbaa37f8d789_12 x :=
  witness _ _
example : tests check_bbaa37f8d789_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十九条（节选）　各级人民政府及有关部门应当与地方总工会和产业工会建立联席会议制度和相关制度，向工会通报人民政府的重要工作部署和与工会有关的行政措施，研究解决涉及职工权益的重大问题。
各级职责
-/
def check_bbaa37f8d789_19 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "与地方总工会和产业工会建立联席会议制度和相关制度，向工会通报人民政府的重要工作部署和与工会有关的行政措施，研究解决涉及职工权益的重大问题", false⟩
theorem rule_bbaa37f8d789_19 (xs : List Entry) :
    review check_bbaa37f8d789_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbaa37f8d789_19 x :=
  witness _ _
example : tests check_bbaa37f8d789_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十条（节选）　各级人民政府应当重视和加强未成年人保护工作，组织做好未成年人犯罪预防工作，实行源头预防、综合治理。
各级职责
-/
def check_0efdf1de99bd_30 : Rule := ⟨.localLevels, "各级人民政府", "重视和加强未成年人保护工作，组织做好未成年人犯罪预防工作，实行源头预防、综合治理", false⟩
theorem rule_0efdf1de99bd_30 (xs : List Entry) :
    review check_0efdf1de99bd_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_30 x :=
  witness _ _
example : tests check_0efdf1de99bd_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十条（节选）　各级人民政府以及公安、司法行政、应急管理、消防救援、市场监管、大数据发展等部门应当推动大数据、人工智能等科技创新成果与平安建设的深度融合，推进警务、矛盾纠纷排查化解、安全生产和防灾减灾救灾、消防安全、市场监管等平安建设重点领域的数字化建设，深化公共安全视频图像信息系统的建设和联网应用，提升智慧治理水平。
各级职责
-/
def check_0efdf1de99bd_40 : Rule := ⟨.localLevels, "各级人民政府以及公安、司法行政、应急管理、消防救援、市场监管、大数据发展等部门", "推动大数据、人工智能等科技创新成果与平安建设的深度融合，推进警务、矛盾纠纷排查化解、安全生产和防灾减灾救灾、消防安全、市场监管等平安建设重点领域的数字化建设，深化公共安全视频图像信息系统的建设和联网应用，提升智慧治理水平", false⟩
theorem rule_0efdf1de99bd_40 (xs : List Entry) :
    review check_0efdf1de99bd_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_40 x :=
  witness _ _
example : tests check_0efdf1de99bd_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十二条（节选）　各级人民政府以及数据主管部门应当建立健全平安建设数据汇集共享机制，推动数据跨部门、跨区域、跨层级有序流动，实现平安建设业务协同。
各级职责
-/
def check_0efdf1de99bd_42 : Rule := ⟨.localLevels, "各级人民政府以及数据主管部门", "建立健全平安建设数据汇集共享机制，推动数据跨部门、跨区域、跨层级有序流动，实现平安建设业务协同", false⟩
theorem rule_0efdf1de99bd_42 (xs : List Entry) :
    review check_0efdf1de99bd_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_42 x :=
  witness _ _
example : tests check_0efdf1de99bd_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十三条（节选）　各级人民政府以及有关部门应当运用数字平安综合场景加强数据分析、研判，发挥大数据在防范社会风险、保障公共安全以及平安建设决策、管理和服务方面的作用。
各级职责
-/
def check_0efdf1de99bd_43 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "运用数字平安综合场景加强数据分析、研判，发挥大数据在防范社会风险、保障公共安全以及平安建设决策、管理和服务方面的作用", false⟩
theorem rule_0efdf1de99bd_43 (xs : List Entry) :
    review check_0efdf1de99bd_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_43 x :=
  witness _ _
example : tests check_0efdf1de99bd_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十四条（节选）　各级人民政府以及有关部门应当落实国家数据安全分类分级保护制度，建立健全平安建设工作数据收集、存储、使用、传输、共享等各环节安全管理制度，明确数据使用范围和安全保护措施，规范操作流程，确保数据安全。
各级职责
-/
def check_0efdf1de99bd_44 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "落实国家数据安全分类分级保护制度，建立健全平安建设工作数据收集、存储、使用、传输、共享等各环节安全管理制度，明确数据使用范围和安全保护措施，规范操作流程，确保数据安全", false⟩
theorem rule_0efdf1de99bd_44 (xs : List Entry) :
    review check_0efdf1de99bd_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_44 x :=
  witness _ _
example : tests check_0efdf1de99bd_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十五条（节选）　各级人民政府以及有关部门、人民法院、人民检察院应当全面落实行政执法责任制和司法责任制，完善综合行政执法体系，建立健全执法司法制约监督机制，提升执法司法的质量、效率和公信力。
各级职责
-/
def check_0efdf1de99bd_45 : Rule := ⟨.localLevels, "各级人民政府以及有关部门、人民法院、人民检察院", "全面落实行政执法责任制和司法责任制，完善综合行政执法体系，建立健全执法司法制约监督机制，提升执法司法的质量、效率和公信力", false⟩
theorem rule_0efdf1de99bd_45 (xs : List Entry) :
    review check_0efdf1de99bd_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efdf1de99bd_45 x :=
  witness _ _
example : tests check_0efdf1de99bd_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三条（节选）　任何单位和个人不得以任何方式非法干涉招标投标活动。
普遍禁止
-/
def check_52e643524797_3 : Rule := ⟨.publicActors, "任何单位和个人", "以任何方式非法干涉招标投标活动", true⟩
theorem rule_52e643524797_3 (xs : List Entry) :
    review check_52e643524797_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52e643524797_3 x :=
  witness _ _
example : tests check_52e643524797_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十八条（节选）　各级人民政府应当重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持。
各级职责
-/
def check_e64bb3ae9cd4_18 : Rule := ⟨.localLevels, "各级人民政府", "重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持", false⟩
theorem rule_e64bb3ae9cd4_18 (xs : List Entry) :
    review check_e64bb3ae9cd4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e64bb3ae9cd4_18 x :=
  witness _ _
example : tests check_e64bb3ae9cd4_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五条（节选）　村（居）民委员会应当发挥基层群众性自治组织作用，依法协助开展文明行为促进工作。
村居委员会职责
-/
def check_5d1e7e210deb_5 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织作用，依法协助开展文明行为促进工作", false⟩
theorem rule_5d1e7e210deb_5 (xs : List Entry) :
    review check_5d1e7e210deb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d1e7e210deb_5 x :=
  witness _ _
example : tests check_5d1e7e210deb_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十五条（节选）　任何单位、个人不得利用互联网向未成年人传播淫秽、暴力、凶杀、恐怖、赌博等有害信息。
普遍禁止
-/
def check_3319b6f498f7_35 : Rule := ⟨.publicActors, "任何单位、个人", "利用互联网向未成年人传播淫秽、暴力、凶杀、恐怖、赌博等有害信息", true⟩
theorem rule_3319b6f498f7_35 (xs : List Entry) :
    review check_3319b6f498f7_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3319b6f498f7_35 x :=
  witness _ _
example : tests check_3319b6f498f7_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第八条（节选）　各级人民政府应当建立村民委员会选举观察员制度和重大事项报告制度。
各级职责
-/
def check_8932e57a0540_8 : Rule := ⟨.localLevels, "各级人民政府", "建立村民委员会选举观察员制度和重大事项报告制度", false⟩
theorem rule_8932e57a0540_8 (xs : List Entry) :
    review check_8932e57a0540_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8932e57a0540_8 x :=
  witness _ _
example : tests check_8932e57a0540_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第十二条（节选）　任何组织或者个人不得指定、委派或者撤换村民选举委员会成员。
普遍禁止
-/
def check_8932e57a0540_12 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民选举委员会成员", true⟩
theorem rule_8932e57a0540_12 (xs : List Entry) :
    review check_8932e57a0540_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8932e57a0540_12 x :=
  witness _ _
example : tests check_8932e57a0540_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第四条（节选）　各级人民政府必须贯彻执行十分珍惜和合理利用土地的方针，坚决制止侵占滥用林地的行为。
各级职责
-/
def check_2e959ad86fb5_4 : Rule := ⟨.localLevels, "各级人民政府", "贯彻执行十分珍惜和合理利用土地的方针，坚决制止侵占滥用林地的行为", false⟩
theorem rule_2e959ad86fb5_4 (xs : List Entry) :
    review check_2e959ad86fb5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e959ad86fb5_4 x :=
  witness _ _
example : tests check_2e959ad86fb5_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十五条（节选）　任何单位和个人不得截留、挪用、私分。
普遍禁止
-/
def check_e75967f0f818_15 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用、私分", true⟩
theorem rule_e75967f0f818_15 (xs : List Entry) :
    review check_e75967f0f818_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e75967f0f818_15 x :=
  witness _ _
example : tests check_e75967f0f818_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当对所属单位、基层群众性自治组织等的档案工作开展监督和指导。
乡镇和街道职责
-/
def check_c2fc4ef72123_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对所属单位、基层群众性自治组织等的档案工作开展监督和指导", false⟩
theorem rule_c2fc4ef72123_3 (xs : List Entry) :
    review check_c2fc4ef72123_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2fc4ef72123_3 x :=
  witness _ _
example : tests check_c2fc4ef72123_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十五条（节选）　任何单位和个人不得在规定的生产、销售场所以外从事殡葬用品经营活动。
普遍禁止
-/
def check_30103694f75a_15 : Rule := ⟨.publicActors, "任何单位和个人", "在规定的生产、销售场所以外从事殡葬用品经营活动", true⟩
theorem rule_30103694f75a_15 (xs : List Entry) :
    review check_30103694f75a_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30103694f75a_15 x :=
  witness _ _
example : tests check_30103694f75a_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第三十一条（节选）　任何单位和个人不得挪用、截留。
普遍禁止
-/
def check_dd5608711513_31 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、截留", true⟩
theorem rule_dd5608711513_31 (xs : List Entry) :
    review check_dd5608711513_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd5608711513_31 x :=
  witness _ _
example : tests check_dd5608711513_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当组织开展本行政区域内的气象灾害防御知识宣传、应急处置、信息传递、灾情报告和协助灾情调查等工作。
乡镇和街道职责
-/
def check_655ed2704514_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展本行政区域内的气象灾害防御知识宣传、应急处置、信息传递、灾情报告和协助灾情调查等工作", false⟩
theorem rule_655ed2704514_4 (xs : List Entry) :
    review check_655ed2704514_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655ed2704514_4 x :=
  witness _ _
example : tests check_655ed2704514_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十二条（节选）　任何组织或者个人不得侵占、损毁或者擅自移动气象灾害防御设施。
普遍禁止
-/
def check_655ed2704514_12 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、损毁或者擅自移动气象灾害防御设施", true⟩
theorem rule_655ed2704514_12 (xs : List Entry) :
    review check_655ed2704514_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655ed2704514_12 x :=
  witness _ _
example : tests check_655ed2704514_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二十二条（节选）　各级人民政府、有关部门应当根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准，及时启动相应应急预案，加强灾害分析会商，并按照各自职责做好相应的应急处置工作。
各级职责
-/
def check_655ed2704514_22 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准，及时启动相应应急预案，加强灾害分析会商，并按照各自职责做好相应的应急处置工作", false⟩
theorem rule_655ed2704514_22 (xs : List Entry) :
    review check_655ed2704514_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655ed2704514_22 x :=
  witness _ _
example : tests check_655ed2704514_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十五条（节选）　村民委员会、居民委员会应当协助做好气象防灾避险知识宣传、灾害隐患排查、灾害预警信息传播、灾情统计上报等工作，避免、减轻气象灾害造成的损失。
村居委员会职责
-/
def check_655ed2704514_35 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好气象防灾避险知识宣传、灾害隐患排查、灾害预警信息传播、灾情统计上报等工作，避免、减轻气象灾害造成的损失", false⟩
theorem rule_655ed2704514_35 (xs : List Entry) :
    review check_655ed2704514_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655ed2704514_35 x :=
  witness _ _
example : tests check_655ed2704514_35 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当在本辖区危险公共水域醒目位置设立防溺水安全教育警示牌、宣传标语，在有条件的地点设置应急救援设施设备，组织开展防溺水宣传、劝导和巡防工作。
乡镇和街道职责
-/
def check_52985f94780a_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在本辖区危险公共水域醒目位置设立防溺水安全教育警示牌、宣传标语，在有条件的地点设置应急救援设施设备，组织开展防溺水宣传、劝导和巡防工作", false⟩
theorem rule_52985f94780a_15 (xs : List Entry) :
    review check_52985f94780a_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52985f94780a_15 x :=
  witness _ _
example : tests check_52985f94780a_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处应当对本辖区内饮用水水源的污染防治工作建立日常巡查制度。
乡镇和街道职责
-/
def check_a2ce1adef102_51 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对本辖区内饮用水水源的污染防治工作建立日常巡查制度", false⟩
theorem rule_a2ce1adef102_51 (xs : List Entry) :
    review check_a2ce1adef102_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2ce1adef102_51 x :=
  witness _ _
example : tests check_a2ce1adef102_51 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当加强水资源的节约和保护工作。
乡镇和街道职责
-/
def check_53a67d8c3adb_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强水资源的节约和保护工作", false⟩
theorem rule_53a67d8c3adb_3 (xs : List Entry) :
    review check_53a67d8c3adb_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53a67d8c3adb_3 x :=
  witness _ _
example : tests check_53a67d8c3adb_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第五条（节选）　各级人民政府应当加强水资源节约、保护的宣传和普及工作，鼓励基层群众性自治组织、社会组织、志愿者开展水资源节约、保护知识的宣传，营造节约、保护水资源的良好风气。
各级职责
-/
def check_53a67d8c3adb_5 : Rule := ⟨.localLevels, "各级人民政府", "加强水资源节约、保护的宣传和普及工作，鼓励基层群众性自治组织、社会组织、志愿者开展水资源节约、保护知识的宣传，营造节约、保护水资源的良好风气", false⟩
theorem rule_53a67d8c3adb_5 (xs : List Entry) :
    review check_53a67d8c3adb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53a67d8c3adb_5 x :=
  witness _ _
example : tests check_53a67d8c3adb_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好水路运输管理工作。
乡镇和街道职责
-/
def check_fe14586dbbc0_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好水路运输管理工作", false⟩
theorem rule_fe14586dbbc0_4 (xs : List Entry) :
    review check_fe14586dbbc0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe14586dbbc0_4 x :=
  witness _ _
example : tests check_fe14586dbbc0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当加强辖区内河道日常管护的相关工作。
乡镇和街道职责
-/
def check_d67616795869_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强辖区内河道日常管护的相关工作", false⟩
theorem rule_d67616795869_6 (xs : List Entry) :
    review check_d67616795869_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d67616795869_6 x :=
  witness _ _
example : tests check_d67616795869_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助做好法律援助相关工作。
乡镇和街道职责
-/
def check_f6e3715d753a_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好法律援助相关工作", false⟩
theorem rule_f6e3715d753a_3 (xs : List Entry) :
    review check_f6e3715d753a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6e3715d753a_3 x :=
  witness _ _
example : tests check_f6e3715d753a_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内的湿地保护管理工作。
乡镇和街道职责
-/
def check_9640681e89ec_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内的湿地保护管理工作", false⟩
theorem rule_9640681e89ec_5 (xs : List Entry) :
    review check_9640681e89ec_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9640681e89ec_5 x :=
  witness _ _
example : tests check_9640681e89ec_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十二条（节选）　任何单位或个人不得强买强卖烟叶，扰乱烟叶收购秩序。
普遍禁止
-/
def check_a833291cc530_12 : Rule := ⟨.publicActors, "任何单位或个人", "强买强卖烟叶，扰乱烟叶收购秩序", true⟩
theorem rule_a833291cc530_12 (xs : List Entry) :
    review check_a833291cc530_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a833291cc530_12 x :=
  witness _ _
example : tests check_a833291cc530_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十三条（节选）　任何单位或个人不得为无准运证的单位或个人承运烟草专卖品。
普遍禁止
-/
def check_a833291cc530_23 : Rule := ⟨.publicActors, "任何单位或个人", "为无准运证的单位或个人承运烟草专卖品", true⟩
theorem rule_a833291cc530_23 (xs : List Entry) :
    review check_a833291cc530_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a833291cc530_23 x :=
  witness _ _
example : tests check_a833291cc530_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第六条（节选）　各级人民政府必须把爱国卫生工作纳入国民经济和社会发展总体规划，统筹安排，使卫生状况的改善与经济建设协调发展。
各级职责
-/
def check_bd80839530a4_6 : Rule := ⟨.localLevels, "各级人民政府", "把爱国卫生工作纳入国民经济和社会发展总体规划，统筹安排，使卫生状况的改善与经济建设协调发展", false⟩
theorem rule_bd80839530a4_6 (xs : List Entry) :
    review check_bd80839530a4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd80839530a4_6 x :=
  witness _ _
example : tests check_bd80839530a4_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十条（节选）　各级人民政府应当对保护和改善生态环境作出突出贡献的单位和个人，给予表彰和奖励。
各级职责
-/
def check_35b3ceb95a12_10 : Rule := ⟨.localLevels, "各级人民政府", "对保护和改善生态环境作出突出贡献的单位和个人，给予表彰和奖励", false⟩
theorem rule_35b3ceb95a12_10 (xs : List Entry) :
    review check_35b3ceb95a12_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35b3ceb95a12_10 x :=
  witness _ _
example : tests check_35b3ceb95a12_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
普遍禁止
-/
def check_35b3ceb95a12_50 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物", true⟩
theorem rule_35b3ceb95a12_50 (xs : List Entry) :
    review check_35b3ceb95a12_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35b3ceb95a12_50 x :=
  witness _ _
example : tests check_35b3ceb95a12_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当加强辖区内电动自行车充换电设施安全管理工作，落实消防安全网格化管理措施，组织开展日常安全检查。
乡镇和街道职责
-/
def check_f728c9b64678_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强辖区内电动自行车充换电设施安全管理工作，落实消防安全网格化管理措施，组织开展日常安全检查", false⟩
theorem rule_f728c9b64678_17 (xs : List Entry) :
    review check_f728c9b64678_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f728c9b64678_17 x :=
  witness _ _
example : tests check_f728c9b64678_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十一条（节选）　本市各级人民政府及其有关部门、人民法院、人民检察院应当坚持源头预防，将矛盾纠纷源头预防贯穿于重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生。
各级职责
-/
def check_1200e13e8daf_11 : Rule := ⟨.localLevels, "本市各级人民政府及其有关部门、人民法院、人民检察院", "坚持源头预防，将矛盾纠纷源头预防贯穿于重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生", false⟩
theorem rule_1200e13e8daf_11 (xs : List Entry) :
    review check_1200e13e8daf_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1200e13e8daf_11 x :=
  witness _ _
example : tests check_1200e13e8daf_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当按照矛盾纠纷排查预警机制的工作要求，定期组织网格员、村（社区）工作者、人民调解员、公安派出所和司法所工作人员等开展矛盾纠纷排查。
乡镇和街道职责
-/
def check_1200e13e8daf_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照矛盾纠纷排查预警机制的工作要求，定期组织网格员、村（社区）工作者、人民调解员、公安派出所和司法所工作人员等开展矛盾纠纷排查", false⟩
theorem rule_1200e13e8daf_12 (xs : List Entry) :
    review check_1200e13e8daf_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1200e13e8daf_12 x :=
  witness _ _
example : tests check_1200e13e8daf_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助区县（自治县）人民政府依法维护本辖区内矿产资源勘查、开采、保护工作秩序，及时发现、制止、报告违法勘查、开采矿产资源的行为。
乡镇和街道职责
-/
def check_6a8481b08d26_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助区县（自治县）人民政府依法维护本辖区内矿产资源勘查、开采、保护工作秩序，及时发现、制止、报告违法勘查、开采矿产资源的行为", false⟩
theorem rule_6a8481b08d26_4 (xs : List Entry) :
    review check_6a8481b08d26_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a8481b08d26_4 x :=
  witness _ _
example : tests check_6a8481b08d26_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十一条（节选）　各级人民政府及其有关部门应当发挥信用在创新监管机制、提高监管能力和水平方面的基础性作用，激发市场主体活力和社会创造力。
各级职责
-/
def check_380fb232551f_11 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "发挥信用在创新监管机制、提高监管能力和水平方面的基础性作用，激发市场主体活力和社会创造力", false⟩
theorem rule_380fb232551f_11 (xs : List Entry) :
    review check_380fb232551f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_380fb232551f_11 x :=
  witness _ _
example : tests check_380fb232551f_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当根据工作需要成立社区戒毒工作领导小组，制定社区戒毒工作计划，确定社区戒毒专职和兼职工作人员，组织社区戒毒工作小组，落实社区戒毒措施。
乡镇和街道职责
-/
def check_ed1e06f43f4a_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据工作需要成立社区戒毒工作领导小组，制定社区戒毒工作计划，确定社区戒毒专职和兼职工作人员，组织社区戒毒工作小组，落实社区戒毒措施", false⟩
theorem rule_ed1e06f43f4a_32 (xs : List Entry) :
    review check_ed1e06f43f4a_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed1e06f43f4a_32 x :=
  witness _ _
example : tests check_ed1e06f43f4a_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处应当在社区戒毒人员报到后与其签订社区戒毒协议。
乡镇和街道职责
-/
def check_ed1e06f43f4a_35 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在社区戒毒人员报到后与其签订社区戒毒协议", false⟩
theorem rule_ed1e06f43f4a_35 (xs : List Entry) :
    review check_ed1e06f43f4a_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed1e06f43f4a_35 x :=
  witness _ _
example : tests check_ed1e06f43f4a_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第八条（节选）　任何单位和个人不得擅自占用种质资源库（圃）、种质资源保护区或者种质资源保护地。
普遍禁止
-/
def check_a6e075c21a58_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用种质资源库（圃）、种质资源保护区或者种质资源保护地", true⟩
theorem rule_a6e075c21a58_8 (xs : List Entry) :
    review check_a6e075c21a58_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6e075c21a58_8 x :=
  witness _ _
example : tests check_a6e075c21a58_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第八条（节选）　各级人民政府应当加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，制定促进科普工作发展的措施。
各级职责
-/
def check_2d5068a3b091_8 : Rule := ⟨.localLevels, "各级人民政府", "加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，制定促进科普工作发展的措施", false⟩
theorem rule_2d5068a3b091_8 (xs : List Entry) :
    review check_2d5068a3b091_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d5068a3b091_8 x :=
  witness _ _
example : tests check_2d5068a3b091_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当建立科普综合服务体系，提高科普组织化程度。
乡镇和街道职责
-/
def check_2d5068a3b091_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立科普综合服务体系，提高科普组织化程度", false⟩
theorem rule_2d5068a3b091_13 (xs : List Entry) :
    review check_2d5068a3b091_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d5068a3b091_13 x :=
  witness _ _
example : tests check_2d5068a3b091_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当明确专门工作力量，按照规定开展巡查巡护、隐患排查、信息报告、预警叫应、先期处置、组织疏散撤离等突发事件应对有关工作。
乡镇和街道职责
-/
def check_423c1931157d_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确专门工作力量，按照规定开展巡查巡护、隐患排查、信息报告、预警叫应、先期处置、组织疏散撤离等突发事件应对有关工作", false⟩
theorem rule_423c1931157d_18 (xs : List Entry) :
    review check_423c1931157d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423c1931157d_18 x :=
  witness _ _
example : tests check_423c1931157d_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十四条（节选）　任何单位和个人不得损毁或者擅自移动、拆除应急避难场所设施设备和标志标识。
普遍禁止
-/
def check_423c1931157d_24 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动、拆除应急避难场所设施设备和标志标识", true⟩
theorem rule_423c1931157d_24 (xs : List Entry) :
    review check_423c1931157d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423c1931157d_24 x :=
  witness _ _
example : tests check_423c1931157d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当按照规定储备应急物资，加强各环节管理，并定期对消耗性物资进行补充和更新。
乡镇和街道职责
-/
def check_423c1931157d_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定储备应急物资，加强各环节管理，并定期对消耗性物资进行补充和更新", false⟩
theorem rule_423c1931157d_32 (xs : List Entry) :
    review check_423c1931157d_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423c1931157d_32 x :=
  witness _ _
example : tests check_423c1931157d_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十三条（节选）　乡镇人民政府、街道办事处应当及时向区县（自治县）人民政府报送突发事件信息，并同步通报区县（自治县）人民政府有关部门。
乡镇和街道职责
-/
def check_423c1931157d_43 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "及时向区县（自治县）人民政府报送突发事件信息，并同步通报区县（自治县）人民政府有关部门", false⟩
theorem rule_423c1931157d_43 (xs : List Entry) :
    review check_423c1931157d_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423c1931157d_43 x :=
  witness _ _
example : tests check_423c1931157d_43 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处应当强化责任意识，提高应急处置能力，按照应急响应级别，自主、即时启动应急预案。
乡镇和街道职责
-/
def check_423c1931157d_51 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "强化责任意识，提高应急处置能力，按照应急响应级别，自主、即时启动应急预案", false⟩
theorem rule_423c1931157d_51 (xs : List Entry) :
    review check_423c1931157d_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423c1931157d_51 x :=
  witness _ _
example : tests check_423c1931157d_51 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当根据本辖区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作。
乡镇和街道职责
-/
def check_a2c7177e9fd0_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据本辖区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作", false⟩
theorem rule_a2c7177e9fd0_5 (xs : List Entry) :
    review check_a2c7177e9fd0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2c7177e9fd0_5 x :=
  witness _ _
example : tests check_a2c7177e9fd0_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当按照职责做好严重精神障碍患者的日常筛查、协同随访、信息交换等工作。
乡镇和街道职责
-/
def check_a2c7177e9fd0_39 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好严重精神障碍患者的日常筛查、协同随访、信息交换等工作", false⟩
theorem rule_a2c7177e9fd0_39 (xs : List Entry) :
    review check_a2c7177e9fd0_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2c7177e9fd0_39 x :=
  witness _ _
example : tests check_a2c7177e9fd0_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十条（节选）　村民委员会、居民委员会应当指定专人负责本居住地区统计工作，统计业务接受所在地乡镇人民政府或者街道办事处统计机构或者专职统计人员的指导。
村居委员会职责
-/
def check_842985b7e795_30 : Rule := ⟨.committees, "村民委员会、居民委员会", "指定专人负责本居住地区统计工作，统计业务接受所在地乡镇人民政府或者街道办事处统计机构或者专职统计人员的指导", false⟩
theorem rule_842985b7e795_30 (xs : List Entry) :
    review check_842985b7e795_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_842985b7e795_30 x :=
  witness _ _
example : tests check_842985b7e795_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当确定人员负责本辖区内的老年人权益保障工作，并安排必要的工作经费，提供必要的工作条件。
乡镇和街道职责
-/
def check_829fc067c267_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定人员负责本辖区内的老年人权益保障工作，并安排必要的工作经费，提供必要的工作条件", false⟩
theorem rule_829fc067c267_7 (xs : List Entry) :
    review check_829fc067c267_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_829fc067c267_7 x :=
  witness _ _
example : tests check_829fc067c267_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当整合社区服务资源，通过社区综合养老服务平台、城乡社区市民学校等，促进服务与需求信息的对接，方便老年人就近获取多样化的社区综合服务。
乡镇和街道职责
-/
def check_829fc067c267_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "整合社区服务资源，通过社区综合养老服务平台、城乡社区市民学校等，促进服务与需求信息的对接，方便老年人就近获取多样化的社区综合服务", false⟩
theorem rule_829fc067c267_37 (xs : List Entry) :
    review check_829fc067c267_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_829fc067c267_37 x :=
  witness _ _
example : tests check_829fc067c267_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十九条（节选）　居民委员会、村民委员会应当建立日常联系、巡访制度，及时了解老年人特别是困难家庭和单独居住老年人的生活状况，并及时给予必要的帮助。
村居委员会职责
-/
def check_829fc067c267_39 : Rule := ⟨.committees, "居民委员会、村民委员会", "建立日常联系、巡访制度，及时了解老年人特别是困难家庭和单独居住老年人的生活状况，并及时给予必要的帮助", false⟩
theorem rule_829fc067c267_39 (xs : List Entry) :
    review check_829fc067c267_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_829fc067c267_39 x :=
  witness _ _
example : tests check_829fc067c267_39 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
