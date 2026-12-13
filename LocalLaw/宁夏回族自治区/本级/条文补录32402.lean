import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第二十二条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_9d7d8f4f1e0e_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9d7d8f4f1e0e_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9d7d8f4f1e0e_22 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_9d7d8f4f1e0e_22 (s : Bool) (role : String → String → Option Bool) :
    classify_9d7d8f4f1e0e_22 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_9d7d8f4f1e0e_22]
example : classify_9d7d8f4f1e0e_22 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_9d7d8f4f1e0e_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9d7d8f4f1e0e_22 false (fun _ _ => some true) = none := by decide
example : classify_9d7d8f4f1e0e_22 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十三条（节选）　高等学校应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_d3b9d52bebc2_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d3b9d52bebc2_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d3b9d52bebc2_13 :=
  if scope && decide (role "高等学校" "加强" = some true) then some .obligation else none
theorem rule_d3b9d52bebc2_13 (s : Bool) (role : String → String → Option Bool) :
    classify_d3b9d52bebc2_13 s role = some .obligation ↔ s = true ∧ role "高等学校" "加强" = some true := by
  simp [classify_d3b9d52bebc2_13]
example : classify_d3b9d52bebc2_13 true (fun r act => some (r == "高等学校" && act == "加强")) = some .obligation := by decide
example : classify_d3b9d52bebc2_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d3b9d52bebc2_13 false (fun _ _ => some true) = none := by decide
example : classify_d3b9d52bebc2_13 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十九条（节选）　公民应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_7927c0488fde_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_7927c0488fde_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_7927c0488fde_29 :=
  if scope && decide (role "公民" "按照" = some true) then some .obligation else none
theorem rule_7927c0488fde_29 (s : Bool) (role : String → String → Option Bool) :
    classify_7927c0488fde_29 s role = some .obligation ↔ s = true ∧ role "公民" "按照" = some true := by
  simp [classify_7927c0488fde_29]
example : classify_7927c0488fde_29 true (fun r act => some (r == "公民" && act == "按照")) = some .obligation := by decide
example : classify_7927c0488fde_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_7927c0488fde_29 false (fun _ _ => some true) = none := by decide
example : classify_7927c0488fde_29 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十四条（节选）　有关单位应当组织
条文主体的义务与禁止类型
-/
inductive LocalMode_2e395d601de4_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2e395d601de4_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2e395d601de4_14 :=
  if scope && decide (role "有关单位" "组织" = some true) then some .obligation else none
theorem rule_2e395d601de4_14 (s : Bool) (role : String → String → Option Bool) :
    classify_2e395d601de4_14 s role = some .obligation ↔ s = true ∧ role "有关单位" "组织" = some true := by
  simp [classify_2e395d601de4_14]
example : classify_2e395d601de4_14 true (fun r act => some (r == "有关单位" && act == "组织")) = some .obligation := by decide
example : classify_2e395d601de4_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2e395d601de4_14 false (fun _ _ => some true) = none := by decide
example : classify_2e395d601de4_14 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十五条（节选）　使用单位应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_9eda0f7342eb_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9eda0f7342eb_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9eda0f7342eb_15 :=
  if scope && decide (role "使用单位" "根据" = some true) then some .obligation else none
theorem rule_9eda0f7342eb_15 (s : Bool) (role : String → String → Option Bool) :
    classify_9eda0f7342eb_15 s role = some .obligation ↔ s = true ∧ role "使用单位" "根据" = some true := by
  simp [classify_9eda0f7342eb_15]
example : classify_9eda0f7342eb_15 true (fun r act => some (r == "使用单位" && act == "根据")) = some .obligation := by decide
example : classify_9eda0f7342eb_15 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9eda0f7342eb_15 false (fun _ _ => some true) = none := by decide
example : classify_9eda0f7342eb_15 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第七条（节选）　公民应当依照
条文主体的义务与禁止类型
-/
inductive LocalMode_e7c441122edf_7 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e7c441122edf_7 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e7c441122edf_7 :=
  if scope && decide (role "公民" "依照" = some true) then some .obligation else none
theorem rule_e7c441122edf_7 (s : Bool) (role : String → String → Option Bool) :
    classify_e7c441122edf_7 s role = some .obligation ↔ s = true ∧ role "公民" "依照" = some true := by
  simp [classify_e7c441122edf_7]
example : classify_e7c441122edf_7 true (fun r act => some (r == "公民" && act == "依照")) = some .obligation := by decide
example : classify_e7c441122edf_7 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e7c441122edf_7 false (fun _ _ => some true) = none := by decide
example : classify_e7c441122edf_7 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
