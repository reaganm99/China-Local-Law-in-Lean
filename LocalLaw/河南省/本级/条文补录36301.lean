import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第五条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_d12e171e09d9_5 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_d12e171e09d9_5 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_d12e171e09d9_5 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_d12e171e09d9_5]
example : inLocalRange_d12e171e09d9_5 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_d12e171e09d9_5 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_d12e171e09d9_5 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_d12e171e09d9_5 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_d12e171e09d9_5 2 (fun _ _ => none) = false := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十三条（节选）　各级工会
组织和机构的层级门槛
-/
def inLocalRange_7ed7c9915be5_13 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "工会" = some true)
theorem rule_7ed7c9915be5_13 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_7ed7c9915be5_13 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "工会" = some true := by simp [inLocalRange_7ed7c9915be5_13]
example : inLocalRange_7ed7c9915be5_13 1 (fun _ k => some (k == "工会")) = true := by decide
example : inLocalRange_7ed7c9915be5_13 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_7ed7c9915be5_13 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_7ed7c9915be5_13 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_7ed7c9915be5_13 1 (fun _ _ => none) = false := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第五十八条（节选）　县级人民政府
组织和机构的层级门槛
-/
def inLocalRange_c61207ddad50_58 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "人民政府" = some true)
theorem rule_c61207ddad50_58 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_c61207ddad50_58 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "人民政府" = some true := by simp [inLocalRange_c61207ddad50_58]
example : inLocalRange_c61207ddad50_58 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_c61207ddad50_58 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_c61207ddad50_58 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_c61207ddad50_58 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_c61207ddad50_58 2 (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十二条（节选）　县级以上网信部门
组织和机构的层级门槛
-/
def inLocalRange_01a0511e2fc0_32 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "网信部门" = some true)
theorem rule_01a0511e2fc0_32 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_01a0511e2fc0_32 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "网信部门" = some true := by simp [inLocalRange_01a0511e2fc0_32]
example : inLocalRange_01a0511e2fc0_32 2 (fun _ k => some (k == "网信部门")) = true := by decide
example : inLocalRange_01a0511e2fc0_32 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_01a0511e2fc0_32 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_01a0511e2fc0_32 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_01a0511e2fc0_32 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
