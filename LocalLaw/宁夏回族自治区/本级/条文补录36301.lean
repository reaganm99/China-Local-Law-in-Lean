import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十九条（节选）　上一级国防动员委员会
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_256171ac2db3_29 (reference candidate : Nat) (category : Nat → String)
    (directParent : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "国防动员委员会" ∧ directParent reference candidate = some true)
theorem rule_256171ac2db3_29 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_256171ac2db3_29 n n c r = false := by simp [officeLink_256171ac2db3_29]
example : officeLink_256171ac2db3_29 3 8 (fun _ => "国防动员委员会") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_256171ac2db3_29 8 3 (fun _ => "国防动员委员会") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_256171ac2db3_29 3 8 (fun _ => "国防动员委员会") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
