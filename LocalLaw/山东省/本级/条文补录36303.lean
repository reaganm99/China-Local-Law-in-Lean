import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二条（节选）　本级人民代表大会
上下级机关和本级机构的对应
-/
def matchReference_23bea56af515_2 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "人民代表大会" ∈ types)
theorem rule_23bea56af515_2 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_23bea56af515_2 x y ts = false := by simp [matchReference_23bea56af515_2, h]
example : matchReference_23bea56af515_2 2 2 ["人民代表大会"] = true := by decide
example : matchReference_23bea56af515_2 2 3 ["人民代表大会"] = false := by decide
example : matchReference_23bea56af515_2 2 2 [] = false := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第九条（节选）　下级工会
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_6d6846166020_9 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "工会" ∧ superior candidate reference = some true)
theorem rule_6d6846166020_9 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_6d6846166020_9 n n c r = false := by simp [officeLink_6d6846166020_9]
example : officeLink_6d6846166020_9 3 8 (fun _ => "工会") (fun a b => some (a == 8 && b == 3)) = true := by decide
example : officeLink_6d6846166020_9 8 3 (fun _ => "工会") (fun a b => some (a == 8 && b == 3)) = false := by decide
example : officeLink_6d6846166020_9 3 8 (fun _ => "工会") (fun _ _ => none) = false := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十八条（节选）　上一级见义勇为确认机构
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_0e08a8f891a9_18 (reference candidate : Nat) (category : Nat → String)
    (directParent : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "见义勇为确认机构" ∧ directParent reference candidate = some true)
theorem rule_0e08a8f891a9_18 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_0e08a8f891a9_18 n n c r = false := by simp [officeLink_0e08a8f891a9_18]
example : officeLink_0e08a8f891a9_18 3 8 (fun _ => "见义勇为确认机构") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_0e08a8f891a9_18 8 3 (fun _ => "见义勇为确认机构") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_0e08a8f891a9_18 3 8 (fun _ => "见义勇为确认机构") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
