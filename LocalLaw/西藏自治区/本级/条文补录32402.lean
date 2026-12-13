import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十三条（节选）　社会团体应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_0d8d622ac03a_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d8d622ac03a_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d8d622ac03a_13 :=
  if scope && decide (role "社会团体" "结合" = some true) then some .obligation else none
theorem rule_0d8d622ac03a_13 (s : Bool) (role : String → String → Option Bool) :
    classify_0d8d622ac03a_13 s role = some .obligation ↔ s = true ∧ role "社会团体" "结合" = some true := by
  simp [classify_0d8d622ac03a_13]
example : classify_0d8d622ac03a_13 true (fun r act => some (r == "社会团体" && act == "结合")) = some .obligation := by decide
example : classify_0d8d622ac03a_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0d8d622ac03a_13 false (fun _ _ => some true) = none := by decide
example : classify_0d8d622ac03a_13 true (fun _ _ => none) = none := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十六条（节选）　相关部门应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_80f33d97f99c_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_80f33d97f99c_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_80f33d97f99c_26 :=
  if scope && decide (role "相关部门" "建立" = some true) then some .obligation else none
theorem rule_80f33d97f99c_26 (s : Bool) (role : String → String → Option Bool) :
    classify_80f33d97f99c_26 s role = some .obligation ↔ s = true ∧ role "相关部门" "建立" = some true := by
  simp [classify_80f33d97f99c_26]
example : classify_80f33d97f99c_26 true (fun r act => some (r == "相关部门" && act == "建立")) = some .obligation := by decide
example : classify_80f33d97f99c_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_80f33d97f99c_26 false (fun _ _ => some true) = none := by decide
example : classify_80f33d97f99c_26 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
