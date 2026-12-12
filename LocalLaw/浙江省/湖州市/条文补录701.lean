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

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好辖区内乡村旅游促进工作。
乡镇和街道职责
-/
def check_3e788260db51_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好辖区内乡村旅游促进工作", false⟩
theorem rule_3e788260db51_4 (xs : List Entry) :
    review check_3e788260db51_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_4 x :=
  witness _ _
example : tests check_3e788260db51_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第七条（节选）　各级人民政府应当加强乡村旅游专项规划的细化实施和监督管理，引导合理有序新建、扩建、改建乡村旅游项目，指导核定乡村旅游景区最大承载量。
各级职责
-/
def check_3e788260db51_7 : Rule := ⟨.localLevels, "各级人民政府", "加强乡村旅游专项规划的细化实施和监督管理，引导合理有序新建、扩建、改建乡村旅游项目，指导核定乡村旅游景区最大承载量", false⟩
theorem rule_3e788260db51_7 (xs : List Entry) :
    review check_3e788260db51_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_7 x :=
  witness _ _
example : tests check_3e788260db51_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第八条（节选）　各级人民政府应当加快低碳、降碳、节能、循环等技术的应用普及，支持开发低碳、零碳度假产品，推广碳标签产品。
各级职责
-/
def check_3e788260db51_8 : Rule := ⟨.localLevels, "各级人民政府", "加快低碳、降碳、节能、循环等技术的应用普及，支持开发低碳、零碳度假产品，推广碳标签产品", false⟩
theorem rule_3e788260db51_8 (xs : List Entry) :
    review check_3e788260db51_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_8 x :=
  witness _ _
example : tests check_3e788260db51_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十条（节选）　各级人民政府应当推进城乡一体品质文化生活圈建设，推行艺术乡建、文化特派员等制度，引导农村文化礼堂、乡村博物馆、乡村文旅驿站、新时代文明实践站所等文化空间提升功能，优化文化服务和文化产品供给，打造乡村旅游文化主题品牌。
各级职责
-/
def check_3e788260db51_10 : Rule := ⟨.localLevels, "各级人民政府", "推进城乡一体品质文化生活圈建设，推行艺术乡建、文化特派员等制度，引导农村文化礼堂、乡村博物馆、乡村文旅驿站、新时代文明实践站所等文化空间提升功能，优化文化服务和文化产品供给，打造乡村旅游文化主题品牌", false⟩
theorem rule_3e788260db51_10 (xs : List Entry) :
    review check_3e788260db51_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_10 x :=
  witness _ _
example : tests check_3e788260db51_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十一条（节选）　各级人民政府应当支持青年入乡参与乡村旅游产业发展。
各级职责
-/
def check_3e788260db51_21 : Rule := ⟨.localLevels, "各级人民政府", "支持青年入乡参与乡村旅游产业发展", false⟩
theorem rule_3e788260db51_21 (xs : List Entry) :
    review check_3e788260db51_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_21 x :=
  witness _ _
example : tests check_3e788260db51_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十三条（节选）　各级人民政府应当充分利用会议会展、民俗节庆、影视摄影等平台载体，拓展线上传播渠道，加强乡村旅游品牌的宣传推广，支持扩大安吉余村世界最佳旅游乡村的影响力。
各级职责
-/
def check_3e788260db51_23 : Rule := ⟨.localLevels, "各级人民政府", "充分利用会议会展、民俗节庆、影视摄影等平台载体，拓展线上传播渠道，加强乡村旅游品牌的宣传推广，支持扩大安吉余村世界最佳旅游乡村的影响力", false⟩
theorem rule_3e788260db51_23 (xs : List Entry) :
    review check_3e788260db51_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_23 x :=
  witness _ _
example : tests check_3e788260db51_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十四条（节选）　各级人民政府应当加强乡村旅游数字化、网络化、智能化基础设施、引导标识系统等建设，改善境内外银行卡受理环境，提升乡村旅游便利性。
各级职责
-/
def check_3e788260db51_24 : Rule := ⟨.localLevels, "各级人民政府", "加强乡村旅游数字化、网络化、智能化基础设施、引导标识系统等建设，改善境内外银行卡受理环境，提升乡村旅游便利性", false⟩
theorem rule_3e788260db51_24 (xs : List Entry) :
    review check_3e788260db51_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_24 x :=
  witness _ _
