import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十六条（节选）　禁止混入城市生活垃圾随处遗弃、倾倒或者倒入生活垃圾容器
禁止性分句的行为核对
-/
def assess_093afb1bf54f_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入城市生活垃圾随处遗弃、倾倒或者倒入生活垃圾容器").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_093afb1bf54f_36 (s c e : Bool) (f : String → Option Bool) :
    assess_093afb1bf54f_36 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入城市生活垃圾随处遗弃、倾倒或者倒入生活垃圾容器" = some true := by
  cases h : f "混入城市生活垃圾随处遗弃、倾倒或者倒入生活垃圾容器" with
  | none => simp [assess_093afb1bf54f_36, h]
  | some v => cases v <;> simp [assess_093afb1bf54f_36, h, and_assoc]
example : assess_093afb1bf54f_36 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_093afb1bf54f_36 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_093afb1bf54f_36 true true false (fun _ => none) = none := by decide
example : assess_093afb1bf54f_36 true true true (fun _ => some true) = none := by decide
example : assess_093afb1bf54f_36 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
