import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十六条（节选）　产生放射性废物和废放射源的工业、农业、医疗、科研、教学以及应用放射性同位素和辐射技术的单位，应当加强对放射性废物和废放射源的管理，并到省环保部门办理登记手续，按照省环保部门的要求，对放射性废物和废放射源进行收集、包装和送贮存或者处理前的暂存。
地方条文的公共服务对象和行政事项
-/
-- 仅译产生所列放射性废物和废放射源的相应单位办理登记的受理部门。第一项取「工业」这类主体或条件，第二项取「省环保部门」这类对应事项。
def listedPair_d9d8aef24565_56 (scope item : String) : Bool :=
  (["工业", "农业", "医疗", "科研", "教学"] : List String).contains scope && (["省环保部门"] : List String).contains item
theorem rule_d9d8aef24565_56 (s i : String) :
    listedPair_d9d8aef24565_56 s i = true ↔ s ∈ (["工业", "农业", "医疗", "科研", "教学"] : List String) ∧ i ∈ (["省环保部门"] : List String) := by
  simp only [listedPair_d9d8aef24565_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9d8aef24565_56 "工业" "省环保部门" = true := by decide
example : listedPair_d9d8aef24565_56 "教学" "省环保部门" = true := by decide
example : listedPair_d9d8aef24565_56 "工业" "未列事项" = false := by decide
example : listedPair_d9d8aef24565_56 "未列对象" "省环保部门" = false := by decide

end LocalLaw.Supplement
