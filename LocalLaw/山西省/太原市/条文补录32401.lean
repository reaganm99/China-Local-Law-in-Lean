import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十八条（节选）　人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_76cfd516c917_38 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_76cfd516c917_38 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_76cfd516c917_38 :=
  if scope && decide (role "人民政府" "加强" = some true) then some .obligation else none
theorem rule_76cfd516c917_38 (s : Bool) (role : String → String → Option Bool) :
    classify_76cfd516c917_38 s role = some .obligation ↔ s = true ∧ role "人民政府" "加强" = some true := by
  simp [classify_76cfd516c917_38]
example : classify_76cfd516c917_38 true (fun r act => some (r == "人民政府" && act == "加强")) = some .obligation := by decide
example : classify_76cfd516c917_38 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_76cfd516c917_38 false (fun _ _ => some true) = none := by decide
example : classify_76cfd516c917_38 true (fun _ _ => none) = none := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第二十三条（节选）　学校应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_be0e44880a10_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_be0e44880a10_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_be0e44880a10_23 :=
  if scope && decide (role "学校" "按照" = some true) then some .obligation else none
theorem rule_be0e44880a10_23 (s : Bool) (role : String → String → Option Bool) :
    classify_be0e44880a10_23 s role = some .obligation ↔ s = true ∧ role "学校" "按照" = some true := by
  simp [classify_be0e44880a10_23]
example : classify_be0e44880a10_23 true (fun r act => some (r == "学校" && act == "按照")) = some .obligation := by decide
example : classify_be0e44880a10_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_be0e44880a10_23 false (fun _ _ => some true) = none := by decide
example : classify_be0e44880a10_23 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
