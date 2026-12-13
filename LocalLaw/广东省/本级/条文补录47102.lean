import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十四条（节选）　以及对实验动物饲料、饮用水、笼器具、繁育设施环境和动物实验设施环境等的质量检测。
条款中的公民权益与法定事项
-/
-- 仅译本条质量检测所列物品范围，是否合格及技术内容均另核。第一项取「质量检测」这类主体或条件，第二项取「实验动物饲料」这类对应事项。
def listedPair_ffc39548f648_34 (scope item : String) : Bool :=
  (["质量检测"] : List String).contains scope && (["实验动物饲料", "饮用水", "笼器具"] : List String).contains item
theorem rule_ffc39548f648_34 (s i : String) :
    listedPair_ffc39548f648_34 s i = true ↔ s ∈ (["质量检测"] : List String) ∧ i ∈ (["实验动物饲料", "饮用水", "笼器具"] : List String) := by
  simp only [listedPair_ffc39548f648_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_34 "质量检测" "实验动物饲料" = true := by decide
example : listedPair_ffc39548f648_34 "质量检测" "笼器具" = true := by decide
example : listedPair_ffc39548f648_34 "质量检测" "未列事项" = false := by decide
example : listedPair_ffc39548f648_34 "未列对象" "笼器具" = false := by decide

end LocalLaw.Supplement
