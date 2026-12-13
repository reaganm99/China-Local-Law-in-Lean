import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第四十三条（节选）　有关部门应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_233cc09763ac_43 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_233cc09763ac_43 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_233cc09763ac_43 :=
  if scope && decide (role "有关部门" "协助" = some true) then some .obligation else none
theorem rule_233cc09763ac_43 (s : Bool) (role : String → String → Option Bool) :
    classify_233cc09763ac_43 s role = some .obligation ↔ s = true ∧ role "有关部门" "协助" = some true := by
  simp [classify_233cc09763ac_43]
example : classify_233cc09763ac_43 true (fun r act => some (r == "有关部门" && act == "协助")) = some .obligation := by decide
example : classify_233cc09763ac_43 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_233cc09763ac_43 false (fun _ _ => some true) = none := by decide
example : classify_233cc09763ac_43 true (fun _ _ => none) = none := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第三十条（节选）　领导机构应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_51829f9577e9_30 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_51829f9577e9_30 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_51829f9577e9_30 :=
  if scope && decide (role "领导机构" "根据" = some true) then some .obligation else none
theorem rule_51829f9577e9_30 (s : Bool) (role : String → String → Option Bool) :
    classify_51829f9577e9_30 s role = some .obligation ↔ s = true ∧ role "领导机构" "根据" = some true := by
  simp [classify_51829f9577e9_30]
example : classify_51829f9577e9_30 true (fun r act => some (r == "领导机构" && act == "根据")) = some .obligation := by decide
example : classify_51829f9577e9_30 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_51829f9577e9_30 false (fun _ _ => some true) = none := by decide
example : classify_51829f9577e9_30 true (fun _ _ => none) = none := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十五条（节选）　医疗机构应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_04091771d681_45 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_04091771d681_45 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_04091771d681_45 :=
  if scope && decide (role "医疗机构" "依法" = some true) then some .obligation else none
theorem rule_04091771d681_45 (s : Bool) (role : String → String → Option Bool) :
    classify_04091771d681_45 s role = some .obligation ↔ s = true ∧ role "医疗机构" "依法" = some true := by
  simp [classify_04091771d681_45]
example : classify_04091771d681_45 true (fun r act => some (r == "医疗机构" && act == "依法")) = some .obligation := by decide
example : classify_04091771d681_45 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_04091771d681_45 false (fun _ _ => some true) = none := by decide
example : classify_04091771d681_45 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
