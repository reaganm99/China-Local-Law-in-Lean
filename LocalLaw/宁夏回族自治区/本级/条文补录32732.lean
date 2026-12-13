import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第五条（节选）　主席团应当维护
条文主体的义务与禁止类型
-/
inductive LocalMode_2cc02d9c2927_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2cc02d9c2927_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2cc02d9c2927_5 :=
  if scope && decide (role "主席团" "维护" = some true) then some .obligation else none
theorem rule_2cc02d9c2927_5 (s : Bool) (role : String → String → Option Bool) :
    classify_2cc02d9c2927_5 s role = some .obligation ↔ s = true ∧ role "主席团" "维护" = some true := by
  simp [classify_2cc02d9c2927_5]
example : classify_2cc02d9c2927_5 true (fun r act => some (r == "主席团" && act == "维护")) = some .obligation := by decide
example : classify_2cc02d9c2927_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2cc02d9c2927_5 false (fun _ _ => some true) = none := by decide
example : classify_2cc02d9c2927_5 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十六条（节选）　机关应当立即
条文主体的义务与禁止类型
-/
inductive LocalMode_2cc02d9c2927_36 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2cc02d9c2927_36 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2cc02d9c2927_36 :=
  if scope && decide (role "机关" "立即" = some true) then some .obligation else none
theorem rule_2cc02d9c2927_36 (s : Bool) (role : String → String → Option Bool) :
    classify_2cc02d9c2927_36 s role = some .obligation ↔ s = true ∧ role "机关" "立即" = some true := by
  simp [classify_2cc02d9c2927_36]
example : classify_2cc02d9c2927_36 true (fun r act => some (r == "机关" && act == "立即")) = some .obligation := by decide
example : classify_2cc02d9c2927_36 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2cc02d9c2927_36 false (fun _ _ => some true) = none := by decide
example : classify_2cc02d9c2927_36 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五条（节选）　常务委员会应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_0d2d23e4876d_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_5 :=
  if scope && decide (role "常务委员会" "加强" = some true) then some .obligation else none
theorem rule_0d2d23e4876d_5 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_5 s role = some .obligation ↔ s = true ∧ role "常务委员会" "加强" = some true := by
  simp [classify_0d2d23e4876d_5]
example : classify_0d2d23e4876d_5 true (fun r act => some (r == "常务委员会" && act == "加强")) = some .obligation := by decide
example : classify_0d2d23e4876d_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0d2d23e4876d_5 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_5 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十六条（节选）　工作机构应当听取
条文主体的义务与禁止类型
-/
inductive LocalMode_0d2d23e4876d_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_26 :=
  if scope && decide (role "工作机构" "听取" = some true) then some .obligation else none
theorem rule_0d2d23e4876d_26 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_26 s role = some .obligation ↔ s = true ∧ role "工作机构" "听取" = some true := by
  simp [classify_0d2d23e4876d_26]
example : classify_0d2d23e4876d_26 true (fun r act => some (r == "工作机构" && act == "听取")) = some .obligation := by decide
example : classify_0d2d23e4876d_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0d2d23e4876d_26 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_26 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十条（节选）　人民代表大会常务委员会应当设立
条文主体的义务与禁止类型
-/
inductive LocalMode_0d2d23e4876d_40 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0d2d23e4876d_40 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0d2d23e4876d_40 :=
  if scope && decide (role "人民代表大会常务委员会" "设立" = some true) then some .obligation else none
theorem rule_0d2d23e4876d_40 (s : Bool) (role : String → String → Option Bool) :
    classify_0d2d23e4876d_40 s role = some .obligation ↔ s = true ∧ role "人民代表大会常务委员会" "设立" = some true := by
  simp [classify_0d2d23e4876d_40]
example : classify_0d2d23e4876d_40 true (fun r act => some (r == "人民代表大会常务委员会" && act == "设立")) = some .obligation := by decide
example : classify_0d2d23e4876d_40 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0d2d23e4876d_40 false (fun _ _ => some true) = none := by decide
example : classify_0d2d23e4876d_40 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第五条（节选）　县级以上人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_5 :=
  if scope && decide (role "县级以上人民政府" "加强" = some true) then some .obligation else none
theorem rule_fe6b5380da82_5 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_5 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加强" = some true := by
  simp [classify_fe6b5380da82_5]
example : classify_fe6b5380da82_5 true (fun r act => some (r == "县级以上人民政府" && act == "加强")) = some .obligation := by decide
example : classify_fe6b5380da82_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_5 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_5 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第六条（节选）　县级以上人民政府应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_6 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_6 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_6 :=
  if scope && decide (role "县级以上人民政府" "建立" = some true) then some .obligation else none
theorem rule_fe6b5380da82_6 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_6 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立" = some true := by
  simp [classify_fe6b5380da82_6]
