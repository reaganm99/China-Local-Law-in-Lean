import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第五条（节选）　可以申请加入
明示选择分句的行使与保留
-/
def assess_141abe6d9494_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "申请加入").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_141abe6d9494_5 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_5 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "申请加入" = some true := by
  cases h : f "申请加入" with
  | none => simp [assess_141abe6d9494_5, h]
  | some v => cases v <;> simp [assess_141abe6d9494_5, h, and_assoc]
example : assess_141abe6d9494_5 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_141abe6d9494_5 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_141abe6d9494_5 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_5 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_5 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第七条（节选）　志愿者组织可以向社会招募志愿者
明示选择分句的行使与保留
-/
def assess_141abe6d9494_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向社会招募志愿者").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_141abe6d9494_7 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_7 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向社会招募志愿者" = some true := by
  cases h : f "向社会招募志愿者" with
  | none => simp [assess_141abe6d9494_7, h]
  | some v => cases v <;> simp [assess_141abe6d9494_7, h, and_assoc]
example : assess_141abe6d9494_7 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_141abe6d9494_7 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_141abe6d9494_7 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_7 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_7 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
