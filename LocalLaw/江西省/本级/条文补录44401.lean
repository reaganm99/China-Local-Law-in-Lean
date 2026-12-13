import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十一条（节选）　在调处山林权属争议时，按中国人民解放军最新版军事地形图所划的县界确定山林坐落地，但前述县界不能代替山林权属界线，也不作为法定的行政区划界线。
适用对象与法定事项的地方条文列举
-/
-- 调处山林权属争议时，所引图示县界不能替代前者也不能作为后者。第一项取「县界」这类主体或条件，第二项取「山林权属界线」这类对应事项。
def listedPair_a044e6e804ab_31 (scope item : String) : Bool :=
  (["县界"] : List String).contains scope && (["山林权属界线", "法定的行政区划界线"] : List String).contains item
theorem rule_a044e6e804ab_31 (s i : String) :
    listedPair_a044e6e804ab_31 s i = true ↔ s ∈ (["县界"] : List String) ∧ i ∈ (["山林权属界线", "法定的行政区划界线"] : List String) := by
  simp only [listedPair_a044e6e804ab_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a044e6e804ab_31 "县界" "山林权属界线" = true := by decide
example : listedPair_a044e6e804ab_31 "县界" "法定的行政区划界线" = true := by decide
example : listedPair_a044e6e804ab_31 "县界" "未列事项" = false := by decide
example : listedPair_a044e6e804ab_31 "未列对象" "法定的行政区划界线" = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二条（节选）　本条例所称植物保护，是指对农业有害生物实施监测、预报、预防、治理、控制和农业植物检疫，以及相关技术和产品的研究、试验、示范与推广的行为。
适用对象与法定事项的地方条文列举
-/
-- 仅译本条纳入定义的相关技术和产品活动类别。第一项取「植物保护」这类主体或条件，第二项取「研究」这类对应事项。
def listedPair_57b3eac4a48f_2 (scope item : String) : Bool :=
  (["植物保护"] : List String).contains scope && (["研究", "试验", "示范", "推广"] : List String).contains item
theorem rule_57b3eac4a48f_2 (s i : String) :
    listedPair_57b3eac4a48f_2 s i = true ↔ s ∈ (["植物保护"] : List String) ∧ i ∈ (["研究", "试验", "示范", "推广"] : List String) := by
  simp only [listedPair_57b3eac4a48f_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_57b3eac4a48f_2 "植物保护" "研究" = true := by decide
example : listedPair_57b3eac4a48f_2 "植物保护" "推广" = true := by decide
example : listedPair_57b3eac4a48f_2 "植物保护" "未列事项" = false := by decide
example : listedPair_57b3eac4a48f_2 "未列对象" "推广" = false := by decide

end LocalLaw.Supplement
