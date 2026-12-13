import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十八条（节选）　畜禽定点屠宰厂（场）屠宰的畜禽，应当依法经动物卫生监督机构检疫合格，并附有检疫证明。
所在地适用对象与文件或任务的关系
-/
-- 检疫合格与随附证明均为要求。第一项取「畜禽定点屠宰厂（场）屠宰的畜禽」这类主体或条件，第二项取「依法经动物卫生监督机构检疫合格」这类对应事项。
def listedPair_1c587638c036_18 (scope item : String) : Bool :=
  (["畜禽定点屠宰厂（场）屠宰的畜禽"] : List String).contains scope && (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String).contains item
theorem rule_1c587638c036_18 (s i : String) :
    listedPair_1c587638c036_18 s i = true ↔ s ∈ (["畜禽定点屠宰厂（场）屠宰的畜禽"] : List String) ∧ i ∈ (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String) := by
  simp only [listedPair_1c587638c036_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1c587638c036_18 "畜禽定点屠宰厂（场）屠宰的畜禽" "依法经动物卫生监督机构检疫合格" = true := by decide
example : listedPair_1c587638c036_18 "畜禽定点屠宰厂（场）屠宰的畜禽" "附有检疫证明" = true := by decide
example : listedPair_1c587638c036_18 "畜禽定点屠宰厂（场）屠宰的畜禽" "未列事项" = false := by decide
example : listedPair_1c587638c036_18 "未列对象" "附有检疫证明" = false := by decide

end LocalLaw.Supplement
