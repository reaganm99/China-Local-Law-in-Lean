import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十条（节选）　养老服务设施的规划和建设应当充分考虑老年人口数量、服务便利性和服务半径等因素，
地方条文中可独立核对的职责、事项和对象
-/
-- 规划和建设须考虑的因素。第一项取「养老服务设施」这类主体或条件，第二项取「老年人口数量」这类对应事项。
def listedPair_89febef5e369_10 (scope item : String) : Bool :=
  (["养老服务设施"] : List String).contains scope && (["老年人口数量", "服务便利性", "服务半径"] : List String).contains item
theorem rule_89febef5e369_10 (s i : String) :
    listedPair_89febef5e369_10 s i = true ↔ s ∈ (["养老服务设施"] : List String) ∧ i ∈ (["老年人口数量", "服务便利性", "服务半径"] : List String) := by
  simp only [listedPair_89febef5e369_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_89febef5e369_10 "养老服务设施" "老年人口数量" = true := by decide
example : listedPair_89febef5e369_10 "养老服务设施" "服务半径" = true := by decide
example : listedPair_89febef5e369_10 "养老服务设施" "未列事项" = false := by decide
example : listedPair_89febef5e369_10 "未列对象" "服务半径" = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十五条（节选）　监狱、劳教、看守所等场所应当加强对羁押场所人员结核病的防治，做到早发现、早隔离、早治疗，并应当及时向所在地的市、县（市辖区）结核病防治机构报告。
地方条文中可独立核对的职责、事项和对象
-/
-- 仅表示所列单位向所在地市县级防治机构及时报告的行政职责。第一项取「监狱」这类主体或条件，第二项取「结核病防治机构报告」这类对应事项。
def listedPair_2e395d601de4_25 (scope item : String) : Bool :=
  (["监狱", "劳教", "看守所"] : List String).contains scope && (["结核病防治机构报告"] : List String).contains item
theorem rule_2e395d601de4_25 (s i : String) :
    listedPair_2e395d601de4_25 s i = true ↔ s ∈ (["监狱", "劳教", "看守所"] : List String) ∧ i ∈ (["结核病防治机构报告"] : List String) := by
  simp only [listedPair_2e395d601de4_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e395d601de4_25 "监狱" "结核病防治机构报告" = true := by decide
example : listedPair_2e395d601de4_25 "看守所" "结核病防治机构报告" = true := by decide
example : listedPair_2e395d601de4_25 "监狱" "未列事项" = false := by decide
example : listedPair_2e395d601de4_25 "未列对象" "结核病防治机构报告" = false := by decide

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十条（节选）　禁止伪造、倒卖、转让特许猎捕证、狩猎证、
地方条文中可独立核对的职责、事项和对象
-/
-- 明令禁止的证件行为。第一项取「伪造」这类主体或条件，第二项取「特许猎捕证」这类对应事项。
def listedPair_0df778fd1941_20 (scope item : String) : Bool :=
  (["伪造", "倒卖", "转让"] : List String).contains scope && (["特许猎捕证", "狩猎证"] : List String).contains item
theorem rule_0df778fd1941_20 (s i : String) :
    listedPair_0df778fd1941_20 s i = true ↔ s ∈ (["伪造", "倒卖", "转让"] : List String) ∧ i ∈ (["特许猎捕证", "狩猎证"] : List String) := by
  simp only [listedPair_0df778fd1941_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0df778fd1941_20 "伪造" "特许猎捕证" = true := by decide
example : listedPair_0df778fd1941_20 "转让" "狩猎证" = true := by decide
example : listedPair_0df778fd1941_20 "伪造" "未列事项" = false := by decide
example : listedPair_0df778fd1941_20 "未列对象" "狩猎证" = false := by decide

end LocalLaw.Supplement
