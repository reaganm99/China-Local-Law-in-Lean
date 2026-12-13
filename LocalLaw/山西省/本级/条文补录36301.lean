import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十四条（节选）　乡镇人民代表大会
组织和机构的层级门槛
-/
def inLocalRange_adb3eff7335a_44 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 1 ∧ known n "人民代表大会" = some true)
theorem rule_adb3eff7335a_44 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_adb3eff7335a_44 n r = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ r n "人民代表大会" = some true := by simp [inLocalRange_adb3eff7335a_44]
example : inLocalRange_adb3eff7335a_44 1 (fun _ k => some (k == "人民代表大会")) = true := by decide
example : inLocalRange_adb3eff7335a_44 1 (fun _ _ => some true) = true := by decide
example : inLocalRange_adb3eff7335a_44 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_adb3eff7335a_44 2 (fun _ _ => some true) = false := by decide
example : inLocalRange_adb3eff7335a_44 1 (fun _ _ => none) = false := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第四条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_ca579b765dad_4 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_ca579b765dad_4 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_ca579b765dad_4 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_ca579b765dad_4]
example : inLocalRange_ca579b765dad_4 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_ca579b765dad_4 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_ca579b765dad_4 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_ca579b765dad_4 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_ca579b765dad_4 2 (fun _ _ => none) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十五条（节选）　县级以上人民防空行政主管部门
组织和机构的层级门槛
-/
def inLocalRange_eee1ab8ac9ee_35 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民防空行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_35 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_eee1ab8ac9ee_35 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民防空行政主管部门" = some true := by simp [inLocalRange_eee1ab8ac9ee_35]
example : inLocalRange_eee1ab8ac9ee_35 2 (fun _ k => some (k == "人民防空行政主管部门")) = true := by decide
example : inLocalRange_eee1ab8ac9ee_35 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_eee1ab8ac9ee_35 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_eee1ab8ac9ee_35 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_eee1ab8ac9ee_35 2 (fun _ _ => none) = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十条（节选）　县级以上国防动员委员会
组织和机构的层级门槛
-/
def inLocalRange_c3ed34ecc74f_10 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "国防动员委员会" = some true)
theorem rule_c3ed34ecc74f_10 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_c3ed34ecc74f_10 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "国防动员委员会" = some true := by simp [inLocalRange_c3ed34ecc74f_10]
example : inLocalRange_c3ed34ecc74f_10 2 (fun _ k => some (k == "国防动员委员会")) = true := by decide
example : inLocalRange_c3ed34ecc74f_10 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_c3ed34ecc74f_10 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_c3ed34ecc74f_10 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_c3ed34ecc74f_10 2 (fun _ _ => none) = false := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十二条（节选）　县级以上红十字会
组织和机构的层级门槛
-/
def inLocalRange_ff18f64d3188_12 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "红十字会" = some true)
theorem rule_ff18f64d3188_12 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_ff18f64d3188_12 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "红十字会" = some true := by simp [inLocalRange_ff18f64d3188_12]
example : inLocalRange_ff18f64d3188_12 2 (fun _ k => some (k == "红十字会")) = true := by decide
example : inLocalRange_ff18f64d3188_12 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_ff18f64d3188_12 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_ff18f64d3188_12 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_ff18f64d3188_12 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
