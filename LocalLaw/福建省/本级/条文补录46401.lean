import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十八条（节选）　按照尊重历史、确有必要的原则，尽量控制在最小地域。
条文明列的对象与对应事项
-/
-- 仅译本条范围划定时须考虑的两项原则，排除具体边界判断。第一项取「原则」这类主体或条件，第二项取「尊重历史」这类对应事项。
def listedPair_491f1fac0240_18 (scope item : String) : Bool :=
  (["原则"] : List String).contains scope && (["尊重历史", "确有必要"] : List String).contains item
theorem rule_491f1fac0240_18 (s i : String) :
    listedPair_491f1fac0240_18 s i = true ↔ s ∈ (["原则"] : List String) ∧ i ∈ (["尊重历史", "确有必要"] : List String) := by
  simp only [listedPair_491f1fac0240_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_491f1fac0240_18 "原则" "尊重历史" = true := by decide
example : listedPair_491f1fac0240_18 "原则" "确有必要" = true := by decide
example : listedPair_491f1fac0240_18 "原则" "未列事项" = false := by decide
example : listedPair_491f1fac0240_18 "未列对象" "确有必要" = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十九条（节选）　在陆地、水域军事禁区外围安全控制范围内，居民可以照常生产生活，
条文明列的对象与对应事项
-/
-- 只译条文所列范围内居民可以照常进行的两类日常活动，后续禁止项独立适用。第一项取「居民」这类主体或条件，第二项取「生产」这类对应事项。
def listedPair_491f1fac0240_19 (scope item : String) : Bool :=
  (["居民"] : List String).contains scope && (["生产", "生活"] : List String).contains item
theorem rule_491f1fac0240_19 (s i : String) :
    listedPair_491f1fac0240_19 s i = true ↔ s ∈ (["居民"] : List String) ∧ i ∈ (["生产", "生活"] : List String) := by
  simp only [listedPair_491f1fac0240_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_491f1fac0240_19 "居民" "生产" = true := by decide
example : listedPair_491f1fac0240_19 "居民" "生活" = true := by decide
example : listedPair_491f1fac0240_19 "居民" "未列事项" = false := by decide
example : listedPair_491f1fac0240_19 "未列对象" "生活" = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十条（节选）　禁止损毁、移动、占用浮筒等军用导航、助航标志。
条文明列的对象与对应事项
-/
-- 只译条文末句两类标志的保护禁令，具体性质与行为由外部认定。第一项取「损毁」这类主体或条件，第二项取「导航」这类对应事项。
def listedPair_491f1fac0240_20 (scope item : String) : Bool :=
  (["损毁", "移动", "占用"] : List String).contains scope && (["导航", "助航"] : List String).contains item
theorem rule_491f1fac0240_20 (s i : String) :
    listedPair_491f1fac0240_20 s i = true ↔ s ∈ (["损毁", "移动", "占用"] : List String) ∧ i ∈ (["导航", "助航"] : List String) := by
  simp only [listedPair_491f1fac0240_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_491f1fac0240_20 "损毁" "导航" = true := by decide
example : listedPair_491f1fac0240_20 "占用" "助航" = true := by decide
example : listedPair_491f1fac0240_20 "损毁" "未列事项" = false := by decide
example : listedPair_491f1fac0240_20 "未列对象" "助航" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第八条（节选）　构建职责法定、层级分明、相互承接、到岗到人的责任体系。
条文明列的对象与对应事项
-/
-- 仅核对本条要求构建的责任体系的四项特征。第一项取「责任体系」这类主体或条件，第二项取「职责法定」这类对应事项。
def listedPair_9a3a72d2880f_8 (scope item : String) : Bool :=
  (["责任体系"] : List String).contains scope && (["职责法定", "层级分明", "相互承接", "到岗到人"] : List String).contains item
theorem rule_9a3a72d2880f_8 (s i : String) :
    listedPair_9a3a72d2880f_8 s i = true ↔ s ∈ (["责任体系"] : List String) ∧ i ∈ (["职责法定", "层级分明", "相互承接", "到岗到人"] : List String) := by
  simp only [listedPair_9a3a72d2880f_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a3a72d2880f_8 "责任体系" "职责法定" = true := by decide
example : listedPair_9a3a72d2880f_8 "责任体系" "到岗到人" = true := by decide
example : listedPair_9a3a72d2880f_8 "责任体系" "未列事项" = false := by decide
example : listedPair_9a3a72d2880f_8 "未列对象" "到岗到人" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十七条（节选）　工业和信息化部门应当指导和督促民用爆炸物品生产和销售企业等重点目标的管理单位、营运单位落实反恐怖主义安全防范措施；
条文明列的对象与对应事项
-/
-- 限条文明列的对象，仅核对主管部门的工作分工。第一项取「工业和信息化部门」这类主体或条件，第二项取「指导」这类对应事项。
def listedPair_9a3a72d2880f_17 (scope item : String) : Bool :=
  (["工业和信息化部门"] : List String).contains scope && (["指导", "督促"] : List String).contains item
theorem rule_9a3a72d2880f_17 (s i : String) :
    listedPair_9a3a72d2880f_17 s i = true ↔ s ∈ (["工业和信息化部门"] : List String) ∧ i ∈ (["指导", "督促"] : List String) := by
  simp only [listedPair_9a3a72d2880f_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a3a72d2880f_17 "工业和信息化部门" "指导" = true := by decide
example : listedPair_9a3a72d2880f_17 "工业和信息化部门" "督促" = true := by decide
example : listedPair_9a3a72d2880f_17 "工业和信息化部门" "未列事项" = false := by decide
example : listedPair_9a3a72d2880f_17 "未列对象" "督促" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十四条（节选）　发现信息线索的，及时向公安机关、国家安全机关报告。
条文明列的对象与对应事项
-/
-- 仅译网格管理人员在所涉工作中发现线索后应及时报告的两个机关。第一项取「发现信息线索」这类主体或条件，第二项取「公安机关」这类对应事项。
def listedPair_9a3a72d2880f_44 (scope item : String) : Bool :=
  (["发现信息线索"] : List String).contains scope && (["公安机关", "国家安全机关"] : List String).contains item
theorem rule_9a3a72d2880f_44 (s i : String) :
    listedPair_9a3a72d2880f_44 s i = true ↔ s ∈ (["发现信息线索"] : List String) ∧ i ∈ (["公安机关", "国家安全机关"] : List String) := by
  simp only [listedPair_9a3a72d2880f_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a3a72d2880f_44 "发现信息线索" "公安机关" = true := by decide
example : listedPair_9a3a72d2880f_44 "发现信息线索" "国家安全机关" = true := by decide
example : listedPair_9a3a72d2880f_44 "发现信息线索" "未列事项" = false := by decide
example : listedPair_9a3a72d2880f_44 "未列对象" "国家安全机关" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十九条（节选）　应对处置恐怖事件，地方各级反恐怖主义工作领导机构应当成立由有关部门、单位组成的指挥机构。
条文明列的对象与对应事项
-/
-- 仅译应对处置恐怖事件时须成立的指挥机构的组成类别。第一项取「地方各级反恐怖主义工作领导机构」这类主体或条件，第二项取「有关部门」这类对应事项。
def listedPair_9a3a72d2880f_49 (scope item : String) : Bool :=
  (["地方各级反恐怖主义工作领导机构"] : List String).contains scope && (["有关部门", "单位"] : List String).contains item
theorem rule_9a3a72d2880f_49 (s i : String) :
    listedPair_9a3a72d2880f_49 s i = true ↔ s ∈ (["地方各级反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["有关部门", "单位"] : List String) := by
  simp only [listedPair_9a3a72d2880f_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a3a72d2880f_49 "地方各级反恐怖主义工作领导机构" "有关部门" = true := by decide
example : listedPair_9a3a72d2880f_49 "地方各级反恐怖主义工作领导机构" "单位" = true := by decide
example : listedPair_9a3a72d2880f_49 "地方各级反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_9a3a72d2880f_49 "未列对象" "单位" = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三条（节选）　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺(冰毒)、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_573f0acfc483_3 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_573f0acfc483_3 (s i : String) :
    listedPair_573f0acfc483_3 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_573f0acfc483_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_573f0acfc483_3 "毒品" "鸦片" = true := by decide
example : listedPair_573f0acfc483_3 "毒品" "可卡因" = true := by decide
example : listedPair_573f0acfc483_3 "毒品" "未列事项" = false := by decide
example : listedPair_573f0acfc483_3 "未列对象" "可卡因" = false := by decide

end LocalLaw.Supplement
