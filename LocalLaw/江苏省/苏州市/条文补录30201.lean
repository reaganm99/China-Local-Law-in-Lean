import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十三条（节选）　应当建立健全分级分类管理制度
明示应办分句的履行与缺失
-/
def assess_a9176b608e05_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立健全分级分类管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a9176b608e05_23 (s c e : Bool) (f : String → Option Bool) :
    assess_a9176b608e05_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立健全分级分类管理制度" = some true := by
  cases h : f "建立健全分级分类管理制度" with
  | none => simp [assess_a9176b608e05_23, h]
  | some v => cases v <;> simp [assess_a9176b608e05_23, h, and_assoc]
example : assess_a9176b608e05_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a9176b608e05_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a9176b608e05_23 true true false (fun _ => none) = none := by decide
example : assess_a9176b608e05_23 true true true (fun _ => some true) = none := by decide
example : assess_a9176b608e05_23 true false false (fun _ => some true) = none := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第四十五条（节选）　可以要求其立即接受处理
明示选择分句的行使与保留
-/
def assess_8c99fac24514_45 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "要求其立即接受处理").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_8c99fac24514_45 (s c e : Bool) (f : String → Option Bool) :
    assess_8c99fac24514_45 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "要求其立即接受处理" = some true := by
  cases h : f "要求其立即接受处理" with
  | none => simp [assess_8c99fac24514_45, h]
  | some v => cases v <;> simp [assess_8c99fac24514_45, h, and_assoc]
example : assess_8c99fac24514_45 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_8c99fac24514_45 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_8c99fac24514_45 true true false (fun _ => none) = none := by decide
example : assess_8c99fac24514_45 true true true (fun _ => some true) = none := by decide
example : assess_8c99fac24514_45 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
