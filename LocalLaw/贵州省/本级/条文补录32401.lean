import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十条（节选）　设计单位应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_847767d81c15_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_847767d81c15_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_847767d81c15_20 :=
  if scope && decide (role "设计单位" "结合" = some true) then some .obligation else none
theorem rule_847767d81c15_20 (s : Bool) (role : String → String → Option Bool) :
    classify_847767d81c15_20 s role = some .obligation ↔ s = true ∧ role "设计单位" "结合" = some true := by
  simp [classify_847767d81c15_20]
example : classify_847767d81c15_20 true (fun r act => some (r == "设计单位" && act == "结合")) = some .obligation := by decide
example : classify_847767d81c15_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_847767d81c15_20 false (fun _ _ => some true) = none := by decide
example : classify_847767d81c15_20 true (fun _ _ => none) = none := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第十八条（节选）　所在单位应当按照有关规定
条文主体的义务与禁止类型
-/
inductive LocalMode_73200ebca73d_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_73200ebca73d_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_73200ebca73d_18 :=
  if scope && decide (role "所在单位" "按照有关规定" = some true) then some .obligation else none
theorem rule_73200ebca73d_18 (s : Bool) (role : String → String → Option Bool) :
    classify_73200ebca73d_18 s role = some .obligation ↔ s = true ∧ role "所在单位" "按照有关规定" = some true := by
  simp [classify_73200ebca73d_18]
example : classify_73200ebca73d_18 true (fun r act => some (r == "所在单位" && act == "按照有关规定")) = some .obligation := by decide
example : classify_73200ebca73d_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_73200ebca73d_18 false (fun _ _ => some true) = none := by decide
example : classify_73200ebca73d_18 true (fun _ _ => none) = none := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十四条（节选）　教育机构应当设置
条文主体的义务与禁止类型
-/
inductive LocalMode_1cba9b5b6430_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1cba9b5b6430_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1cba9b5b6430_14 :=
  if scope && decide (role "教育机构" "设置" = some true) then some .obligation else none
theorem rule_1cba9b5b6430_14 (s : Bool) (role : String → String → Option Bool) :
    classify_1cba9b5b6430_14 s role = some .obligation ↔ s = true ∧ role "教育机构" "设置" = some true := by
  simp [classify_1cba9b5b6430_14]
example : classify_1cba9b5b6430_14 true (fun r act => some (r == "教育机构" && act == "设置")) = some .obligation := by decide
example : classify_1cba9b5b6430_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1cba9b5b6430_14 false (fun _ _ => some true) = none := by decide
example : classify_1cba9b5b6430_14 true (fun _ _ => none) = none := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第二十一条（节选）　各级各类学校应当配备
条文主体的义务与禁止类型
-/
inductive LocalMode_1cba9b5b6430_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1cba9b5b6430_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1cba9b5b6430_21 :=
  if scope && decide (role "各级各类学校" "配备" = some true) then some .obligation else none
theorem rule_1cba9b5b6430_21 (s : Bool) (role : String → String → Option Bool) :
    classify_1cba9b5b6430_21 s role = some .obligation ↔ s = true ∧ role "各级各类学校" "配备" = some true := by
  simp [classify_1cba9b5b6430_21]
example : classify_1cba9b5b6430_21 true (fun r act => some (r == "各级各类学校" && act == "配备")) = some .obligation := by decide
example : classify_1cba9b5b6430_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1cba9b5b6430_21 false (fun _ _ => some true) = none := by decide
example : classify_1cba9b5b6430_21 true (fun _ _ => none) = none := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第八条（节选）　领导机构应当履行
条文主体的义务与禁止类型
-/
inductive LocalMode_c6be35123998_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c6be35123998_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c6be35123998_8 :=
  if scope && decide (role "领导机构" "履行" = some true) then some .obligation else none
theorem rule_c6be35123998_8 (s : Bool) (role : String → String → Option Bool) :
    classify_c6be35123998_8 s role = some .obligation ↔ s = true ∧ role "领导机构" "履行" = some true := by
  simp [classify_c6be35123998_8]
example : classify_c6be35123998_8 true (fun r act => some (r == "领导机构" && act == "履行")) = some .obligation := by decide
example : classify_c6be35123998_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c6be35123998_8 false (fun _ _ => some true) = none := by decide
example : classify_c6be35123998_8 true (fun _ _ => none) = none := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十条（节选）　公安机关应当履行
条文主体的义务与禁止类型
-/
inductive LocalMode_c6be35123998_10 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c6be35123998_10 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c6be35123998_10 :=
  if scope && decide (role "公安机关" "履行" = some true) then some .obligation else none
theorem rule_c6be35123998_10 (s : Bool) (role : String → String → Option Bool) :
    classify_c6be35123998_10 s role = some .obligation ↔ s = true ∧ role "公安机关" "履行" = some true := by
  simp [classify_c6be35123998_10]
example : classify_c6be35123998_10 true (fun r act => some (r == "公安机关" && act == "履行")) = some .obligation := by decide
example : classify_c6be35123998_10 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c6be35123998_10 false (fun _ _ => some true) = none := by decide
example : classify_c6be35123998_10 true (fun _ _ => none) = none := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十一条（节选）　个人应当如实
条文主体的义务与禁止类型
-/
inductive LocalMode_c6be35123998_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c6be35123998_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c6be35123998_11 :=
  if scope && decide (role "个人" "如实" = some true) then some .obligation else none
theorem rule_c6be35123998_11 (s : Bool) (role : String → String → Option Bool) :
    classify_c6be35123998_11 s role = some .obligation ↔ s = true ∧ role "个人" "如实" = some true := by
  simp [classify_c6be35123998_11]
example : classify_c6be35123998_11 true (fun r act => some (r == "个人" && act == "如实")) = some .obligation := by decide
example : classify_c6be35123998_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c6be35123998_11 false (fun _ _ => some true) = none := by decide
example : classify_c6be35123998_11 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
