import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十七条（节选）　应当设置明显的安全警示标志
明示应办分句的履行与缺失
-/
def assess_c565314c7ae0_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "设置明显的安全警示标志").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c565314c7ae0_27 (s c e : Bool) (f : String → Option Bool) :
    assess_c565314c7ae0_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "设置明显的安全警示标志" = some true := by
  cases h : f "设置明显的安全警示标志" with
  | none => simp [assess_c565314c7ae0_27, h]
  | some v => cases v <;> simp [assess_c565314c7ae0_27, h, and_assoc]
example : assess_c565314c7ae0_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c565314c7ae0_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c565314c7ae0_27 true true false (fun _ => none) = none := by decide
example : assess_c565314c7ae0_27 true true true (fun _ => some true) = none := by decide
example : assess_c565314c7ae0_27 true false false (fun _ => some true) = none := by decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十一条（节选）　不得以性别为由拒绝、限制招用聘用妇女
明示禁止分句的触发与排除
-/
def assess_c06d4353a3e2_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以性别为由拒绝、限制招用聘用妇女").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_c06d4353a3e2_21 (s c e : Bool) (f : String → Option Bool) :
    assess_c06d4353a3e2_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以性别为由拒绝、限制招用聘用妇女" = some true := by
  cases h : f "以性别为由拒绝、限制招用聘用妇女" with
  | none => simp [assess_c06d4353a3e2_21, h]
  | some v => cases v <;> simp [assess_c06d4353a3e2_21, h, and_assoc]
example : assess_c06d4353a3e2_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_c06d4353a3e2_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_c06d4353a3e2_21 true true false (fun _ => none) = none := by decide
example : assess_c06d4353a3e2_21 true true true (fun _ => some true) = none := by decide
example : assess_c06d4353a3e2_21 true false false (fun _ => some true) = none := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十条（节选）　不得公开或者向第三方提供志愿者个人信息
明示禁止分句的触发与排除
-/
def assess_4981980315b6_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开或者向第三方提供志愿者个人信息").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4981980315b6_20 (s c e : Bool) (f : String → Option Bool) :
    assess_4981980315b6_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开或者向第三方提供志愿者个人信息" = some true := by
  cases h : f "公开或者向第三方提供志愿者个人信息" with
  | none => simp [assess_4981980315b6_20, h]
  | some v => cases v <;> simp [assess_4981980315b6_20, h, and_assoc]
example : assess_4981980315b6_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4981980315b6_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4981980315b6_20 true true false (fun _ => none) = none := by decide
example : assess_4981980315b6_20 true true true (fun _ => some true) = none := by decide
example : assess_4981980315b6_20 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
