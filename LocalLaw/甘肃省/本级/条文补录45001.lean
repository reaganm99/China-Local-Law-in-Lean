import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十三条（节选）　炳灵寺石窟重点保护区内禁止下列活动：（一）开山爆破、钻探、挖掘等作业；（二）采砂、采石、取土以及其他可能改变地形地貌的活动；
地方民生与行业管理的明确范围及对应职责
-/
-- 只译第二项关于改变地形地貌活动的禁令。第一项取「炳灵寺石窟重点保护区」这类主体或条件，第二项取「采砂」这类对应事项。
def listedPair_7e3216d586dd_13 (scope item : String) : Bool :=
  (["炳灵寺石窟重点保护区"] : List String).contains scope && (["采砂", "采石", "取土"] : List String).contains item
theorem rule_7e3216d586dd_13 (s i : String) :
    listedPair_7e3216d586dd_13 s i = true ↔ s ∈ (["炳灵寺石窟重点保护区"] : List String) ∧ i ∈ (["采砂", "采石", "取土"] : List String) := by
  simp only [listedPair_7e3216d586dd_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7e3216d586dd_13 "炳灵寺石窟重点保护区" "采砂" = true := by decide
example : listedPair_7e3216d586dd_13 "炳灵寺石窟重点保护区" "取土" = true := by decide
example : listedPair_7e3216d586dd_13 "炳灵寺石窟重点保护区" "未列事项" = false := by decide
example : listedPair_7e3216d586dd_13 "未列对象" "取土" = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十九条（节选）　经营动物、动物产品的集贸市场应当具备国家规定的防疫条件。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅列经营相应对象的集贸市场应满足的法定条件。第一项取「动物」这类主体或条件，第二项取「国家规定的防疫条件」这类对应事项。
def listedPair_d2738782f38e_19 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["国家规定的防疫条件"] : List String).contains item
theorem rule_d2738782f38e_19 (s i : String) :
    listedPair_d2738782f38e_19 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["国家规定的防疫条件"] : List String) := by
  simp only [listedPair_d2738782f38e_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2738782f38e_19 "动物" "国家规定的防疫条件" = true := by decide
example : listedPair_d2738782f38e_19 "动物产品" "国家规定的防疫条件" = true := by decide
example : listedPair_d2738782f38e_19 "动物" "未列事项" = false := by decide
example : listedPair_d2738782f38e_19 "未列对象" "国家规定的防疫条件" = false := by decide

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十六条（节选）　在水利工程设施保护范围内，禁止从事影响水利工程运行和危害水利工程安全的爆破、打井、采砂、采石、取土、淘金、建坟、建房、建窑等活动。
地方民生与行业管理的明确范围及对应职责
-/
-- 限影响水利工程运行和危害工程安全的所列活动。第一项取「水利工程设施保护范围」这类主体或条件，第二项取「打井」这类对应事项。
def listedPair_a3309b8c371f_16 (scope item : String) : Bool :=
  (["水利工程设施保护范围"] : List String).contains scope && (["打井", "采砂", "采石", "取土", "淘金", "建坟", "建房", "建窑"] : List String).contains item
theorem rule_a3309b8c371f_16 (s i : String) :
    listedPair_a3309b8c371f_16 s i = true ↔ s ∈ (["水利工程设施保护范围"] : List String) ∧ i ∈ (["打井", "采砂", "采石", "取土", "淘金", "建坟", "建房", "建窑"] : List String) := by
  simp only [listedPair_a3309b8c371f_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a3309b8c371f_16 "水利工程设施保护范围" "打井" = true := by decide
example : listedPair_a3309b8c371f_16 "水利工程设施保护范围" "建窑" = true := by decide
example : listedPair_a3309b8c371f_16 "水利工程设施保护范围" "未列事项" = false := by decide
example : listedPair_a3309b8c371f_16 "未列对象" "建窑" = false := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十五条（节选）　在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
地方民生与行业管理的明确范围及对应职责
-/
-- 限危害堤防安全的所列活动。第一项取「堤防安全保护区」这类主体或条件，第二项取「打井」这类对应事项。
def listedPair_e2029201b2bb_15 (scope item : String) : Bool :=
  (["堤防安全保护区"] : List String).contains scope && (["打井", "钻探", "挖筑鱼塘", "采石", "取土"] : List String).contains item
theorem rule_e2029201b2bb_15 (s i : String) :
    listedPair_e2029201b2bb_15 s i = true ↔ s ∈ (["堤防安全保护区"] : List String) ∧ i ∈ (["打井", "钻探", "挖筑鱼塘", "采石", "取土"] : List String) := by
  simp only [listedPair_e2029201b2bb_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e2029201b2bb_15 "堤防安全保护区" "打井" = true := by decide
example : listedPair_e2029201b2bb_15 "堤防安全保护区" "取土" = true := by decide
example : listedPair_e2029201b2bb_15 "堤防安全保护区" "未列事项" = false := by decide
example : listedPair_e2029201b2bb_15 "未列对象" "取土" = false := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十六条（节选）　禁止在食品中添加罂粟、大麻等毒品原植物的根、茎、叶、壳、籽、幼苗及其制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅指本条所列毒品原植物的上述部分及制品，禁止在食品中添加。第一项取「食品」这类主体或条件，第二项取「根」这类对应事项。
def listedPair_1856cfe5cbc9_26 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["根", "茎", "叶", "壳", "籽", "幼苗", "制品"] : List String).contains item
theorem rule_1856cfe5cbc9_26 (s i : String) :
    listedPair_1856cfe5cbc9_26 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["根", "茎", "叶", "壳", "籽", "幼苗", "制品"] : List String) := by
  simp only [listedPair_1856cfe5cbc9_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1856cfe5cbc9_26 "食品" "根" = true := by decide
example : listedPair_1856cfe5cbc9_26 "食品" "制品" = true := by decide
example : listedPair_1856cfe5cbc9_26 "食品" "未列事项" = false := by decide
example : listedPair_1856cfe5cbc9_26 "未列对象" "制品" = false := by decide

end LocalLaw.Supplement
