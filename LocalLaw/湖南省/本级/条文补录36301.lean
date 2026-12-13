import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十一条（节选）　县级人民政府
组织和机构的层级门槛
-/
def inLocalRange_99c123dc9228_11 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "人民政府" = some true)
theorem rule_99c123dc9228_11 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_99c123dc9228_11 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "人民政府" = some true := by simp [inLocalRange_99c123dc9228_11]
example : inLocalRange_99c123dc9228_11 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_99c123dc9228_11 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_99c123dc9228_11 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_99c123dc9228_11 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_99c123dc9228_11 2 (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第三十一条（节选）　县级以上各级工会
组织和机构的层级门槛
-/
def inLocalRange_5b42be4ab311_31 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "工会" = some true)
theorem rule_5b42be4ab311_31 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_5b42be4ab311_31 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "工会" = some true := by simp [inLocalRange_5b42be4ab311_31]
example : inLocalRange_5b42be4ab311_31 2 (fun _ k => some (k == "工会")) = true := by decide
example : inLocalRange_5b42be4ab311_31 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_5b42be4ab311_31 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_5b42be4ab311_31 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_5b42be4ab311_31 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
