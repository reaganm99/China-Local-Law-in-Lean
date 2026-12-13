import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第二十二条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_5c36008aaeb7_22 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_5c36008aaeb7_22 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_5c36008aaeb7_22 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_5c36008aaeb7_22]
example : inLocalRange_5c36008aaeb7_22 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_5c36008aaeb7_22 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_5c36008aaeb7_22 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_5c36008aaeb7_22 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_5c36008aaeb7_22 2 (fun _ _ => none) = false := by decide

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第四条（节选）　县级财政
组织和机构的层级门槛
-/
def inLocalRange_0c2e78fc951c_4 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "财政" = some true)
theorem rule_0c2e78fc951c_4 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_0c2e78fc951c_4 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "财政" = some true := by simp [inLocalRange_0c2e78fc951c_4]
example : inLocalRange_0c2e78fc951c_4 2 (fun _ k => some (k == "财政")) = true := by decide
example : inLocalRange_0c2e78fc951c_4 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_0c2e78fc951c_4 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_0c2e78fc951c_4 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_0c2e78fc951c_4 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
