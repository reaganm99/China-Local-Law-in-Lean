import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十三条（节选）　自贸试验区内海关特殊监管区域与境外之间为"一线"管理，区内海关特殊监管区域与境内区外之间为"二线"管理，
地方条文中可独立核对的职责、事项和对象
-/
-- 限区内海关特殊监管区域与境内区外之间的管理分类。第一项取「境内区外」这类主体或条件，第二项取「二线」这类对应事项。
def listedPair_8238a70eabf2_23 (scope item : String) : Bool :=
  (["境内区外"] : List String).contains scope && (["二线"] : List String).contains item
theorem rule_8238a70eabf2_23 (s i : String) :
    listedPair_8238a70eabf2_23 s i = true ↔ s ∈ (["境内区外"] : List String) ∧ i ∈ (["二线"] : List String) := by
  simp only [listedPair_8238a70eabf2_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_23 "境内区外" "二线" = true := by decide
example : listedPair_8238a70eabf2_23 "境内区外" "二线" = true := by decide
example : listedPair_8238a70eabf2_23 "境内区外" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_23 "未列对象" "二线" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十五条（节选）　自贸试验区支持企业发展跨境电子商务，
地方条文中可独立核对的职责、事项和对象
-/
-- 支持企业发展的业务类型。第一项取「自贸试验区」这类主体或条件，第二项取「跨境电子商务」这类对应事项。
def listedPair_8238a70eabf2_25 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["跨境电子商务"] : List String).contains item
theorem rule_8238a70eabf2_25 (s i : String) :
    listedPair_8238a70eabf2_25 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["跨境电子商务"] : List String) := by
  simp only [listedPair_8238a70eabf2_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_25 "自贸试验区" "跨境电子商务" = true := by decide
example : listedPair_8238a70eabf2_25 "自贸试验区" "跨境电子商务" = true := by decide
example : listedPair_8238a70eabf2_25 "自贸试验区" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_25 "未列对象" "跨境电子商务" = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二条（节选）　国防教育是使公民增强国家意识、忧患意识和国防观念，
地方条文中可独立核对的职责、事项和对象
-/
-- 教育要求增强的内容。第一项取「国防教育」这类主体或条件，第二项取「国家意识」这类对应事项。
def listedPair_05f9d2d1a38a_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国家意识", "忧患意识", "国防观念"] : List String).contains item
theorem rule_05f9d2d1a38a_2 (s i : String) :
    listedPair_05f9d2d1a38a_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国家意识", "忧患意识", "国防观念"] : List String) := by
  simp only [listedPair_05f9d2d1a38a_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05f9d2d1a38a_2 "国防教育" "国家意识" = true := by decide
example : listedPair_05f9d2d1a38a_2 "国防教育" "国防观念" = true := by decide
example : listedPair_05f9d2d1a38a_2 "国防教育" "未列事项" = false := by decide
example : listedPair_05f9d2d1a38a_2 "未列对象" "国防观念" = false := by decide

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第十七条（节选）　沿海设区的市、县（市、区）人民政府优先发展海洋工程装备、海洋能源、
地方条文中可独立核对的职责、事项和对象
-/
-- 相应沿海地方政府优先发展的部分领域。第一项取「沿海设区的市」这类主体或条件，第二项取「海洋工程装备」这类对应事项。
def listedPair_94ce44fbded7_17 (scope item : String) : Bool :=
  (["沿海设区的市", "县（市、区）"] : List String).contains scope && (["海洋工程装备", "海洋能源"] : List String).contains item
theorem rule_94ce44fbded7_17 (s i : String) :
    listedPair_94ce44fbded7_17 s i = true ↔ s ∈ (["沿海设区的市", "县（市、区）"] : List String) ∧ i ∈ (["海洋工程装备", "海洋能源"] : List String) := by
  simp only [listedPair_94ce44fbded7_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_94ce44fbded7_17 "沿海设区的市" "海洋工程装备" = true := by decide
example : listedPair_94ce44fbded7_17 "县（市、区）" "海洋能源" = true := by decide
example : listedPair_94ce44fbded7_17 "沿海设区的市" "未列事项" = false := by decide
example : listedPair_94ce44fbded7_17 "未列对象" "海洋能源" = false := by decide

end LocalLaw.Supplement