example : tests check_3e788260db51_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当在具有一定风险的乡村旅游项目开工建设前向区县文化和旅游部门报告项目有关情况，按照职责对乡村旅游项目安全生产状况进行监督检查和指导服务，协助人民政府有关部门或者按照授权依法履行安全监督管理职责。
乡镇和街道职责
-/
def check_3e788260db51_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在具有一定风险的乡村旅游项目开工建设前向区县文化和旅游部门报告项目有关情况，按照职责对乡村旅游项目安全生产状况进行监督检查和指导服务，协助人民政府有关部门或者按照授权依法履行安全监督管理职责", false⟩
theorem rule_3e788260db51_28 (xs : List Entry) :
    review check_3e788260db51_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_28 x :=
  witness _ _
example : tests check_3e788260db51_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第三十条（节选）　各级人民政府应当建立乡村旅游项目安全事故隐患跨部门联合监测机制，推动监管信息归集和共享，动态监测、科学评估、精准预警和及时处置安全事故隐患。
各级职责
-/
def check_3e788260db51_30 : Rule := ⟨.localLevels, "各级人民政府", "建立乡村旅游项目安全事故隐患跨部门联合监测机制，推动监管信息归集和共享，动态监测、科学评估、精准预警和及时处置安全事故隐患", false⟩
theorem rule_3e788260db51_30 (xs : List Entry) :
    review check_3e788260db51_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e788260db51_30 x :=
  witness _ _
example : tests check_3e788260db51_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织群众做好犬只疫病防控、文明养犬宣传教育等工作，配合综合行政执法部门做好犬只准养登记，负责所辖一般管理区的流浪犬捕捉和移送。
乡镇和街道职责
-/
def check_cc49ff1c59b4_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织群众做好犬只疫病防控、文明养犬宣传教育等工作，配合综合行政执法部门做好犬只准养登记，负责所辖一般管理区的流浪犬捕捉和移送", false⟩
theorem rule_cc49ff1c59b4_4 (xs : List Entry) :
    review check_cc49ff1c59b4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc49ff1c59b4_4 x :=
  witness _ _
example : tests check_cc49ff1c59b4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，配合做好辖区内农贸市场管理工作。
乡镇和街道职责
-/
def check_c6dcdc1f69a7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，配合做好辖区内农贸市场管理工作", false⟩
theorem rule_c6dcdc1f69a7_4 (xs : List Entry) :
    review check_c6dcdc1f69a7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6dcdc1f69a7_4 x :=
  witness _ _
example : tests check_c6dcdc1f69a7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当会同市场监督管理、公安、城市管理等部门，加强辖区内农贸市场及其周边环境的综合协同治理。
乡镇和街道职责
-/
def check_c6dcdc1f69a7_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "会同市场监督管理、公安、城市管理等部门，加强辖区内农贸市场及其周边环境的综合协同治理", false⟩
theorem rule_c6dcdc1f69a7_27 (xs : List Entry) :
    review check_c6dcdc1f69a7_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6dcdc1f69a7_27 x :=
  witness _ _
example : tests check_c6dcdc1f69a7_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好辖区内城乡社区体育健身设施管理工作。
乡镇和街道职责
-/
def check_62ccfc1bdc97_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好辖区内城乡社区体育健身设施管理工作", false⟩
theorem rule_62ccfc1bdc97_4 (xs : List Entry) :
    review check_62ccfc1bdc97_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62ccfc1bdc97_4 x :=
  witness _ _
example : tests check_62ccfc1bdc97_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好辖区内大气污染防治相关工作。
乡镇和街道职责
-/
def check_7dcdbfa21c99_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好辖区内大气污染防治相关工作", false⟩
theorem rule_7dcdbfa21c99_4 (xs : List Entry) :
    review check_7dcdbfa21c99_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdbfa21c99_4 x :=
  witness _ _
