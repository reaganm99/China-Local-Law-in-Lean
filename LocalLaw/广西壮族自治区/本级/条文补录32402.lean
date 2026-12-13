import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十五条（节选）　主管部门负责组织
条文主体的权限与职责类型
-/
inductive LocalMode_46bc5766f329_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_46bc5766f329_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_46bc5766f329_15 :=
  if scope && decide (role "主管部门" "组织" = some true) then some .assignedDuty else none
theorem rule_46bc5766f329_15 (s : Bool) (role : String → String → Option Bool) :
    classify_46bc5766f329_15 s role = some .assignedDuty ↔ s = true ∧ role "主管部门" "组织" = some true := by
  simp [classify_46bc5766f329_15]
example : classify_46bc5766f329_15 true (fun r act => some (r == "主管部门" && act == "组织")) = some .assignedDuty := by decide
example : classify_46bc5766f329_15 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_46bc5766f329_15 false (fun _ _ => some true) = none := by decide
example : classify_46bc5766f329_15 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十八条（节选）　建设单位可以提出
条文主体的权限与职责类型
-/
inductive LocalMode_46bc5766f329_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_46bc5766f329_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_46bc5766f329_18 :=
  if scope && decide (role "建设单位" "提出" = some true) then some .permission else none
theorem rule_46bc5766f329_18 (s : Bool) (role : String → String → Option Bool) :
    classify_46bc5766f329_18 s role = some .permission ↔ s = true ∧ role "建设单位" "提出" = some true := by
  simp [classify_46bc5766f329_18]
example : classify_46bc5766f329_18 true (fun r act => some (r == "建设单位" && act == "提出")) = some .permission := by decide
example : classify_46bc5766f329_18 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_46bc5766f329_18 false (fun _ _ => some true) = none := by decide
example : classify_46bc5766f329_18 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十三条（节选）　执法部门可以依法
条文主体的权限与职责类型
-/
inductive LocalMode_641e3d33b94c_53 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_641e3d33b94c_53 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_641e3d33b94c_53 :=
  if scope && decide (role "执法部门" "依法" = some true) then some .permission else none
theorem rule_641e3d33b94c_53 (s : Bool) (role : String → String → Option Bool) :
    classify_641e3d33b94c_53 s role = some .permission ↔ s = true ∧ role "执法部门" "依法" = some true := by
  simp [classify_641e3d33b94c_53]
example : classify_641e3d33b94c_53 true (fun r act => some (r == "执法部门" && act == "依法")) = some .permission := by decide
example : classify_641e3d33b94c_53 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_641e3d33b94c_53 false (fun _ _ => some true) = none := by decide
example : classify_641e3d33b94c_53 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
