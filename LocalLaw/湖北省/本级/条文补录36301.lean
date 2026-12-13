import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十七条（节选）　县以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_bed2130fce79_27 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_bed2130fce79_27 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_bed2130fce79_27 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_bed2130fce79_27]
example : inLocalRange_bed2130fce79_27 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_bed2130fce79_27 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_bed2130fce79_27 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_bed2130fce79_27 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_bed2130fce79_27 2 (fun _ _ => none) = false := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第六条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_9375f55d4569_6 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_9375f55d4569_6 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_9375f55d4569_6 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_9375f55d4569_6]
example : inLocalRange_9375f55d4569_6 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_9375f55d4569_6 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_9375f55d4569_6 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_9375f55d4569_6 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_9375f55d4569_6 2 (fun _ _ => none) = false := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第六条（节选）　县级人民代表大会
组织和机构的层级门槛
-/
def inLocalRange_1baae04b3e56_6 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "人民代表大会" = some true)
theorem rule_1baae04b3e56_6 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_1baae04b3e56_6 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "人民代表大会" = some true := by simp [inLocalRange_1baae04b3e56_6]
example : inLocalRange_1baae04b3e56_6 2 (fun _ k => some (k == "人民代表大会")) = true := by decide
example : inLocalRange_1baae04b3e56_6 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_1baae04b3e56_6 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_1baae04b3e56_6 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_1baae04b3e56_6 2 (fun _ _ => none) = false := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十四条（节选）　县级选举委员会
组织和机构的层级门槛
-/
def inLocalRange_1baae04b3e56_24 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "选举委员会" = some true)
theorem rule_1baae04b3e56_24 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_1baae04b3e56_24 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "选举委员会" = some true := by simp [inLocalRange_1baae04b3e56_24]
example : inLocalRange_1baae04b3e56_24 2 (fun _ k => some (k == "选举委员会")) = true := by decide
example : inLocalRange_1baae04b3e56_24 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_1baae04b3e56_24 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_1baae04b3e56_24 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_1baae04b3e56_24 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
