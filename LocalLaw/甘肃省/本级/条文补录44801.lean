import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十九条（节选）　禁止转让、伪造或者变造检疫证明、检疫标志或者畜禽标识。
地方管理事项的主体与适用清单
-/
-- 仅译第一句禁止行为和对象。第一项取「转让」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_d2738782f38e_39 (scope item : String) : Bool :=
  (["转让", "伪造", "变造"] : List String).contains scope && (["检疫证明", "检疫标志", "畜禽标识"] : List String).contains item
theorem rule_d2738782f38e_39 (s i : String) :
    listedPair_d2738782f38e_39 s i = true ↔ s ∈ (["转让", "伪造", "变造"] : List String) ∧ i ∈ (["检疫证明", "检疫标志", "畜禽标识"] : List String) := by
  simp only [listedPair_d2738782f38e_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2738782f38e_39 "转让" "检疫证明" = true := by decide
example : listedPair_d2738782f38e_39 "变造" "畜禽标识" = true := by decide
example : listedPair_d2738782f38e_39 "转让" "未列事项" = false := by decide
example : listedPair_d2738782f38e_39 "未列对象" "畜禽标识" = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十九条（节选）　林业有害生物除治应当推广新技术、新药剂、新器械，提倡使用生物、仿生物等无公害制剂，保证人畜安全，保护有益生物，防止污染环境。
地方管理事项的主体与适用清单
-/
-- 仅核对所列三项环境与安全目标。第一项取「林业有害生物除治」这类主体或条件，第二项取「保证人畜安全」这类对应事项。
def listedPair_633c78c6f876_19 (scope item : String) : Bool :=
  (["林业有害生物除治"] : List String).contains scope && (["保证人畜安全", "保护有益生物", "防止污染环境"] : List String).contains item
theorem rule_633c78c6f876_19 (s i : String) :
    listedPair_633c78c6f876_19 s i = true ↔ s ∈ (["林业有害生物除治"] : List String) ∧ i ∈ (["保证人畜安全", "保护有益生物", "防止污染环境"] : List String) := by
  simp only [listedPair_633c78c6f876_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_633c78c6f876_19 "林业有害生物除治" "保证人畜安全" = true := by decide
example : listedPair_633c78c6f876_19 "林业有害生物除治" "防止污染环境" = true := by decide
example : listedPair_633c78c6f876_19 "林业有害生物除治" "未列事项" = false := by decide
example : listedPair_633c78c6f876_19 "未列对象" "防止污染环境" = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十五条（节选）　民兵、预备役人员参加军事演习、军事训练和执行任务期间，专职人民武装干部工作期间，应当按照规定着装，佩戴国家统一的符号、标志。
地方管理事项的主体与适用清单
-/
-- 仅译民兵、预备役人员在所列期间的着装和佩戴规定。第一项取「军事演习」这类主体或条件，第二项取「按照规定着装」这类对应事项。
def listedPair_42a50e4b00ba_25 (scope item : String) : Bool :=
  (["军事演习", "军事训练", "执行任务"] : List String).contains scope && (["按照规定着装", "佩戴国家统一的符号"] : List String).contains item
theorem rule_42a50e4b00ba_25 (s i : String) :
    listedPair_42a50e4b00ba_25 s i = true ↔ s ∈ (["军事演习", "军事训练", "执行任务"] : List String) ∧ i ∈ (["按照规定着装", "佩戴国家统一的符号"] : List String) := by
  simp only [listedPair_42a50e4b00ba_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a50e4b00ba_25 "军事演习" "按照规定着装" = true := by decide
example : listedPair_42a50e4b00ba_25 "执行任务" "佩戴国家统一的符号" = true := by decide
example : listedPair_42a50e4b00ba_25 "军事演习" "未列事项" = false := by decide
example : listedPair_42a50e4b00ba_25 "未列对象" "佩戴国家统一的符号" = false := by decide

end LocalLaw.Supplement
