import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十八条（节选）　应当依法进行交通影响评价
明示应办分句的履行与缺失
-/
def assess_052e8e0f0cf3_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法进行交通影响评价").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_052e8e0f0cf3_38 (s c e : Bool) (f : String → Option Bool) :
    assess_052e8e0f0cf3_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法进行交通影响评价" = some true := by
  cases h : f "依法进行交通影响评价" with
  | none => simp [assess_052e8e0f0cf3_38, h]
  | some v => cases v <;> simp [assess_052e8e0f0cf3_38, h, and_assoc]
example : assess_052e8e0f0cf3_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_052e8e0f0cf3_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_052e8e0f0cf3_38 true true false (fun _ => none) = none := by decide
example : assess_052e8e0f0cf3_38 true true true (fun _ => some true) = none := by decide
example : assess_052e8e0f0cf3_38 true false false (fun _ => some true) = none := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十三条（节选）　应当报经园林主管部门、体育主管部门和公安机关批准
明示应办分句的履行与缺失
-/
def assess_2312fd1bb6b7_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报经园林主管部门、体育主管部门和公安机关批准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2312fd1bb6b7_23 (s c e : Bool) (f : String → Option Bool) :
    assess_2312fd1bb6b7_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报经园林主管部门、体育主管部门和公安机关批准" = some true := by
  cases h : f "报经园林主管部门、体育主管部门和公安机关批准" with
  | none => simp [assess_2312fd1bb6b7_23, h]
  | some v => cases v <;> simp [assess_2312fd1bb6b7_23, h, and_assoc]
example : assess_2312fd1bb6b7_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2312fd1bb6b7_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2312fd1bb6b7_23 true true false (fun _ => none) = none := by decide
example : assess_2312fd1bb6b7_23 true true true (fun _ => some true) = none := by decide
example : assess_2312fd1bb6b7_23 true false false (fun _ => some true) = none := by decide

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十八条（节选）　严禁出入本市
明示严禁分句的触发与排除
-/
def assess_5119c85ef7da_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "出入本市").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_5119c85ef7da_28 (s c e : Bool) (f : String → Option Bool) :
    assess_5119c85ef7da_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "出入本市" = some true := by
  cases h : f "出入本市" with
  | none => simp [assess_5119c85ef7da_28, h]
  | some v => cases v <;> simp [assess_5119c85ef7da_28, h, and_assoc]
example : assess_5119c85ef7da_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_5119c85ef7da_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_5119c85ef7da_28 true true false (fun _ => none) = none := by decide
example : assess_5119c85ef7da_28 true true true (fun _ => some true) = none := by decide
example : assess_5119c85ef7da_28 true false false (fun _ => some true) = none := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第十七条（节选）　应当立即缴交公安机关处理
明示应办分句的履行与缺失
-/
def assess_8cc97f50a3f3_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即缴交公安机关处理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8cc97f50a3f3_17 (s c e : Bool) (f : String → Option Bool) :
    assess_8cc97f50a3f3_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即缴交公安机关处理" = some true := by
  cases h : f "立即缴交公安机关处理" with
  | none => simp [assess_8cc97f50a3f3_17, h]
  | some v => cases v <;> simp [assess_8cc97f50a3f3_17, h, and_assoc]
example : assess_8cc97f50a3f3_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8cc97f50a3f3_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8cc97f50a3f3_17 true true false (fun _ => none) = none := by decide
example : assess_8cc97f50a3f3_17 true true true (fun _ => some true) = none := by decide
example : assess_8cc97f50a3f3_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
