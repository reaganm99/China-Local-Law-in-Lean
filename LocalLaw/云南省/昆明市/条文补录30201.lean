import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十三条（节选）　不得焚烧废弃物
明示禁止分句的触发与排除
-/
def assess_95439ec4bd5f_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "焚烧废弃物").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_95439ec4bd5f_23 (s c e : Bool) (f : String → Option Bool) :
    assess_95439ec4bd5f_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "焚烧废弃物" = some true := by
  cases h : f "焚烧废弃物" with
  | none => simp [assess_95439ec4bd5f_23, h]
  | some v => cases v <;> simp [assess_95439ec4bd5f_23, h, and_assoc]
example : assess_95439ec4bd5f_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_95439ec4bd5f_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_95439ec4bd5f_23 true true false (fun _ => none) = none := by decide
example : assess_95439ec4bd5f_23 true true true (fun _ => some true) = none := by decide
example : assess_95439ec4bd5f_23 true false false (fun _ => some true) = none := by decide

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十二条（节选）　应当辨识作业现场的安全风险
明示应办分句的履行与缺失
-/
def assess_805215e0c397_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "辨识作业现场的安全风险").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_805215e0c397_12 (s c e : Bool) (f : String → Option Bool) :
    assess_805215e0c397_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "辨识作业现场的安全风险" = some true := by
  cases h : f "辨识作业现场的安全风险" with
  | none => simp [assess_805215e0c397_12, h]
  | some v => cases v <;> simp [assess_805215e0c397_12, h, and_assoc]
example : assess_805215e0c397_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_805215e0c397_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_805215e0c397_12 true true false (fun _ => none) = none := by decide
example : assess_805215e0c397_12 true true true (fun _ => some true) = none := by decide
example : assess_805215e0c397_12 true false false (fun _ => some true) = none := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十六条（节选）　不得公开或者向第三方提供
明示禁止分句的触发与排除
-/
def assess_1c29325dfb70_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开或者向第三方提供").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_1c29325dfb70_16 (s c e : Bool) (f : String → Option Bool) :
    assess_1c29325dfb70_16 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开或者向第三方提供" = some true := by
  cases h : f "公开或者向第三方提供" with
  | none => simp [assess_1c29325dfb70_16, h]
  | some v => cases v <;> simp [assess_1c29325dfb70_16, h, and_assoc]
example : assess_1c29325dfb70_16 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_1c29325dfb70_16 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_1c29325dfb70_16 true true false (fun _ => none) = none := by decide
example : assess_1c29325dfb70_16 true true true (fun _ => some true) = none := by decide
example : assess_1c29325dfb70_16 true false false (fun _ => some true) = none := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第十一条（节选）　不得在本市行政区域内销售
明示禁止分句的触发与排除
-/
def assess_fbea430a187b_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在本市行政区域内销售").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_fbea430a187b_11 (s c e : Bool) (f : String → Option Bool) :
    assess_fbea430a187b_11 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在本市行政区域内销售" = some true := by
  cases h : f "在本市行政区域内销售" with
  | none => simp [assess_fbea430a187b_11, h]
  | some v => cases v <;> simp [assess_fbea430a187b_11, h, and_assoc]
example : assess_fbea430a187b_11 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_fbea430a187b_11 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_fbea430a187b_11 true true false (fun _ => none) = none := by decide
example : assess_fbea430a187b_11 true true true (fun _ => some true) = none := by decide
example : assess_fbea430a187b_11 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