example : classify_fe6b5380da82_6 true (fun r act => some (r == "县级以上人民政府" && act == "建立")) = some .obligation := by decide
example : classify_fe6b5380da82_6 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_6 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_6 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第七条（节选）　县级以上人民政府应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_7 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_7 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_7 :=
  if scope && decide (role "县级以上人民政府" "建立健全" = some true) then some .obligation else none
theorem rule_fe6b5380da82_7 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_7 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立健全" = some true := by
  simp [classify_fe6b5380da82_7]
example : classify_fe6b5380da82_7 true (fun r act => some (r == "县级以上人民政府" && act == "建立健全")) = some .obligation := by decide
example : classify_fe6b5380da82_7 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_7 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_7 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第八条（节选）　县级以上人民政府应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_8 :=
  if scope && decide (role "县级以上人民政府" "建立" = some true) then some .obligation else none
theorem rule_fe6b5380da82_8 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_8 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立" = some true := by
  simp [classify_fe6b5380da82_8]
example : classify_fe6b5380da82_8 true (fun r act => some (r == "县级以上人民政府" && act == "建立")) = some .obligation := by decide
example : classify_fe6b5380da82_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_8 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_8 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第九条（节选）　县级以上人民政府应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_9 :=
  if scope && decide (role "县级以上人民政府" "建立" = some true) then some .obligation else none
theorem rule_fe6b5380da82_9 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_9 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立" = some true := by
  simp [classify_fe6b5380da82_9]
example : classify_fe6b5380da82_9 true (fun r act => some (r == "县级以上人民政府" && act == "建立")) = some .obligation := by decide
example : classify_fe6b5380da82_9 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_9 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_9 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十条（节选）　县级以上人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_10 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_10 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_10 :=
  if scope && decide (role "县级以上人民政府" "加强" = some true) then some .obligation else none
theorem rule_fe6b5380da82_10 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_10 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加强" = some true := by
  simp [classify_fe6b5380da82_10]
example : classify_fe6b5380da82_10 true (fun r act => some (r == "县级以上人民政府" && act == "加强")) = some .obligation := by decide
example : classify_fe6b5380da82_10 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_10 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_10 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十一条（节选）　县级以上人民政府应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_11 :=
  if scope && decide (role "县级以上人民政府" "建立健全" = some true) then some .obligation else none
theorem rule_fe6b5380da82_11 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_11 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立健全" = some true := by
  simp [classify_fe6b5380da82_11]
example : classify_fe6b5380da82_11 true (fun r act => some (r == "县级以上人民政府" && act == "建立健全")) = some .obligation := by decide
example : classify_fe6b5380da82_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_11 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_11 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十二条（节选）　各级各类学校应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_12 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_12 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_12 :=
  if scope && decide (role "各级各类学校" "按照" = some true) then some .obligation else none
theorem rule_fe6b5380da82_12 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_12 s role = some .obligation ↔ s = true ∧ role "各级各类学校" "按照" = some true := by
  simp [classify_fe6b5380da82_12]
example : classify_fe6b5380da82_12 true (fun r act => some (r == "各级各类学校" && act == "按照")) = some .obligation := by decide
example : classify_fe6b5380da82_12 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_12 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_12 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十三条（节选）　自治区人民政府应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_13 :=
  if scope && decide (role "自治区人民政府" "根据" = some true) then some .obligation else none
theorem rule_fe6b5380da82_13 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_13 s role = some .obligation ↔ s = true ∧ role "自治区人民政府" "根据" = some true := by
  simp [classify_fe6b5380da82_13]
example : classify_fe6b5380da82_13 true (fun r act => some (r == "自治区人民政府" && act == "根据")) = some .obligation := by decide
example : classify_fe6b5380da82_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_13 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_13 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十四条（节选）　县级以上人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_14 :=
  if scope && decide (role "县级以上人民政府" "加强" = some true) then some .obligation else none
theorem rule_fe6b5380da82_14 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_14 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加强" = some true := by
  simp [classify_fe6b5380da82_14]
example : classify_fe6b5380da82_14 true (fun r act => some (r == "县级以上人民政府" && act == "加强")) = some .obligation := by decide
example : classify_fe6b5380da82_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_14 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_14 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十二条（节选）　县级以上人民政府应当落实
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_22 :=
  if scope && decide (role "县级以上人民政府" "落实" = some true) then some .obligation else none
theorem rule_fe6b5380da82_22 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_22 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "落实" = some true := by
  simp [classify_fe6b5380da82_22]
example : classify_fe6b5380da82_22 true (fun r act => some (r == "县级以上人民政府" && act == "落实")) = some .obligation := by decide
example : classify_fe6b5380da82_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_22 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_22 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十四条（节选）　县级以上人民政府应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_fe6b5380da82_34 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fe6b5380da82_34 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fe6b5380da82_34 :=
  if scope && decide (role "县级以上人民政府" "建立健全" = some true) then some .obligation else none
