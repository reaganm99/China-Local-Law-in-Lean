import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三条（节选）　自贸试验区以市场取向的制度创新为核心，以探索总结可复制可推广的改革创新经验为基本要求，推动结构调整和产业升级，提升老工业基地发展整体竞争力和对外开放水平。
区域协作及地方政策中明确对应的对象与事项
-/
-- 逐项核对总结改革创新经验的基本要求。第一项取「自贸试验区」这类主体或条件，第二项取「可复制」这类对应事项。
def listedPair_717d784f77f3_3 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["可复制", "可推广"] : List String).contains item
theorem rule_717d784f77f3_3 (s i : String) :
    listedPair_717d784f77f3_3 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["可复制", "可推广"] : List String) := by
  simp only [listedPair_717d784f77f3_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_717d784f77f3_3 "自贸试验区" "可复制" = true := by decide
example : listedPair_717d784f77f3_3 "自贸试验区" "可推广" = true := by decide
example : listedPair_717d784f77f3_3 "自贸试验区" "未列事项" = false := by decide
example : listedPair_717d784f77f3_3 "未列对象" "可推广" = false := by decide

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十四条（节选）　推进自贸试验区与"一带一路"沿线国家及日、韩等国家的国际产能和装备制造合作，促进由装备产品输出为主向技术、资本、产品、服务和标准输出并举转变，推动东北亚国家先进制造业、战略性新兴产业、现代服务业等产业在区内集聚发展。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限一带一路沿线国家及日、韩等国家与自贸试验区的合作方向。第一项取「沿线国家」这类主体或条件，第二项取「国际产能」这类对应事项。
def listedPair_717d784f77f3_44 (scope item : String) : Bool :=
  (["沿线国家", "日", "韩"] : List String).contains scope && (["国际产能", "装备制造"] : List String).contains item
theorem rule_717d784f77f3_44 (s i : String) :
    listedPair_717d784f77f3_44 s i = true ↔ s ∈ (["沿线国家", "日", "韩"] : List String) ∧ i ∈ (["国际产能", "装备制造"] : List String) := by
  simp only [listedPair_717d784f77f3_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_717d784f77f3_44 "沿线国家" "国际产能" = true := by decide
example : listedPair_717d784f77f3_44 "韩" "装备制造" = true := by decide
example : listedPair_717d784f77f3_44 "沿线国家" "未列事项" = false := by decide
example : listedPair_717d784f77f3_44 "未列对象" "装备制造" = false := by decide

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十七条（节选）　自贸试验区在国家确定的框架下，全面融入中蒙俄经济走廊建设，引导优势企业开展境外工程承包，推进境外园区建设。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限在国家确定的框架下的融入目标。第一项取「自贸试验区」这类主体或条件，第二项取「中蒙俄经济走廊建设」这类对应事项。
def listedPair_717d784f77f3_47 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["中蒙俄经济走廊建设"] : List String).contains item
theorem rule_717d784f77f3_47 (s i : String) :
    listedPair_717d784f77f3_47 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["中蒙俄经济走廊建设"] : List String) := by
  simp only [listedPair_717d784f77f3_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_717d784f77f3_47 "自贸试验区" "中蒙俄经济走廊建设" = true := by decide
example : listedPair_717d784f77f3_47 "自贸试验区" "中蒙俄经济走廊建设" = true := by decide
example : listedPair_717d784f77f3_47 "自贸试验区" "未列事项" = false := by decide
example : listedPair_717d784f77f3_47 "未列对象" "中蒙俄经济走廊建设" = false := by decide

end LocalLaw.Supplement
