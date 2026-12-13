import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第五十九条（节选）　林业植物及其产品包括：乔木、灌木、竹类、花卉和其他林业植物，林木种苗、草种草皮和其他繁殖材料，木材、竹材、药材、干果、盆景和其他林产品。
公共服务及行政工作列举的职责
-/
-- 仅列定义中的明文实例，未排除其他繁殖材料和林产品。第一项取「林业植物及其产品」这类主体或条件，第二项取「乔木」这类对应事项。
def listedPair_c71534bd0c83_59 (scope item : String) : Bool :=
  (["林业植物及其产品"] : List String).contains scope && (["乔木", "灌木", "竹类", "花卉", "林木种苗", "草种草皮", "木材", "竹材", "药材", "干果", "盆景"] : List String).contains item
theorem rule_c71534bd0c83_59 (s i : String) :
    listedPair_c71534bd0c83_59 s i = true ↔ s ∈ (["林业植物及其产品"] : List String) ∧ i ∈ (["乔木", "灌木", "竹类", "花卉", "林木种苗", "草种草皮", "木材", "竹材", "药材", "干果", "盆景"] : List String) := by
  simp only [listedPair_c71534bd0c83_59, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c71534bd0c83_59 "林业植物及其产品" "乔木" = true := by decide
example : listedPair_c71534bd0c83_59 "林业植物及其产品" "盆景" = true := by decide
example : listedPair_c71534bd0c83_59 "林业植物及其产品" "未列事项" = false := by decide
example : listedPair_c71534bd0c83_59 "未列对象" "盆景" = false := by decide

end LocalLaw.Supplement
