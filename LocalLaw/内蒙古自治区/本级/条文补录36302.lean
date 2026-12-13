import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十六条（节选）　本级防汛指挥机构
上下级机关和本级机构的对应
-/
def matchReference_0f110ce352aa_26 (reference tier : Nat) (types : List String) : Bool :=
  decide (reference = tier ∧ "防汛指挥机构" ∈ types)
theorem rule_0f110ce352aa_26 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_0f110ce352aa_26 x y ts = false := by simp [matchReference_0f110ce352aa_26, h]
example : matchReference_0f110ce352aa_26 2 2 ["防汛指挥机构"] = true := by decide
example : matchReference_0f110ce352aa_26 2 3 ["防汛指挥机构"] = false := by decide
example : matchReference_0f110ce352aa_26 2 2 [] = false := by decide

end LocalLaw.Supplement