example : tests check_7dcdbfa21c99_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第七条（节选）　任何单位和个人都应当遵守大气污染防治法律法规，自觉履行大气环境保护义务，积极参与保护大气环境活动。
普遍义务
-/
def check_7dcdbfa21c99_7 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守大气污染防治法律法规，自觉履行大气环境保护义务，积极参与保护大气环境活动", false⟩
theorem rule_7dcdbfa21c99_7 (xs : List Entry) :
    review check_7dcdbfa21c99_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdbfa21c99_7 x :=
  witness _ _
example : tests check_7dcdbfa21c99_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当至少确定一名负责养老服务的工作人员，并配备与辖区内老年人口数量相适应的养老服务工作辅助人员。
乡镇和街道职责
-/
def check_0f1d40b64078_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "至少确定一名负责养老服务的工作人员，并配备与辖区内老年人口数量相适应的养老服务工作辅助人员", false⟩
theorem rule_0f1d40b64078_33 (xs : List Entry) :
    review check_0f1d40b64078_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f1d40b64078_33 x :=
  witness _ _
example : tests check_0f1d40b64078_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第六条（节选）　居民委员会、村民委员会应当加强宣传引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_e82a6e792077_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强宣传引导，协助做好文明行为促进工作", false⟩
theorem rule_e82a6e792077_6 (xs : List Entry) :
    review check_e82a6e792077_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e82a6e792077_6 x :=
  witness _ _
example : tests check_e82a6e792077_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当指导村集体经济组织依法合理制定集体资产处置、集体土地征收征用补偿费的分配和使用等方案，保障集体经济组织成员公平享受权益。
乡镇和街道职责
-/
def check_595fdbf562f6_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村集体经济组织依法合理制定集体资产处置、集体土地征收征用补偿费的分配和使用等方案，保障集体经济组织成员公平享受权益", false⟩
theorem rule_595fdbf562f6_17 (xs : List Entry) :
    review check_595fdbf562f6_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_17 x :=
  witness _ _
example : tests check_595fdbf562f6_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十条（节选）　各级人民政府应当做好涉农规范性文件的公开发布和政策解读工作。
各级职责
-/
def check_595fdbf562f6_20 : Rule := ⟨.localLevels, "各级人民政府", "做好涉农规范性文件的公开发布和政策解读工作", false⟩
theorem rule_595fdbf562f6_20 (xs : List Entry) :
    review check_595fdbf562f6_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_20 x :=
  witness _ _
example : tests check_595fdbf562f6_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当加强内设法治机构建设，配备具有法律专业知识的工作人员，依法开展重大行政决策、规范性文件、合同审核以及村规民约备案等工作。
乡镇和街道职责
-/
def check_595fdbf562f6_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强内设法治机构建设，配备具有法律专业知识的工作人员，依法开展重大行政决策、规范性文件、合同审核以及村规民约备案等工作", false⟩
theorem rule_595fdbf562f6_23 (xs : List Entry) :
    review check_595fdbf562f6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_23 x :=
  witness _ _
example : tests check_595fdbf562f6_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当健全公共法律服务体系。
乡镇和街道职责
-/
def check_595fdbf562f6_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "健全公共法律服务体系", false⟩
theorem rule_595fdbf562f6_24 (xs : List Entry) :
    review check_595fdbf562f6_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_24 x :=
  witness _ _
example : tests check_595fdbf562f6_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当指导和支持村民委员会建设完善宪法主题公园、法治广场、法治长廊等载体，在党群服务中心、文化礼堂、邻里中心建设中体现法治元素。
乡镇和街道职责
-/
def check_595fdbf562f6_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导和支持村民委员会建设完善宪法主题公园、法治广场、法治长廊等载体，在党群服务中心、文化礼堂、邻里中心建设中体现法治元素", false⟩
theorem rule_595fdbf562f6_25 (xs : List Entry) :
    review check_595fdbf562f6_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_25 x :=
  witness _ _
example : tests check_595fdbf562f6_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十九条（节选）　各级人民政府和有关部门应当加强公共安全视频监控系统的建设和应用，提升服务乡村平安和谐的能力。
各级职责
-/
def check_595fdbf562f6_29 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "加强公共安全视频监控系统的建设和应用，提升服务乡村平安和谐的能力", false⟩
theorem rule_595fdbf562f6_29 (xs : List Entry) :
    review check_595fdbf562f6_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_29 x :=
  witness _ _
