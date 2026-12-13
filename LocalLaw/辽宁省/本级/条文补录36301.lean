import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十一条（节选）　省级财政预算
组织和机构的层级门槛
-/
def inLocalRange_4a38d5e67beb_21 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (4 ≤ n ∧ n ≤ 4 ∧ known n "财政预算" = some true)
theorem rule_4a38d5e67beb_21 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_4a38d5e67beb_21 n r = true ↔ 4 ≤ n ∧ n ≤ 4 ∧ r n "财政预算" = some true := by simp [inLocalRange_4a38d5e67beb_21]
example : inLocalRange_4a38d5e67beb_21 4 (fun _ k => some (k == "财政预算")) = true := by decide
example : inLocalRange_4a38d5e67beb_21 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_4a38d5e67beb_21 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_4a38d5e67beb_21 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_4a38d5e67beb_21 4 (fun _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第八条（节选）　县以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_20e410d2e192_8 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_20e410d2e192_8 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_20e410d2e192_8 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_20e410d2e192_8]
example : inLocalRange_20e410d2e192_8 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_20e410d2e192_8 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_20e410d2e192_8 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_20e410d2e192_8 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_20e410d2e192_8 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
