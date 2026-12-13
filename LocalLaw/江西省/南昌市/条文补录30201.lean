import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十六条（节选）　不得混入生活垃圾、建筑垃圾、工程渣土中处置
明示禁止分句的触发与排除
-/
def assess_839286ba6fc9_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入生活垃圾、建筑垃圾、工程渣土中处置").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_839286ba6fc9_26 (s c e : Bool) (f : String → Option Bool) :
    assess_839286ba6fc9_26 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入生活垃圾、建筑垃圾、工程渣土中处置" = some true := by
  cases h : f "混入生活垃圾、建筑垃圾、工程渣土中处置" with
  | none => simp [assess_839286ba6fc9_26, h]
  | some v => cases v <;> simp [assess_839286ba6fc9_26, h, and_assoc]
example : assess_839286ba6fc9_26 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_839286ba6fc9_26 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_839286ba6fc9_26 true true false (fun _ => none) = none := by decide
example : assess_839286ba6fc9_26 true true true (fun _ => some true) = none := by decide
example : assess_839286ba6fc9_26 true false false (fun _ => some true) = none := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第十条（节选）　不得删改或者挪作他用
明示禁止分句的触发与排除
-/
def assess_5a1376be7a81_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "删改或者挪作他用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_5a1376be7a81_10 (s c e : Bool) (f : String → Option Bool) :
    assess_5a1376be7a81_10 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "删改或者挪作他用" = some true := by
  cases h : f "删改或者挪作他用" with
  | none => simp [assess_5a1376be7a81_10, h]
  | some v => cases v <;> simp [assess_5a1376be7a81_10, h, and_assoc]
example : assess_5a1376be7a81_10 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_5a1376be7a81_10 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_5a1376be7a81_10 true true false (fun _ => none) = none := by decide
example : assess_5a1376be7a81_10 true true true (fun _ => some true) = none := by decide
example : assess_5a1376be7a81_10 true false false (fun _ => some true) = none := by decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十六条（节选）　可以选派一至三名代表进入
明示选择分句的行使与保留
-/
def assess_372f3d8903c5_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "选派一至三名代表进入").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_372f3d8903c5_16 (s c e : Bool) (f : String → Option Bool) :
    assess_372f3d8903c5_16 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "选派一至三名代表进入" = some true := by
  cases h : f "选派一至三名代表进入" with
  | none => simp [assess_372f3d8903c5_16, h]
  | some v => cases v <;> simp [assess_372f3d8903c5_16, h, and_assoc]
example : assess_372f3d8903c5_16 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_372f3d8903c5_16 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_372f3d8903c5_16 true true false (fun _ => none) = none := by decide
example : assess_372f3d8903c5_16 true true true (fun _ => some true) = none := by decide
example : assess_372f3d8903c5_16 true false false (fun _ => some true) = none := by decide

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十条（节选）　不得以任何理由推诿、拒绝或者拖延
明示禁止分句的触发与排除
-/
def assess_9d688e19a9fb_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以任何理由推诿、拒绝或者拖延").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9d688e19a9fb_20 (s c e : Bool) (f : String → Option Bool) :
    assess_9d688e19a9fb_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以任何理由推诿、拒绝或者拖延" = some true := by
  cases h : f "以任何理由推诿、拒绝或者拖延" with
  | none => simp [assess_9d688e19a9fb_20, h]
  | some v => cases v <;> simp [assess_9d688e19a9fb_20, h, and_assoc]
example : assess_9d688e19a9fb_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9d688e19a9fb_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9d688e19a9fb_20 true true false (fun _ => none) = none := by decide
example : assess_9d688e19a9fb_20 true true true (fun _ => some true) = none := by decide
example : assess_9d688e19a9fb_20 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