example : tests check_595fdbf562f6_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当加强社会矛盾纠纷调处化解平台建设，优化工作流程，加强上下衔接，发挥综合实效，把矛盾化解在基层。
乡镇和街道职责
-/
def check_595fdbf562f6_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强社会矛盾纠纷调处化解平台建设，优化工作流程，加强上下衔接，发挥综合实效，把矛盾化解在基层", false⟩
theorem rule_595fdbf562f6_31 (xs : List Entry) :
    review check_595fdbf562f6_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_31 x :=
  witness _ _
example : tests check_595fdbf562f6_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当协助社区矫正机构加强对乡村社区矫正对象的监督管理和教育帮扶。
乡镇和街道职责
-/
def check_595fdbf562f6_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助社区矫正机构加强对乡村社区矫正对象的监督管理和教育帮扶", false⟩
theorem rule_595fdbf562f6_32 (xs : List Entry) :
    review check_595fdbf562f6_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_32 x :=
  witness _ _
example : tests check_595fdbf562f6_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当落实消防安全责任制度，根据实际需要建设消防队、站，配备公共消防设施、装备，开展农村消防安全检查，督促消除火灾隐患。
乡镇和街道职责
-/
def check_595fdbf562f6_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实消防安全责任制度，根据实际需要建设消防队、站，配备公共消防设施、装备，开展农村消防安全检查，督促消除火灾隐患", false⟩
theorem rule_595fdbf562f6_33 (xs : List Entry) :
    review check_595fdbf562f6_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_33 x :=
  witness _ _
example : tests check_595fdbf562f6_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当发挥城建工作人员在乡村房屋质量监督方面的作用。
乡镇和街道职责
-/
def check_595fdbf562f6_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "发挥城建工作人员在乡村房屋质量监督方面的作用", false⟩
theorem rule_595fdbf562f6_34 (xs : List Entry) :
    review check_595fdbf562f6_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_595fdbf562f6_34 x :=
  witness _ _
example : tests check_595fdbf562f6_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好湖笔保护和发展工作。
乡镇和街道职责
-/
def check_c360b4b296aa_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好湖笔保护和发展工作", false⟩
theorem rule_c360b4b296aa_4 (xs : List Entry) :
    review check_c360b4b296aa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c360b4b296aa_4 x :=
  witness _ _
example : tests check_c360b4b296aa_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第六条（节选）　居（村）民委员会应当对业主自治进行指导和监督，协助街道办事处、乡镇人民政府做好物业管理的监督管理工作，推进社区治理。
村居委员会职责
-/
def check_4b20664d0edc_6 : Rule := ⟨.committees, "居（村）民委员会", "对业主自治进行指导和监督，协助街道办事处、乡镇人民政府做好物业管理的监督管理工作，推进社区治理", false⟩
theorem rule_4b20664d0edc_6 (xs : List Entry) :
    review check_4b20664d0edc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b20664d0edc_6 x :=
  witness _ _
example : tests check_4b20664d0edc_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好辖区内生态文明典范城市建设相关工作。
乡镇和街道职责
-/
def check_8e345b48dcf6_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好辖区内生态文明典范城市建设相关工作", false⟩
theorem rule_8e345b48dcf6_5 (xs : List Entry) :
    review check_8e345b48dcf6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e345b48dcf6_5 x :=
  witness _ _
example : tests check_8e345b48dcf6_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十一条（节选）　各级人民政府应当落实耕地占补平衡制度，推进耕作层剥离再利用，开展高标准农田建设和永久基本农田集中连片整治，强化垦造耕地、建设用地复垦等监管，提升耕地质量。
各级职责
-/
def check_8e345b48dcf6_31 : Rule := ⟨.localLevels, "各级人民政府", "落实耕地占补平衡制度，推进耕作层剥离再利用，开展高标准农田建设和永久基本农田集中连片整治，强化垦造耕地、建设用地复垦等监管，提升耕地质量", false⟩
theorem rule_8e345b48dcf6_31 (xs : List Entry) :
    review check_8e345b48dcf6_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e345b48dcf6_31 x :=
  witness _ _
