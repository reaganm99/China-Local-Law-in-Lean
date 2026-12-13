import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十二条（节选）　应当更新相关信息
明示应办分句的履行与缺失
-/
def assess_7b35da58f37a_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "更新相关信息").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7b35da58f37a_12 (s c e : Bool) (f : String → Option Bool) :
    assess_7b35da58f37a_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "更新相关信息" = some true := by
  cases h : f "更新相关信息" with
  | none => simp [assess_7b35da58f37a_12, h]
  | some v => cases v <;> simp [assess_7b35da58f37a_12, h, and_assoc]
example : assess_7b35da58f37a_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7b35da58f37a_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7b35da58f37a_12 true true false (fun _ => none) = none := by decide
example : assess_7b35da58f37a_12 true true true (fun _ => some true) = none := by decide
example : assess_7b35da58f37a_12 true false false (fun _ => some true) = none := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第二十条（节选）　不得危害堤防等水利设施稳定和安全
明示禁止分句的触发与排除
-/
def assess_786be5bc8a2a_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "危害堤防等水利设施稳定和安全").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_786be5bc8a2a_20 (s c e : Bool) (f : String → Option Bool) :
    assess_786be5bc8a2a_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "危害堤防等水利设施稳定和安全" = some true := by
  cases h : f "危害堤防等水利设施稳定和安全" with
  | none => simp [assess_786be5bc8a2a_20, h]
  | some v => cases v <;> simp [assess_786be5bc8a2a_20, h, and_assoc]
example : assess_786be5bc8a2a_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_786be5bc8a2a_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_786be5bc8a2a_20 true true false (fun _ => none) = none := by decide
example : assess_786be5bc8a2a_20 true true true (fun _ => some true) = none := by decide
example : assess_786be5bc8a2a_20 true false false (fun _ => some true) = none := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十五条（节选）　电动滑板车、独轮车、自平衡车等器械不得在社会车辆通行的道路上行驶
明示禁止分句的触发与排除
-/
def assess_019cb12078a6_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在社会车辆通行的道路上行驶").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_019cb12078a6_15 (s c e : Bool) (f : String → Option Bool) :
    assess_019cb12078a6_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在社会车辆通行的道路上行驶" = some true := by
  cases h : f "在社会车辆通行的道路上行驶" with
  | none => simp [assess_019cb12078a6_15, h]
  | some v => cases v <;> simp [assess_019cb12078a6_15, h, and_assoc]
example : assess_019cb12078a6_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_019cb12078a6_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_019cb12078a6_15 true true false (fun _ => none) = none := by decide
example : assess_019cb12078a6_15 true true true (fun _ => some true) = none := by decide
example : assess_019cb12078a6_15 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
