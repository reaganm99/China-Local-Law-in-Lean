import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十二条（节选）　不得将其混入生活垃圾或者任意堆放、倾倒、焚烧
明示禁止分句的触发与排除
-/
def assess_c1b654bc03ab_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将其混入生活垃圾或者任意堆放、倾倒、焚烧").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_c1b654bc03ab_32 (s c e : Bool) (f : String → Option Bool) :
    assess_c1b654bc03ab_32 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将其混入生活垃圾或者任意堆放、倾倒、焚烧" = some true := by
  cases h : f "将其混入生活垃圾或者任意堆放、倾倒、焚烧" with
  | none => simp [assess_c1b654bc03ab_32, h]
  | some v => cases v <;> simp [assess_c1b654bc03ab_32, h, and_assoc]
example : assess_c1b654bc03ab_32 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_c1b654bc03ab_32 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_c1b654bc03ab_32 true true false (fun _ => none) = none := by decide
example : assess_c1b654bc03ab_32 true true true (fun _ => some true) = none := by decide
example : assess_c1b654bc03ab_32 true false false (fun _ => some true) = none := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十八条（节选）　严禁外运或者土葬
明示严禁分句的触发与排除
-/
def assess_907ec1880fad_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "外运或者土葬").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_907ec1880fad_18 (s c e : Bool) (f : String → Option Bool) :
    assess_907ec1880fad_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "外运或者土葬" = some true := by
  cases h : f "外运或者土葬" with
  | none => simp [assess_907ec1880fad_18, h]
  | some v => cases v <;> simp [assess_907ec1880fad_18, h, and_assoc]
example : assess_907ec1880fad_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_907ec1880fad_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_907ec1880fad_18 true true false (fun _ => none) = none := by decide
example : assess_907ec1880fad_18 true true true (fun _ => some true) = none := by decide
example : assess_907ec1880fad_18 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
