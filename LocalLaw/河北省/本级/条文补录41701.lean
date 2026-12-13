import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十四条（节选）　基层单位民兵组织和预备役部队营、连应当会同当地有关部门，对民兵、预备役人员进行入队前的政治审查和平时的政治考察，以保持民兵、预备役组织的纯洁。
公共政策、机构分工与行政管理事项
-/
-- 仅判断入队前政治审查的工作阶段。第一项取「入队前」这类主体或条件，第二项取「政治审查」这类对应事项。
def listedPair_7b8bcce6671f_24 (scope item : String) : Bool :=
  (["入队前"] : List String).contains scope && (["政治审查"] : List String).contains item
theorem rule_7b8bcce6671f_24 (s i : String) :
    listedPair_7b8bcce6671f_24 s i = true ↔ s ∈ (["入队前"] : List String) ∧ i ∈ (["政治审查"] : List String) := by
  simp only [listedPair_7b8bcce6671f_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_24 "入队前" "政治审查" = true := by decide
example : listedPair_7b8bcce6671f_24 "入队前" "政治审查" = true := by decide
example : listedPair_7b8bcce6671f_24 "入队前" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_24 "未列对象" "政治审查" = false := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十八条（节选）　血站是不以营利为目的的公益性组织，负责献血者招募、血液采集与制备、临床用血供应及其业务指导等工作。
公共政策、机构分工与行政管理事项
-/
-- 机构的法定性质。第一项取「血站」这类主体或条件，第二项取「不以营利为目的」这类对应事项。
def listedPair_f605177db084_18 (scope item : String) : Bool :=
  (["血站"] : List String).contains scope && (["不以营利为目的", "公益性组织"] : List String).contains item
theorem rule_f605177db084_18 (s i : String) :
    listedPair_f605177db084_18 s i = true ↔ s ∈ (["血站"] : List String) ∧ i ∈ (["不以营利为目的", "公益性组织"] : List String) := by
  simp only [listedPair_f605177db084_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f605177db084_18 "血站" "不以营利为目的" = true := by decide
example : listedPair_f605177db084_18 "血站" "公益性组织" = true := by decide
example : listedPair_f605177db084_18 "血站" "未列事项" = false := by decide
example : listedPair_f605177db084_18 "未列对象" "公益性组织" = false := by decide

end LocalLaw.Supplement
