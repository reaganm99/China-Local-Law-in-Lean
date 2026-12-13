import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十七条（节选）　来自疫情发生港口的船舶，需要处理的垃圾、生活污水、压舱水、洗舱水，应当经出入境检验检疫部门卫生处理后，方可委托接收单位接收。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅限来自疫情发生港口的船舶需要处理的事项，对应委托接收前的卫生处理部门。第一项取「垃圾」这类主体或条件，第二项取「出入境检验检疫部门」这类对应事项。
def listedPair_827a225daf50_27 (scope item : String) : Bool :=
  (["垃圾", "生活污水", "压舱水", "洗舱水"] : List String).contains scope && (["出入境检验检疫部门"] : List String).contains item
theorem rule_827a225daf50_27 (s i : String) :
    listedPair_827a225daf50_27 s i = true ↔ s ∈ (["垃圾", "生活污水", "压舱水", "洗舱水"] : List String) ∧ i ∈ (["出入境检验检疫部门"] : List String) := by
  simp only [listedPair_827a225daf50_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_827a225daf50_27 "垃圾" "出入境检验检疫部门" = true := by decide
example : listedPair_827a225daf50_27 "洗舱水" "出入境检验检疫部门" = true := by decide
example : listedPair_827a225daf50_27 "垃圾" "未列事项" = false := by decide
example : listedPair_827a225daf50_27 "未列对象" "出入境检验检疫部门" = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十七条（节选）　禁止在食品中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物及其非法制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 不得添加条列原植物及其非法制品，其他物品另计。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_573f0acfc483_27 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["毒品原植物", "非法制品"] : List String).contains item
theorem rule_573f0acfc483_27 (s i : String) :
    listedPair_573f0acfc483_27 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["毒品原植物", "非法制品"] : List String) := by
  simp only [listedPair_573f0acfc483_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_573f0acfc483_27 "食品" "毒品原植物" = true := by decide
example : listedPair_573f0acfc483_27 "食品" "非法制品" = true := by decide
example : listedPair_573f0acfc483_27 "食品" "未列事项" = false := by decide
example : listedPair_573f0acfc483_27 "未列对象" "非法制品" = false := by decide

end LocalLaw.Supplement
