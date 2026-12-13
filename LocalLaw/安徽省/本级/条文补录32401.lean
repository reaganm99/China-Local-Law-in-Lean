import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十七条（节选）　生产者应当执行
条文主体的义务与禁止类型
-/
inductive LocalMode_13d312b14424_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_13d312b14424_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_13d312b14424_17 :=
  if scope && decide (role "生产者" "执行" = some true) then some .obligation else none
theorem rule_13d312b14424_17 (s : Bool) (role : String → String → Option Bool) :
    classify_13d312b14424_17 s role = some .obligation ↔ s = true ∧ role "生产者" "执行" = some true := by
  simp [classify_13d312b14424_17]
example : classify_13d312b14424_17 true (fun r act => some (r == "生产者" && act == "执行")) = some .obligation := by decide
example : classify_13d312b14424_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_13d312b14424_17 false (fun _ _ => some true) = none := by decide
example : classify_13d312b14424_17 true (fun _ _ => none) = none := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十三条（节选）　学校应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_1e50f183f091_33 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1e50f183f091_33 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1e50f183f091_33 :=
  if scope && decide (role "学校" "建立" = some true) then some .obligation else none
theorem rule_1e50f183f091_33 (s : Bool) (role : String → String → Option Bool) :
    classify_1e50f183f091_33 s role = some .obligation ↔ s = true ∧ role "学校" "建立" = some true := by
  simp [classify_1e50f183f091_33]
example : classify_1e50f183f091_33 true (fun r act => some (r == "学校" && act == "建立")) = some .obligation := by decide
example : classify_1e50f183f091_33 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1e50f183f091_33 false (fun _ _ => some true) = none := by decide
example : classify_1e50f183f091_33 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
