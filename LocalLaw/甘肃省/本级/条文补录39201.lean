import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十二条（节选）　从事科技成果转化和先进适用技术推广工作的科技人员，在专业技术职务评聘、工作条件、生活待遇等方面与科学研究和教学人员同等对待。
地方制度涉及的职责范围与受益对象
-/
-- 限从事科技成果转化和先进适用技术推广工作的人员与科研教学人员同等对待的事项。第一项取「科技人员」这类主体或条件，第二项取「专业技术职务评聘」这类对应事项。
def listedPair_b231509666f4_22 (scope item : String) : Bool :=
  (["科技人员"] : List String).contains scope && (["专业技术职务评聘", "工作条件", "生活待遇"] : List String).contains item
theorem rule_b231509666f4_22 (s i : String) :
    listedPair_b231509666f4_22 s i = true ↔ s ∈ (["科技人员"] : List String) ∧ i ∈ (["专业技术职务评聘", "工作条件", "生活待遇"] : List String) := by
  simp only [listedPair_b231509666f4_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b231509666f4_22 "科技人员" "专业技术职务评聘" = true := by decide
example : listedPair_b231509666f4_22 "科技人员" "生活待遇" = true := by decide
example : listedPair_b231509666f4_22 "科技人员" "未列事项" = false := by decide
example : listedPair_b231509666f4_22 "未列对象" "生活待遇" = false := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十条（节选）　立法规划分为规划储备项目、调研论证项目和法规起草项目，三类项目滚动推进，每年依次递补、调整，并与年度立法计划相衔接。
地方制度涉及的职责范围与受益对象
-/
-- 只核项目类别，不处理滚动调整。第一项取「立法规划」这类主体或条件，第二项取「规划储备项目」这类对应事项。
def listedPair_32091514bb1a_20 (scope item : String) : Bool :=
  (["立法规划"] : List String).contains scope && (["规划储备项目", "调研论证项目", "法规起草项目"] : List String).contains item
theorem rule_32091514bb1a_20 (s i : String) :
    listedPair_32091514bb1a_20 s i = true ↔ s ∈ (["立法规划"] : List String) ∧ i ∈ (["规划储备项目", "调研论证项目", "法规起草项目"] : List String) := by
  simp only [listedPair_32091514bb1a_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_32091514bb1a_20 "立法规划" "规划储备项目" = true := by decide
example : listedPair_32091514bb1a_20 "立法规划" "法规起草项目" = true := by decide
example : listedPair_32091514bb1a_20 "立法规划" "未列事项" = false := by decide
example : listedPair_32091514bb1a_20 "未列对象" "法规起草项目" = false := by decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十九条（节选）　建设工程合同价款的有关事项由发包人与承包人双方约定，一般包括合同价款约定方式，预付工程款、工程进度款、施工过程结算价款、工程竣工价款的支付和结算方式，以及合同价款的调整情形等。
地方制度涉及的职责范围与受益对象
-/
-- 限一般由双方共同约定的有关事项，非单方决定。第一项取「发包人」这类主体或条件，第二项取「合同价款约定方式」这类对应事项。
def listedPair_e2086a87a87f_19 (scope item : String) : Bool :=
  (["发包人", "承包人"] : List String).contains scope && (["合同价款约定方式", "合同价款的调整情形"] : List String).contains item
theorem rule_e2086a87a87f_19 (s i : String) :
    listedPair_e2086a87a87f_19 s i = true ↔ s ∈ (["发包人", "承包人"] : List String) ∧ i ∈ (["合同价款约定方式", "合同价款的调整情形"] : List String) := by
  simp only [listedPair_e2086a87a87f_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e2086a87a87f_19 "发包人" "合同价款约定方式" = true := by decide
example : listedPair_e2086a87a87f_19 "承包人" "合同价款的调整情形" = true := by decide
example : listedPair_e2086a87a87f_19 "发包人" "未列事项" = false := by decide
example : listedPair_e2086a87a87f_19 "未列对象" "合同价款的调整情形" = false := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十七条（节选）　根据案件涉及的内容，执法机构可邀请有关部门、相关专家和监督部门参与案件审理工作。
地方制度涉及的职责范围与受益对象
-/
-- 根据案件内容核对执法机构可邀请的参与方。第一项取「案件审理工作」这类主体或条件，第二项取「有关部门」这类对应事项。
def listedPair_92de523f6f46_17 (scope item : String) : Bool :=
  (["案件审理工作"] : List String).contains scope && (["有关部门", "相关专家", "监督部门"] : List String).contains item
theorem rule_92de523f6f46_17 (s i : String) :
    listedPair_92de523f6f46_17 s i = true ↔ s ∈ (["案件审理工作"] : List String) ∧ i ∈ (["有关部门", "相关专家", "监督部门"] : List String) := by
  simp only [listedPair_92de523f6f46_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_92de523f6f46_17 "案件审理工作" "有关部门" = true := by decide
example : listedPair_92de523f6f46_17 "案件审理工作" "监督部门" = true := by decide
example : listedPair_92de523f6f46_17 "案件审理工作" "未列事项" = false := by decide
example : listedPair_92de523f6f46_17 "未列对象" "监督部门" = false := by decide

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十三条（节选）　除举办体育赛事和商业性活动外，残疾人凭残疾人证可免费进入体育馆(场)、图书馆、博物馆、公园、动物园、植物园、美术馆、风景区等公共场所。
地方制度涉及的职责范围与受益对象
-/
-- 残疾人持证且排除体育赛事和商业性活动时可免费进入的公共场所，陪护另定。第一项取「残疾人证」这类主体或条件，第二项取「体育馆(场)」这类对应事项。
def listedPair_f9605f80d088_43 (scope item : String) : Bool :=
  (["残疾人证"] : List String).contains scope && (["体育馆(场)", "图书馆", "博物馆", "公园", "动物园", "植物园", "美术馆", "风景区"] : List String).contains item
theorem rule_f9605f80d088_43 (s i : String) :
    listedPair_f9605f80d088_43 s i = true ↔ s ∈ (["残疾人证"] : List String) ∧ i ∈ (["体育馆(场)", "图书馆", "博物馆", "公园", "动物园", "植物园", "美术馆", "风景区"] : List String) := by
  simp only [listedPair_f9605f80d088_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9605f80d088_43 "残疾人证" "体育馆(场)" = true := by decide
example : listedPair_f9605f80d088_43 "残疾人证" "风景区" = true := by decide
example : listedPair_f9605f80d088_43 "残疾人证" "未列事项" = false := by decide
example : listedPair_f9605f80d088_43 "未列对象" "风景区" = false := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十九条（节选）　本省坚持把红色资源作为坚定理想信念的生动教材，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，实施革命文物保护利用工程，弘扬伟大建党精神，推动长征精神、铁人精神、"两弹一星"精神、载人航天精神等党的宝贵革命精神的研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
地方制度涉及的职责范围与受益对象
-/
-- 限原文列举的教材用途。第一项取「红色资源」这类主体或条件，第二项取「党史」这类对应事项。
def listedPair_746700117999_29 (scope item : String) : Bool :=
  (["红色资源"] : List String).contains scope && (["党史", "新中国史", "改革开放史"] : List String).contains item
theorem rule_746700117999_29 (s i : String) :
    listedPair_746700117999_29 s i = true ↔ s ∈ (["红色资源"] : List String) ∧ i ∈ (["党史", "新中国史", "改革开放史"] : List String) := by
  simp only [listedPair_746700117999_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_746700117999_29 "红色资源" "党史" = true := by decide
example : listedPair_746700117999_29 "红色资源" "改革开放史" = true := by decide
example : listedPair_746700117999_29 "红色资源" "未列事项" = false := by decide
example : listedPair_746700117999_29 "未列对象" "改革开放史" = false := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十五条（节选）　职工代表按选举单位组成代表团（组），并推选职工代表大会代表团（组）长。
地方制度涉及的职责范围与受益对象
-/
-- 核对组成代表团或组采用的划分依据。第一项取「职工代表」这类主体或条件，第二项取「选举单位」这类对应事项。
def listedPair_90463e8bf2b2_25 (scope item : String) : Bool :=
  (["职工代表"] : List String).contains scope && (["选举单位"] : List String).contains item
theorem rule_90463e8bf2b2_25 (s i : String) :
    listedPair_90463e8bf2b2_25 s i = true ↔ s ∈ (["职工代表"] : List String) ∧ i ∈ (["选举单位"] : List String) := by
  simp only [listedPair_90463e8bf2b2_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_90463e8bf2b2_25 "职工代表" "选举单位" = true := by decide
example : listedPair_90463e8bf2b2_25 "职工代表" "选举单位" = true := by decide
example : listedPair_90463e8bf2b2_25 "职工代表" "未列事项" = false := by decide
example : listedPair_90463e8bf2b2_25 "未列对象" "选举单位" = false := by decide

end LocalLaw.Supplement
