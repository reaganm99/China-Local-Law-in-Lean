import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第三十六条（节选）　应当通知其代理人或者经常联系人
明示应办分句的履行与缺失
-/
def assess_b05487710c02_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "通知其代理人或者经常联系人").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b05487710c02_36 (s c e : Bool) (f : String → Option Bool) :
    assess_b05487710c02_36 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "通知其代理人或者经常联系人" = some true := by
  cases h : f "通知其代理人或者经常联系人" with
  | none => simp [assess_b05487710c02_36, h]
  | some v => cases v <;> simp [assess_b05487710c02_36, h, and_assoc]
example : assess_b05487710c02_36 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b05487710c02_36 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b05487710c02_36 true true false (fun _ => none) = none := by decide
example : assess_b05487710c02_36 true true true (fun _ => some true) = none := by decide
example : assess_b05487710c02_36 true false false (fun _ => some true) = none := by decide

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十二条（节选）　不得以任何理由拒绝或拖延
明示禁止分句的触发与排除
-/
def assess_86a89776543f_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以任何理由拒绝或拖延").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_86a89776543f_12 (s c e : Bool) (f : String → Option Bool) :
    assess_86a89776543f_12 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以任何理由拒绝或拖延" = some true := by
  cases h : f "以任何理由拒绝或拖延" with
  | none => simp [assess_86a89776543f_12, h]
  | some v => cases v <;> simp [assess_86a89776543f_12, h, and_assoc]
example : assess_86a89776543f_12 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_86a89776543f_12 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_86a89776543f_12 true true false (fun _ => none) = none := by decide
example : assess_86a89776543f_12 true true true (fun _ => some true) = none := by decide
example : assess_86a89776543f_12 true false false (fun _ => some true) = none := by decide

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十一条（节选）　应当纳入市基本建设投资计划
明示应办分句的履行与缺失
-/
def assess_7aa0757f96b2_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "纳入市基本建设投资计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7aa0757f96b2_11 (s c e : Bool) (f : String → Option Bool) :
    assess_7aa0757f96b2_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "纳入市基本建设投资计划" = some true := by
  cases h : f "纳入市基本建设投资计划" with
  | none => simp [assess_7aa0757f96b2_11, h]
  | some v => cases v <;> simp [assess_7aa0757f96b2_11, h, and_assoc]
example : assess_7aa0757f96b2_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7aa0757f96b2_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7aa0757f96b2_11 true true false (fun _ => none) = none := by decide
example : assess_7aa0757f96b2_11 true true true (fun _ => some true) = none := by decide
example : assess_7aa0757f96b2_11 true false false (fun _ => some true) = none := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十七条（节选）　应当向当事人提出医学处理意见
明示应办分句的履行与缺失
-/
def assess_dad72953b103_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向当事人提出医学处理意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dad72953b103_17 (s c e : Bool) (f : String → Option Bool) :
    assess_dad72953b103_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向当事人提出医学处理意见" = some true := by
  cases h : f "向当事人提出医学处理意见" with
  | none => simp [assess_dad72953b103_17, h]
  | some v => cases v <;> simp [assess_dad72953b103_17, h, and_assoc]
example : assess_dad72953b103_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dad72953b103_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dad72953b103_17 true true false (fun _ => none) = none := by decide
example : assess_dad72953b103_17 true true true (fun _ => some true) = none := by decide
example : assess_dad72953b103_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
