import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十九条（节选）　县级以上红十字会
组织和机构的层级门槛
-/
def inLocalRange_16098ed68b90_19 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_16098ed68b90_19 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_16098ed68b90_19 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_16098ed68b90_19]
example : inLocalRange_16098ed68b90_19 2 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_16098ed68b90_19 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_16098ed68b90_19 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_16098ed68b90_19 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_16098ed68b90_19 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
