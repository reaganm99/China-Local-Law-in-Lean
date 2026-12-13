import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十条（节选）　患者及其近亲属或者其代理人，有权查阅、复印或者复制患者门（急）诊病历和住院病历中的体温单、医嘱单、住院志（入院记录）、手术同意书、
地方条文中可独立核对的职责、事项和对象
-/
-- 可依法查阅、复印或复制的部分病历资料，代理须有相应资格。第一项取「患者」这类主体或条件，第二项取「体温单」这类对应事项。
def listedPair_6bc161365c4e_20 (scope item : String) : Bool :=
  (["患者", "近亲属", "代理人"] : List String).contains scope && (["体温单", "医嘱单", "住院志（入院记录）", "手术同意书"] : List String).contains item
theorem rule_6bc161365c4e_20 (s i : String) :
    listedPair_6bc161365c4e_20 s i = true ↔ s ∈ (["患者", "近亲属", "代理人"] : List String) ∧ i ∈ (["体温单", "医嘱单", "住院志（入院记录）", "手术同意书"] : List String) := by
  simp only [listedPair_6bc161365c4e_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6bc161365c4e_20 "患者" "体温单" = true := by decide
example : listedPair_6bc161365c4e_20 "代理人" "手术同意书" = true := by decide
example : listedPair_6bc161365c4e_20 "患者" "未列事项" = false := by decide
example : listedPair_6bc161365c4e_20 "未列对象" "手术同意书" = false := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十九条（节选）　国防教育教员应当热爱国防教育事业，具有基本国防知识
地方条文中可独立核对的职责、事项和对象
-/
-- 任教要求中的部分条件。第一项取「国防教育教员」这类主体或条件，第二项取「热爱国防教育事业」这类对应事项。
def listedPair_6946faa686b2_19 (scope item : String) : Bool :=
  (["国防教育教员"] : List String).contains scope && (["热爱国防教育事业", "基本国防知识"] : List String).contains item
theorem rule_6946faa686b2_19 (s i : String) :
    listedPair_6946faa686b2_19 s i = true ↔ s ∈ (["国防教育教员"] : List String) ∧ i ∈ (["热爱国防教育事业", "基本国防知识"] : List String) := by
  simp only [listedPair_6946faa686b2_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6946faa686b2_19 "国防教育教员" "热爱国防教育事业" = true := by decide
example : listedPair_6946faa686b2_19 "国防教育教员" "基本国防知识" = true := by decide
example : listedPair_6946faa686b2_19 "国防教育教员" "未列事项" = false := by decide
example : listedPair_6946faa686b2_19 "未列对象" "基本国防知识" = false := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第十七条（节选）　禁止在武夷山国家公园内设立各类开发区，开发或者变相开发房地产，
地方条文中可独立核对的职责、事项和对象
-/
-- 园内禁止的开发活动。第一项取「武夷山国家公园」这类主体或条件，第二项取「设立各类开发区」这类对应事项。
def listedPair_48e7f3ed55fa_17 (scope item : String) : Bool :=
  (["武夷山国家公园"] : List String).contains scope && (["设立各类开发区", "开发或者变相开发房地产"] : List String).contains item
theorem rule_48e7f3ed55fa_17 (s i : String) :
    listedPair_48e7f3ed55fa_17 s i = true ↔ s ∈ (["武夷山国家公园"] : List String) ∧ i ∈ (["设立各类开发区", "开发或者变相开发房地产"] : List String) := by
  simp only [listedPair_48e7f3ed55fa_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_48e7f3ed55fa_17 "武夷山国家公园" "设立各类开发区" = true := by decide
example : listedPair_48e7f3ed55fa_17 "武夷山国家公园" "开发或者变相开发房地产" = true := by decide
example : listedPair_48e7f3ed55fa_17 "武夷山国家公园" "未列事项" = false := by decide
example : listedPair_48e7f3ed55fa_17 "未列对象" "开发或者变相开发房地产" = false := by decide

end LocalLaw.Supplement
