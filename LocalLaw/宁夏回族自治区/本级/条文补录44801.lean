import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三条（节选）　本条例所称人民武装是指民兵组织和预备役部队。
地方管理事项的主体与适用清单
-/
-- 本条例术语定义明列的两类组织。第一项取「人民武装」这类主体或条件，第二项取「民兵组织」这类对应事项。
def listedPair_256171ac2db3_3 (scope item : String) : Bool :=
  (["人民武装"] : List String).contains scope && (["民兵组织", "预备役部队"] : List String).contains item
theorem rule_256171ac2db3_3 (s i : String) :
    listedPair_256171ac2db3_3 s i = true ↔ s ∈ (["人民武装"] : List String) ∧ i ∈ (["民兵组织", "预备役部队"] : List String) := by
  simp only [listedPair_256171ac2db3_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_3 "人民武装" "民兵组织" = true := by decide
example : listedPair_256171ac2db3_3 "人民武装" "预备役部队" = true := by decide
example : listedPair_256171ac2db3_3 "人民武装" "未列事项" = false := by decide
example : listedPair_256171ac2db3_3 "未列对象" "预备役部队" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四条（节选）　人民武装工作应当适应高技术条件下局部战争和社会主义现代化建设的需要，坚持平战结合、劳武结合和加强质量建设的原则。
地方管理事项的主体与适用清单
-/
-- 只译工作原则。第一项取「人民武装工作」这类主体或条件，第二项取「平战结合」这类对应事项。
def listedPair_256171ac2db3_4 (scope item : String) : Bool :=
  (["人民武装工作"] : List String).contains scope && (["平战结合", "劳武结合", "加强质量建设"] : List String).contains item
theorem rule_256171ac2db3_4 (s i : String) :
    listedPair_256171ac2db3_4 s i = true ↔ s ∈ (["人民武装工作"] : List String) ∧ i ∈ (["平战结合", "劳武结合", "加强质量建设"] : List String) := by
  simp only [listedPair_256171ac2db3_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_4 "人民武装工作" "平战结合" = true := by decide
example : listedPair_256171ac2db3_4 "人民武装工作" "加强质量建设" = true := by decide
example : listedPair_256171ac2db3_4 "人民武装工作" "未列事项" = false := by decide
example : listedPair_256171ac2db3_4 "未列对象" "加强质量建设" = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十一条（节选）　开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合动物防疫法规定的动物防疫条件，取得动物防疫条件合格证。
地方管理事项的主体与适用清单
-/
-- 限开办所列场所，两类资格条件均须具备。第一项取「动物饲养场」这类主体或条件，第二项取「符合动物防疫法规定的动物防疫条件」这类对应事项。
def listedPair_4a2c796ccf81_11 (scope item : String) : Bool :=
  (["动物饲养场", "隔离场所", "动物屠宰加工场所", "动物和动物产品无害化处理场所"] : List String).contains scope && (["符合动物防疫法规定的动物防疫条件", "取得动物防疫条件合格证"] : List String).contains item
theorem rule_4a2c796ccf81_11 (s i : String) :
    listedPair_4a2c796ccf81_11 s i = true ↔ s ∈ (["动物饲养场", "隔离场所", "动物屠宰加工场所", "动物和动物产品无害化处理场所"] : List String) ∧ i ∈ (["符合动物防疫法规定的动物防疫条件", "取得动物防疫条件合格证"] : List String) := by
  simp only [listedPair_4a2c796ccf81_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4a2c796ccf81_11 "动物饲养场" "符合动物防疫法规定的动物防疫条件" = true := by decide
example : listedPair_4a2c796ccf81_11 "动物和动物产品无害化处理场所" "取得动物防疫条件合格证" = true := by decide
example : listedPair_4a2c796ccf81_11 "动物饲养场" "未列事项" = false := by decide
example : listedPair_4a2c796ccf81_11 "未列对象" "取得动物防疫条件合格证" = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十二条（节选）　自治区对猪、牛、羊等动物实行定点屠宰、集中检疫制度。
地方管理事项的主体与适用清单
-/
-- 自治区明列实行两项制度的动物种类。第一项取「猪」这类主体或条件，第二项取「定点屠宰」这类对应事项。
def listedPair_4a2c796ccf81_32 (scope item : String) : Bool :=
  (["猪", "牛", "羊"] : List String).contains scope && (["定点屠宰", "集中检疫"] : List String).contains item
theorem rule_4a2c796ccf81_32 (s i : String) :
    listedPair_4a2c796ccf81_32 s i = true ↔ s ∈ (["猪", "牛", "羊"] : List String) ∧ i ∈ (["定点屠宰", "集中检疫"] : List String) := by
  simp only [listedPair_4a2c796ccf81_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4a2c796ccf81_32 "猪" "定点屠宰" = true := by decide
example : listedPair_4a2c796ccf81_32 "羊" "集中检疫" = true := by decide
example : listedPair_4a2c796ccf81_32 "猪" "未列事项" = false := by decide
example : listedPair_4a2c796ccf81_32 "未列对象" "集中检疫" = false := by decide

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十五条（节选）　各级各类实验室及其设立单位应当对实验室产生的废药剂、废试剂、实验动物尸体以及其他实验室废物进行分类登记、分类暂存；
地方管理事项的主体与适用清单
-/
-- 仅译实验室及其设立单位对实验室废物的管理职责。第一项取「各级各类实验室」这类主体或条件，第二项取「分类登记」这类对应事项。
def listedPair_81eb94a0b204_55 (scope item : String) : Bool :=
  (["各级各类实验室", "设立单位"] : List String).contains scope && (["分类登记", "分类暂存"] : List String).contains item
theorem rule_81eb94a0b204_55 (s i : String) :
    listedPair_81eb94a0b204_55 s i = true ↔ s ∈ (["各级各类实验室", "设立单位"] : List String) ∧ i ∈ (["分类登记", "分类暂存"] : List String) := by
  simp only [listedPair_81eb94a0b204_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_81eb94a0b204_55 "各级各类实验室" "分类登记" = true := by decide
example : listedPair_81eb94a0b204_55 "设立单位" "分类暂存" = true := by decide
example : listedPair_81eb94a0b204_55 "各级各类实验室" "未列事项" = false := by decide
example : listedPair_81eb94a0b204_55 "未列对象" "分类暂存" = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十三条（节选）　建立结核病疫情登记制度。市、县（市辖区）结核病防治机构为本地区中心登记单位。
地方管理事项的主体与适用清单
-/
-- 仅核对本地区中心登记单位的层级和机构。第一项取「市」这类主体或条件，第二项取「结核病防治机构」这类对应事项。
def listedPair_2e395d601de4_23 (scope item : String) : Bool :=
  (["市", "县（市辖区）"] : List String).contains scope && (["结核病防治机构"] : List String).contains item
theorem rule_2e395d601de4_23 (s i : String) :
    listedPair_2e395d601de4_23 s i = true ↔ s ∈ (["市", "县（市辖区）"] : List String) ∧ i ∈ (["结核病防治机构"] : List String) := by
  simp only [listedPair_2e395d601de4_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e395d601de4_23 "市" "结核病防治机构" = true := by decide
example : listedPair_2e395d601de4_23 "县（市辖区）" "结核病防治机构" = true := by decide
example : listedPair_2e395d601de4_23 "市" "未列事项" = false := by decide
example : listedPair_2e395d601de4_23 "未列对象" "结核病防治机构" = false := by decide

end LocalLaw.Supplement
