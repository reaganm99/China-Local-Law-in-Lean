import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十六条（节选）　医疗废物集中处置设施建设的标准，医疗废物集中处置中的技术要求、安全防护、突发事故的预防和应急措施，重大疫情期间医疗废物管理、人员培训等，应当符合国家医疗废物集中处置技术规范的要求。
适用对象与法定事项的地方条文列举
-/
-- 只核对医疗废物集中处置应遵循的文件。第一项取「设施建设的标准」这类主体或条件，第二项取「国家医疗废物集中处置技术规范」这类对应事项。
def listedPair_2ea226a6781a_26 (scope item : String) : Bool :=
  (["设施建设的标准", "人员培训"] : List String).contains scope && (["国家医疗废物集中处置技术规范"] : List String).contains item
theorem rule_2ea226a6781a_26 (s i : String) :
    listedPair_2ea226a6781a_26 s i = true ↔ s ∈ (["设施建设的标准", "人员培训"] : List String) ∧ i ∈ (["国家医疗废物集中处置技术规范"] : List String) := by
  simp only [listedPair_2ea226a6781a_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ea226a6781a_26 "设施建设的标准" "国家医疗废物集中处置技术规范" = true := by decide
example : listedPair_2ea226a6781a_26 "人员培训" "国家医疗废物集中处置技术规范" = true := by decide
example : listedPair_2ea226a6781a_26 "设施建设的标准" "未列事项" = false := by decide
example : listedPair_2ea226a6781a_26 "未列对象" "国家医疗废物集中处置技术规范" = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十二条（节选）　承担国防教育军事训练的单位，应当根据参训人员的生理、心理特点，合理安排军事训练的时间、科目和强度，制定安全预案，采取安全防护措施，保障参训人员的人身安全。
适用对象与法定事项的地方条文列举
-/
-- 限参训人员的安全保护责任。第一项取「承担国防教育军事训练的单位」这类主体或条件，第二项取「制定安全预案」这类对应事项。
def listedPair_39cdaeadabad_32 (scope item : String) : Bool :=
  (["承担国防教育军事训练的单位"] : List String).contains scope && (["制定安全预案", "采取安全防护措施", "保障参训人员的人身安全"] : List String).contains item
theorem rule_39cdaeadabad_32 (s i : String) :
    listedPair_39cdaeadabad_32 s i = true ↔ s ∈ (["承担国防教育军事训练的单位"] : List String) ∧ i ∈ (["制定安全预案", "采取安全防护措施", "保障参训人员的人身安全"] : List String) := by
  simp only [listedPair_39cdaeadabad_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39cdaeadabad_32 "承担国防教育军事训练的单位" "制定安全预案" = true := by decide
example : listedPair_39cdaeadabad_32 "承担国防教育军事训练的单位" "保障参训人员的人身安全" = true := by decide
example : listedPair_39cdaeadabad_32 "承担国防教育军事训练的单位" "未列事项" = false := by decide
example : listedPair_39cdaeadabad_32 "未列对象" "保障参训人员的人身安全" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第七条（节选）　从事实验动物保种、繁育、供应等生产活动的单位和个人，应当取得由省人民政府科学技术主管部门颁发的实验动物生产许可证。
适用对象与法定事项的地方条文列举
-/
-- 限首句生产活动，发证机关为省人民政府科学技术主管部门。第一项取「单位」这类主体或条件，第二项取「实验动物生产许可证」这类对应事项。
def listedPair_ffc39548f648_7 (scope item : String) : Bool :=
  (["单位", "个人"] : List String).contains scope && (["实验动物生产许可证"] : List String).contains item
theorem rule_ffc39548f648_7 (s i : String) :
    listedPair_ffc39548f648_7 s i = true ↔ s ∈ (["单位", "个人"] : List String) ∧ i ∈ (["实验动物生产许可证"] : List String) := by
  simp only [listedPair_ffc39548f648_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_7 "单位" "实验动物生产许可证" = true := by decide
example : listedPair_ffc39548f648_7 "个人" "实验动物生产许可证" = true := by decide
example : listedPair_ffc39548f648_7 "单位" "未列事项" = false := by decide
example : listedPair_ffc39548f648_7 "未列对象" "实验动物生产许可证" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十三条（节选）　实验动物的生产、使用许可证不得转借、转让、出租或者超许可范围使用。
适用对象与法定事项的地方条文列举
-/
-- 限实验动物两类许可证禁止的行为。第一项取「生产」这类主体或条件，第二项取「转借」这类对应事项。
def listedPair_ffc39548f648_13 (scope item : String) : Bool :=
  (["生产", "使用"] : List String).contains scope && (["转借", "转让", "出租", "超许可范围使用"] : List String).contains item
theorem rule_ffc39548f648_13 (s i : String) :
    listedPair_ffc39548f648_13 s i = true ↔ s ∈ (["生产", "使用"] : List String) ∧ i ∈ (["转借", "转让", "出租", "超许可范围使用"] : List String) := by
  simp only [listedPair_ffc39548f648_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_13 "生产" "转借" = true := by decide
example : listedPair_ffc39548f648_13 "使用" "超许可范围使用" = true := by decide
example : listedPair_ffc39548f648_13 "生产" "未列事项" = false := by decide
example : listedPair_ffc39548f648_13 "未列对象" "超许可范围使用" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十七条（节选）　鼓励共享实验动物的实验数据和资源，倡导减少、替代使用实验动物和优化动物实验方法。
适用对象与法定事项的地方条文列举
-/
-- 限鼓励共享的两项对象。第一项取「实验动物」这类主体或条件，第二项取「实验数据」这类对应事项。
def listedPair_ffc39548f648_27 (scope item : String) : Bool :=
  (["实验动物"] : List String).contains scope && (["实验数据", "资源"] : List String).contains item
theorem rule_ffc39548f648_27 (s i : String) :
    listedPair_ffc39548f648_27 s i = true ↔ s ∈ (["实验动物"] : List String) ∧ i ∈ (["实验数据", "资源"] : List String) := by
  simp only [listedPair_ffc39548f648_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_27 "实验动物" "实验数据" = true := by decide
example : listedPair_ffc39548f648_27 "实验动物" "资源" = true := by decide
example : listedPair_ffc39548f648_27 "实验动物" "未列事项" = false := by decide
example : listedPair_ffc39548f648_27 "未列对象" "资源" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十九条（节选）　从事实验动物工作的人员在生产、使用和运输过程中应当维护实验动物福利，关爱实验动物，不得虐待实验动物。
适用对象与法定事项的地方条文列举
-/
-- 仅译从业人员在三个环节的动物福利义务。第一项取「生产」这类主体或条件，第二项取「维护实验动物福利」这类对应事项。
def listedPair_ffc39548f648_29 (scope item : String) : Bool :=
  (["生产", "使用", "运输"] : List String).contains scope && (["维护实验动物福利", "关爱实验动物", "不得虐待实验动物"] : List String).contains item
theorem rule_ffc39548f648_29 (s i : String) :
    listedPair_ffc39548f648_29 s i = true ↔ s ∈ (["生产", "使用", "运输"] : List String) ∧ i ∈ (["维护实验动物福利", "关爱实验动物", "不得虐待实验动物"] : List String) := by
  simp only [listedPair_ffc39548f648_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_29 "生产" "维护实验动物福利" = true := by decide
example : listedPair_ffc39548f648_29 "运输" "不得虐待实验动物" = true := by decide
example : listedPair_ffc39548f648_29 "生产" "未列事项" = false := by decide
example : listedPair_ffc39548f648_29 "未列对象" "不得虐待实验动物" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十六条（节选）　实验动物的检测工作应当科学、公正、准确，检测报告应当内容齐全，数据准确，结论明确。
适用对象与法定事项的地方条文列举
-/
-- 实验动物检测报告须同时具备的要求。第一项取「检测报告」这类主体或条件，第二项取「内容齐全」这类对应事项。
def listedPair_ffc39548f648_36 (scope item : String) : Bool :=
  (["检测报告"] : List String).contains scope && (["内容齐全", "数据准确", "结论明确"] : List String).contains item
theorem rule_ffc39548f648_36 (s i : String) :
    listedPair_ffc39548f648_36 s i = true ↔ s ∈ (["检测报告"] : List String) ∧ i ∈ (["内容齐全", "数据准确", "结论明确"] : List String) := by
  simp only [listedPair_ffc39548f648_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_36 "检测报告" "内容齐全" = true := by decide
example : listedPair_ffc39548f648_36 "检测报告" "结论明确" = true := by decide
example : listedPair_ffc39548f648_36 "检测报告" "未列事项" = false := by decide
example : listedPair_ffc39548f648_36 "未列对象" "结论明确" = false := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第三十二条（节选）　军事建设工程、抢险救灾及其他临时性建筑和农民宅基地自建两层以下住宅的勘察、设计活动，不适用本条例。
适用对象与法定事项的地方条文列举
-/
-- 限所列项目的勘察、设计活动。第一项取「军事建设工程」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_7dc95508f848_32 (scope item : String) : Bool :=
  (["军事建设工程", "抢险救灾及其他临时性建筑", "农民宅基地自建两层以下住宅"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_7dc95508f848_32 (s i : String) :
    listedPair_7dc95508f848_32 s i = true ↔ s ∈ (["军事建设工程", "抢险救灾及其他临时性建筑", "农民宅基地自建两层以下住宅"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_7dc95508f848_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7dc95508f848_32 "军事建设工程" "不适用本条例" = true := by decide
example : listedPair_7dc95508f848_32 "农民宅基地自建两层以下住宅" "不适用本条例" = true := by decide
example : listedPair_7dc95508f848_32 "军事建设工程" "未列事项" = false := by decide
example : listedPair_7dc95508f848_32 "未列对象" "不适用本条例" = false := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十六条（节选）　抢险救灾工程、临时性建设工程、军事建设工程、农民自建低层房屋建筑工程，不适用本条例。
适用对象与法定事项的地方条文列举
-/
-- 核对排除适用的四类工程。第一项取「抢险救灾工程」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_fd2496bc8ea2_56 (scope item : String) : Bool :=
  (["抢险救灾工程", "临时性建设工程", "军事建设工程", "农民自建低层房屋建筑工程"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_fd2496bc8ea2_56 (s i : String) :
    listedPair_fd2496bc8ea2_56 s i = true ↔ s ∈ (["抢险救灾工程", "临时性建设工程", "军事建设工程", "农民自建低层房屋建筑工程"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_fd2496bc8ea2_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fd2496bc8ea2_56 "抢险救灾工程" "不适用本条例" = true := by decide
example : listedPair_fd2496bc8ea2_56 "农民自建低层房屋建筑工程" "不适用本条例" = true := by decide
example : listedPair_fd2496bc8ea2_56 "抢险救灾工程" "未列事项" = false := by decide
example : listedPair_fd2496bc8ea2_56 "未列对象" "不适用本条例" = false := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十二条（节选）　从事销售进口食品、食品添加剂、食品相关产品的经营者应当查验所经营的进口食品、食品添加剂、食品相关产品的入境货物检验检疫证明，核对产品名称及生产批号、生产日期与入境货物检验检疫证明的一致性。
适用对象与法定事项的地方条文列举
-/
-- 销售进口产品的经营者应与入境货物检验检疫证明核对的项目。第一项取「进口食品」这类主体或条件，第二项取「产品名称」这类对应事项。
def listedPair_963e732d8d37_22 (scope item : String) : Bool :=
  (["进口食品", "食品添加剂", "食品相关产品"] : List String).contains scope && (["产品名称", "生产批号", "生产日期"] : List String).contains item
theorem rule_963e732d8d37_22 (s i : String) :
    listedPair_963e732d8d37_22 s i = true ↔ s ∈ (["进口食品", "食品添加剂", "食品相关产品"] : List String) ∧ i ∈ (["产品名称", "生产批号", "生产日期"] : List String) := by
  simp only [listedPair_963e732d8d37_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_963e732d8d37_22 "进口食品" "产品名称" = true := by decide
example : listedPair_963e732d8d37_22 "食品相关产品" "生产日期" = true := by decide
example : listedPair_963e732d8d37_22 "进口食品" "未列事项" = false := by decide
example : listedPair_963e732d8d37_22 "未列对象" "生产日期" = false := by decide

end LocalLaw.Supplement
