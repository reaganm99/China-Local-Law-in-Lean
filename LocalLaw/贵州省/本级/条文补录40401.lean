import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第五条（节选）　国际单位制计量单位和国家选定的其他计量单位，为国家法定计量单位。
公共事项、地方职责及规范适用范围
-/
-- 法定计量单位的两类来源。第一项取「国际单位制计量单位」这类主体或条件，第二项取「国家法定计量单位」这类对应事项。
def listedPair_ecb8dece76b6_5 (scope item : String) : Bool :=
  (["国际单位制计量单位", "国家选定的其他计量单位"] : List String).contains scope && (["国家法定计量单位"] : List String).contains item
theorem rule_ecb8dece76b6_5 (s i : String) :
    listedPair_ecb8dece76b6_5 s i = true ↔ s ∈ (["国际单位制计量单位", "国家选定的其他计量单位"] : List String) ∧ i ∈ (["国家法定计量单位"] : List String) := by
  simp only [listedPair_ecb8dece76b6_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ecb8dece76b6_5 "国际单位制计量单位" "国家法定计量单位" = true := by decide
example : listedPair_ecb8dece76b6_5 "国家选定的其他计量单位" "国家法定计量单位" = true := by decide
example : listedPair_ecb8dece76b6_5 "国际单位制计量单位" "未列事项" = false := by decide
example : listedPair_ecb8dece76b6_5 "未列对象" "国家法定计量单位" = false := by decide

end LocalLaw.Supplement