theorem rule_fe6b5380da82_34 (s : Bool) (role : String → String → Option Bool) :
    classify_fe6b5380da82_34 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立健全" = some true := by
  simp [classify_fe6b5380da82_34]
example : classify_fe6b5380da82_34 true (fun r act => some (r == "县级以上人民政府" && act == "建立健全")) = some .obligation := by decide
example : classify_fe6b5380da82_34 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fe6b5380da82_34 false (fun _ _ => some true) = none := by decide
example : classify_fe6b5380da82_34 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第五条（节选）　街道办事处应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_5 :=
  if scope && decide (role "街道办事处" "协助" = some true) then some .obligation else none
theorem rule_0397479e945d_5 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_5 s role = some .obligation ↔ s = true ∧ role "街道办事处" "协助" = some true := by
  simp [classify_0397479e945d_5]
example : classify_0397479e945d_5 true (fun r act => some (r == "街道办事处" && act == "协助")) = some .obligation := by decide
example : classify_0397479e945d_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_5 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_5 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第七条（节选）　个人不得擅自
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_7 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_7 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_7 :=
  if scope && decide (role "个人" "擅自" = some true) then some .prohibition else none
theorem rule_0397479e945d_7 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_7 s role = some .prohibition ↔ s = true ∧ role "个人" "擅自" = some true := by
  simp [classify_0397479e945d_7]
example : classify_0397479e945d_7 true (fun r act => some (r == "个人" && act == "擅自")) = some .prohibition := by decide
example : classify_0397479e945d_7 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_7 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_7 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十五条（节选）　主管部门应当通知
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_15 :=
  if scope && decide (role "主管部门" "通知" = some true) then some .obligation else none
theorem rule_0397479e945d_15 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_15 s role = some .obligation ↔ s = true ∧ role "主管部门" "通知" = some true := by
  simp [classify_0397479e945d_15]
example : classify_0397479e945d_15 true (fun r act => some (r == "主管部门" && act == "通知")) = some .obligation := by decide
example : classify_0397479e945d_15 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_15 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_15 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十二条（节选）　主管部门应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_22 :=
  if scope && decide (role "主管部门" "根据" = some true) then some .obligation else none
theorem rule_0397479e945d_22 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_22 s role = some .obligation ↔ s = true ∧ role "主管部门" "根据" = some true := by
  simp [classify_0397479e945d_22]
example : classify_0397479e945d_22 true (fun r act => some (r == "主管部门" && act == "根据")) = some .obligation := by decide
example : classify_0397479e945d_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_22 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_22 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十三条（节选）　主管部门应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_23 :=
  if scope && decide (role "主管部门" "建立健全" = some true) then some .obligation else none
theorem rule_0397479e945d_23 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_23 s role = some .obligation ↔ s = true ∧ role "主管部门" "建立健全" = some true := by
  simp [classify_0397479e945d_23]
example : classify_0397479e945d_23 true (fun r act => some (r == "主管部门" && act == "建立健全")) = some .obligation := by decide
example : classify_0397479e945d_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_23 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_23 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十四条（节选）　主管部门应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_24 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_24 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_24 :=
  if scope && decide (role "主管部门" "加强" = some true) then some .obligation else none
theorem rule_0397479e945d_24 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_24 s role = some .obligation ↔ s = true ∧ role "主管部门" "加强" = some true := by
  simp [classify_0397479e945d_24]
example : classify_0397479e945d_24 true (fun r act => some (r == "主管部门" && act == "加强")) = some .obligation := by decide
example : classify_0397479e945d_24 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_24 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_24 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十三条（节选）　有关部门应当事先
条文主体的义务与禁止类型
-/
inductive LocalMode_0397479e945d_33 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0397479e945d_33 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0397479e945d_33 :=
  if scope && decide (role "有关部门" "事先" = some true) then some .obligation else none
theorem rule_0397479e945d_33 (s : Bool) (role : String → String → Option Bool) :
    classify_0397479e945d_33 s role = some .obligation ↔ s = true ∧ role "有关部门" "事先" = some true := by
  simp [classify_0397479e945d_33]
