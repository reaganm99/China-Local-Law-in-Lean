import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第九条（节选）　各地、各单位除坚持经常性国防教育外，可利用党校、干部学校、职工学校、民兵预备役训练基地和其他文化体育活动场所集中进行国防教育。
公共政策、机构分工与行政管理事项
-/
-- 可利用场所的部分类型。第一项取「各地」这类主体或条件，第二项取「党校」这类对应事项。
def listedPair_4bb9b6de2c35_9 (scope item : String) : Bool :=
  (["各地", "各单位"] : List String).contains scope && (["党校", "干部学校", "职工学校", "其他文化体育活动场所"] : List String).contains item
theorem rule_4bb9b6de2c35_9 (s i : String) :
    listedPair_4bb9b6de2c35_9 s i = true ↔ s ∈ (["各地", "各单位"] : List String) ∧ i ∈ (["党校", "干部学校", "职工学校", "其他文化体育活动场所"] : List String) := by
  simp only [listedPair_4bb9b6de2c35_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4bb9b6de2c35_9 "各地" "党校" = true := by decide
example : listedPair_4bb9b6de2c35_9 "各单位" "其他文化体育活动场所" = true := by decide
example : listedPair_4bb9b6de2c35_9 "各地" "未列事项" = false := by decide
example : listedPair_4bb9b6de2c35_9 "未列对象" "其他文化体育活动场所" = false := by decide

end LocalLaw.Supplement