example : tests check_8e345b48dcf6_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十七条（节选）　各级人民政府应当根据内河水域船舶排放控制区要求，推动落实排放控制措施。
各级职责
-/
def check_8e345b48dcf6_37 : Rule := ⟨.localLevels, "各级人民政府", "根据内河水域船舶排放控制区要求，推动落实排放控制措施", false⟩
theorem rule_8e345b48dcf6_37 (xs : List Entry) :
    review check_8e345b48dcf6_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e345b48dcf6_37 x :=
  witness _ _
example : tests check_8e345b48dcf6_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十九条（节选）　各级人民政府应当加快推进工业园区、城镇、农村污水管网和污水集中处理设施的提标改造，实行标准化运行维护，开展入河排污口规范化建设、智慧化监管。
各级职责
-/
def check_8e345b48dcf6_39 : Rule := ⟨.localLevels, "各级人民政府", "加快推进工业园区、城镇、农村污水管网和污水集中处理设施的提标改造，实行标准化运行维护，开展入河排污口规范化建设、智慧化监管", false⟩
theorem rule_8e345b48dcf6_39 (xs : List Entry) :
    review check_8e345b48dcf6_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e345b48dcf6_39 x :=
  witness _ _
example : tests check_8e345b48dcf6_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十一条（节选）　各级人民政府应当落实政府绿色采购政策，加大对符合政策要求的节能环保产品的政府采购支持力度。
各级职责
-/
def check_8e345b48dcf6_71 : Rule := ⟨.localLevels, "各级人民政府", "落实政府绿色采购政策，加大对符合政策要求的节能环保产品的政府采购支持力度", false⟩
theorem rule_8e345b48dcf6_71 (xs : List Entry) :
    review check_8e345b48dcf6_71 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e345b48dcf6_71 x :=
  witness _ _
example : tests check_8e345b48dcf6_71 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定职责，做好辖区内绿色航运相关工作。
乡镇和街道职责
-/
def check_52f1fd04151d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，做好辖区内绿色航运相关工作", false⟩
theorem rule_52f1fd04151d_4 (xs : List Entry) :
    review check_52f1fd04151d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52f1fd04151d_4 x :=
  witness _ _
example : tests check_52f1fd04151d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十三条（节选）　各级人民政府应当鼓励和支持保险业金融机构开发绿色农业保险,管理绿色农业风险,提高农民增收的稳定性。
各级职责
-/
def check_27125dec9468_23 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和支持保险业金融机构开发绿色农业保险,管理绿色农业风险,提高农民增收的稳定性", false⟩
theorem rule_27125dec9468_23 (xs : List Entry) :
    review check_27125dec9468_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27125dec9468_23 x :=
  witness _ _
example : tests check_27125dec9468_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处应当根据实际需要，科学规划、合理布点，推进农村公共停车场（位）建设。
乡镇和街道职责
-/
def check_bc287a6484ac_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据实际需要，科学规划、合理布点，推进农村公共停车场（位）建设", false⟩
theorem rule_bc287a6484ac_12 (xs : List Entry) :
    review check_bc287a6484ac_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_12 x :=
  witness _ _
example : tests check_bc287a6484ac_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当科学配置农村生活垃圾转运站，配备密闭的垃圾转运车辆。
乡镇和街道职责
-/
def check_bc287a6484ac_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "科学配置农村生活垃圾转运站，配备密闭的垃圾转运车辆", false⟩
theorem rule_bc287a6484ac_13 (xs : List Entry) :
    review check_bc287a6484ac_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_13 x :=
  witness _ _
example : tests check_bc287a6484ac_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十二条（节选）　乡（镇）人民政府、街道办事处应当指导村民委员会做好农村污水处理设施的日常运行维护。
乡镇和街道职责
-/
def check_bc287a6484ac_22 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村民委员会做好农村污水处理设施的日常运行维护", false⟩
theorem rule_bc287a6484ac_22 (xs : List Entry) :
    review check_bc287a6484ac_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_22 x :=
  witness _ _
example : tests check_bc287a6484ac_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十七条（节选）　任何单位和个人不得擅自占用村庄公共区域绿地、损毁花木。
普遍禁止
-/
def check_bc287a6484ac_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用村庄公共区域绿地、损毁花木", true⟩
theorem rule_bc287a6484ac_27 (xs : List Entry) :
    review check_bc287a6484ac_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_27 x :=
  witness _ _
