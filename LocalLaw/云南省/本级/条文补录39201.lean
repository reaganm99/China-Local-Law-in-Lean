import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第三十二条（节选）　发展中医药高等教育，重点支持中医药本科院校、学科专业和中医药临床教学基地建设，支持有条件的中医药院校优化人才培养模式。
地方制度涉及的职责范围与受益对象
-/
-- 限重点支持的建设项目，不处理后段课程设置。第一项取「中医药高等教育」这类主体或条件，第二项取「中医药本科院校」这类对应事项。
def listedPair_e0158d0e7f7b_32 (scope item : String) : Bool :=
  (["中医药高等教育"] : List String).contains scope && (["中医药本科院校", "学科专业", "中医药临床教学基地"] : List String).contains item
theorem rule_e0158d0e7f7b_32 (s i : String) :
    listedPair_e0158d0e7f7b_32 s i = true ↔ s ∈ (["中医药高等教育"] : List String) ∧ i ∈ (["中医药本科院校", "学科专业", "中医药临床教学基地"] : List String) := by
  simp only [listedPair_e0158d0e7f7b_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e0158d0e7f7b_32 "中医药高等教育" "中医药本科院校" = true := by decide
example : listedPair_e0158d0e7f7b_32 "中医药高等教育" "中医药临床教学基地" = true := by decide
example : listedPair_e0158d0e7f7b_32 "中医药高等教育" "未列事项" = false := by decide
example : listedPair_e0158d0e7f7b_32 "未列对象" "中医药临床教学基地" = false := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十八条（节选）　企业工会通过职工代表大会和其他形式，组织职工参与企业的民主决策、民主管理和民主监督。
地方制度涉及的职责范围与受益对象
-/
-- 限企业工会组织职工参与的事项。第一项取「企业工会」这类主体或条件，第二项取「民主决策」这类对应事项。
def listedPair_7f8c9d6542a0_28 (scope item : String) : Bool :=
  (["企业工会"] : List String).contains scope && (["民主决策", "民主管理", "民主监督"] : List String).contains item
theorem rule_7f8c9d6542a0_28 (s i : String) :
    listedPair_7f8c9d6542a0_28 s i = true ↔ s ∈ (["企业工会"] : List String) ∧ i ∈ (["民主决策", "民主管理", "民主监督"] : List String) := by
  simp only [listedPair_7f8c9d6542a0_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7f8c9d6542a0_28 "企业工会" "民主决策" = true := by decide
example : listedPair_7f8c9d6542a0_28 "企业工会" "民主监督" = true := by decide
example : listedPair_7f8c9d6542a0_28 "企业工会" "未列事项" = false := by decide
example : listedPair_7f8c9d6542a0_28 "未列对象" "民主监督" = false := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十九条（节选）　企业工会通过职工代表大会、厂务公开等形式对企业职工教育培训经费的提取和使用进行监督，协助企业对职工进行教育培训。
地方制度涉及的职责范围与受益对象
-/
-- 核对工会监督企业职工教育培训经费的形式与所涉环节。第一项取「职工代表大会」这类主体或条件，第二项取「提取」这类对应事项。
def listedPair_7f8c9d6542a0_29 (scope item : String) : Bool :=
  (["职工代表大会", "厂务公开"] : List String).contains scope && (["提取", "使用"] : List String).contains item
theorem rule_7f8c9d6542a0_29 (s i : String) :
    listedPair_7f8c9d6542a0_29 s i = true ↔ s ∈ (["职工代表大会", "厂务公开"] : List String) ∧ i ∈ (["提取", "使用"] : List String) := by
  simp only [listedPair_7f8c9d6542a0_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7f8c9d6542a0_29 "职工代表大会" "提取" = true := by decide
example : listedPair_7f8c9d6542a0_29 "厂务公开" "使用" = true := by decide
example : listedPair_7f8c9d6542a0_29 "职工代表大会" "未列事项" = false := by decide
example : listedPair_7f8c9d6542a0_29 "未列对象" "使用" = false := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第十二条（节选）　警务辅助人员招聘按照发布公告、自愿报名、资格审查、笔试、面试、体能测评、体检、考察、公示等程序实施，并接受社会监督。
地方制度涉及的职责范围与受益对象
-/
-- 限原文明列的部分招聘程序，不对其他程序作排除。第一项取「警务辅助人员招聘」这类主体或条件，第二项取「发布公告」这类对应事项。
def listedPair_78a7762085a8_12 (scope item : String) : Bool :=
  (["警务辅助人员招聘"] : List String).contains scope && (["发布公告", "自愿报名", "资格审查", "笔试", "面试", "体能测评", "体检"] : List String).contains item
theorem rule_78a7762085a8_12 (s i : String) :
    listedPair_78a7762085a8_12 s i = true ↔ s ∈ (["警务辅助人员招聘"] : List String) ∧ i ∈ (["发布公告", "自愿报名", "资格审查", "笔试", "面试", "体能测评", "体检"] : List String) := by
  simp only [listedPair_78a7762085a8_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_78a7762085a8_12 "警务辅助人员招聘" "发布公告" = true := by decide
example : listedPair_78a7762085a8_12 "警务辅助人员招聘" "体检" = true := by decide
example : listedPair_78a7762085a8_12 "警务辅助人员招聘" "未列事项" = false := by decide
example : listedPair_78a7762085a8_12 "未列对象" "体检" = false := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第九条（节选）　县级以上负责新闻出版工作的行政部门的稽查机构，负责本辖区出版物市场的稽查工作。
地方制度涉及的职责范围与受益对象
-/
-- 仅限县级以上负责新闻出版工作的行政部门下属机构在本辖区的稽查职责。第一项取「稽查机构」这类主体或条件，第二项取「出版物市场」这类对应事项。
def listedPair_2599469c35d0_9 (scope item : String) : Bool :=
  (["稽查机构"] : List String).contains scope && (["出版物市场"] : List String).contains item
theorem rule_2599469c35d0_9 (s i : String) :
    listedPair_2599469c35d0_9 s i = true ↔ s ∈ (["稽查机构"] : List String) ∧ i ∈ (["出版物市场"] : List String) := by
  simp only [listedPair_2599469c35d0_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2599469c35d0_9 "稽查机构" "出版物市场" = true := by decide
example : listedPair_2599469c35d0_9 "稽查机构" "出版物市场" = true := by decide
example : listedPair_2599469c35d0_9 "稽查机构" "未列事项" = false := by decide
example : listedPair_2599469c35d0_9 "未列对象" "出版物市场" = false := by decide

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第四条（节选）　各民族都有使用和发展本民族语言文字的自由。
地方制度涉及的职责范围与受益对象
-/
-- 核对本民族语言文字方面的自由。第一项取「各民族」这类主体或条件，第二项取「使用」这类对应事项。
def listedPair_9425964b76fa_4 (scope item : String) : Bool :=
  (["各民族"] : List String).contains scope && (["使用", "发展"] : List String).contains item
theorem rule_9425964b76fa_4 (s i : String) :
    listedPair_9425964b76fa_4 s i = true ↔ s ∈ (["各民族"] : List String) ∧ i ∈ (["使用", "发展"] : List String) := by
  simp only [listedPair_9425964b76fa_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9425964b76fa_4 "各民族" "使用" = true := by decide
example : listedPair_9425964b76fa_4 "各民族" "发展" = true := by decide
example : listedPair_9425964b76fa_4 "各民族" "未列事项" = false := by decide
example : listedPair_9425964b76fa_4 "未列对象" "发展" = false := by decide

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十二条（节选）　在编制部门核定的编制内聘请的顶编代课教师的工资待遇，由县统筹解决。
地方制度涉及的职责范围与受益对象
-/
-- 限在核定编制内聘请时统筹解决工资待遇的层级。第一项取「顶编代课教师」这类主体或条件，第二项取「县」这类对应事项。
def listedPair_de55a09ceed6_12 (scope item : String) : Bool :=
  (["顶编代课教师"] : List String).contains scope && (["县"] : List String).contains item
theorem rule_de55a09ceed6_12 (s i : String) :
    listedPair_de55a09ceed6_12 s i = true ↔ s ∈ (["顶编代课教师"] : List String) ∧ i ∈ (["县"] : List String) := by
  simp only [listedPair_de55a09ceed6_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_de55a09ceed6_12 "顶编代课教师" "县" = true := by decide
example : listedPair_de55a09ceed6_12 "顶编代课教师" "县" = true := by decide
example : listedPair_de55a09ceed6_12 "顶编代课教师" "未列事项" = false := by decide
example : listedPair_de55a09ceed6_12 "未列对象" "县" = false := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十九条（节选）　农村集体经济组织林地使用权的流转收益归该组织所有，并主要用于发展集体林业生产、乡村公益事业和集体经济组织成员的利益分配。
地方制度涉及的职责范围与受益对象
-/
-- 核对农村集体经济组织所得的主要用途。第一项取「林地使用权的流转收益」这类主体或条件，第二项取「发展集体林业生产」这类对应事项。
def listedPair_728fa0ad8392_29 (scope item : String) : Bool :=
  (["林地使用权的流转收益"] : List String).contains scope && (["发展集体林业生产", "乡村公益事业", "集体经济组织成员的利益分配"] : List String).contains item
theorem rule_728fa0ad8392_29 (s i : String) :
    listedPair_728fa0ad8392_29 s i = true ↔ s ∈ (["林地使用权的流转收益"] : List String) ∧ i ∈ (["发展集体林业生产", "乡村公益事业", "集体经济组织成员的利益分配"] : List String) := by
  simp only [listedPair_728fa0ad8392_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_728fa0ad8392_29 "林地使用权的流转收益" "发展集体林业生产" = true := by decide
example : listedPair_728fa0ad8392_29 "林地使用权的流转收益" "集体经济组织成员的利益分配" = true := by decide
example : listedPair_728fa0ad8392_29 "林地使用权的流转收益" "未列事项" = false := by decide
example : listedPair_728fa0ad8392_29 "未列对象" "集体经济组织成员的利益分配" = false := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第六条（节选）　行业协会按照国民经济行业分类标准成立，或者按照产品类型、经营方式、经营环节及服务类型成立。
地方制度涉及的职责范围与受益对象
-/
-- 核对成立行业协会时的列明分类依据。第一项取「行业协会」这类主体或条件，第二项取「国民经济行业分类标准」这类对应事项。
def listedPair_a92ef30ec1ab_6 (scope item : String) : Bool :=
  (["行业协会"] : List String).contains scope && (["国民经济行业分类标准", "产品类型", "经营方式", "经营环节", "服务类型"] : List String).contains item
theorem rule_a92ef30ec1ab_6 (s i : String) :
    listedPair_a92ef30ec1ab_6 s i = true ↔ s ∈ (["行业协会"] : List String) ∧ i ∈ (["国民经济行业分类标准", "产品类型", "经营方式", "经营环节", "服务类型"] : List String) := by
  simp only [listedPair_a92ef30ec1ab_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a92ef30ec1ab_6 "行业协会" "国民经济行业分类标准" = true := by decide
example : listedPair_a92ef30ec1ab_6 "行业协会" "服务类型" = true := by decide
example : listedPair_a92ef30ec1ab_6 "行业协会" "未列事项" = false := by decide
example : listedPair_a92ef30ec1ab_6 "未列对象" "服务类型" = false := by decide

end LocalLaw.Supplement
