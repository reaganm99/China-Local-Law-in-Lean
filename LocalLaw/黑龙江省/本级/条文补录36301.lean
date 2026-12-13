import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十六条（节选）　各级国防教育领导机构
组织和机构的层级门槛
-/
def inLocalRange_6a34983e078d_16 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "国防教育领导机构" = some true)
theorem rule_6a34983e078d_16 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_6a34983e078d_16 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "国防教育领导机构" = some true := by simp [inLocalRange_6a34983e078d_16]
example : inLocalRange_6a34983e078d_16 1 (fun _ k => some (k == "国防教育领导机构")) = true := by decide
example : inLocalRange_6a34983e078d_16 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_6a34983e078d_16 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_6a34983e078d_16 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_6a34983e078d_16 1 (fun _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第五条（节选）　各级红十字会
组织和机构的层级门槛
-/
def inLocalRange_bc1c7fcb64f3_5 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_bc1c7fcb64f3_5 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_bc1c7fcb64f3_5 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_bc1c7fcb64f3_5]
example : inLocalRange_bc1c7fcb64f3_5 1 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_bc1c7fcb64f3_5 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_bc1c7fcb64f3_5 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_bc1c7fcb64f3_5 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_bc1c7fcb64f3_5 1 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
