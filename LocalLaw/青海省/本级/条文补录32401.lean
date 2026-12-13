import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十八条（节选）　经营者应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_00325e101a4f_28 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_00325e101a4f_28 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_00325e101a4f_28 :=
  if scope && decide (role "经营者" "按照规定" = some true) then some .obligation else none
theorem rule_00325e101a4f_28 (s : Bool) (role : String → String → Option Bool) :
    classify_00325e101a4f_28 s role = some .obligation ↔ s = true ∧ role "经营者" "按照规定" = some true := by
  simp [classify_00325e101a4f_28]
example : classify_00325e101a4f_28 true (fun r act => some (r == "经营者" && act == "按照规定")) = some .obligation := by decide
example : classify_00325e101a4f_28 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_00325e101a4f_28 false (fun _ _ => some true) = none := by decide
example : classify_00325e101a4f_28 true (fun _ _ => none) = none := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十条（节选）　有关部门应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_68c14068fbf3_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_68c14068fbf3_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_68c14068fbf3_20 :=
  if scope && decide (role "有关部门" "予以" = some true) then some .obligation else none
theorem rule_68c14068fbf3_20 (s : Bool) (role : String → String → Option Bool) :
    classify_68c14068fbf3_20 s role = some .obligation ↔ s = true ∧ role "有关部门" "予以" = some true := by
  simp [classify_68c14068fbf3_20]
example : classify_68c14068fbf3_20 true (fun r act => some (r == "有关部门" && act == "予以")) = some .obligation := by decide
example : classify_68c14068fbf3_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_68c14068fbf3_20 false (fun _ _ => some true) = none := by decide
example : classify_68c14068fbf3_20 true (fun _ _ => none) = none := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十五条（节选）　施工单位应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_32250ed8d37c_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_32250ed8d37c_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_32250ed8d37c_15 :=
  if scope && decide (role "施工单位" "按照规定" = some true) then some .obligation else none
theorem rule_32250ed8d37c_15 (s : Bool) (role : String → String → Option Bool) :
    classify_32250ed8d37c_15 s role = some .obligation ↔ s = true ∧ role "施工单位" "按照规定" = some true := by
  simp [classify_32250ed8d37c_15]
example : classify_32250ed8d37c_15 true (fun r act => some (r == "施工单位" && act == "按照规定")) = some .obligation := by decide
example : classify_32250ed8d37c_15 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_32250ed8d37c_15 false (fun _ _ => some true) = none := by decide
example : classify_32250ed8d37c_15 true (fun _ _ => none) = none := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十三条（节选）　县级人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_58cc30052bb3_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_58cc30052bb3_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_58cc30052bb3_13 :=
  if scope && decide (role "县级人民政府" "加强" = some true) then some .obligation else none
theorem rule_58cc30052bb3_13 (s : Bool) (role : String → String → Option Bool) :
    classify_58cc30052bb3_13 s role = some .obligation ↔ s = true ∧ role "县级人民政府" "加强" = some true := by
  simp [classify_58cc30052bb3_13]
example : classify_58cc30052bb3_13 true (fun r act => some (r == "县级人民政府" && act == "加强")) = some .obligation := by decide
example : classify_58cc30052bb3_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_58cc30052bb3_13 false (fun _ _ => some true) = none := by decide
example : classify_58cc30052bb3_13 true (fun _ _ => none) = none := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十七条（节选）　个人应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_58cc30052bb3_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_58cc30052bb3_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_58cc30052bb3_27 :=
  if scope && decide (role "个人" "予以" = some true) then some .obligation else none
theorem rule_58cc30052bb3_27 (s : Bool) (role : String → String → Option Bool) :
    classify_58cc30052bb3_27 s role = some .obligation ↔ s = true ∧ role "个人" "予以" = some true := by
  simp [classify_58cc30052bb3_27]
example : classify_58cc30052bb3_27 true (fun r act => some (r == "个人" && act == "予以")) = some .obligation := by decide
example : classify_58cc30052bb3_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_58cc30052bb3_27 false (fun _ _ => some true) = none := by decide
example : classify_58cc30052bb3_27 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