example : tests check_bc287a6484ac_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十三条（节选）　各级人民政府应当依照法律、法规和有关规定，预留用地空间，安排一定的用地指标，保障现代农业和新产业、新业态用地。
各级职责
-/
def check_bc287a6484ac_33 : Rule := ⟨.localLevels, "各级人民政府", "依照法律、法规和有关规定，预留用地空间，安排一定的用地指标，保障现代农业和新产业、新业态用地", false⟩
theorem rule_bc287a6484ac_33 (xs : List Entry) :
    review check_bc287a6484ac_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_33 x :=
  witness _ _
example : tests check_bc287a6484ac_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十九条（节选）　乡（镇）人民政府、街道办事处应当组织对美丽乡村建设活动的日常巡查，及时发现、劝导、制止违法行为。
乡镇和街道职责
-/
def check_bc287a6484ac_39 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织对美丽乡村建设活动的日常巡查，及时发现、劝导、制止违法行为", false⟩
theorem rule_bc287a6484ac_39 (xs : List Entry) :
    review check_bc287a6484ac_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc287a6484ac_39 x :=
  witness _ _
example : tests check_bc287a6484ac_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好辖区内车辆停放管理工作，指导有关村（居）民委员会、业主委员会等开展车辆停放管理相关活动。
乡镇和街道职责
-/
def check_613df14624c2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好辖区内车辆停放管理工作，指导有关村（居）民委员会、业主委员会等开展车辆停放管理相关活动", false⟩
theorem rule_613df14624c2_4 (xs : List Entry) :
    review check_613df14624c2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_613df14624c2_4 x :=
  witness _ _
example : tests check_613df14624c2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第九条（节选）　各级人民政府应当充分考虑青年就业、创新、创业以及学习、生活需求，推进城乡蓝绿空间、旅游休闲空间、职住空间和生活配套服务空间等布局优化。
各级职责
-/
def check_ffaaabdffade_9 : Rule := ⟨.localLevels, "各级人民政府", "充分考虑青年就业、创新、创业以及学习、生活需求，推进城乡蓝绿空间、旅游休闲空间、职住空间和生活配套服务空间等布局优化", false⟩
theorem rule_ffaaabdffade_9 (xs : List Entry) :
    review check_ffaaabdffade_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_9 x :=
  witness _ _
example : tests check_ffaaabdffade_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第十四条（节选）　各级人民政府应当健全青年参与社会治理的制度机制，培养、推荐优秀青年到基层任职以及担任人民陪审员、人民调解员、农村工作指导员、科技特派员、文化特派员等，参与公共管理、社会服务等活动。
各级职责
-/
def check_ffaaabdffade_14 : Rule := ⟨.localLevels, "各级人民政府", "健全青年参与社会治理的制度机制，培养、推荐优秀青年到基层任职以及担任人民陪审员、人民调解员、农村工作指导员、科技特派员、文化特派员等，参与公共管理、社会服务等活动", false⟩
theorem rule_ffaaabdffade_14 (xs : List Entry) :
    review check_ffaaabdffade_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_14 x :=
  witness _ _
example : tests check_ffaaabdffade_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第十五条（节选）　各级人民政府应当健全乡村带头人培养、使用、评价和激励机制，加强农业农村科技、农业生产管理、服务业发展、农村经营管理等乡村青年人才队伍建设。
各级职责
-/
def check_ffaaabdffade_15 : Rule := ⟨.localLevels, "各级人民政府", "健全乡村带头人培养、使用、评价和激励机制，加强农业农村科技、农业生产管理、服务业发展、农村经营管理等乡村青年人才队伍建设", false⟩
theorem rule_ffaaabdffade_15 (xs : List Entry) :
    review check_ffaaabdffade_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_15 x :=
  witness _ _
example : tests check_ffaaabdffade_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当建立帮办代办、预约上门等机制，为青年创业的项目规划、场地选用、证照办理、设施建设以及水电燃气供应、劳动用工、活动举办、纠纷处理等提供指导、服务。
乡镇和街道职责
-/
def check_ffaaabdffade_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立帮办代办、预约上门等机制，为青年创业的项目规划、场地选用、证照办理、设施建设以及水电燃气供应、劳动用工、活动举办、纠纷处理等提供指导、服务", false⟩
theorem rule_ffaaabdffade_18 (xs : List Entry) :
    review check_ffaaabdffade_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_18 x :=
  witness _ _
