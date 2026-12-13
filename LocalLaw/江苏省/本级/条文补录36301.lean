import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第九条（节选）　县级选举委员会
组织和机构的层级门槛
-/
def inLocalRange_85a0262c198f_9 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "选举委员会" = some true)
theorem rule_85a0262c198f_9 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_85a0262c198f_9 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "选举委员会" = some true := by simp [inLocalRange_85a0262c198f_9]
example : inLocalRange_85a0262c198f_9 2 (fun _ k => some (k == "选举委员会")) = true := by decide
example : inLocalRange_85a0262c198f_9 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_85a0262c198f_9 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_85a0262c198f_9 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_85a0262c198f_9 2 (fun _ _ => none) = false := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十二条（节选）　乡级选举委员会
组织和机构的层级门槛
-/
def inLocalRange_85a0262c198f_32 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 1 ∧ known n "选举委员会" = some true)
theorem rule_85a0262c198f_32 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_85a0262c198f_32 n r = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ r n "选举委员会" = some true := by simp [inLocalRange_85a0262c198f_32]
example : inLocalRange_85a0262c198f_32 1 (fun _ k => some (k == "选举委员会")) = true := by decide
example : inLocalRange_85a0262c198f_32 1 (fun _ _ => some true) = true := by decide
example : inLocalRange_85a0262c198f_32 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_85a0262c198f_32 2 (fun _ _ => some true) = false := by decide
example : inLocalRange_85a0262c198f_32 1 (fun _ _ => none) = false := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十六条（节选）　县级以上各级工会
组织和机构的层级门槛
-/
def inLocalRange_7c677d2a6b44_36 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "工会" = some true)
theorem rule_7c677d2a6b44_36 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_7c677d2a6b44_36 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "工会" = some true := by simp [inLocalRange_7c677d2a6b44_36]
example : inLocalRange_7c677d2a6b44_36 2 (fun _ k => some (k == "工会")) = true := by decide
example : inLocalRange_7c677d2a6b44_36 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_7c677d2a6b44_36 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_7c677d2a6b44_36 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_7c677d2a6b44_36 2 (fun _ _ => none) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第六条（节选）　乡镇人民政府
组织和机构的层级门槛
-/
def inLocalRange_e69e766c658f_6 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (1 ≤ n ∧ n ≤ 1 ∧ known n "人民政府" = some true)
theorem rule_e69e766c658f_6 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_e69e766c658f_6 n r = true ↔ 1 ≤ n ∧ n ≤ 1 ∧ r n "人民政府" = some true := by simp [inLocalRange_e69e766c658f_6]
example : inLocalRange_e69e766c658f_6 1 (fun _ k => some (k == "人民政府")) = true := by decide
example : inLocalRange_e69e766c658f_6 1 (fun _ _ => some true) = true := by decide
example : inLocalRange_e69e766c658f_6 0 (fun _ _ => some true) = false := by decide
example : inLocalRange_e69e766c658f_6 2 (fun _ _ => some true) = false := by decide
example : inLocalRange_e69e766c658f_6 1 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
