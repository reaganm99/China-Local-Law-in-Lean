import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十九条（节选）　生产者应当及时
条文主体的义务与禁止类型
-/
inductive LocalMode_c543ab12af9d_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c543ab12af9d_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c543ab12af9d_29 :=
  if scope && decide (role "生产者" "及时" = some true) then some .obligation else none
theorem rule_c543ab12af9d_29 (s : Bool) (role : String → String → Option Bool) :
    classify_c543ab12af9d_29 s role = some .obligation ↔ s = true ∧ role "生产者" "及时" = some true := by
  simp [classify_c543ab12af9d_29]
example : classify_c543ab12af9d_29 true (fun r act => some (r == "生产者" && act == "及时")) = some .obligation := by decide
example : classify_c543ab12af9d_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c543ab12af9d_29 false (fun _ _ => some true) = none := by decide
example : classify_c543ab12af9d_29 true (fun _ _ => none) = none := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十七条（节选）　县级人民政府应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_9375f55d4569_37 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9375f55d4569_37 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9375f55d4569_37 :=
  if scope && decide (role "县级人民政府" "按照" = some true) then some .obligation else none
theorem rule_9375f55d4569_37 (s : Bool) (role : String → String → Option Bool) :
    classify_9375f55d4569_37 s role = some .obligation ↔ s = true ∧ role "县级人民政府" "按照" = some true := by
  simp [classify_9375f55d4569_37]
example : classify_9375f55d4569_37 true (fun r act => some (r == "县级人民政府" && act == "按照")) = some .obligation := by decide
example : classify_9375f55d4569_37 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9375f55d4569_37 false (fun _ _ => some true) = none := by decide
example : classify_9375f55d4569_37 true (fun _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十四条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_fdfd2162f3a1_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fdfd2162f3a1_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fdfd2162f3a1_14 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_fdfd2162f3a1_14 (s : Bool) (role : String → String → Option Bool) :
    classify_fdfd2162f3a1_14 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_fdfd2162f3a1_14]
example : classify_fdfd2162f3a1_14 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_fdfd2162f3a1_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fdfd2162f3a1_14 false (fun _ _ => some true) = none := by decide
example : classify_fdfd2162f3a1_14 true (fun _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十四条（节选）　单位应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_fdfd2162f3a1_24 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fdfd2162f3a1_24 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fdfd2162f3a1_24 :=
  if scope && decide (role "单位" "协助" = some true) then some .obligation else none
theorem rule_fdfd2162f3a1_24 (s : Bool) (role : String → String → Option Bool) :
    classify_fdfd2162f3a1_24 s role = some .obligation ↔ s = true ∧ role "单位" "协助" = some true := by
  simp [classify_fdfd2162f3a1_24]
example : classify_fdfd2162f3a1_24 true (fun r act => some (r == "单位" && act == "协助")) = some .obligation := by decide
example : classify_fdfd2162f3a1_24 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fdfd2162f3a1_24 false (fun _ _ => some true) = none := by decide
example : classify_fdfd2162f3a1_24 true (fun _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十九条（节选）　机关应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_34a2ba448c9c_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_34a2ba448c9c_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_34a2ba448c9c_29 :=
  if scope && decide (role "机关" "根据" = some true) then some .obligation else none
theorem rule_34a2ba448c9c_29 (s : Bool) (role : String → String → Option Bool) :
    classify_34a2ba448c9c_29 s role = some .obligation ↔ s = true ∧ role "机关" "根据" = some true := by
  simp [classify_34a2ba448c9c_29]
example : classify_34a2ba448c9c_29 true (fun r act => some (r == "机关" && act == "根据")) = some .obligation := by decide
example : classify_34a2ba448c9c_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_34a2ba448c9c_29 false (fun _ _ => some true) = none := by decide
example : classify_34a2ba448c9c_29 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
