import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第六条（节选）　办理举报案件适用回避制度。
地方服务对象、资金分配和明列政策事项
-/
-- 仅核对适用制度，不预设具体当事人必须回避。第一项取「办理举报案件」这类主体或条件，第二项取「回避制度」这类对应事项。
def listedPair_70956bc8fbc7_6 (scope item : String) : Bool :=
  (["办理举报案件"] : List String).contains scope && (["回避制度"] : List String).contains item
theorem rule_70956bc8fbc7_6 (s i : String) :
    listedPair_70956bc8fbc7_6 s i = true ↔ s ∈ (["办理举报案件"] : List String) ∧ i ∈ (["回避制度"] : List String) := by
  simp only [listedPair_70956bc8fbc7_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_70956bc8fbc7_6 "办理举报案件" "回避制度" = true := by decide
example : listedPair_70956bc8fbc7_6 "办理举报案件" "回避制度" = true := by decide
example : listedPair_70956bc8fbc7_6 "办理举报案件" "未列事项" = false := by decide
example : listedPair_70956bc8fbc7_6 "未列对象" "回避制度" = false := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十六条（节选）　乡镇一级政府采购纳入上一级政府采购进行管理。
地方服务对象、资金分配和明列政策事项
-/
-- 核对纳入管理的层级。第一项取「乡镇一级政府采购」这类主体或条件，第二项取「上一级政府采购」这类对应事项。
def listedPair_fcd4a79e07d1_46 (scope item : String) : Bool :=
  (["乡镇一级政府采购"] : List String).contains scope && (["上一级政府采购"] : List String).contains item
theorem rule_fcd4a79e07d1_46 (s i : String) :
    listedPair_fcd4a79e07d1_46 s i = true ↔ s ∈ (["乡镇一级政府采购"] : List String) ∧ i ∈ (["上一级政府采购"] : List String) := by
  simp only [listedPair_fcd4a79e07d1_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fcd4a79e07d1_46 "乡镇一级政府采购" "上一级政府采购" = true := by decide
example : listedPair_fcd4a79e07d1_46 "乡镇一级政府采购" "上一级政府采购" = true := by decide
example : listedPair_fcd4a79e07d1_46 "乡镇一级政府采购" "未列事项" = false := by decide
example : listedPair_fcd4a79e07d1_46 "未列对象" "上一级政府采购" = false := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十五条（节选）　国家规定或者经营者承诺实行包退、包换、包修(以下简称"三包")的商品，经营者在出售时应当开箱检验，正确调试，介绍使用维护事项、"三包"方式及修理单位，提供有效发票和"三包"凭证。
地方服务对象、资金分配和明列政策事项
-/
-- 限国家规定或经营者承诺的三包商品，核对出售时交付的票据和三包凭证。第一项取「包退」这类主体或条件，第二项取「有效发票」这类对应事项。
def listedPair_f748abf5ed92_15 (scope item : String) : Bool :=
  (["包退", "包换", "包修"] : List String).contains scope && (["有效发票", "凭证"] : List String).contains item
theorem rule_f748abf5ed92_15 (s i : String) :
    listedPair_f748abf5ed92_15 s i = true ↔ s ∈ (["包退", "包换", "包修"] : List String) ∧ i ∈ (["有效发票", "凭证"] : List String) := by
  simp only [listedPair_f748abf5ed92_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f748abf5ed92_15 "包退" "有效发票" = true := by decide
example : listedPair_f748abf5ed92_15 "包修" "凭证" = true := by decide
example : listedPair_f748abf5ed92_15 "包退" "未列事项" = false := by decide
example : listedPair_f748abf5ed92_15 "未列对象" "凭证" = false := by decide

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第三条（节选）　省、市、县、自治县建立科协。
地方服务对象、资金分配和明列政策事项
-/
-- 核对建立科协的各级行政区域。第一项取「省」这类主体或条件，第二项取「科协」这类对应事项。
def listedPair_6ad3129aa173_3 (scope item : String) : Bool :=
  (["省", "市", "县", "自治县"] : List String).contains scope && (["科协"] : List String).contains item
theorem rule_6ad3129aa173_3 (s i : String) :
    listedPair_6ad3129aa173_3 s i = true ↔ s ∈ (["省", "市", "县", "自治县"] : List String) ∧ i ∈ (["科协"] : List String) := by
  simp only [listedPair_6ad3129aa173_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6ad3129aa173_3 "省" "科协" = true := by decide
example : listedPair_6ad3129aa173_3 "自治县" "科协" = true := by decide
example : listedPair_6ad3129aa173_3 "省" "未列事项" = false := by decide
example : listedPair_6ad3129aa173_3 "未列对象" "科协" = false := by decide

end LocalLaw.Supplement
