import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十九条（节选）　可以发展临时苗圃、林下经济
明示选择分句的行使与保留
-/
def assess_858cca8d8c7f_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "发展临时苗圃、林下经济").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_858cca8d8c7f_19 (s c e : Bool) (f : String → Option Bool) :
    assess_858cca8d8c7f_19 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "发展临时苗圃、林下经济" = some true := by
  cases h : f "发展临时苗圃、林下经济" with
  | none => simp [assess_858cca8d8c7f_19, h]
  | some v => cases v <;> simp [assess_858cca8d8c7f_19, h, and_assoc]
example : assess_858cca8d8c7f_19 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_858cca8d8c7f_19 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_858cca8d8c7f_19 true true false (fun _ => none) = none := by decide
example : assess_858cca8d8c7f_19 true true true (fun _ => some true) = none := by decide
example : assess_858cca8d8c7f_19 true false false (fun _ => some true) = none := by decide

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十四条（节选）　鼓励煤矿企业开展智能综采（放）、智能快速掘进、无源无线传输、灾害精准感知预警、智能钻探设备、智能机器人、无人驾驶、智能穿爆等关键技术与装备研发应用
明示鼓励分句的参与记录
-/
def assess_72517a167d62_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "煤矿企业开展智能综采（放）、智能快速掘进、无源无线传输、灾害精准感知预警、智能钻探设备、智能机器人、无人驾驶、智能穿爆等关键技术与装备研发应用").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_72517a167d62_14 (s c e : Bool) (f : String → Option Bool) :
    assess_72517a167d62_14 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "煤矿企业开展智能综采（放）、智能快速掘进、无源无线传输、灾害精准感知预警、智能钻探设备、智能机器人、无人驾驶、智能穿爆等关键技术与装备研发应用" = some true := by
  cases h : f "煤矿企业开展智能综采（放）、智能快速掘进、无源无线传输、灾害精准感知预警、智能钻探设备、智能机器人、无人驾驶、智能穿爆等关键技术与装备研发应用" with
  | none => simp [assess_72517a167d62_14, h]
  | some v => cases v <;> simp [assess_72517a167d62_14, h, and_assoc]
example : assess_72517a167d62_14 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_72517a167d62_14 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_72517a167d62_14 true true false (fun _ => none) = none := by decide
example : assess_72517a167d62_14 true true true (fun _ => some true) = none := by decide
example : assess_72517a167d62_14 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
