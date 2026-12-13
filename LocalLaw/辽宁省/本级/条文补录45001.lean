import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十四条（节选）　在工程保护范围内从事下列活动，不得危害工程安全运行：（一）在输水隧洞保护范围内，爆破、钻探、采矿（石、砂）、挖塘；
地方民生与行业管理的明确范围及对应职责
-/
-- 限第一项，不得危害工程安全运行，不推定行为本身当然违法。第一项取「输水隧洞保护范围」这类主体或条件，第二项取「钻探」这类对应事项。
def listedPair_16a55e2d1ea0_14 (scope item : String) : Bool :=
  (["输水隧洞保护范围"] : List String).contains scope && (["钻探", "采矿（石、砂）", "挖塘"] : List String).contains item
theorem rule_16a55e2d1ea0_14 (s i : String) :
    listedPair_16a55e2d1ea0_14 s i = true ↔ s ∈ (["输水隧洞保护范围"] : List String) ∧ i ∈ (["钻探", "采矿（石、砂）", "挖塘"] : List String) := by
  simp only [listedPair_16a55e2d1ea0_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_16a55e2d1ea0_14 "输水隧洞保护范围" "钻探" = true := by decide
example : listedPair_16a55e2d1ea0_14 "输水隧洞保护范围" "挖塘" = true := by decide
example : listedPair_16a55e2d1ea0_14 "输水隧洞保护范围" "未列事项" = false := by decide
example : listedPair_16a55e2d1ea0_14 "未列对象" "挖塘" = false := by decide

end LocalLaw.Supplement
