import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第八条（节选）　实验动物的保种、繁育应当采用国内、国际认可的品种、品系，并持有有效的合格证书。
行政职权、教育责任和公益事项的范围
-/
-- 仅译实验动物相关单位持有有效合格证书的要求，品种品系认定另计。第一项取「保种」这类主体或条件，第二项取「有效的合格证书」这类对应事项。
def listedPair_2128ffcf33db_8 (scope item : String) : Bool :=
  (["保种", "繁育"] : List String).contains scope && (["有效的合格证书"] : List String).contains item
theorem rule_2128ffcf33db_8 (s i : String) :
    listedPair_2128ffcf33db_8 s i = true ↔ s ∈ (["保种", "繁育"] : List String) ∧ i ∈ (["有效的合格证书"] : List String) := by
  simp only [listedPair_2128ffcf33db_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2128ffcf33db_8 "保种" "有效的合格证书" = true := by decide
example : listedPair_2128ffcf33db_8 "繁育" "有效的合格证书" = true := by decide
example : listedPair_2128ffcf33db_8 "保种" "未列事项" = false := by decide
example : listedPair_2128ffcf33db_8 "未列对象" "有效的合格证书" = false := by decide

end LocalLaw.Supplement
