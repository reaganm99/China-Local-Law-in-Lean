import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十三条（节选）　禁止贩运、加工、贮存、销售
条款中的公民权益与法定事项
-/
-- 仅核对本条规定的四种禁止行为，须先从外部确认所涉皮张或制品符合原文禁止条件。第一项取「禁止」这类主体或条件，第二项取「贩运」这类对应事项。
def listedPair_1a5f89e11c3b_13 (scope item : String) : Bool :=
  (["禁止"] : List String).contains scope && (["贩运", "加工", "贮存", "销售"] : List String).contains item
theorem rule_1a5f89e11c3b_13 (s i : String) :
    listedPair_1a5f89e11c3b_13 s i = true ↔ s ∈ (["禁止"] : List String) ∧ i ∈ (["贩运", "加工", "贮存", "销售"] : List String) := by
  simp only [listedPair_1a5f89e11c3b_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1a5f89e11c3b_13 "禁止" "贩运" = true := by decide
example : listedPair_1a5f89e11c3b_13 "禁止" "销售" = true := by decide
example : listedPair_1a5f89e11c3b_13 "禁止" "未列事项" = false := by decide
example : listedPair_1a5f89e11c3b_13 "未列对象" "销售" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十六条（节选）　军分区和县（市、区）人民武装部必须编组直属的民兵应急分队。
条款中的公民权益与法定事项
-/
-- 仅核对首句指定主体及其职责，人民武装部仅限县（市、区）一级，不涉及履行方式。第一项取「军分区」这类主体或条件，第二项取「编组直属的民兵应急分队」这类对应事项。
def listedPair_36f94840e319_16 (scope item : String) : Bool :=
  (["军分区", "人民武装部"] : List String).contains scope && (["编组直属的民兵应急分队"] : List String).contains item
theorem rule_36f94840e319_16 (s i : String) :
    listedPair_36f94840e319_16 s i = true ↔ s ∈ (["军分区", "人民武装部"] : List String) ∧ i ∈ (["编组直属的民兵应急分队"] : List String) := by
  simp only [listedPair_36f94840e319_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_16 "军分区" "编组直属的民兵应急分队" = true := by decide
example : listedPair_36f94840e319_16 "人民武装部" "编组直属的民兵应急分队" = true := by decide
example : listedPair_36f94840e319_16 "军分区" "未列事项" = false := by decide
example : listedPair_36f94840e319_16 "未列对象" "编组直属的民兵应急分队" = false := by decide

end LocalLaw.Supplement
