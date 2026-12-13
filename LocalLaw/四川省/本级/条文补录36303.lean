import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十七条（节选）　下级人民检察院
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_18882679a19f_27 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "人民检察院" ∧ superior candidate reference = some true)
theorem rule_18882679a19f_27 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_18882679a19f_27 n n c r = false := by simp [officeLink_18882679a19f_27]
example : officeLink_18882679a19f_27 3 8 (fun _ => "人民检察院") (fun a b => some (a == 8 && b == 3)) = true := by decide
example : officeLink_18882679a19f_27 8 3 (fun _ => "人民检察院") (fun a b => some (a == 8 && b == 3)) = false := by decide
example : officeLink_18882679a19f_27 3 8 (fun _ => "人民检察院") (fun _ _ => none) = false := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十条（节选）　上一级价格鉴证机构
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_c5d6f5f885ee_20 (reference candidate : Nat) (category : Nat → String)
    (directParent : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "价格鉴证机构" ∧ directParent reference candidate = some true)
theorem rule_c5d6f5f885ee_20 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_c5d6f5f885ee_20 n n c r = false := by simp [officeLink_c5d6f5f885ee_20]
example : officeLink_c5d6f5f885ee_20 3 8 (fun _ => "价格鉴证机构") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_c5d6f5f885ee_20 8 3 (fun _ => "价格鉴证机构") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_c5d6f5f885ee_20 3 8 (fun _ => "价格鉴证机构") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
