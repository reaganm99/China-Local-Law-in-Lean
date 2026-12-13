import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十条（节选）　自贸试验区实行国际贸易“单一窗口”服务模式，促进口岸信息安全共享，研究推广贸易融资、信用保险、出口退税等地方特色应用。
公共事项、地方职责及规范适用范围
-/
-- 单一窗口服务模式下研究推广的地方应用。第一项取「自贸试验区」这类主体或条件，第二项取「贸易融资」这类对应事项。
def listedPair_9698b9dfea35_30 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["贸易融资", "信用保险", "出口退税"] : List String).contains item
theorem rule_9698b9dfea35_30 (s i : String) :
    listedPair_9698b9dfea35_30 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["贸易融资", "信用保险", "出口退税"] : List String) := by
  simp only [listedPair_9698b9dfea35_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9698b9dfea35_30 "自贸试验区" "贸易融资" = true := by decide
example : listedPair_9698b9dfea35_30 "自贸试验区" "出口退税" = true := by decide
example : listedPair_9698b9dfea35_30 "自贸试验区" "未列事项" = false := by decide
example : listedPair_9698b9dfea35_30 "未列对象" "出口退税" = false := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第九条（节选）　国际单位制计量单位和国家选定的其他计量单位，为国家法定计量单位。
公共事项、地方职责及规范适用范围
-/
-- 法定计量单位的两类来源。第一项取「国际单位制计量单位」这类主体或条件，第二项取「国家法定计量单位」这类对应事项。
def listedPair_e8ba5ef856ed_9 (scope item : String) : Bool :=
  (["国际单位制计量单位", "国家选定的其他计量单位"] : List String).contains scope && (["国家法定计量单位"] : List String).contains item
theorem rule_e8ba5ef856ed_9 (s i : String) :
    listedPair_e8ba5ef856ed_9 s i = true ↔ s ∈ (["国际单位制计量单位", "国家选定的其他计量单位"] : List String) ∧ i ∈ (["国家法定计量单位"] : List String) := by
  simp only [listedPair_e8ba5ef856ed_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e8ba5ef856ed_9 "国际单位制计量单位" "国家法定计量单位" = true := by decide
example : listedPair_e8ba5ef856ed_9 "国家选定的其他计量单位" "国家法定计量单位" = true := by decide
example : listedPair_e8ba5ef856ed_9 "国际单位制计量单位" "未列事项" = false := by decide
example : listedPair_e8ba5ef856ed_9 "未列对象" "国家法定计量单位" = false := by decide

end LocalLaw.Supplement
