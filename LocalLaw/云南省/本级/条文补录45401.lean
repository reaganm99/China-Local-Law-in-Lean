import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十条（节选）　对产品质量违法行为，依据《产品质量法》、《云南省查处生产销售伪劣商品行为条例》和本条例的规定处罚；
地方立法依据及事项（链接取显示文字）
-/
-- 只核对本条列明的处罚依据，不允许由多项依据推出重复处罚，档案链接仅取显示文字。第一项取「产品质量违法行为」这类主体或条件，第二项取「《产品质量法》」这类对应事项。
def listedPair_a038fca6cae9_20 (scope item : String) : Bool :=
  (["产品质量违法行为"] : List String).contains scope && (["《产品质量法》", "《云南省查处生产销售伪劣商品行为条例》", "本条例"] : List String).contains item
theorem rule_a038fca6cae9_20 (s i : String) :
    listedPair_a038fca6cae9_20 s i = true ↔ s ∈ (["产品质量违法行为"] : List String) ∧ i ∈ (["《产品质量法》", "《云南省查处生产销售伪劣商品行为条例》", "本条例"] : List String) := by
  simp only [listedPair_a038fca6cae9_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a038fca6cae9_20 "产品质量违法行为" "《产品质量法》" = true := by decide
example : listedPair_a038fca6cae9_20 "产品质量违法行为" "本条例" = true := by decide
example : listedPair_a038fca6cae9_20 "产品质量违法行为" "未列事项" = false := by decide
example : listedPair_a038fca6cae9_20 "未列对象" "本条例" = false := by decide

end LocalLaw.Supplement
