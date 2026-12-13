import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第七条（节选）　鼓励居民住宅区应用大数据、物联网等新兴科技
明示鼓励分句的参与记录
-/
def assess_e8c41892c174_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "居民住宅区应用大数据、物联网等新兴科技").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_e8c41892c174_7 (s c e : Bool) (f : String → Option Bool) :
    assess_e8c41892c174_7 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "居民住宅区应用大数据、物联网等新兴科技" = some true := by
  cases h : f "居民住宅区应用大数据、物联网等新兴科技" with
  | none => simp [assess_e8c41892c174_7, h]
  | some v => cases v <;> simp [assess_e8c41892c174_7, h, and_assoc]
example : assess_e8c41892c174_7 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_e8c41892c174_7 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_e8c41892c174_7 true true false (fun _ => none) = none := by decide
example : assess_e8c41892c174_7 true true true (fun _ => some true) = none := by decide
example : assess_e8c41892c174_7 true false false (fun _ => some true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十三条（节选）　鼓励消费者通过追溯平台查询产品相关信息
明示鼓励分句的参与记录
-/
def assess_07393a494025_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "消费者通过追溯平台查询产品相关信息").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_07393a494025_23 (s c e : Bool) (f : String → Option Bool) :
    assess_07393a494025_23 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "消费者通过追溯平台查询产品相关信息" = some true := by
  cases h : f "消费者通过追溯平台查询产品相关信息" with
  | none => simp [assess_07393a494025_23, h]
  | some v => cases v <;> simp [assess_07393a494025_23, h, and_assoc]
example : assess_07393a494025_23 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_07393a494025_23 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_07393a494025_23 true true false (fun _ => none) = none := by decide
example : assess_07393a494025_23 true true true (fun _ => some true) = none := by decide
example : assess_07393a494025_23 true false false (fun _ => some true) = none := by decide

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十八条（节选）　不得擅自处理
明示禁止分句的触发与排除
-/
def assess_abde26052107_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自处理").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_abde26052107_28 (s c e : Bool) (f : String → Option Bool) :
    assess_abde26052107_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自处理" = some true := by
  cases h : f "擅自处理" with
  | none => simp [assess_abde26052107_28, h]
  | some v => cases v <;> simp [assess_abde26052107_28, h, and_assoc]
example : assess_abde26052107_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_abde26052107_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_abde26052107_28 true true false (fun _ => none) = none := by decide
example : assess_abde26052107_28 true true true (fun _ => some true) = none := by decide
example : assess_abde26052107_28 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
