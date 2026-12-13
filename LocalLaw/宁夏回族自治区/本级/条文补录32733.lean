import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第八条（节选）　主席团可以决定
条文主体的权限与职责类型
-/
inductive LocalMode_2cc02d9c2927_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2cc02d9c2927_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2cc02d9c2927_8 :=
  if scope && decide (role "主席团" "决定" = some true) then some .permission else none
theorem rule_2cc02d9c2927_8 (s : Bool) (role : String → String → Option Bool) :
    classify_2cc02d9c2927_8 s role = some .permission ↔ s = true ∧ role "主席团" "决定" = some true := by
  simp [classify_2cc02d9c2927_8]
example : classify_2cc02d9c2927_8 true (fun r act => some (r == "主席团" && act == "决定")) = some .permission := by decide
example : classify_2cc02d9c2927_8 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_2cc02d9c2927_8 false (fun _ _ => some true) = none := by decide
example : classify_2cc02d9c2927_8 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十一条（节选）　主任会议可以决定
条文主体的权限与职责类型
-/
inductive LocalMode_0d2d23e4876d_31 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_31 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_31 :=
  if scope && decide (role "主任会议" "决定" = some true) then some .permission else none
theorem rule_0d2d23e4876d_31 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_31 s role = some .permission ↔ s = true ∧ role "主任会议" "决定" = some true := by
  simp [classify_0d2d23e4876d_31]
example : classify_0d2d23e4876d_31 true (fun r act => some (r == "主任会议" && act == "决定")) = some .permission := by decide
example : classify_0d2d23e4876d_31 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_0d2d23e4876d_31 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_31 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十六条（节选）　人民代表大会常务委员会可以根据
条文主体的权限与职责类型
-/
inductive LocalMode_0d2d23e4876d_46 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_46 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_46 :=
  if scope && decide (role "人民代表大会常务委员会" "根据" = some true) then some .permission else none
theorem rule_0d2d23e4876d_46 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_46 s role = some .permission ↔ s = true ∧ role "人民代表大会常务委员会" "根据" = some true := by
  simp [classify_0d2d23e4876d_46]
example : classify_0d2d23e4876d_46 true (fun r act => some (r == "人民代表大会常务委员会" && act == "根据")) = some .permission := by decide
example : classify_0d2d23e4876d_46 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_0d2d23e4876d_46 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_46 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十三条（节选）　工作机构可以组织
条文主体的权限与职责类型
-/
inductive LocalMode_0d2d23e4876d_53 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_53 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_53 :=
  if scope && decide (role "工作机构" "组织" = some true) then some .permission else none
theorem rule_0d2d23e4876d_53 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_53 s role = some .permission ↔ s = true ∧ role "工作机构" "组织" = some true := by
  simp [classify_0d2d23e4876d_53]
example : classify_0d2d23e4876d_53 true (fun r act => some (r == "工作机构" && act == "组织")) = some .permission := by decide
example : classify_0d2d23e4876d_53 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_0d2d23e4876d_53 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_53 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十五条（节选）　县级以上人民政府负责组织实施
条文主体的权限与职责类型
-/
inductive LocalMode_19da1a6ddcf5_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_15 :=
  if scope && decide (role "县级以上人民政府" "组织实施" = some true) then some .assignedDuty else none
theorem rule_19da1a6ddcf5_15 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_15 s role = some .assignedDuty ↔ s = true ∧ role "县级以上人民政府" "组织实施" = some true := by
  simp [classify_19da1a6ddcf5_15]
example : classify_19da1a6ddcf5_15 true (fun r act => some (r == "县级以上人民政府" && act == "组织实施")) = some .assignedDuty := by decide
example : classify_19da1a6ddcf5_15 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_19da1a6ddcf5_15 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_15 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十二条（节选）　相关单位可以采取
条文主体的权限与职责类型
-/
inductive LocalMode_19da1a6ddcf5_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_22 :=
  if scope && decide (role "相关单位" "采取" = some true) then some .permission else none
theorem rule_19da1a6ddcf5_22 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_22 s role = some .permission ↔ s = true ∧ role "相关单位" "采取" = some true := by
  simp [classify_19da1a6ddcf5_22]
example : classify_19da1a6ddcf5_22 true (fun r act => some (r == "相关单位" && act == "采取")) = some .permission := by decide
example : classify_19da1a6ddcf5_22 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_19da1a6ddcf5_22 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_22 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
