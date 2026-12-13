import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第五十二条（节选）　应当全面、客观、公正
明示应办分句的履行与缺失
-/
def assess_46977e581c83_52 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "全面、客观、公正").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_46977e581c83_52 (s c e : Bool) (f : String → Option Bool) :
    assess_46977e581c83_52 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "全面、客观、公正" = some true := by
  cases h : f "全面、客观、公正" with
  | none => simp [assess_46977e581c83_52, h]
  | some v => cases v <;> simp [assess_46977e581c83_52, h, and_assoc]
example : assess_46977e581c83_52 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_46977e581c83_52 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_46977e581c83_52 true true false (fun _ => none) = none := by decide
example : assess_46977e581c83_52 true true true (fun _ => some true) = none := by decide
example : assess_46977e581c83_52 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
