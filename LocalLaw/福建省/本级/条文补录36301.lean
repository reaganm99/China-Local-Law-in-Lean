import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第五条（节选）　县级以上国防动员委员会
组织和机构的层级门槛
-/
def inLocalRange_491f1fac0240_5 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "国防动员委员会" = some true)
theorem rule_491f1fac0240_5 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_491f1fac0240_5 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "国防动员委员会" = some true := by simp [inLocalRange_491f1fac0240_5]
example : inLocalRange_491f1fac0240_5 2 (fun _ k => some (k == "国防动员委员会")) = true := by decide
example : inLocalRange_491f1fac0240_5 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_491f1fac0240_5 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_491f1fac0240_5 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_491f1fac0240_5 2 (fun _ _ => none) = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第十二条（节选）　县级以上国防动员委员会
组织和机构的层级门槛
-/
def inLocalRange_d3a595e3c30e_12 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "国防动员委员会" = some true)
theorem rule_d3a595e3c30e_12 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_d3a595e3c30e_12 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "国防动员委员会" = some true := by simp [inLocalRange_d3a595e3c30e_12]
example : inLocalRange_d3a595e3c30e_12 2 (fun _ k => some (k == "国防动员委员会")) = true := by decide
example : inLocalRange_d3a595e3c30e_12 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_d3a595e3c30e_12 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_d3a595e3c30e_12 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_d3a595e3c30e_12 2 (fun _ _ => none) = false := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十六条（节选）　县级人民政府
组织和机构的层级门槛
-/
def inLocalRange_e28281b09d7b_26 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "人民政府" = some true)
theorem rule_e28281b09d7b_26 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_e28281b09d7b_26 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "人民政府" = some true := by simp [inLocalRange_e28281b09d7b_26]
example : inLocalRange_e28281b09d7b_26 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_e28281b09d7b_26 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_e28281b09d7b_26 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_e28281b09d7b_26 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_e28281b09d7b_26 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
