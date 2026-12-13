import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第四十四条（节选）　应当依法将处罚决定作为当事人个人信用信息予以记录
明示应办分句的履行与缺失
-/
def assess_6f77528500ac_44 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法将处罚决定作为当事人个人信用信息予以记录").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6f77528500ac_44 (s c e : Bool) (f : String → Option Bool) :
    assess_6f77528500ac_44 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法将处罚决定作为当事人个人信用信息予以记录" = some true := by
  cases h : f "依法将处罚决定作为当事人个人信用信息予以记录" with
  | none => simp [assess_6f77528500ac_44, h]
  | some v => cases v <;> simp [assess_6f77528500ac_44, h, and_assoc]
example : assess_6f77528500ac_44 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6f77528500ac_44 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6f77528500ac_44 true true false (fun _ => none) = none := by decide
example : assess_6f77528500ac_44 true true true (fun _ => some true) = none := by decide
example : assess_6f77528500ac_44 true false false (fun _ => some true) = none := by decide

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第五条（节选）　应当体现线上集成、跨境贸易、综合服务的主要特征
明示应办分句的履行与缺失
-/
def assess_1397956036ca_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "体现线上集成、跨境贸易、综合服务的主要特征").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1397956036ca_5 (s c e : Bool) (f : String → Option Bool) :
    assess_1397956036ca_5 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "体现线上集成、跨境贸易、综合服务的主要特征" = some true := by
  cases h : f "体现线上集成、跨境贸易、综合服务的主要特征" with
  | none => simp [assess_1397956036ca_5, h]
  | some v => cases v <;> simp [assess_1397956036ca_5, h, and_assoc]
example : assess_1397956036ca_5 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1397956036ca_5 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1397956036ca_5 true true false (fun _ => none) = none := by decide
example : assess_1397956036ca_5 true true true (fun _ => some true) = none := by decide
example : assess_1397956036ca_5 true false false (fun _ => some true) = none := by decide

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第六条（节选）　任何组织和个人都有权对正在发生的家庭暴力予以劝阻、制止或者向公安机关报案
明示权利分句的行使与保留
-/
def assess_2b9df8162897_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对正在发生的家庭暴力予以劝阻、制止或者向公安机关报案").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_2b9df8162897_6 (s c e : Bool) (f : String → Option Bool) :
    assess_2b9df8162897_6 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对正在发生的家庭暴力予以劝阻、制止或者向公安机关报案" = some true := by
  cases h : f "对正在发生的家庭暴力予以劝阻、制止或者向公安机关报案" with
  | none => simp [assess_2b9df8162897_6, h]
  | some v => cases v <;> simp [assess_2b9df8162897_6, h, and_assoc]
example : assess_2b9df8162897_6 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_2b9df8162897_6 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_2b9df8162897_6 true true false (fun _ => none) = none := by decide
example : assess_2b9df8162897_6 true true true (fun _ => some true) = none := by decide
example : assess_2b9df8162897_6 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
