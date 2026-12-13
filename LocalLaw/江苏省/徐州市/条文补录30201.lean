import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十四条（节选）　可以布局商业、仓储、物流设施等项目
明示选择分句的行使与保留
-/
def assess_54790fd5b64a_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "布局商业、仓储、物流设施等项目").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_54790fd5b64a_14 (s c e : Bool) (f : String → Option Bool) :
    assess_54790fd5b64a_14 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "布局商业、仓储、物流设施等项目" = some true := by
  cases h : f "布局商业、仓储、物流设施等项目" with
  | none => simp [assess_54790fd5b64a_14, h]
  | some v => cases v <;> simp [assess_54790fd5b64a_14, h, and_assoc]
example : assess_54790fd5b64a_14 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_54790fd5b64a_14 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_54790fd5b64a_14 true true false (fun _ => none) = none := by decide
example : assess_54790fd5b64a_14 true true true (fun _ => some true) = none := by decide
example : assess_54790fd5b64a_14 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
