import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十一条（节选）　艾滋病、梅毒患者及血清阳性者禁止献血。
条文明列的对象与对应事项
-/
-- 仅译本条首句列入献血限制的疾病和人员类别，适用身份由外部核实，其他事项另计。第一项取「艾滋病」这类主体或条件，第二项取「患者」这类对应事项。
def listedPair_6af593f55ae3_11 (scope item : String) : Bool :=
  (["艾滋病", "梅毒"] : List String).contains scope && (["患者", "血清阳性者"] : List String).contains item
theorem rule_6af593f55ae3_11 (s i : String) :
    listedPair_6af593f55ae3_11 s i = true ↔ s ∈ (["艾滋病", "梅毒"] : List String) ∧ i ∈ (["患者", "血清阳性者"] : List String) := by
  simp only [listedPair_6af593f55ae3_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6af593f55ae3_11 "艾滋病" "患者" = true := by decide
example : listedPair_6af593f55ae3_11 "梅毒" "血清阳性者" = true := by decide
example : listedPair_6af593f55ae3_11 "艾滋病" "未列事项" = false := by decide
example : listedPair_6af593f55ae3_11 "未列对象" "血清阳性者" = false := by decide

end LocalLaw.Supplement
