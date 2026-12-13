import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十条（节选）　鼓励村（居）民委员会、宗教活动场所管理组织将平安建设纳入村规民约、居民公约、寺规僧约
明示鼓励分句的参与记录
-/
def assess_f6c8d4063a37_40 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "村（居）民委员会、宗教活动场所管理组织将平安建设纳入村规民约、居民公约、寺规僧约").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_f6c8d4063a37_40 (s c e : Bool) (f : String → Option Bool) :
    assess_f6c8d4063a37_40 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "村（居）民委员会、宗教活动场所管理组织将平安建设纳入村规民约、居民公约、寺规僧约" = some true := by
  cases h : f "村（居）民委员会、宗教活动场所管理组织将平安建设纳入村规民约、居民公约、寺规僧约" with
  | none => simp [assess_f6c8d4063a37_40, h]
  | some v => cases v <;> simp [assess_f6c8d4063a37_40, h, and_assoc]
example : assess_f6c8d4063a37_40 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_f6c8d4063a37_40 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_f6c8d4063a37_40 true true false (fun _ => none) = none := by decide
example : assess_f6c8d4063a37_40 true true true (fun _ => some true) = none := by decide
example : assess_f6c8d4063a37_40 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
