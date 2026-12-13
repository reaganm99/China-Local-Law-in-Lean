import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十四条（节选）　南北格拉球山、卧虎山、笔架山、药泉山、尾山、莫拉布山、东西龙门山、小孤山、东西焦得布山等十二座火山锥及其盾形熔岩台地分布区，头池东西连线以南的石龙分布区，以及药泉山矿水区、焦得布矿水区、火烧山尾山矿水区、五大连池湖泊、河溪等区域是具有重要保护价值的火山遗迹和矿泉水区域，为过渡区。
公共服务的适用对象、机构任务与政策范围
-/
-- 列明的地质公园过渡区部分范围。第一项取「药泉山矿水区」这类主体或条件，第二项取「过渡区」这类对应事项。
def listedPair_c8471662bcb3_14 (scope item : String) : Bool :=
  (["药泉山矿水区", "焦得布矿水区", "火烧山尾山矿水区", "五大连池湖泊"] : List String).contains scope && (["过渡区"] : List String).contains item
theorem rule_c8471662bcb3_14 (s i : String) :
    listedPair_c8471662bcb3_14 s i = true ↔ s ∈ (["药泉山矿水区", "焦得布矿水区", "火烧山尾山矿水区", "五大连池湖泊"] : List String) ∧ i ∈ (["过渡区"] : List String) := by
  simp only [listedPair_c8471662bcb3_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8471662bcb3_14 "药泉山矿水区" "过渡区" = true := by decide
example : listedPair_c8471662bcb3_14 "五大连池湖泊" "过渡区" = true := by decide
example : listedPair_c8471662bcb3_14 "药泉山矿水区" "未列事项" = false := by decide
example : listedPair_c8471662bcb3_14 "未列对象" "过渡区" = false := by decide

end LocalLaw.Supplement
