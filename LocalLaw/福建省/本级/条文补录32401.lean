import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十二条（节选）　有关部门应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_ef0f175013c2_32 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_ef0f175013c2_32 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_ef0f175013c2_32 :=
  if scope && decide (role "有关部门" "依法" = some true) then some .obligation else none
theorem rule_ef0f175013c2_32 (s : Bool) (role : String → String → Option Bool) :
    classify_ef0f175013c2_32 s role = some .obligation ↔ s = true ∧ role "有关部门" "依法" = some true := by
  simp [classify_ef0f175013c2_32]
example : classify_ef0f175013c2_32 true (fun r act => some (r == "有关部门" && act == "依法")) = some .obligation := by decide
example : classify_ef0f175013c2_32 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_ef0f175013c2_32 false (fun _ _ => some true) = none := by decide
example : classify_ef0f175013c2_32 true (fun _ _ => none) = none := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十九条（节选）　机关应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_d3a595e3c30e_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d3a595e3c30e_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d3a595e3c30e_29 :=
  if scope && decide (role "机关" "根据" = some true) then some .obligation else none
theorem rule_d3a595e3c30e_29 (s : Bool) (role : String → String → Option Bool) :
    classify_d3a595e3c30e_29 s role = some .obligation ↔ s = true ∧ role "机关" "根据" = some true := by
  simp [classify_d3a595e3c30e_29]
example : classify_d3a595e3c30e_29 true (fun r act => some (r == "机关" && act == "根据")) = some .obligation := by decide
example : classify_d3a595e3c30e_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d3a595e3c30e_29 false (fun _ _ => some true) = none := by decide
example : classify_d3a595e3c30e_29 true (fun _ _ => none) = none := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第八条（节选）　机关应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_05f9d2d1a38a_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_05f9d2d1a38a_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_05f9d2d1a38a_8 :=
  if scope && decide (role "机关" "按照" = some true) then some .obligation else none
theorem rule_05f9d2d1a38a_8 (s : Bool) (role : String → String → Option Bool) :
    classify_05f9d2d1a38a_8 s role = some .obligation ↔ s = true ∧ role "机关" "按照" = some true := by
  simp [classify_05f9d2d1a38a_8]
example : classify_05f9d2d1a38a_8 true (fun r act => some (r == "机关" && act == "按照")) = some .obligation := by decide
example : classify_05f9d2d1a38a_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_05f9d2d1a38a_8 false (fun _ _ => some true) = none := by decide
example : classify_05f9d2d1a38a_8 true (fun _ _ => none) = none := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十九条（节选）　高等学校应当设置
条文主体的义务与禁止类型
-/
inductive LocalMode_05f9d2d1a38a_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_05f9d2d1a38a_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_05f9d2d1a38a_19 :=
  if scope && decide (role "高等学校" "设置" = some true) then some .obligation else none
theorem rule_05f9d2d1a38a_19 (s : Bool) (role : String → String → Option Bool) :
    classify_05f9d2d1a38a_19 s role = some .obligation ↔ s = true ∧ role "高等学校" "设置" = some true := by
  simp [classify_05f9d2d1a38a_19]
example : classify_05f9d2d1a38a_19 true (fun r act => some (r == "高等学校" && act == "设置")) = some .obligation := by decide
example : classify_05f9d2d1a38a_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_05f9d2d1a38a_19 false (fun _ _ => some true) = none := by decide
example : classify_05f9d2d1a38a_19 true (fun _ _ => none) = none := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十七条（节选）　管理单位应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_9a3a72d2880f_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9a3a72d2880f_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9a3a72d2880f_27 :=
  if scope && decide (role "管理单位" "建立健全" = some true) then some .obligation else none
theorem rule_9a3a72d2880f_27 (s : Bool) (role : String → String → Option Bool) :
    classify_9a3a72d2880f_27 s role = some .obligation ↔ s = true ∧ role "管理单位" "建立健全" = some true := by
  simp [classify_9a3a72d2880f_27]
example : classify_9a3a72d2880f_27 true (fun r act => some (r == "管理单位" && act == "建立健全")) = some .obligation := by decide
example : classify_9a3a72d2880f_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9a3a72d2880f_27 false (fun _ _ => some true) = none := by decide
example : classify_9a3a72d2880f_27 true (fun _ _ => none) = none := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十二条（节选）　领导机构应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_9a3a72d2880f_42 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9a3a72d2880f_42 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9a3a72d2880f_42 :=
  if scope && decide (role "领导机构" "加强" = some true) then some .obligation else none
theorem rule_9a3a72d2880f_42 (s : Bool) (role : String → String → Option Bool) :
    classify_9a3a72d2880f_42 s role = some .obligation ↔ s = true ∧ role "领导机构" "加强" = some true := by
  simp [classify_9a3a72d2880f_42]
example : classify_9a3a72d2880f_42 true (fun r act => some (r == "领导机构" && act == "加强")) = some .obligation := by decide
example : classify_9a3a72d2880f_42 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9a3a72d2880f_42 false (fun _ _ => some true) = none := by decide
example : classify_9a3a72d2880f_42 true (fun _ _ => none) = none := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第四十四条（节选）　其所在单位应当提供
条文主体的义务与禁止类型
-/
inductive LocalMode_cdf282c000bd_44 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_cdf282c000bd_44 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_cdf282c000bd_44 :=
  if scope && decide (role "其所在单位" "提供" = some true) then some .obligation else none
theorem rule_cdf282c000bd_44 (s : Bool) (role : String → String → Option Bool) :
    classify_cdf282c000bd_44 s role = some .obligation ↔ s = true ∧ role "其所在单位" "提供" = some true := by
  simp [classify_cdf282c000bd_44]
example : classify_cdf282c000bd_44 true (fun r act => some (r == "其所在单位" && act == "提供")) = some .obligation := by decide
example : classify_cdf282c000bd_44 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_cdf282c000bd_44 false (fun _ _ => some true) = none := by decide
example : classify_cdf282c000bd_44 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
