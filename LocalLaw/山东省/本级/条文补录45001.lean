import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第二十二条（节选）　煤矿、非煤矿山、建筑施工、危险化学品、海上交通、渔业生产等高危行业应当建立灾害性天气预警信号接收与应急处置责任制度，畅通灾害性天气预警信号接收渠道，做好气象灾害防御工作。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅列气象灾害防御的行业行政责任。第一项取「煤矿」这类主体或条件，第二项取「建立灾害性天气预警信号接收与应急处置责任制度」这类对应事项。
def listedPair_b3e14f148fa0_22 (scope item : String) : Bool :=
  (["煤矿", "非煤矿山", "建筑施工", "危险化学品", "海上交通", "渔业生产"] : List String).contains scope && (["建立灾害性天气预警信号接收与应急处置责任制度", "畅通灾害性天气预警信号接收渠道"] : List String).contains item
theorem rule_b3e14f148fa0_22 (s i : String) :
    listedPair_b3e14f148fa0_22 s i = true ↔ s ∈ (["煤矿", "非煤矿山", "建筑施工", "危险化学品", "海上交通", "渔业生产"] : List String) ∧ i ∈ (["建立灾害性天气预警信号接收与应急处置责任制度", "畅通灾害性天气预警信号接收渠道"] : List String) := by
  simp only [listedPair_b3e14f148fa0_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b3e14f148fa0_22 "煤矿" "建立灾害性天气预警信号接收与应急处置责任制度" = true := by decide
example : listedPair_b3e14f148fa0_22 "渔业生产" "畅通灾害性天气预警信号接收渠道" = true := by decide
example : listedPair_b3e14f148fa0_22 "煤矿" "未列事项" = false := by decide
example : listedPair_b3e14f148fa0_22 "未列对象" "畅通灾害性天气预警信号接收渠道" = false := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十三条（节选）　在胶东调水工程保护范围内，不得从事下列行为：（一）建造或者设立生产、加工、储存、销售具有放射性或者易燃、易爆、剧毒等危险物品的场所、仓库；
地方民生与行业管理的明确范围及对应职责
-/
-- 第一项仅限建造或设立用于生产、加工、储存、销售所列危险物品的场所或仓库时适用禁止规定。第一项取「胶东调水工程保护范围」这类主体或条件，第二项取「场所」这类对应事项。
def listedPair_9575b7730ced_13 (scope item : String) : Bool :=
  (["胶东调水工程保护范围"] : List String).contains scope && (["场所", "仓库"] : List String).contains item
theorem rule_9575b7730ced_13 (s i : String) :
    listedPair_9575b7730ced_13 s i = true ↔ s ∈ (["胶东调水工程保护范围"] : List String) ∧ i ∈ (["场所", "仓库"] : List String) := by
  simp only [listedPair_9575b7730ced_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9575b7730ced_13 "胶东调水工程保护范围" "场所" = true := by decide
example : listedPair_9575b7730ced_13 "胶东调水工程保护范围" "仓库" = true := by decide
example : listedPair_9575b7730ced_13 "胶东调水工程保护范围" "未列事项" = false := by decide
example : listedPair_9575b7730ced_13 "未列对象" "仓库" = false := by decide

end LocalLaw.Supplement
