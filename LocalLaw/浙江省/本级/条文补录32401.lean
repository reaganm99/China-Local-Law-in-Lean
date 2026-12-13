import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第三条（节选）　县级以上人民政府应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_9948e00ffb02_3 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9948e00ffb02_3 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9948e00ffb02_3 :=
  if scope && decide (role "县级以上人民政府" "依法" = some true) then some .obligation else none
theorem rule_9948e00ffb02_3 (s : Bool) (role : String → String → Option Bool) :
    classify_9948e00ffb02_3 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "依法" = some true := by
  simp [classify_9948e00ffb02_3]
example : classify_9948e00ffb02_3 true (fun r act => some (r == "县级以上人民政府" && act == "依法")) = some .obligation := by decide
example : classify_9948e00ffb02_3 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_9948e00ffb02_3 false (fun _ _ => some true) = none := by decide
example : classify_9948e00ffb02_3 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十八条（节选）　有关部门应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_c32c259efb03_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c32c259efb03_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c32c259efb03_18 :=
  if scope && decide (role "有关部门" "依法" = some true) then some .obligation else none
theorem rule_c32c259efb03_18 (s : Bool) (role : String → String → Option Bool) :
    classify_c32c259efb03_18 s role = some .obligation ↔ s = true ∧ role "有关部门" "依法" = some true := by
  simp [classify_c32c259efb03_18]
example : classify_c32c259efb03_18 true (fun r act => some (r == "有关部门" && act == "依法")) = some .obligation := by decide
example : classify_c32c259efb03_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c32c259efb03_18 false (fun _ _ => some true) = none := by decide
example : classify_c32c259efb03_18 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第二十二条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_c32c259efb03_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c32c259efb03_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c32c259efb03_22 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_c32c259efb03_22 (s : Bool) (role : String → String → Option Bool) :
    classify_c32c259efb03_22 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_c32c259efb03_22]
example : classify_c32c259efb03_22 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_c32c259efb03_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c32c259efb03_22 false (fun _ _ => some true) = none := by decide
example : classify_c32c259efb03_22 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第二十四条（节选）　管理单位应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_e6d1aa177d08_24 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e6d1aa177d08_24 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e6d1aa177d08_24 :=
  if scope && decide (role "管理单位" "依法" = some true) then some .obligation else none
theorem rule_e6d1aa177d08_24 (s : Bool) (role : String → String → Option Bool) :
    classify_e6d1aa177d08_24 s role = some .obligation ↔ s = true ∧ role "管理单位" "依法" = some true := by
  simp [classify_e6d1aa177d08_24]
example : classify_e6d1aa177d08_24 true (fun r act => some (r == "管理单位" && act == "依法")) = some .obligation := by decide
example : classify_e6d1aa177d08_24 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e6d1aa177d08_24 false (fun _ _ => some true) = none := by decide
example : classify_e6d1aa177d08_24 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第二十六条（节选）　公安机关应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_e6d1aa177d08_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e6d1aa177d08_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e6d1aa177d08_26 :=
  if scope && decide (role "公安机关" "按照" = some true) then some .obligation else none
theorem rule_e6d1aa177d08_26 (s : Bool) (role : String → String → Option Bool) :
    classify_e6d1aa177d08_26 s role = some .obligation ↔ s = true ∧ role "公安机关" "按照" = some true := by
  simp [classify_e6d1aa177d08_26]
example : classify_e6d1aa177d08_26 true (fun r act => some (r == "公安机关" && act == "按照")) = some .obligation := by decide
example : classify_e6d1aa177d08_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e6d1aa177d08_26 false (fun _ _ => some true) = none := by decide
example : classify_e6d1aa177d08_26 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第二十九条（节选）　机关应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_e6d1aa177d08_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e6d1aa177d08_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e6d1aa177d08_29 :=
  if scope && decide (role "机关" "按照" = some true) then some .obligation else none
theorem rule_e6d1aa177d08_29 (s : Bool) (role : String → String → Option Bool) :
    classify_e6d1aa177d08_29 s role = some .obligation ↔ s = true ∧ role "机关" "按照" = some true := by
  simp [classify_e6d1aa177d08_29]
example : classify_e6d1aa177d08_29 true (fun r act => some (r == "机关" && act == "按照")) = some .obligation := by decide
example : classify_e6d1aa177d08_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e6d1aa177d08_29 false (fun _ _ => some true) = none := by decide
example : classify_e6d1aa177d08_29 true (fun _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十七条（节选）　机关应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_e6d1aa177d08_37 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e6d1aa177d08_37 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e6d1aa177d08_37 :=
  if scope && decide (role "机关" "加强" = some true) then some .obligation else none
theorem rule_e6d1aa177d08_37 (s : Bool) (role : String → String → Option Bool) :
    classify_e6d1aa177d08_37 s role = some .obligation ↔ s = true ∧ role "机关" "加强" = some true := by
  simp [classify_e6d1aa177d08_37]
example : classify_e6d1aa177d08_37 true (fun r act => some (r == "机关" && act == "加强")) = some .obligation := by decide
example : classify_e6d1aa177d08_37 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e6d1aa177d08_37 false (fun _ _ => some true) = none := by decide
example : classify_e6d1aa177d08_37 true (fun _ _ => none) = none := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十七条（节选）　个人应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_8c7969bfd8c5_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_8c7969bfd8c5_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_8c7969bfd8c5_17 :=
  if scope && decide (role "个人" "予以" = some true) then some .obligation else none
theorem rule_8c7969bfd8c5_17 (s : Bool) (role : String → String → Option Bool) :
    classify_8c7969bfd8c5_17 s role = some .obligation ↔ s = true ∧ role "个人" "予以" = some true := by
  simp [classify_8c7969bfd8c5_17]
example : classify_8c7969bfd8c5_17 true (fun r act => some (r == "个人" && act == "予以")) = some .obligation := by decide
example : classify_8c7969bfd8c5_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_8c7969bfd8c5_17 false (fun _ _ => some true) = none := by decide
example : classify_8c7969bfd8c5_17 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
