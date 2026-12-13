import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十七条（节选）　应当遵守国家有关法律、法规
明示应办分句的履行与缺失
-/
def assess_7472505594c4_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守国家有关法律、法规").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7472505594c4_27 (s c e : Bool) (f : String → Option Bool) :
    assess_7472505594c4_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守国家有关法律、法规" = some true := by
  cases h : f "遵守国家有关法律、法规" with
  | none => simp [assess_7472505594c4_27, h]
  | some v => cases v <;> simp [assess_7472505594c4_27, h, and_assoc]
example : assess_7472505594c4_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7472505594c4_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7472505594c4_27 true true false (fun _ => none) = none := by decide
example : assess_7472505594c4_27 true true true (fun _ => some true) = none := by decide
example : assess_7472505594c4_27 true false false (fun _ => some true) = none := by decide

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十八条（节选）　不得向企业摊派费用和索要财物
明示禁止分句的触发与排除
-/
def assess_f2e590ff8ada_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向企业摊派费用和索要财物").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f2e590ff8ada_18 (s c e : Bool) (f : String → Option Bool) :
    assess_f2e590ff8ada_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向企业摊派费用和索要财物" = some true := by
  cases h : f "向企业摊派费用和索要财物" with
  | none => simp [assess_f2e590ff8ada_18, h]
  | some v => cases v <;> simp [assess_f2e590ff8ada_18, h, and_assoc]
example : assess_f2e590ff8ada_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f2e590ff8ada_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f2e590ff8ada_18 true true false (fun _ => none) = none := by decide
example : assess_f2e590ff8ada_18 true true true (fun _ => some true) = none := by decide
example : assess_f2e590ff8ada_18 true false false (fun _ => some true) = none := by decide

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十二条（节选）　家庭应当在民族团结进步中发挥积极作用
明示应办分句的履行与缺失
-/
def assess_097263a8fa0a_52 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在民族团结进步中发挥积极作用").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_097263a8fa0a_52 (s c e : Bool) (f : String → Option Bool) :
    assess_097263a8fa0a_52 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在民族团结进步中发挥积极作用" = some true := by
  cases h : f "在民族团结进步中发挥积极作用" with
  | none => simp [assess_097263a8fa0a_52, h]
  | some v => cases v <;> simp [assess_097263a8fa0a_52, h, and_assoc]
example : assess_097263a8fa0a_52 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_097263a8fa0a_52 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_097263a8fa0a_52 true true false (fun _ => none) = none := by decide
example : assess_097263a8fa0a_52 true true true (fun _ => some true) = none := by decide
example : assess_097263a8fa0a_52 true false false (fun _ => some true) = none := by decide

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十一条（节选）　不得擅自倾倒、丢弃、填埋
明示禁止分句的触发与排除
-/
def assess_36263f3e8730_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自倾倒、丢弃、填埋").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_36263f3e8730_41 (s c e : Bool) (f : String → Option Bool) :
    assess_36263f3e8730_41 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自倾倒、丢弃、填埋" = some true := by
  cases h : f "擅自倾倒、丢弃、填埋" with
  | none => simp [assess_36263f3e8730_41, h]
  | some v => cases v <;> simp [assess_36263f3e8730_41, h, and_assoc]
example : assess_36263f3e8730_41 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_36263f3e8730_41 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_36263f3e8730_41 true true false (fun _ => none) = none := by decide
example : assess_36263f3e8730_41 true true true (fun _ => some true) = none := by decide
example : assess_36263f3e8730_41 true false false (fun _ => some true) = none := by decide

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第二十四条（节选）　应当树立大食物观
明示应办分句的履行与缺失
-/
def assess_27724aaca072_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "树立大食物观").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_27724aaca072_24 (s c e : Bool) (f : String → Option Bool) :
    assess_27724aaca072_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "树立大食物观" = some true := by
  cases h : f "树立大食物观" with
  | none => simp [assess_27724aaca072_24, h]
  | some v => cases v <;> simp [assess_27724aaca072_24, h, and_assoc]
example : assess_27724aaca072_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_27724aaca072_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_27724aaca072_24 true true false (fun _ => none) = none := by decide
example : assess_27724aaca072_24 true true true (fun _ => some true) = none := by decide
example : assess_27724aaca072_24 true false false (fun _ => some true) = none := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十九条（节选）　应当如实记载承租人、购买人、借用人或者受让人的信息、设备信息、主要用途等情况
明示应办分句的履行与缺失
-/
def assess_ebdd3694c9a4_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "如实记载承租人、购买人、借用人或者受让人的信息、设备信息、主要用途等情况").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ebdd3694c9a4_29 (s c e : Bool) (f : String → Option Bool) :
    assess_ebdd3694c9a4_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "如实记载承租人、购买人、借用人或者受让人的信息、设备信息、主要用途等情况" = some true := by
  cases h : f "如实记载承租人、购买人、借用人或者受让人的信息、设备信息、主要用途等情况" with
  | none => simp [assess_ebdd3694c9a4_29, h]
  | some v => cases v <;> simp [assess_ebdd3694c9a4_29, h, and_assoc]
example : assess_ebdd3694c9a4_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ebdd3694c9a4_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ebdd3694c9a4_29 true true false (fun _ => none) = none := by decide
example : assess_ebdd3694c9a4_29 true true true (fun _ => some true) = none := by decide
example : assess_ebdd3694c9a4_29 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
