import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十条（节选）　自贸试验区建设具有国际先进水平的国际贸易“单一窗口”，探索将功能拓展至技术贸易、服务外包、维修服务等服务贸易领域，完善金融保险、物流通关、退（免）税申报、运输单证申报等功能，推动“单一窗口”与银行、保险、民航、铁路、邮政、电商、物流等行业企业对接，提升贸易便利化水平。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对探索拓展的功能领域。第一项取「国际贸易“单一窗口”」这类主体或条件，第二项取「技术贸易」这类对应事项。
def listedPair_91637a509686_30 (scope item : String) : Bool :=
  (["国际贸易“单一窗口”"] : List String).contains scope && (["技术贸易", "服务外包", "维修服务"] : List String).contains item
theorem rule_91637a509686_30 (s i : String) :
    listedPair_91637a509686_30 s i = true ↔ s ∈ (["国际贸易“单一窗口”"] : List String) ∧ i ∈ (["技术贸易", "服务外包", "维修服务"] : List String) := by
  simp only [listedPair_91637a509686_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_91637a509686_30 "国际贸易“单一窗口”" "技术贸易" = true := by decide
example : listedPair_91637a509686_30 "国际贸易“单一窗口”" "维修服务" = true := by decide
example : listedPair_91637a509686_30 "国际贸易“单一窗口”" "未列事项" = false := by decide
example : listedPair_91637a509686_30 "未列对象" "维修服务" = false := by decide

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十一条（节选）　自贸试验区探索更加开放的海外人才引进政策和服务管理制度，推进将有关外籍人才省级管理权限赋予自贸试验区，放宽外籍高端人才从业限制，建立外籍人员在自贸试验区工作许可制度，允许在中国高校毕业的优秀留学生在自贸试验区就业和创业，研究探索自贸试验区人才签证政策。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限探索更加开放的人才政策和服务管理。第一项取「自贸试验区」这类主体或条件，第二项取「海外人才引进政策」这类对应事项。
def listedPair_91637a509686_51 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["海外人才引进政策", "服务管理制度"] : List String).contains item
theorem rule_91637a509686_51 (s i : String) :
    listedPair_91637a509686_51 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["海外人才引进政策", "服务管理制度"] : List String) := by
  simp only [listedPair_91637a509686_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_91637a509686_51 "自贸试验区" "海外人才引进政策" = true := by decide
example : listedPair_91637a509686_51 "自贸试验区" "服务管理制度" = true := by decide
example : listedPair_91637a509686_51 "自贸试验区" "未列事项" = false := by decide
example : listedPair_91637a509686_51 "未列对象" "服务管理制度" = false := by decide

end LocalLaw.Supplement
