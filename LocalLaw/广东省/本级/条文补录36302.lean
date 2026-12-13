import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第三十四条（节选）　县级人民政府
组织和机构的层级门槛
-/
def inLocalRange_2ea226a6781a_34 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "人民政府" = some true)
theorem rule_2ea226a6781a_34 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_2ea226a6781a_34 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "人民政府" = some true := by simp [inLocalRange_2ea226a6781a_34]
example : inLocalRange_2ea226a6781a_34 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_2ea226a6781a_34 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_2ea226a6781a_34 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_2ea226a6781a_34 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_2ea226a6781a_34 2 (fun _ _ => none) = false := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十三条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_60ca16bfb4cf_43 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_60ca16bfb4cf_43 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_60ca16bfb4cf_43 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_60ca16bfb4cf_43]
example : inLocalRange_60ca16bfb4cf_43 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_60ca16bfb4cf_43 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_60ca16bfb4cf_43 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_60ca16bfb4cf_43 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_60ca16bfb4cf_43 2 (fun _ _ => none) = false := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十三条（节选）　县级以上人民政府
组织和机构的层级门槛
-/
def inLocalRange_8df9b92c80c1_53 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "人民政府" = some true)
theorem rule_8df9b92c80c1_53 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_8df9b92c80c1_53 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "人民政府" = some true := by simp [inLocalRange_8df9b92c80c1_53]
example : inLocalRange_8df9b92c80c1_53 2 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_8df9b92c80c1_53 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_8df9b92c80c1_53 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_8df9b92c80c1_53 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_8df9b92c80c1_53 2 (fun _ _ => none) = false := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十六条（节选）　各级一般公共预算
组织和机构的层级门槛
-/
def inLocalRange_591612901918_26 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 4 ∧ known n "一般公共预算" = some true)
theorem rule_591612901918_26 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_591612901918_26 n r = true ↔ 1 ≤ n ∧ n ≤ 4 ∧ r n "一般公共预算" = some true := by simp [inLocalRange_591612901918_26]
example : inLocalRange_591612901918_26 1 (fun _ k => some (k == "一般公共预算")) = true := by decide
example : inLocalRange_591612901918_26 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_591612901918_26 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_591612901918_26 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_591612901918_26 1 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
