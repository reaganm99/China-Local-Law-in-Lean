import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十八条（节选）　应当注重生态宜居和可持续发展
明示应办分句的履行与缺失
-/
def assess_e171b07aa5df_68 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "注重生态宜居和可持续发展").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e171b07aa5df_68 (s c e : Bool) (f : String → Option Bool) :
    assess_e171b07aa5df_68 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "注重生态宜居和可持续发展" = some true := by
  cases h : f "注重生态宜居和可持续发展" with
  | none => simp [assess_e171b07aa5df_68, h]
  | some v => cases v <;> simp [assess_e171b07aa5df_68, h, and_assoc]
example : assess_e171b07aa5df_68 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e171b07aa5df_68 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e171b07aa5df_68 true true false (fun _ => none) = none := by decide
example : assess_e171b07aa5df_68 true true true (fun _ => some true) = none := by decide
example : assess_e171b07aa5df_68 true false false (fun _ => some true) = none := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十九条（节选）　禁止将内部用水管道与公共供水管道相连接
禁止性分句的行为核对
-/
def assess_9af1d8333214_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将内部用水管道与公共供水管道相连接").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9af1d8333214_29 (s c e : Bool) (f : String → Option Bool) :
    assess_9af1d8333214_29 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将内部用水管道与公共供水管道相连接" = some true := by
  cases h : f "将内部用水管道与公共供水管道相连接" with
  | none => simp [assess_9af1d8333214_29, h]
  | some v => cases v <;> simp [assess_9af1d8333214_29, h, and_assoc]
example : assess_9af1d8333214_29 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9af1d8333214_29 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9af1d8333214_29 true true false (fun _ => none) = none := by decide
example : assess_9af1d8333214_29 true true true (fun _ => some true) = none := by decide
example : assess_9af1d8333214_29 true false false (fun _ => some true) = none := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十条（节选）　不得随意弃置
明示禁止分句的触发与排除
-/
def assess_d8558067ceb3_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意弃置").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d8558067ceb3_30 (s c e : Bool) (f : String → Option Bool) :
    assess_d8558067ceb3_30 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意弃置" = some true := by
  cases h : f "随意弃置" with
  | none => simp [assess_d8558067ceb3_30, h]
  | some v => cases v <;> simp [assess_d8558067ceb3_30, h, and_assoc]
example : assess_d8558067ceb3_30 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d8558067ceb3_30 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d8558067ceb3_30 true true false (fun _ => none) = none := by decide
example : assess_d8558067ceb3_30 true true true (fun _ => some true) = none := by decide
example : assess_d8558067ceb3_30 true false false (fun _ => some true) = none := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十四条（节选）　不得随意弃置
明示禁止分句的触发与排除
-/
def assess_d8558067ceb3_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意弃置").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d8558067ceb3_34 (s c e : Bool) (f : String → Option Bool) :
    assess_d8558067ceb3_34 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意弃置" = some true := by
  cases h : f "随意弃置" with
  | none => simp [assess_d8558067ceb3_34, h]
  | some v => cases v <;> simp [assess_d8558067ceb3_34, h, and_assoc]
example : assess_d8558067ceb3_34 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d8558067ceb3_34 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d8558067ceb3_34 true true false (fun _ => none) = none := by decide
example : assess_d8558067ceb3_34 true true true (fun _ => some true) = none := by decide
example : assess_d8558067ceb3_34 true false false (fun _ => some true) = none := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十一条（节选）　不得拒绝或者拖延受理呼救
明示禁止分句的触发与排除
-/
def assess_cbf5d8cc7190_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝或者拖延受理呼救").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_cbf5d8cc7190_21 (s c e : Bool) (f : String → Option Bool) :
    assess_cbf5d8cc7190_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝或者拖延受理呼救" = some true := by
  cases h : f "拒绝或者拖延受理呼救" with
  | none => simp [assess_cbf5d8cc7190_21, h]
  | some v => cases v <;> simp [assess_cbf5d8cc7190_21, h, and_assoc]
example : assess_cbf5d8cc7190_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_cbf5d8cc7190_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_cbf5d8cc7190_21 true true false (fun _ => none) = none := by decide
example : assess_cbf5d8cc7190_21 true true true (fun _ => some true) = none := by decide
example : assess_cbf5d8cc7190_21 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
