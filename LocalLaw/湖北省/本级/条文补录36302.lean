import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十条（节选）　本级国防动员委员会
上下级机关和本级机构的对应
-/
def matchReference_34a2ba448c9c_10 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "国防动员委员会" ∈ types)
theorem rule_34a2ba448c9c_10 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_34a2ba448c9c_10 x y ts = false := by simp [matchReference_34a2ba448c9c_10, h]
example : matchReference_34a2ba448c9c_10 2 2 ["国防动员委员会"] = true := by decide
example : matchReference_34a2ba448c9c_10 2 3 ["国防动员委员会"] = false := by decide
example : matchReference_34a2ba448c9c_10 2 2 [] = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十一条（节选）　本级国防动员委员会
上下级机关和本级机构的对应
-/
def matchReference_34a2ba448c9c_11 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "国防动员委员会" ∈ types)
theorem rule_34a2ba448c9c_11 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_34a2ba448c9c_11 x y ts = false := by simp [matchReference_34a2ba448c9c_11, h]
example : matchReference_34a2ba448c9c_11 2 2 ["国防动员委员会"] = true := by decide
example : matchReference_34a2ba448c9c_11 2 3 ["国防动员委员会"] = false := by decide
example : matchReference_34a2ba448c9c_11 2 2 [] = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十四条（节选）　同级国防动员委员会
上下级机关和本级机构的对应
-/
def matchReference_34a2ba448c9c_14 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "国防动员委员会" ∈ types)
theorem rule_34a2ba448c9c_14 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_34a2ba448c9c_14 x y ts = false := by simp [matchReference_34a2ba448c9c_14, h]
example : matchReference_34a2ba448c9c_14 2 2 ["国防动员委员会"] = true := by decide
example : matchReference_34a2ba448c9c_14 2 3 ["国防动员委员会"] = false := by decide
example : matchReference_34a2ba448c9c_14 2 2 [] = false := by decide

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二十五条（节选）　上级国家机关
上下级机关和本级机构的对应
-/
-- 关系表按下位、上位的顺序记录。机构编号的大小没有层级含义。
def officeLink_862d13e5b518_25 (reference candidate : Nat) (category : Nat → String)
    (superior : Nat → Nat → Option Bool) : Bool :=
  decide (reference ≠ candidate ∧ category candidate = "国家机关" ∧ superior reference candidate = some true)
theorem rule_862d13e5b518_25 (n : Nat) (c : Nat → String) (r : Nat → Nat → Option Bool) :
    officeLink_862d13e5b518_25 n n c r = false := by simp [officeLink_862d13e5b518_25]
example : officeLink_862d13e5b518_25 3 8 (fun _ => "国家机关") (fun a b => some (a == 3 && b == 8)) = true := by decide
example : officeLink_862d13e5b518_25 8 3 (fun _ => "国家机关") (fun a b => some (a == 3 && b == 8)) = false := by decide
example : officeLink_862d13e5b518_25 3 8 (fun _ => "国家机关") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
