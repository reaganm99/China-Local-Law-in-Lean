import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十五条（节选）　不得歪曲、篡改、戏说
明示禁止分句的触发与排除
-/
def assess_b818cb4a569f_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "歪曲、篡改、戏说").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_b818cb4a569f_25 (s c e : Bool) (f : String → Option Bool) :
    assess_b818cb4a569f_25 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "歪曲、篡改、戏说" = some true := by
  cases h : f "歪曲、篡改、戏说" with
  | none => simp [assess_b818cb4a569f_25, h]
  | some v => cases v <;> simp [assess_b818cb4a569f_25, h, and_assoc]
example : assess_b818cb4a569f_25 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_b818cb4a569f_25 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_b818cb4a569f_25 true true false (fun _ => none) = none := by decide
example : assess_b818cb4a569f_25 true true true (fun _ => some true) = none := by decide
example : assess_b818cb4a569f_25 true false false (fun _ => some true) = none := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十条（节选）　本市鼓励安全生产科学技术研究开发
明示鼓励分句的参与记录
-/
def assess_6ccc1caf355f_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "安全生产科学技术研究开发").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_6ccc1caf355f_10 (s c e : Bool) (f : String → Option Bool) :
    assess_6ccc1caf355f_10 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "安全生产科学技术研究开发" = some true := by
  cases h : f "安全生产科学技术研究开发" with
  | none => simp [assess_6ccc1caf355f_10, h]
  | some v => cases v <;> simp [assess_6ccc1caf355f_10, h, and_assoc]
example : assess_6ccc1caf355f_10 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_6ccc1caf355f_10 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_6ccc1caf355f_10 true true false (fun _ => none) = none := by decide
example : assess_6ccc1caf355f_10 true true true (fun _ => some true) = none := by decide
example : assess_6ccc1caf355f_10 true false false (fun _ => some true) = none := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十九条（节选）　禁止设置鱼罾、鱼簖或者以其他方式从事渔业捕捞
禁止性分句的行为核对
-/
def assess_ef787242ea2c_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "设置鱼罾、鱼簖或者以其他方式从事渔业捕捞").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ef787242ea2c_29 (s c e : Bool) (f : String → Option Bool) :
    assess_ef787242ea2c_29 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "设置鱼罾、鱼簖或者以其他方式从事渔业捕捞" = some true := by
  cases h : f "设置鱼罾、鱼簖或者以其他方式从事渔业捕捞" with
  | none => simp [assess_ef787242ea2c_29, h]
  | some v => cases v <;> simp [assess_ef787242ea2c_29, h, and_assoc]
example : assess_ef787242ea2c_29 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ef787242ea2c_29 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ef787242ea2c_29 true true false (fun _ => none) = none := by decide
example : assess_ef787242ea2c_29 true true true (fun _ => some true) = none := by decide
example : assess_ef787242ea2c_29 true false false (fun _ => some true) = none := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十九条（节选）　可以依法予以清理
明示选择分句的行使与保留
-/
def assess_46663b52e1c9_59 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法予以清理").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_46663b52e1c9_59 (s c e : Bool) (f : String → Option Bool) :
    assess_46663b52e1c9_59 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法予以清理" = some true := by
  cases h : f "依法予以清理" with
  | none => simp [assess_46663b52e1c9_59, h]
  | some v => cases v <;> simp [assess_46663b52e1c9_59, h, and_assoc]
example : assess_46663b52e1c9_59 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_46663b52e1c9_59 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_46663b52e1c9_59 true true false (fun _ => none) = none := by decide
example : assess_46663b52e1c9_59 true true true (fun _ => some true) = none := by decide
example : assess_46663b52e1c9_59 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
