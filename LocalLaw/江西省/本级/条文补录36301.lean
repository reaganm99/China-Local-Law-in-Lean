import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四条（节选）　县级以上的地方各级人民代表大会
组织和机构的层级门槛
-/
def inLocalRange_a29e12877af3_4 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民代表大会" = some true)
theorem rule_a29e12877af3_4 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_a29e12877af3_4 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民代表大会" = some true := by simp [inLocalRange_a29e12877af3_4]
example : inLocalRange_a29e12877af3_4 2 (fun _ k => some (k == "人民代表大会")) = true := by decide
example : inLocalRange_a29e12877af3_4 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_a29e12877af3_4 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_a29e12877af3_4 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_a29e12877af3_4 2 (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二条（节选）　各级红十字会
组织和机构的层级门槛
-/
def inLocalRange_161d08e058a3_2 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_161d08e058a3_2 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_161d08e058a3_2 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_161d08e058a3_2]
example : inLocalRange_161d08e058a3_2 1 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_161d08e058a3_2 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_161d08e058a3_2 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_161d08e058a3_2 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_161d08e058a3_2 1 (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第四条（节选）　县级以上红十字会
组织和机构的层级门槛
-/
def inLocalRange_161d08e058a3_4 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_161d08e058a3_4 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_161d08e058a3_4 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_161d08e058a3_4]
example : inLocalRange_161d08e058a3_4 2 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_161d08e058a3_4 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_161d08e058a3_4 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_161d08e058a3_4 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_161d08e058a3_4 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
