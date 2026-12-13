import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三十八条（节选）　主管部门可依法委托
条文主体的权限与职责类型
-/
inductive LocalMode_f8c0ebd8656b_38 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_f8c0ebd8656b_38 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_f8c0ebd8656b_38 :=
  if scope && decide (role "主管部门" "委托" = some true) then some .permission else none
theorem rule_f8c0ebd8656b_38 (s : Bool) (role : String → String → Option Bool) :
    classify_f8c0ebd8656b_38 s role = some .permission ↔ s = true ∧ role "主管部门" "委托" = some true := by
  simp [classify_f8c0ebd8656b_38]
example : classify_f8c0ebd8656b_38 true (fun r act => some (r == "主管部门" && act == "委托")) = some .permission := by decide
example : classify_f8c0ebd8656b_38 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_f8c0ebd8656b_38 false (fun _ _ => some true) = none := by decide
example : classify_f8c0ebd8656b_38 true (fun _ _ => none) = none := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第十一条（节选）　公安机关可以按照
条文主体的权限与职责类型
-/
inductive LocalMode_b9024af08017_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b9024af08017_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b9024af08017_11 :=
  if scope && decide (role "公安机关" "按照" = some true) then some .permission else none
theorem rule_b9024af08017_11 (s : Bool) (role : String → String → Option Bool) :
    classify_b9024af08017_11 s role = some .permission ↔ s = true ∧ role "公安机关" "按照" = some true := by
  simp [classify_b9024af08017_11]
example : classify_b9024af08017_11 true (fun r act => some (r == "公安机关" && act == "按照")) = some .permission := by decide
example : classify_b9024af08017_11 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_b9024af08017_11 false (fun _ _ => some true) = none := by decide
example : classify_b9024af08017_11 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
