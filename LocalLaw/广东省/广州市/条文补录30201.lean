import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十二条（节选）　应当公开征求公众意见
明示应办分句的履行与缺失
-/
def assess_ee33a9bef93f_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开征求公众意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ee33a9bef93f_12 (s c e : Bool) (f : String → Option Bool) :
    assess_ee33a9bef93f_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开征求公众意见" = some true := by
  cases h : f "公开征求公众意见" with
  | none => simp [assess_ee33a9bef93f_12, h]
  | some v => cases v <;> simp [assess_ee33a9bef93f_12, h, and_assoc]
example : assess_ee33a9bef93f_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ee33a9bef93f_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ee33a9bef93f_12 true true false (fun _ => none) = none := by decide
example : assess_ee33a9bef93f_12 true true true (fun _ => some true) = none := by decide
example : assess_ee33a9bef93f_12 true false false (fun _ => some true) = none := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十二条（节选）　公共汽车电车首末站、中途站、枢纽站的站名应当以所在道路、文物古迹、公共设施、标志性建（构）筑物的标准名称命名
明示应办分句的履行与缺失
-/
def assess_ac70a1a9a5c4_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以所在道路、文物古迹、公共设施、标志性建（构）筑物的标准名称命名").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ac70a1a9a5c4_12 (s c e : Bool) (f : String → Option Bool) :
    assess_ac70a1a9a5c4_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以所在道路、文物古迹、公共设施、标志性建（构）筑物的标准名称命名" = some true := by
  cases h : f "以所在道路、文物古迹、公共设施、标志性建（构）筑物的标准名称命名" with
  | none => simp [assess_ac70a1a9a5c4_12, h]
  | some v => cases v <;> simp [assess_ac70a1a9a5c4_12, h, and_assoc]
example : assess_ac70a1a9a5c4_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ac70a1a9a5c4_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ac70a1a9a5c4_12 true true false (fun _ => none) = none := by decide
example : assess_ac70a1a9a5c4_12 true true true (fun _ => some true) = none := by decide
example : assess_ac70a1a9a5c4_12 true false false (fun _ => some true) = none := by decide

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第八条（节选）　不得办理外运或者土葬
明示禁止分句的触发与排除
-/
def assess_32b2fa54186e_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "办理外运或者土葬").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_32b2fa54186e_8 (s c e : Bool) (f : String → Option Bool) :
    assess_32b2fa54186e_8 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "办理外运或者土葬" = some true := by
  cases h : f "办理外运或者土葬" with
  | none => simp [assess_32b2fa54186e_8, h]
  | some v => cases v <;> simp [assess_32b2fa54186e_8, h, and_assoc]
example : assess_32b2fa54186e_8 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_32b2fa54186e_8 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_32b2fa54186e_8 true true false (fun _ => none) = none := by decide
example : assess_32b2fa54186e_8 true true true (fun _ => some true) = none := by decide
example : assess_32b2fa54186e_8 true false false (fun _ => some true) = none := by decide

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十六条（节选）　应当避开饮用水水源保护区
明示应办分句的履行与缺失
-/
def assess_3f6dbab5c7fe_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "避开饮用水水源保护区").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3f6dbab5c7fe_16 (s c e : Bool) (f : String → Option Bool) :
    assess_3f6dbab5c7fe_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "避开饮用水水源保护区" = some true := by
  cases h : f "避开饮用水水源保护区" with
  | none => simp [assess_3f6dbab5c7fe_16, h]
  | some v => cases v <;> simp [assess_3f6dbab5c7fe_16, h, and_assoc]
example : assess_3f6dbab5c7fe_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3f6dbab5c7fe_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3f6dbab5c7fe_16 true true false (fun _ => none) = none := by decide
example : assess_3f6dbab5c7fe_16 true true true (fun _ => some true) = none := by decide
example : assess_3f6dbab5c7fe_16 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
