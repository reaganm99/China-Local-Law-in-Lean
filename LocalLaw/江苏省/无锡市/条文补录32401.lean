import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六十条（节选）　建设单位应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_baea46f1855e_60 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_baea46f1855e_60 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_baea46f1855e_60 :=
  if scope && decide (role "建设单位" "按照规定" = some true) then some .obligation else none
theorem rule_baea46f1855e_60 (s : Bool) (role : String → String → Option Bool) :
    classify_baea46f1855e_60 s role = some .obligation ↔ s = true ∧ role "建设单位" "按照规定" = some true := by
  simp [classify_baea46f1855e_60]
example : classify_baea46f1855e_60 true (fun r act => some (r == "建设单位" && act == "按照规定")) = some .obligation := by decide
example : classify_baea46f1855e_60 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_baea46f1855e_60 false (fun _ _ => some true) = none := by decide
example : classify_baea46f1855e_60 true (fun _ _ => none) = none := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十七条（节选）　物业服务人应当配合
条文主体的义务与禁止类型
-/
inductive LocalMode_4034f05c8b82_57 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4034f05c8b82_57 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4034f05c8b82_57 :=
  if scope && decide (role "物业服务人" "配合" = some true) then some .obligation else none
theorem rule_4034f05c8b82_57 (s : Bool) (role : String → String → Option Bool) :
    classify_4034f05c8b82_57 s role = some .obligation ↔ s = true ∧ role "物业服务人" "配合" = some true := by
  simp [classify_4034f05c8b82_57]
example : classify_4034f05c8b82_57 true (fun r act => some (r == "物业服务人" && act == "配合")) = some .obligation := by decide
example : classify_4034f05c8b82_57 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4034f05c8b82_57 false (fun _ _ => some true) = none := by decide
example : classify_4034f05c8b82_57 true (fun _ _ => none) = none := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十七条（节选）　区人民政府应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_0ff0fc08b1af_57 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0ff0fc08b1af_57 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0ff0fc08b1af_57 :=
  if scope && decide (role "区人民政府" "结合" = some true) then some .obligation else none
theorem rule_0ff0fc08b1af_57 (s : Bool) (role : String → String → Option Bool) :
    classify_0ff0fc08b1af_57 s role = some .obligation ↔ s = true ∧ role "区人民政府" "结合" = some true := by
  simp [classify_0ff0fc08b1af_57]
example : classify_0ff0fc08b1af_57 true (fun r act => some (r == "区人民政府" && act == "结合")) = some .obligation := by decide
example : classify_0ff0fc08b1af_57 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0ff0fc08b1af_57 false (fun _ _ => some true) = none := by decide
example : classify_0ff0fc08b1af_57 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
