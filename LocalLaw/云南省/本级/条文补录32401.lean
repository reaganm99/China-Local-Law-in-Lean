import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十一条（节选）　管理单位应当采取
条文主体的义务与禁止类型
-/
inductive LocalMode_e58606bd90ad_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e58606bd90ad_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e58606bd90ad_21 :=
  if scope && decide (role "管理单位" "采取" = some true) then some .obligation else none
theorem rule_e58606bd90ad_21 (s : Bool) (role : String → String → Option Bool) :
    classify_e58606bd90ad_21 s role = some .obligation ↔ s = true ∧ role "管理单位" "采取" = some true := by
  simp [classify_e58606bd90ad_21]
example : classify_e58606bd90ad_21 true (fun r act => some (r == "管理单位" && act == "采取")) = some .obligation := by decide
example : classify_e58606bd90ad_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e58606bd90ad_21 false (fun _ _ => some true) = none := by decide
example : classify_e58606bd90ad_21 true (fun _ _ => none) = none := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第六条（节选）　个人应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_423421a802a5_6 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_423421a802a5_6 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_423421a802a5_6 :=
  if scope && decide (role "个人" "予以" = some true) then some .obligation else none
theorem rule_423421a802a5_6 (s : Bool) (role : String → String → Option Bool) :
    classify_423421a802a5_6 s role = some .obligation ↔ s = true ∧ role "个人" "予以" = some true := by
  simp [classify_423421a802a5_6]
example : classify_423421a802a5_6 true (fun r act => some (r == "个人" && act == "予以")) = some .obligation := by decide
example : classify_423421a802a5_6 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_423421a802a5_6 false (fun _ _ => some true) = none := by decide
example : classify_423421a802a5_6 true (fun _ _ => none) = none := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十三条（节选）　学校应当配备
条文主体的义务与禁止类型
-/
inductive LocalMode_d16edf810fe1_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d16edf810fe1_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d16edf810fe1_13 :=
  if scope && decide (role "学校" "配备" = some true) then some .obligation else none
theorem rule_d16edf810fe1_13 (s : Bool) (role : String → String → Option Bool) :
    classify_d16edf810fe1_13 s role = some .obligation ↔ s = true ∧ role "学校" "配备" = some true := by
  simp [classify_d16edf810fe1_13]
example : classify_d16edf810fe1_13 true (fun r act => some (r == "学校" && act == "配备")) = some .obligation := by decide
example : classify_d16edf810fe1_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d16edf810fe1_13 false (fun _ _ => some true) = none := by decide
example : classify_d16edf810fe1_13 true (fun _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第九条（节选）　主管部门应当参与
条文主体的义务与禁止类型
-/
inductive LocalMode_18edefbcb7cf_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_18edefbcb7cf_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_18edefbcb7cf_9 :=
  if scope && decide (role "主管部门" "参与" = some true) then some .obligation else none
theorem rule_18edefbcb7cf_9 (s : Bool) (role : String → String → Option Bool) :
    classify_18edefbcb7cf_9 s role = some .obligation ↔ s = true ∧ role "主管部门" "参与" = some true := by
  simp [classify_18edefbcb7cf_9]
example : classify_18edefbcb7cf_9 true (fun r act => some (r == "主管部门" && act == "参与")) = some .obligation := by decide
example : classify_18edefbcb7cf_9 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_18edefbcb7cf_9 false (fun _ _ => some true) = none := by decide
example : classify_18edefbcb7cf_9 true (fun _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十三条（节选）　运营单位应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_476f89d34f92_33 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_476f89d34f92_33 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_476f89d34f92_33 :=
  if scope && decide (role "运营单位" "依法" = some true) then some .obligation else none
theorem rule_476f89d34f92_33 (s : Bool) (role : String → String → Option Bool) :
    classify_476f89d34f92_33 s role = some .obligation ↔ s = true ∧ role "运营单位" "依法" = some true := by
  simp [classify_476f89d34f92_33]
example : classify_476f89d34f92_33 true (fun r act => some (r == "运营单位" && act == "依法")) = some .obligation := by decide
example : classify_476f89d34f92_33 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_476f89d34f92_33 false (fun _ _ => some true) = none := by decide
example : classify_476f89d34f92_33 true (fun _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十一条（节选）　经营者应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_476f89d34f92_41 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_476f89d34f92_41 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_476f89d34f92_41 :=
  if scope && decide (role "经营者" "加强" = some true) then some .obligation else none
theorem rule_476f89d34f92_41 (s : Bool) (role : String → String → Option Bool) :
    classify_476f89d34f92_41 s role = some .obligation ↔ s = true ∧ role "经营者" "加强" = some true := by
  simp [classify_476f89d34f92_41]
example : classify_476f89d34f92_41 true (fun r act => some (r == "经营者" && act == "加强")) = some .obligation := by decide
example : classify_476f89d34f92_41 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_476f89d34f92_41 false (fun _ _ => some true) = none := by decide
example : classify_476f89d34f92_41 true (fun _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十五条（节选）　领导机构应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_476f89d34f92_45 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_476f89d34f92_45 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_476f89d34f92_45 :=
  if scope && decide (role "领导机构" "建立" = some true) then some .obligation else none
theorem rule_476f89d34f92_45 (s : Bool) (role : String → String → Option Bool) :
    classify_476f89d34f92_45 s role = some .obligation ↔ s = true ∧ role "领导机构" "建立" = some true := by
  simp [classify_476f89d34f92_45]
example : classify_476f89d34f92_45 true (fun r act => some (r == "领导机构" && act == "建立")) = some .obligation := by decide
example : classify_476f89d34f92_45 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_476f89d34f92_45 false (fun _ _ => some true) = none := by decide
example : classify_476f89d34f92_45 true (fun _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十八条（节选）　有关部门应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_476f89d34f92_48 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_476f89d34f92_48 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_476f89d34f92_48 :=
  if scope && decide (role "有关部门" "加强" = some true) then some .obligation else none
theorem rule_476f89d34f92_48 (s : Bool) (role : String → String → Option Bool) :
    classify_476f89d34f92_48 s role = some .obligation ↔ s = true ∧ role "有关部门" "加强" = some true := by
  simp [classify_476f89d34f92_48]
example : classify_476f89d34f92_48 true (fun r act => some (r == "有关部门" && act == "加强")) = some .obligation := by decide
example : classify_476f89d34f92_48 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_476f89d34f92_48 false (fun _ _ => some true) = none := by decide
example : classify_476f89d34f92_48 true (fun _ _ => none) = none := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第五十一条（节选）　经营者应当赔偿
条文主体的义务与禁止类型
-/
inductive LocalMode_213c6e873c81_51 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_213c6e873c81_51 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_213c6e873c81_51 :=
  if scope && decide (role "经营者" "赔偿" = some true) then some .obligation else none
theorem rule_213c6e873c81_51 (s : Bool) (role : String → String → Option Bool) :
    classify_213c6e873c81_51 s role = some .obligation ↔ s = true ∧ role "经营者" "赔偿" = some true := by
  simp [classify_213c6e873c81_51]
example : classify_213c6e873c81_51 true (fun r act => some (r == "经营者" && act == "赔偿")) = some .obligation := by decide
example : classify_213c6e873c81_51 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_213c6e873c81_51 false (fun _ _ => some true) = none := by decide
example : classify_213c6e873c81_51 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
