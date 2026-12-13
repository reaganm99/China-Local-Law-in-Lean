import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十二条（节选）　禁止生产、经营拉炮、摔炮、砸炮、发令纸
条款中的公民权益与法定事项
-/
-- 仅译原文明列的四种禁产禁营品种，其他品种的归类另计。第一项取「生产」这类主体或条件，第二项取「拉炮」这类对应事项。
def listedPair_26f009961dfc_12 (scope item : String) : Bool :=
  (["生产", "经营"] : List String).contains scope && (["拉炮", "摔炮", "砸炮", "发令纸"] : List String).contains item
theorem rule_26f009961dfc_12 (s i : String) :
    listedPair_26f009961dfc_12 s i = true ↔ s ∈ (["生产", "经营"] : List String) ∧ i ∈ (["拉炮", "摔炮", "砸炮", "发令纸"] : List String) := by
  simp only [listedPair_26f009961dfc_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26f009961dfc_12 "生产" "拉炮" = true := by decide
example : listedPair_26f009961dfc_12 "经营" "发令纸" = true := by decide
example : listedPair_26f009961dfc_12 "生产" "未列事项" = false := by decide
example : listedPair_26f009961dfc_12 "未列对象" "发令纸" = false := by decide

end LocalLaw.Supplement
