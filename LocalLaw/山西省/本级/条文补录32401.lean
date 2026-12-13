import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十一条（节选）　建设单位应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_ca579b765dad_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_ca579b765dad_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_ca579b765dad_11 :=
  if scope && decide (role "建设单位" "按照" = some true) then some .obligation else none
theorem rule_ca579b765dad_11 (s : Bool) (role : String → String → Option Bool) :
    classify_ca579b765dad_11 s role = some .obligation ↔ s = true ∧ role "建设单位" "按照" = some true := by
  simp [classify_ca579b765dad_11]
example : classify_ca579b765dad_11 true (fun r act => some (r == "建设单位" && act == "按照")) = some .obligation := by decide
example : classify_ca579b765dad_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_ca579b765dad_11 false (fun _ _ => some true) = none := by decide
example : classify_ca579b765dad_11 true (fun _ _ => none) = none := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十一条（节选）　管理单位应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_aa4864d0c08a_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_aa4864d0c08a_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_aa4864d0c08a_11 :=
  if scope && decide (role "管理单位" "根据" = some true) then some .obligation else none
theorem rule_aa4864d0c08a_11 (s : Bool) (role : String → String → Option Bool) :
    classify_aa4864d0c08a_11 s role = some .obligation ↔ s = true ∧ role "管理单位" "根据" = some true := by
  simp [classify_aa4864d0c08a_11]
example : classify_aa4864d0c08a_11 true (fun r act => some (r == "管理单位" && act == "根据")) = some .obligation := by decide
example : classify_aa4864d0c08a_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_aa4864d0c08a_11 false (fun _ _ => some true) = none := by decide
example : classify_aa4864d0c08a_11 true (fun _ _ => none) = none := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十六条（节选）　管理单位应当采取措施
条文主体的义务与禁止类型
-/
inductive LocalMode_aa4864d0c08a_16 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_aa4864d0c08a_16 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_aa4864d0c08a_16 :=
  if scope && decide (role "管理单位" "采取措施" = some true) then some .obligation else none
theorem rule_aa4864d0c08a_16 (s : Bool) (role : String → String → Option Bool) :
    classify_aa4864d0c08a_16 s role = some .obligation ↔ s = true ∧ role "管理单位" "采取措施" = some true := by
  simp [classify_aa4864d0c08a_16]
example : classify_aa4864d0c08a_16 true (fun r act => some (r == "管理单位" && act == "采取措施")) = some .obligation := by decide
example : classify_aa4864d0c08a_16 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_aa4864d0c08a_16 false (fun _ _ => some true) = none := by decide
example : classify_aa4864d0c08a_16 true (fun _ _ => none) = none := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十八条（节选）　工作人员应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_3a8f10ad27ae_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3a8f10ad27ae_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3a8f10ad27ae_18 :=
  if scope && decide (role "工作人员" "按照规定" = some true) then some .obligation else none
theorem rule_3a8f10ad27ae_18 (s : Bool) (role : String → String → Option Bool) :
    classify_3a8f10ad27ae_18 s role = some .obligation ↔ s = true ∧ role "工作人员" "按照规定" = some true := by
  simp [classify_3a8f10ad27ae_18]
example : classify_3a8f10ad27ae_18 true (fun r act => some (r == "工作人员" && act == "按照规定")) = some .obligation := by decide
example : classify_3a8f10ad27ae_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3a8f10ad27ae_18 false (fun _ _ => some true) = none := by decide
example : classify_3a8f10ad27ae_18 true (fun _ _ => none) = none := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十四条（节选）　有关部门应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_c3ed34ecc74f_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c3ed34ecc74f_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c3ed34ecc74f_14 :=
  if scope && decide (role "有关部门" "根据" = some true) then some .obligation else none
theorem rule_c3ed34ecc74f_14 (s : Bool) (role : String → String → Option Bool) :
    classify_c3ed34ecc74f_14 s role = some .obligation ↔ s = true ∧ role "有关部门" "根据" = some true := by
  simp [classify_c3ed34ecc74f_14]
example : classify_c3ed34ecc74f_14 true (fun r act => some (r == "有关部门" && act == "根据")) = some .obligation := by decide
example : classify_c3ed34ecc74f_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c3ed34ecc74f_14 false (fun _ _ => some true) = none := by decide
example : classify_c3ed34ecc74f_14 true (fun _ _ => none) = none := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十七条（节选）　管理单位应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_7d93b769f2d4_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_7d93b769f2d4_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_7d93b769f2d4_27 :=
  if scope && decide (role "管理单位" "依法" = some true) then some .obligation else none
theorem rule_7d93b769f2d4_27 (s : Bool) (role : String → String → Option Bool) :
    classify_7d93b769f2d4_27 s role = some .obligation ↔ s = true ∧ role "管理单位" "依法" = some true := by
  simp [classify_7d93b769f2d4_27]
example : classify_7d93b769f2d4_27 true (fun r act => some (r == "管理单位" && act == "依法")) = some .obligation := by decide
example : classify_7d93b769f2d4_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_7d93b769f2d4_27 false (fun _ _ => some true) = none := by decide
example : classify_7d93b769f2d4_27 true (fun _ _ => none) = none := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十五条（节选）　经营企业不得从事
条文主体的义务与禁止类型
-/
inductive LocalMode_4af4c06e380b_25 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4af4c06e380b_25 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4af4c06e380b_25 :=
  if scope && decide (role "经营企业" "从事" = some true) then some .prohibition else none
theorem rule_4af4c06e380b_25 (s : Bool) (role : String → String → Option Bool) :
    classify_4af4c06e380b_25 s role = some .prohibition ↔ s = true ∧ role "经营企业" "从事" = some true := by
  simp [classify_4af4c06e380b_25]
example : classify_4af4c06e380b_25 true (fun r act => some (r == "经营企业" && act == "从事")) = some .prohibition := by decide
example : classify_4af4c06e380b_25 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4af4c06e380b_25 false (fun _ _ => some true) = none := by decide
example : classify_4af4c06e380b_25 true (fun _ _ => none) = none := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十三条（节选）　个人应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_71629d58bdc4_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_71629d58bdc4_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_71629d58bdc4_23 :=
  if scope && decide (role "个人" "予以" = some true) then some .obligation else none
theorem rule_71629d58bdc4_23 (s : Bool) (role : String → String → Option Bool) :
    classify_71629d58bdc4_23 s role = some .obligation ↔ s = true ∧ role "个人" "予以" = some true := by
  simp [classify_71629d58bdc4_23]
example : classify_71629d58bdc4_23 true (fun r act => some (r == "个人" && act == "予以")) = some .obligation := by decide
example : classify_71629d58bdc4_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_71629d58bdc4_23 false (fun _ _ => some true) = none := by decide
example : classify_71629d58bdc4_23 true (fun _ _ => none) = none := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十一条（节选）　公安机关应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_71629d58bdc4_31 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_71629d58bdc4_31 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_71629d58bdc4_31 :=
  if scope && decide (role "公安机关" "依法" = some true) then some .obligation else none
theorem rule_71629d58bdc4_31 (s : Bool) (role : String → String → Option Bool) :
    classify_71629d58bdc4_31 s role = some .obligation ↔ s = true ∧ role "公安机关" "依法" = some true := by
  simp [classify_71629d58bdc4_31]
example : classify_71629d58bdc4_31 true (fun r act => some (r == "公安机关" && act == "依法")) = some .obligation := by decide
example : classify_71629d58bdc4_31 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_71629d58bdc4_31 false (fun _ _ => some true) = none := by decide
example : classify_71629d58bdc4_31 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