example : classify_0397479e945d_33 true (fun r act => some (r == "有关部门" && act == "事先")) = some .obligation := by decide
example : classify_0397479e945d_33 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0397479e945d_33 false (fun _ _ => some true) = none := by decide
example : classify_0397479e945d_33 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四条（节选）　县级以上人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_4 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_4 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_4 :=
  if scope && decide (role "县级以上人民政府" "加强" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_4 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_4 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加强" = some true := by
  simp [classify_19da1a6ddcf5_4]
example : classify_19da1a6ddcf5_4 true (fun r act => some (r == "县级以上人民政府" && act == "加强")) = some .obligation := by decide
example : classify_19da1a6ddcf5_4 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_4 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_4 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第六条（节选）　各级人民政府应当开展
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_6 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_6 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_6 :=
  if scope && decide (role "各级人民政府" "开展" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_6 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_6 s role = some .obligation ↔ s = true ∧ role "各级人民政府" "开展" = some true := by
  simp [classify_19da1a6ddcf5_6]
example : classify_19da1a6ddcf5_6 true (fun r act => some (r == "各级人民政府" && act == "开展")) = some .obligation := by decide
example : classify_19da1a6ddcf5_6 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_6 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_6 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十七条（节选）　县级以上人民政府应当加大
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_17 :=
  if scope && decide (role "县级以上人民政府" "加大" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_17 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_17 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加大" = some true := by
  simp [classify_19da1a6ddcf5_17]
example : classify_19da1a6ddcf5_17 true (fun r act => some (r == "县级以上人民政府" && act == "加大")) = some .obligation := by decide
example : classify_19da1a6ddcf5_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_17 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_17 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十三条（节选）　县级以上人民政府应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_23 :=
  if scope && decide (role "县级以上人民政府" "建立" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_23 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_23 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立" = some true := by
  simp [classify_19da1a6ddcf5_23]
example : classify_19da1a6ddcf5_23 true (fun r act => some (r == "县级以上人民政府" && act == "建立")) = some .obligation := by decide
example : classify_19da1a6ddcf5_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_23 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_23 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十六条（节选）　其他有关部门应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_26 :=
  if scope && decide (role "其他有关部门" "协助" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_26 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_26 s role = some .obligation ↔ s = true ∧ role "其他有关部门" "协助" = some true := by
  simp [classify_19da1a6ddcf5_26]
example : classify_19da1a6ddcf5_26 true (fun r act => some (r == "其他有关部门" && act == "协助")) = some .obligation := by decide
example : classify_19da1a6ddcf5_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_26 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_26 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十七条（节选）　县级以上人民政府应当推进
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_27 :=
  if scope && decide (role "县级以上人民政府" "推进" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_27 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_27 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "推进" = some true := by
  simp [classify_19da1a6ddcf5_27]
example : classify_19da1a6ddcf5_27 true (fun r act => some (r == "县级以上人民政府" && act == "推进")) = some .obligation := by decide
example : classify_19da1a6ddcf5_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_27 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_27 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十八条（节选）　经营者应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_28 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_28 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_28 :=
  if scope && decide (role "经营者" "依法" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_28 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_28 s role = some .obligation ↔ s = true ∧ role "经营者" "依法" = some true := by
  simp [classify_19da1a6ddcf5_28]
example : classify_19da1a6ddcf5_28 true (fun r act => some (r == "经营者" && act == "依法")) = some .obligation := by decide
example : classify_19da1a6ddcf5_28 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_28 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_28 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十五条（节选）　县级以上人民政府应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_35 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_35 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_35 :=
  if scope && decide (role "县级以上人民政府" "建立" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_35 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_35 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "建立" = some true := by
  simp [classify_19da1a6ddcf5_35]
example : classify_19da1a6ddcf5_35 true (fun r act => some (r == "县级以上人民政府" && act == "建立")) = some .obligation := by decide
example : classify_19da1a6ddcf5_35 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_35 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_35 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十六条（节选）　有关主管部门应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_36 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_36 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_36 :=
  if scope && decide (role "有关主管部门" "依法" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_36 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_36 s role = some .obligation ↔ s = true ∧ role "有关主管部门" "依法" = some true := by
  simp [classify_19da1a6ddcf5_36]
example : classify_19da1a6ddcf5_36 true (fun r act => some (r == "有关主管部门" && act == "依法")) = some .obligation := by decide
example : classify_19da1a6ddcf5_36 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_36 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_36 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十九条（节选）　经营者应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_19da1a6ddcf5_39 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_19da1a6ddcf5_39 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_19da1a6ddcf5_39 :=
  if scope && decide (role "经营者" "依法" = some true) then some .obligation else none
theorem rule_19da1a6ddcf5_39 (s : Bool) (role : String → String → Option Bool) :
    classify_19da1a6ddcf5_39 s role = some .obligation ↔ s = true ∧ role "经营者" "依法" = some true := by
  simp [classify_19da1a6ddcf5_39]
example : classify_19da1a6ddcf5_39 true (fun r act => some (r == "经营者" && act == "依法")) = some .obligation := by decide
example : classify_19da1a6ddcf5_39 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_19da1a6ddcf5_39 false (fun _ _ => some true) = none := by decide
example : classify_19da1a6ddcf5_39 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
