import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十四条（节选）　任何单位和个人不得毁坏或者擅自移动区划标识
明示禁止分句的触发与排除
-/
def assess_4bcab60e3e1d_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "毁坏或者擅自移动区划标识").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4bcab60e3e1d_14 (s c e : Bool) (f : String → Option Bool) :
    assess_4bcab60e3e1d_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "毁坏或者擅自移动区划标识" = some true := by
  cases h : f "毁坏或者擅自移动区划标识" with
  | none => simp [assess_4bcab60e3e1d_14, h]
  | some v => cases v <;> simp [assess_4bcab60e3e1d_14, h, and_assoc]
example : assess_4bcab60e3e1d_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4bcab60e3e1d_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4bcab60e3e1d_14 true true false (fun _ => none) = none := by decide
example : assess_4bcab60e3e1d_14 true true true (fun _ => some true) = none := by decide
example : assess_4bcab60e3e1d_14 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十五条（节选）　不得损害志愿服务对象的合法权益
明示禁止分句的触发与排除
-/
def assess_141abe6d9494_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "损害志愿服务对象的合法权益").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_141abe6d9494_15 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "损害志愿服务对象的合法权益" = some true := by
  cases h : f "损害志愿服务对象的合法权益" with
  | none => simp [assess_141abe6d9494_15, h]
  | some v => cases v <;> simp [assess_141abe6d9494_15, h, and_assoc]
example : assess_141abe6d9494_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_141abe6d9494_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_141abe6d9494_15 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_15 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_15 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十八条（节选）　不得从事营利性活动或者非法活动
明示禁止分句的触发与排除
-/
def assess_141abe6d9494_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "从事营利性活动或者非法活动").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_141abe6d9494_18 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "从事营利性活动或者非法活动" = some true := by
  cases h : f "从事营利性活动或者非法活动" with
  | none => simp [assess_141abe6d9494_18, h]
  | some v => cases v <;> simp [assess_141abe6d9494_18, h, and_assoc]
example : assess_141abe6d9494_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_141abe6d9494_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_141abe6d9494_18 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_18 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_18 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十五条（节选）　任何组织和个人不得侵占、挪用志愿者组织的财产和经费
明示禁止分句的触发与排除
-/
def assess_141abe6d9494_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "侵占、挪用志愿者组织的财产和经费").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_141abe6d9494_25 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_25 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "侵占、挪用志愿者组织的财产和经费" = some true := by
  cases h : f "侵占、挪用志愿者组织的财产和经费" with
  | none => simp [assess_141abe6d9494_25, h]
  | some v => cases v <;> simp [assess_141abe6d9494_25, h, and_assoc]
example : assess_141abe6d9494_25 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_141abe6d9494_25 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_141abe6d9494_25 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_25 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_25 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
