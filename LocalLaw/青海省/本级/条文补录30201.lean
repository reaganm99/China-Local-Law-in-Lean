import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十七条（节选）　应当依法取得排污许可证
明示应办分句的履行与缺失
-/
def assess_886bc59cec07_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法取得排污许可证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_886bc59cec07_17 (s c e : Bool) (f : String → Option Bool) :
    assess_886bc59cec07_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法取得排污许可证" = some true := by
  cases h : f "依法取得排污许可证" with
  | none => simp [assess_886bc59cec07_17, h]
  | some v => cases v <;> simp [assess_886bc59cec07_17, h, and_assoc]
example : assess_886bc59cec07_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_886bc59cec07_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_886bc59cec07_17 true true false (fun _ => none) = none := by decide
example : assess_886bc59cec07_17 true true true (fun _ => some true) = none := by decide
example : assess_886bc59cec07_17 true false false (fun _ => some true) = none := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十六条（节选）　应当符合国家产业政策、行业发展规划
明示应办分句的履行与缺失
-/
def assess_886bc59cec07_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家产业政策、行业发展规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_886bc59cec07_36 (s c e : Bool) (f : String → Option Bool) :
    assess_886bc59cec07_36 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家产业政策、行业发展规划" = some true := by
  cases h : f "符合国家产业政策、行业发展规划" with
  | none => simp [assess_886bc59cec07_36, h]
  | some v => cases v <;> simp [assess_886bc59cec07_36, h, and_assoc]
example : assess_886bc59cec07_36 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_886bc59cec07_36 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_886bc59cec07_36 true true false (fun _ => none) = none := by decide
example : assess_886bc59cec07_36 true true true (fun _ => some true) = none := by decide
example : assess_886bc59cec07_36 true false false (fun _ => some true) = none := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十三条（节选）　应当建立内部管理制度
明示应办分句的履行与缺失
-/
def assess_dc3f6704bba5_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立内部管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dc3f6704bba5_23 (s c e : Bool) (f : String → Option Bool) :
    assess_dc3f6704bba5_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立内部管理制度" = some true := by
  cases h : f "建立内部管理制度" with
  | none => simp [assess_dc3f6704bba5_23, h]
  | some v => cases v <;> simp [assess_dc3f6704bba5_23, h, and_assoc]
example : assess_dc3f6704bba5_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dc3f6704bba5_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dc3f6704bba5_23 true true false (fun _ => none) = none := by decide
example : assess_dc3f6704bba5_23 true true true (fun _ => some true) = none := by decide
example : assess_dc3f6704bba5_23 true false false (fun _ => some true) = none := by decide

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十一条（节选）　必须使用省财政厅统一制发或者认可并登记备案的罚没票据、凭证
明示必办分句的履行与缺失
-/
def assess_0ae117306670_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用省财政厅统一制发或者认可并登记备案的罚没票据、凭证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0ae117306670_11 (s c e : Bool) (f : String → Option Bool) :
    assess_0ae117306670_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用省财政厅统一制发或者认可并登记备案的罚没票据、凭证" = some true := by
  cases h : f "使用省财政厅统一制发或者认可并登记备案的罚没票据、凭证" with
  | none => simp [assess_0ae117306670_11, h]
  | some v => cases v <;> simp [assess_0ae117306670_11, h, and_assoc]
example : assess_0ae117306670_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0ae117306670_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0ae117306670_11 true true false (fun _ => none) = none := by decide
example : assess_0ae117306670_11 true true true (fun _ => some true) = none := by decide
example : assess_0ae117306670_11 true false false (fun _ => some true) = none := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十七条（节选）　应当依法对工程质量负责
明示应办分句的履行与缺失
-/
def assess_32250ed8d37c_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法对工程质量负责").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_32250ed8d37c_17 (s c e : Bool) (f : String → Option Bool) :
    assess_32250ed8d37c_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法对工程质量负责" = some true := by
  cases h : f "依法对工程质量负责" with
  | none => simp [assess_32250ed8d37c_17, h]
  | some v => cases v <;> simp [assess_32250ed8d37c_17, h, and_assoc]
example : assess_32250ed8d37c_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_32250ed8d37c_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_32250ed8d37c_17 true true false (fun _ => none) = none := by decide
example : assess_32250ed8d37c_17 true true true (fun _ => some true) = none := by decide
example : assess_32250ed8d37c_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
