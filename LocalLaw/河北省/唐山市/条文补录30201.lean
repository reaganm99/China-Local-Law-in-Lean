import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十八条（节选）　应当进行卫生知识培训
明示应办分句的履行与缺失
-/
def assess_8f7c494d0a49_48 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行卫生知识培训").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8f7c494d0a49_48 (s c e : Bool) (f : String → Option Bool) :
    assess_8f7c494d0a49_48 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行卫生知识培训" = some true := by
  cases h : f "进行卫生知识培训" with
  | none => simp [assess_8f7c494d0a49_48, h]
  | some v => cases v <;> simp [assess_8f7c494d0a49_48, h, and_assoc]
example : assess_8f7c494d0a49_48 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8f7c494d0a49_48 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8f7c494d0a49_48 true true false (fun _ => none) = none := by decide
example : assess_8f7c494d0a49_48 true true true (fun _ => some true) = none := by decide
example : assess_8f7c494d0a49_48 true false false (fun _ => some true) = none := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十七条（节选）　应当事先征求所在地人民政府地震工作主管部门意见
明示应办分句的履行与缺失
-/
def assess_514c960d3cd1_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "事先征求所在地人民政府地震工作主管部门意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_514c960d3cd1_17 (s c e : Bool) (f : String → Option Bool) :
    assess_514c960d3cd1_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "事先征求所在地人民政府地震工作主管部门意见" = some true := by
  cases h : f "事先征求所在地人民政府地震工作主管部门意见" with
  | none => simp [assess_514c960d3cd1_17, h]
  | some v => cases v <;> simp [assess_514c960d3cd1_17, h, and_assoc]
example : assess_514c960d3cd1_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_514c960d3cd1_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_514c960d3cd1_17 true true false (fun _ => none) = none := by decide
example : assess_514c960d3cd1_17 true true true (fun _ => some true) = none := by decide
example : assess_514c960d3cd1_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
