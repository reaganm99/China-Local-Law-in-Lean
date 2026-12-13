import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第七条（节选）　制定并实施
同一事项中的两类活动记录
-/
def activityPair_6375452b8989_7 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "制定", fact i "实施")
theorem rule_6375452b8989_7 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_6375452b8989_7 i r = (some true, some true) ↔
      r i "制定" = some true ∧ r i "实施" = some true := by simp [activityPair_6375452b8989_7]
example : activityPair_6375452b8989_7 2 (fun n k => some (n == 2 && (k == "制定" || k == "实施"))) =
    (some true, some true) := by decide
example : activityPair_6375452b8989_7 2 (fun n k => some ((n == 2 && k == "制定") || (n == 3 && k == "实施"))) =
    (some true, some false) := by decide
example : activityPair_6375452b8989_7 2 (fun _ k => if k == "实施" then some true else none) =
    (none, some true) := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第七条（节选）　组织、指导
同一事项中的两类活动记录
-/
def activityPair_d3b9d52bebc2_7 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "组织", fact i "指导")
theorem rule_d3b9d52bebc2_7 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_d3b9d52bebc2_7 i r = (some true, some true) ↔
      r i "组织" = some true ∧ r i "指导" = some true := by simp [activityPair_d3b9d52bebc2_7]
example : activityPair_d3b9d52bebc2_7 2 (fun n k => some (n == 2 && (k == "组织" || k == "指导"))) =
    (some true, some true) := by decide
example : activityPair_d3b9d52bebc2_7 2 (fun n k => some ((n == 2 && k == "组织") || (n == 3 && k == "指导"))) =
    (some true, some false) := by decide
example : activityPair_d3b9d52bebc2_7 2 (fun _ k => if k == "指导" then some true else none) =
    (none, some true) := by decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十条（节选）　生产、经营
同一事项中的两类活动记录
-/
def activityPair_90ce0cc03161_20 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "经营")
theorem rule_90ce0cc03161_20 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_90ce0cc03161_20 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "经营" = some true := by simp [activityPair_90ce0cc03161_20]
example : activityPair_90ce0cc03161_20 2 (fun n k => some (n == 2 && (k == "生产" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_90ce0cc03161_20 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_90ce0cc03161_20 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第七条（节选）　鼓励、扶持
同一事项中的两类活动记录
-/
def activityPair_1c587638c036_7 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "鼓励", fact i "扶持")
theorem rule_1c587638c036_7 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_1c587638c036_7 i r = (some true, some true) ↔
      r i "鼓励" = some true ∧ r i "扶持" = some true := by simp [activityPair_1c587638c036_7]
example : activityPair_1c587638c036_7 2 (fun n k => some (n == 2 && (k == "鼓励" || k == "扶持"))) =
    (some true, some true) := by decide
example : activityPair_1c587638c036_7 2 (fun n k => some ((n == 2 && k == "鼓励") || (n == 3 && k == "扶持"))) =
    (some true, some false) := by decide
example : activityPair_1c587638c036_7 2 (fun _ k => if k == "扶持" then some true else none) =
    (none, some true) := by decide

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十八条（节选）　鼓励、扶持
同一事项中的两类活动记录
-/
def activityPair_92ca26063da8_18 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "鼓励", fact i "扶持")
theorem rule_92ca26063da8_18 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_92ca26063da8_18 i r = (some true, some true) ↔
      r i "鼓励" = some true ∧ r i "扶持" = some true := by simp [activityPair_92ca26063da8_18]
example : activityPair_92ca26063da8_18 2 (fun n k => some (n == 2 && (k == "鼓励" || k == "扶持"))) =
    (some true, some true) := by decide
example : activityPair_92ca26063da8_18 2 (fun n k => some ((n == 2 && k == "鼓励") || (n == 3 && k == "扶持"))) =
    (some true, some false) := by decide
example : activityPair_92ca26063da8_18 2 (fun _ k => if k == "扶持" then some true else none) =
    (none, some true) := by decide

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十七条（节选）　生产、经营
同一事项中的两类活动记录
-/
def activityPair_f48e19602511_27 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "经营")
theorem rule_f48e19602511_27 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_f48e19602511_27 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "经营" = some true := by simp [activityPair_f48e19602511_27]
example : activityPair_f48e19602511_27 2 (fun n k => some (n == 2 && (k == "生产" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_f48e19602511_27 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_f48e19602511_27 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
