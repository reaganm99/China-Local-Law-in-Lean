import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十五条（节选）　禁止在本省种植、生产、加工或者经营未经批准的转基因农作物，禁止为种植者提供未经批准的转基因农作物种子。
公共政策、机构分工与行政管理事项
-/
-- 禁止在本省从事的活动范围。第一项取「未经批准的转基因农作物」这类主体或条件，第二项取「种植」这类对应事项。
def listedPair_d9e6a14006ed_25 (scope item : String) : Bool :=
  (["未经批准的转基因农作物"] : List String).contains scope && (["种植", "生产", "加工", "经营"] : List String).contains item
theorem rule_d9e6a14006ed_25 (s i : String) :
    listedPair_d9e6a14006ed_25 s i = true ↔ s ∈ (["未经批准的转基因农作物"] : List String) ∧ i ∈ (["种植", "生产", "加工", "经营"] : List String) := by
  simp only [listedPair_d9e6a14006ed_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9e6a14006ed_25 "未经批准的转基因农作物" "种植" = true := by decide
example : listedPair_d9e6a14006ed_25 "未经批准的转基因农作物" "经营" = true := by decide
example : listedPair_d9e6a14006ed_25 "未经批准的转基因农作物" "未列事项" = false := by decide
example : listedPair_d9e6a14006ed_25 "未列对象" "经营" = false := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第六十八条（节选）　本条例下列用语的含义是：（一）农作物种质资源是指选育农作物新品种的基础材料，包括各种农作物的栽培种、野生种和濒危稀有种的繁殖材料以及利用上述繁殖材料人工创造的各种农作物的遗传材料。
公共政策、机构分工与行政管理事项
-/
-- 原文定义的部分材料类别。第一项取「农作物种质资源」这类主体或条件，第二项取「栽培种」这类对应事项。
def listedPair_d9e6a14006ed_68 (scope item : String) : Bool :=
  (["农作物种质资源"] : List String).contains scope && (["栽培种", "野生种"] : List String).contains item
theorem rule_d9e6a14006ed_68 (s i : String) :
    listedPair_d9e6a14006ed_68 s i = true ↔ s ∈ (["农作物种质资源"] : List String) ∧ i ∈ (["栽培种", "野生种"] : List String) := by
  simp only [listedPair_d9e6a14006ed_68, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9e6a14006ed_68 "农作物种质资源" "栽培种" = true := by decide
example : listedPair_d9e6a14006ed_68 "农作物种质资源" "野生种" = true := by decide
example : listedPair_d9e6a14006ed_68 "农作物种质资源" "未列事项" = false := by decide
example : listedPair_d9e6a14006ed_68 "未列对象" "野生种" = false := by decide

end LocalLaw.Supplement
