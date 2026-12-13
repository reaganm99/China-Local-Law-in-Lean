import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十九条（节选）　进入布达拉宫文化遗产保护范围内的人员必须接受安全检查，
管理制度、保护对象和法定职责的列举范围
-/
-- 仅译进入文化遗产保护范围内人员的受检义务，携带物品限制另计。第一项取「进入布达拉宫文化遗产保护范围内的人员」这类主体或条件，第二项取「必须接受安全检查」这类对应事项。
def listedPair_bc75d3aab00d_19 (scope item : String) : Bool :=
  (["进入布达拉宫文化遗产保护范围内的人员"] : List String).contains scope && (["必须接受安全检查"] : List String).contains item
theorem rule_bc75d3aab00d_19 (s i : String) :
    listedPair_bc75d3aab00d_19 s i = true ↔ s ∈ (["进入布达拉宫文化遗产保护范围内的人员"] : List String) ∧ i ∈ (["必须接受安全检查"] : List String) := by
  simp only [listedPair_bc75d3aab00d_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bc75d3aab00d_19 "进入布达拉宫文化遗产保护范围内的人员" "必须接受安全检查" = true := by decide
example : listedPair_bc75d3aab00d_19 "进入布达拉宫文化遗产保护范围内的人员" "必须接受安全检查" = true := by decide
example : listedPair_bc75d3aab00d_19 "进入布达拉宫文化遗产保护范围内的人员" "未列事项" = false := by decide
example : listedPair_bc75d3aab00d_19 "未列对象" "必须接受安全检查" = false := by decide

end LocalLaw.Supplement
