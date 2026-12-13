import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第九条（节选）　企业应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_956a310048d6_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_956a310048d6_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_956a310048d6_9 :=
  if scope && decide (role "企业" "根据" = some true) then some .obligation else none
theorem rule_956a310048d6_9 (s : Bool) (role : String → String → Option Bool) :
    classify_956a310048d6_9 s role = some .obligation ↔ s = true ∧ role "企业" "根据" = some true := by
  simp [classify_956a310048d6_9]
example : classify_956a310048d6_9 true (fun r act => some (r == "企业" && act == "根据")) = some .obligation := by decide
example : classify_956a310048d6_9 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_956a310048d6_9 false (fun _ _ => some true) = none := by decide
example : classify_956a310048d6_9 true (fun _ _ => none) = none := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十一条（节选）　个人不得批准
条文主体的义务与禁止类型
-/
inductive LocalMode_b125842349c3_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b125842349c3_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b125842349c3_11 :=
  if scope && decide (role "个人" "批准" = some true) then some .prohibition else none
theorem rule_b125842349c3_11 (s : Bool) (role : String → String → Option Bool) :
    classify_b125842349c3_11 s role = some .prohibition ↔ s = true ∧ role "个人" "批准" = some true := by
  simp [classify_b125842349c3_11]
example : classify_b125842349c3_11 true (fun r act => some (r == "个人" && act == "批准")) = some .prohibition := by decide
example : classify_b125842349c3_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b125842349c3_11 false (fun _ _ => some true) = none := by decide
example : classify_b125842349c3_11 true (fun _ _ => none) = none := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十四条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_b125842349c3_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b125842349c3_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b125842349c3_14 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_b125842349c3_14 (s : Bool) (role : String → String → Option Bool) :
    classify_b125842349c3_14 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_b125842349c3_14]
example : classify_b125842349c3_14 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_b125842349c3_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b125842349c3_14 false (fun _ _ => some true) = none := by decide
example : classify_b125842349c3_14 true (fun _ _ => none) = none := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第二十四条（节选）　有关单位应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_b125842349c3_24 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b125842349c3_24 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b125842349c3_24 :=
  if scope && decide (role "有关单位" "按照" = some true) then some .obligation else none
theorem rule_b125842349c3_24 (s : Bool) (role : String → String → Option Bool) :
    classify_b125842349c3_24 s role = some .obligation ↔ s = true ∧ role "有关单位" "按照" = some true := by
  simp [classify_b125842349c3_24]
example : classify_b125842349c3_24 true (fun r act => some (r == "有关单位" && act == "按照")) = some .obligation := by decide
example : classify_b125842349c3_24 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b125842349c3_24 false (fun _ _ => some true) = none := by decide
example : classify_b125842349c3_24 true (fun _ _ => none) = none := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三十九条（节选）　服务机构应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_cd25b39cb4e5_39 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_cd25b39cb4e5_39 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_cd25b39cb4e5_39 :=
  if scope && decide (role "服务机构" "按照规定" = some true) then some .obligation else none
theorem rule_cd25b39cb4e5_39 (s : Bool) (role : String → String → Option Bool) :
    classify_cd25b39cb4e5_39 s role = some .obligation ↔ s = true ∧ role "服务机构" "按照规定" = some true := by
  simp [classify_cd25b39cb4e5_39]
example : classify_cd25b39cb4e5_39 true (fun r act => some (r == "服务机构" && act == "按照规定")) = some .obligation := by decide
example : classify_cd25b39cb4e5_39 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_cd25b39cb4e5_39 false (fun _ _ => some true) = none := by decide
example : classify_cd25b39cb4e5_39 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
