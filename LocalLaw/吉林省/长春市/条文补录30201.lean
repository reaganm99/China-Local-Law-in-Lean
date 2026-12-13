import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十八条（节选）　应当依法报告市林业主管部门
明示应办分句的履行与缺失
-/
def assess_af72032b615f_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法报告市林业主管部门").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_af72032b615f_18 (s c e : Bool) (f : String → Option Bool) :
    assess_af72032b615f_18 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法报告市林业主管部门" = some true := by
  cases h : f "依法报告市林业主管部门" with
  | none => simp [assess_af72032b615f_18, h]
  | some v => cases v <;> simp [assess_af72032b615f_18, h, and_assoc]
example : assess_af72032b615f_18 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_af72032b615f_18 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_af72032b615f_18 true true false (fun _ => none) = none := by decide
example : assess_af72032b615f_18 true true true (fun _ => some true) = none := by decide
example : assess_af72032b615f_18 true false false (fun _ => some true) = none := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十八条（节选）　不得违章作业
明示禁止分句的触发与排除
-/
def assess_9a302beea501_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "违章作业").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9a302beea501_38 (s c e : Bool) (f : String → Option Bool) :
    assess_9a302beea501_38 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "违章作业" = some true := by
  cases h : f "违章作业" with
  | none => simp [assess_9a302beea501_38, h]
  | some v => cases v <;> simp [assess_9a302beea501_38, h, and_assoc]
example : assess_9a302beea501_38 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9a302beea501_38 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9a302beea501_38 true true false (fun _ => none) = none := by decide
example : assess_9a302beea501_38 true true true (fun _ => some true) = none := by decide
example : assess_9a302beea501_38 true false false (fun _ => some true) = none := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三十四条（节选）　不得新建建筑物、构筑物
明示禁止分句的触发与排除
-/
def assess_df78ac8642fc_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "新建建筑物、构筑物").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_df78ac8642fc_34 (s c e : Bool) (f : String → Option Bool) :
    assess_df78ac8642fc_34 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "新建建筑物、构筑物" = some true := by
  cases h : f "新建建筑物、构筑物" with
  | none => simp [assess_df78ac8642fc_34, h]
  | some v => cases v <;> simp [assess_df78ac8642fc_34, h, and_assoc]
example : assess_df78ac8642fc_34 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_df78ac8642fc_34 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_df78ac8642fc_34 true true false (fun _ => none) = none := by decide
example : assess_df78ac8642fc_34 true true true (fun _ => some true) = none := by decide
example : assess_df78ac8642fc_34 true false false (fun _ => some true) = none := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十七条（节选）　不得出厂（场）
明示禁止分句的触发与排除
-/
def assess_d77b6c85b624_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "出厂（场）").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d77b6c85b624_17 (s c e : Bool) (f : String → Option Bool) :
    assess_d77b6c85b624_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "出厂（场）" = some true := by
  cases h : f "出厂（场）" with
  | none => simp [assess_d77b6c85b624_17, h]
  | some v => cases v <;> simp [assess_d77b6c85b624_17, h, and_assoc]
example : assess_d77b6c85b624_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d77b6c85b624_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d77b6c85b624_17 true true false (fun _ => none) = none := by decide
example : assess_d77b6c85b624_17 true true true (fun _ => some true) = none := by decide
example : assess_d77b6c85b624_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
