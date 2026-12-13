import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十九条（节选）　所在地人民防空主管部门
所在地和有关机构的地域对应
-/
def matchReference_06ea8b6e57bf_19 (reference area : Nat) (types : List String) : Bool :=
  decide (reference = area ∧ "人民防空主管部门" ∈ types)
theorem rule_06ea8b6e57bf_19 (x y : Nat) (ts : List String) (h : x ≠ y) :
    matchReference_06ea8b6e57bf_19 x y ts = false := by simp [matchReference_06ea8b6e57bf_19, h]
example : matchReference_06ea8b6e57bf_19 2 2 ["人民防空主管部门"] = true := by decide
example : matchReference_06ea8b6e57bf_19 2 3 ["人民防空主管部门"] = false := by decide
example : matchReference_06ea8b6e57bf_19 2 2 [] = false := by decide

end LocalLaw.Supplement
