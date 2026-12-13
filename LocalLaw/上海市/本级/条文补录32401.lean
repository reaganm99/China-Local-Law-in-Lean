import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十三条（节选）　经营单位应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_52431c4bad2c_33 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_52431c4bad2c_33 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_52431c4bad2c_33 :=
  if scope && decide (role "经营单位" "建立健全" = some true) then some .obligation else none
theorem rule_52431c4bad2c_33 (s : Bool) (role : String → String → Option Bool) :
    classify_52431c4bad2c_33 s role = some .obligation ↔ s = true ∧ role "经营单位" "建立健全" = some true := by
  simp [classify_52431c4bad2c_33]
example : classify_52431c4bad2c_33 true (fun r act => some (r == "经营单位" && act == "建立健全")) = some .obligation := by decide
example : classify_52431c4bad2c_33 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_52431c4bad2c_33 false (fun _ _ => some true) = none := by decide
example : classify_52431c4bad2c_33 true (fun _ _ => none) = none := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十六条（节选）　运输企业应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_3e5067337c17_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3e5067337c17_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3e5067337c17_26 :=
  if scope && decide (role "运输企业" "按照规定" = some true) then some .obligation else none
theorem rule_3e5067337c17_26 (s : Bool) (role : String → String → Option Bool) :
    classify_3e5067337c17_26 s role = some .obligation ↔ s = true ∧ role "运输企业" "按照规定" = some true := by
  simp [classify_3e5067337c17_26]
example : classify_3e5067337c17_26 true (fun r act => some (r == "运输企业" && act == "按照规定")) = some .obligation := by decide
example : classify_3e5067337c17_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3e5067337c17_26 false (fun _ _ => some true) = none := by decide
example : classify_3e5067337c17_26 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
