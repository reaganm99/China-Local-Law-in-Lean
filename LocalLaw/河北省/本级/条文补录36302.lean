import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第三条（节选）　上级人民防空主管部门
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_028a31227bda_3 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "人民防空主管部门" ∧ superior reference candidate = some true)
theorem rule_028a31227bda_3 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_028a31227bda_3 n n c r = false := by simp [officeLink_028a31227bda_3]
example : officeLink_028a31227bda_3 3 8 (fun _ => "人民防空主管部门") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_028a31227bda_3 8 3 (fun _ => "人民防空主管部门") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_028a31227bda_3 3 8 (fun _ => "人民防空主管部门") (fun _ _ => none) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十九条（节选）　上级人民政府
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_7b8bcce6671f_29 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "人民政府" ∧ superior reference candidate = some true)
theorem rule_7b8bcce6671f_29 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_7b8bcce6671f_29 n n c r = false := by simp [officeLink_7b8bcce6671f_29]
example : officeLink_7b8bcce6671f_29 3 8 (fun _ => "人民政府") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_7b8bcce6671f_29 8 3 (fun _ => "人民政府") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_7b8bcce6671f_29 3 8 (fun _ => "人民政府") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
