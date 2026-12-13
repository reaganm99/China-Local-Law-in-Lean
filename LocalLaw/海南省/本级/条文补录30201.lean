import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十八条（节选）　鼓励电子签名认证数字证书在互联网上应用
明示鼓励分句的参与记录
-/
def assess_9693e8ff41f2_48 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "电子签名认证数字证书在互联网上应用").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_9693e8ff41f2_48 (s c e : Bool) (f : String → Option Bool) :
    assess_9693e8ff41f2_48 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "电子签名认证数字证书在互联网上应用" = some true := by
  cases h : f "电子签名认证数字证书在互联网上应用" with
  | none => simp [assess_9693e8ff41f2_48, h]
  | some v => cases v <;> simp [assess_9693e8ff41f2_48, h, and_assoc]
example : assess_9693e8ff41f2_48 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_9693e8ff41f2_48 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_9693e8ff41f2_48 true true false (fun _ => none) = none := by decide
example : assess_9693e8ff41f2_48 true true true (fun _ => some true) = none := by decide
example : assess_9693e8ff41f2_48 true false false (fun _ => some true) = none := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十二条（节选）　不得强制或者变相强制消费者购买和使用其提供的或者其指定的经营者提供的商品
明示禁止分句的触发与排除
-/
def assess_f748abf5ed92_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "强制或者变相强制消费者购买和使用其提供的或者其指定的经营者提供的商品").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f748abf5ed92_12 (s c e : Bool) (f : String → Option Bool) :
    assess_f748abf5ed92_12 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "强制或者变相强制消费者购买和使用其提供的或者其指定的经营者提供的商品" = some true := by
  cases h : f "强制或者变相强制消费者购买和使用其提供的或者其指定的经营者提供的商品" with
  | none => simp [assess_f748abf5ed92_12, h]
  | some v => cases v <;> simp [assess_f748abf5ed92_12, h, and_assoc]
example : assess_f748abf5ed92_12 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f748abf5ed92_12 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f748abf5ed92_12 true true false (fun _ => none) = none := by decide
example : assess_f748abf5ed92_12 true true true (fun _ => some true) = none := by decide
example : assess_f748abf5ed92_12 true false false (fun _ => some true) = none := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十五条（节选）　应当指定一个部门或者专人负责组织本单位适龄公民到指定的兵役登记站进行兵役登记
明示应办分句的履行与缺失
-/
def assess_01ae8465a5f7_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "指定一个部门或者专人负责组织本单位适龄公民到指定的兵役登记站进行兵役登记").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_01ae8465a5f7_15 (s c e : Bool) (f : String → Option Bool) :
    assess_01ae8465a5f7_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "指定一个部门或者专人负责组织本单位适龄公民到指定的兵役登记站进行兵役登记" = some true := by
  cases h : f "指定一个部门或者专人负责组织本单位适龄公民到指定的兵役登记站进行兵役登记" with
  | none => simp [assess_01ae8465a5f7_15, h]
  | some v => cases v <;> simp [assess_01ae8465a5f7_15, h, and_assoc]
example : assess_01ae8465a5f7_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_01ae8465a5f7_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_01ae8465a5f7_15 true true false (fun _ => none) = none := by decide
example : assess_01ae8465a5f7_15 true true true (fun _ => some true) = none := by decide
example : assess_01ae8465a5f7_15 true false false (fun _ => some true) = none := by decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十二条（节选）　不得造成土地沙化、水土流失
明示禁止分句的触发与排除
-/
def assess_8e65e8c1b75f_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "造成土地沙化、水土流失").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_8e65e8c1b75f_22 (s c e : Bool) (f : String → Option Bool) :
    assess_8e65e8c1b75f_22 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "造成土地沙化、水土流失" = some true := by
  cases h : f "造成土地沙化、水土流失" with
  | none => simp [assess_8e65e8c1b75f_22, h]
  | some v => cases v <;> simp [assess_8e65e8c1b75f_22, h, and_assoc]
example : assess_8e65e8c1b75f_22 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_8e65e8c1b75f_22 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_8e65e8c1b75f_22 true true false (fun _ => none) = none := by decide
example : assess_8e65e8c1b75f_22 true true true (fun _ => some true) = none := by decide
example : assess_8e65e8c1b75f_22 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
