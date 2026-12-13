import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十五条（节选）　各级宣传部门
组织和机构的层级门槛
-/
def inLocalRange_40bead4a1e9c_15 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "宣传部门" = some true)
theorem rule_40bead4a1e9c_15 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_40bead4a1e9c_15 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "宣传部门" = some true := by simp [inLocalRange_40bead4a1e9c_15]
example : inLocalRange_40bead4a1e9c_15 1 (fun _ k => some (k == "宣传部门")) = true := by decide
example : inLocalRange_40bead4a1e9c_15 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_40bead4a1e9c_15 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_40bead4a1e9c_15 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_40bead4a1e9c_15 1 (fun _ _ => none) = false := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第十四条（节选）　县级以上人民防空主管部门
组织和机构的层级门槛
-/
def inLocalRange_a51a2802384c_14 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民防空主管部门" = some true)
theorem rule_a51a2802384c_14 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_a51a2802384c_14 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民防空主管部门" = some true := by simp [inLocalRange_a51a2802384c_14]
example : inLocalRange_a51a2802384c_14 2 (fun _ k => some (k == "人民防空主管部门")) = true := by decide
example : inLocalRange_a51a2802384c_14 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_a51a2802384c_14 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_a51a2802384c_14 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_a51a2802384c_14 2 (fun _ _ => none) = false := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十五条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_8dff7c4621df_35 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_8dff7c4621df_35 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_8dff7c4621df_35 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_8dff7c4621df_35]
example : inLocalRange_8dff7c4621df_35 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_8dff7c4621df_35 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_8dff7c4621df_35 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_8dff7c4621df_35 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_8dff7c4621df_35 2 (fun _ _ => none) = false := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二条（节选）　县级以上地方红十字会
组织和机构的层级门槛
-/
def inLocalRange_71b23470f524_2 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "地方红十字会" = some true)
theorem rule_71b23470f524_2 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_71b23470f524_2 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "地方红十字会" = some true := by simp [inLocalRange_71b23470f524_2]
example : inLocalRange_71b23470f524_2 2 (fun _ k => some (k == "地方红十字会")) = true := by decide
example : inLocalRange_71b23470f524_2 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_71b23470f524_2 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_71b23470f524_2 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_71b23470f524_2 2 (fun _ _ => none) = false := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十五条（节选）　县级以上红十字会
组织和机构的层级门槛
-/
def inLocalRange_71b23470f524_25 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_71b23470f524_25 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_71b23470f524_25 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_71b23470f524_25]
example : inLocalRange_71b23470f524_25 2 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_71b23470f524_25 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_71b23470f524_25 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_71b23470f524_25 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_71b23470f524_25 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
