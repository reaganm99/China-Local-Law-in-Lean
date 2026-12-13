import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十三条（节选）　乡、镇人民代表大会主席、副主席和主席团其他成员不得担任乡、镇人民政府的职务
明示禁止分句的触发与排除
-/
def assess_2cc02d9c2927_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "担任乡、镇人民政府的职务").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2cc02d9c2927_23 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "担任乡、镇人民政府的职务" = some true := by
  cases h : f "担任乡、镇人民政府的职务" with
  | none => simp [assess_2cc02d9c2927_23, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_23, h, and_assoc]
example : assess_2cc02d9c2927_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2cc02d9c2927_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2cc02d9c2927_23 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_23 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_23 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十四条（节选）　审批地名不得收取费用
明示禁止分句的触发与排除
-/
def assess_0397479e945d_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "收取费用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0397479e945d_14 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "收取费用" = some true := by
  cases h : f "收取费用" with
  | none => simp [assess_0397479e945d_14, h]
  | some v => cases v <;> simp [assess_0397479e945d_14, h, and_assoc]
example : assess_0397479e945d_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0397479e945d_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0397479e945d_14 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_14 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_14 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十七条（节选）　标准地名不得擅自更改
明示禁止分句的触发与排除
-/
def assess_0397479e945d_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自更改").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0397479e945d_17 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自更改" = some true := by
  cases h : f "擅自更改" with
  | none => simp [assess_0397479e945d_17, h]
  | some v => cases v <;> simp [assess_0397479e945d_17, h, and_assoc]
example : assess_0397479e945d_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0397479e945d_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0397479e945d_17 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_17 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_17 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十条（节选）　任何单位和个人不得以非法方式获取、使用或者披露
明示禁止分句的触发与排除
-/
def assess_19da1a6ddcf5_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以非法方式获取、使用或者披露").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_19da1a6ddcf5_30 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_30 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以非法方式获取、使用或者披露" = some true := by
  cases h : f "以非法方式获取、使用或者披露" with
  | none => simp [assess_19da1a6ddcf5_30, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_30, h, and_assoc]
example : assess_19da1a6ddcf5_30 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_19da1a6ddcf5_30 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_19da1a6ddcf5_30 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_30 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