example : tests check_ffaaabdffade_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十六条（节选）　各级人民政府应当推进技术经理人队伍建设，为青年科技创新成果的引进、转化提供专业服务。
各级职责
-/
def check_ffaaabdffade_26 : Rule := ⟨.localLevels, "各级人民政府", "推进技术经理人队伍建设，为青年科技创新成果的引进、转化提供专业服务", false⟩
theorem rule_ffaaabdffade_26 (xs : List Entry) :
    review check_ffaaabdffade_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_26 x :=
  witness _ _
example : tests check_ffaaabdffade_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第三十一条（节选）　各级人民政府应当培育历史人文街区、夜间文娱形态，支持开展群众性文体活动、民俗文化活动、文旅节庆活动，鼓励举办户外运动、体育赛事、乡村休闲、演唱会、音乐节、潮玩节、动漫游戏展、电子竞技赛事、脱口秀等体验活动，打造新潮活力玩乐空间，丰富青年业余生活。
各级职责
-/
def check_ffaaabdffade_31 : Rule := ⟨.localLevels, "各级人民政府", "培育历史人文街区、夜间文娱形态，支持开展群众性文体活动、民俗文化活动、文旅节庆活动，鼓励举办户外运动、体育赛事、乡村休闲、演唱会、音乐节、潮玩节、动漫游戏展、电子竞技赛事、脱口秀等体验活动，打造新潮活力玩乐空间，丰富青年业余生活", false⟩
theorem rule_ffaaabdffade_31 (xs : List Entry) :
    review check_ffaaabdffade_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaaabdffade_31 x :=
  witness _ _
example : tests check_ffaaabdffade_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第五条（节选）　村（居）民委员会应当建立健全人民调解组织，畅通和引导群众依法合理表达诉求，组织人民调解员、网格员、法律顾问等开展矛盾纠纷排查工作，及时、就地、有效化解矛盾纠纷。
村居委员会职责
-/
def check_eaa655a05615_5 : Rule := ⟨.committees, "村（居）民委员会", "建立健全人民调解组织，畅通和引导群众依法合理表达诉求，组织人民调解员、网格员、法律顾问等开展矛盾纠纷排查工作，及时、就地、有效化解矛盾纠纷", false⟩
theorem rule_eaa655a05615_5 (xs : List Entry) :
    review check_eaa655a05615_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eaa655a05615_5 x :=
  witness _ _
example : tests check_eaa655a05615_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第十二条（节选）　各级人民政府、人民法院、人民检察院应当充分运用现代信息技术，统筹推进矛盾纠纷隐患排查、风险预测等数据的应用、共享，加强预测预警，通过数字化业务平台的协同，为预防和化解矛盾纠纷提供高效便捷服务。
各级职责
-/
def check_eaa655a05615_12 : Rule := ⟨.localLevels, "各级人民政府、人民法院、人民检察院", "充分运用现代信息技术，统筹推进矛盾纠纷隐患排查、风险预测等数据的应用、共享，加强预测预警，通过数字化业务平台的协同，为预防和化解矛盾纠纷提供高效便捷服务", false⟩
theorem rule_eaa655a05615_12 (xs : List Entry) :
    review check_eaa655a05615_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eaa655a05615_12 x :=
  witness _ _
example : tests check_eaa655a05615_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十二条（节选）　各级人民政府、人民法院、人民检察院应当建立矛盾纠纷排查工作制度，明确排查的主体、对象、范围和责任要求。
各级职责
-/
def check_eaa655a05615_22 : Rule := ⟨.localLevels, "各级人民政府、人民法院、人民检察院", "建立矛盾纠纷排查工作制度，明确排查的主体、对象、范围和责任要求", false⟩
theorem rule_eaa655a05615_22 (xs : List Entry) :
    review check_eaa655a05615_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eaa655a05615_22 x :=
  witness _ _
example : tests check_eaa655a05615_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
