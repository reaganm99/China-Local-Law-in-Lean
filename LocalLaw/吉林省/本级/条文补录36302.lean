import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十二条（节选）　上级地质矿产主管部门
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_14d6367da2ce_52 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "地质矿产主管部门" ∧ superior reference candidate = some true)
theorem rule_14d6367da2ce_52 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_14d6367da2ce_52 n n c r = false := by simp [officeLink_14d6367da2ce_52]
example : officeLink_14d6367da2ce_52 3 8 (fun _ => "地质矿产主管部门") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_14d6367da2ce_52 8 3 (fun _ => "地质矿产主管部门") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_14d6367da2ce_52 3 8 (fun _ => "地质矿产主管部门") (fun _ _ => none) = false := by decide

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十七条（节选）　本级人民政府
上下级机关和本级机构的对应
-/
def matchReference_b7f3355d82a7_27 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "人民政府" ∈ types)
theorem rule_b7f3355d82a7_27 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_b7f3355d82a7_27 x y ts = false := by simp [matchReference_b7f3355d82a7_27, h]
example : matchReference_b7f3355d82a7_27 2 2 ["人民政府"] = true := by decide
example : matchReference_b7f3355d82a7_27 2 3 ["人民政府"] = false := by decide
example : matchReference_b7f3355d82a7_27 2 2 [] = false := by decide

end LocalLaw.Supplement
