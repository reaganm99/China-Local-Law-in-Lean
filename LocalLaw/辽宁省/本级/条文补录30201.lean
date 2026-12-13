import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十七条（节选）　应当持相应证明材料到省公安机关备案
明示应办分句的履行与缺失
-/
def assess_e126017d3aba_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "持相应证明材料到省公安机关备案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e126017d3aba_17 (s c e : Bool) (f : String → Option Bool) :
    assess_e126017d3aba_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "持相应证明材料到省公安机关备案" = some true := by
  cases h : f "持相应证明材料到省公安机关备案" with
  | none => simp [assess_e126017d3aba_17, h]
  | some v => cases v <;> simp [assess_e126017d3aba_17, h, and_assoc]
example : assess_e126017d3aba_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e126017d3aba_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e126017d3aba_17 true true false (fun _ => none) = none := by decide
example : assess_e126017d3aba_17 true true true (fun _ => some true) = none := by decide
example : assess_e126017d3aba_17 true false false (fun _ => some true) = none := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十三条（节选）　任何单位和个人都有权对正在发生的家庭暴力行为进行劝阻
明示权利分句的行使与保留
-/
def assess_d7cc887e46a1_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对正在发生的家庭暴力行为进行劝阻").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_d7cc887e46a1_13 (s c e : Bool) (f : String → Option Bool) :
    assess_d7cc887e46a1_13 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对正在发生的家庭暴力行为进行劝阻" = some true := by
  cases h : f "对正在发生的家庭暴力行为进行劝阻" with
  | none => simp [assess_d7cc887e46a1_13, h]
  | some v => cases v <;> simp [assess_d7cc887e46a1_13, h, and_assoc]
example : assess_d7cc887e46a1_13 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_d7cc887e46a1_13 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_d7cc887e46a1_13 true true false (fun _ => none) = none := by decide
example : assess_d7cc887e46a1_13 true true true (fun _ => some true) = none := by decide
example : assess_d7cc887e46a1_13 true false false (fun _ => some true) = none := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十五条（节选）　应当对其予以训诫
明示应办分句的履行与缺失
-/
def assess_d7cc887e46a1_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对其予以训诫").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_d7cc887e46a1_15 (s c e : Bool) (f : String → Option Bool) :
    assess_d7cc887e46a1_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对其予以训诫" = some true := by
  cases h : f "对其予以训诫" with
  | none => simp [assess_d7cc887e46a1_15, h]
  | some v => cases v <;> simp [assess_d7cc887e46a1_15, h, and_assoc]
example : assess_d7cc887e46a1_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_d7cc887e46a1_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_d7cc887e46a1_15 true true false (fun _ => none) = none := by decide
example : assess_d7cc887e46a1_15 true true true (fun _ => some true) = none := by decide
example : assess_d7cc887e46a1_15 true false false (fun _ => some true) = none := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十七条（节选）　应当通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构
明示应办分句的履行与缺失
-/
def assess_d7cc887e46a1_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_d7cc887e46a1_17 (s c e : Bool) (f : String → Option Bool) :
    assess_d7cc887e46a1_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构" = some true := by
  cases h : f "通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构" with
  | none => simp [assess_d7cc887e46a1_17, h]
  | some v => cases v <;> simp [assess_d7cc887e46a1_17, h, and_assoc]
example : assess_d7cc887e46a1_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_d7cc887e46a1_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_d7cc887e46a1_17 true true false (fun _ => none) = none := by decide
example : assess_d7cc887e46a1_17 true true true (fun _ => some true) = none := by decide
example : assess_d7cc887e46a1_17 true false false (fun _ => some true) = none := by decide

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第二十条（节选）　应当事先告知学生在活动中需要注意的安全事项
明示应办分句的履行与缺失
-/
def assess_343cf70ce6f5_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "事先告知学生在活动中需要注意的安全事项").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_343cf70ce6f5_20 (s c e : Bool) (f : String → Option Bool) :
    assess_343cf70ce6f5_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "事先告知学生在活动中需要注意的安全事项" = some true := by
  cases h : f "事先告知学生在活动中需要注意的安全事项" with
  | none => simp [assess_343cf70ce6f5_20, h]
  | some v => cases v <;> simp [assess_343cf70ce6f5_20, h, and_assoc]
example : assess_343cf70ce6f5_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_343cf70ce6f5_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_343cf70ce6f5_20 true true false (fun _ => none) = none := by decide
example : assess_343cf70ce6f5_20 true true true (fun _ => some true) = none := by decide
example : assess_343cf70ce6f5_20 true false false (fun _ => some true) = none := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十六条（节选）　不得直接排入城镇污水收集管网或者外环境
明示禁止分句的触发与排除
-/
def assess_759fe2726129_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "直接排入城镇污水收集管网或者外环境").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_759fe2726129_26 (s c e : Bool) (f : String → Option Bool) :
    assess_759fe2726129_26 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "直接排入城镇污水收集管网或者外环境" = some true := by
  cases h : f "直接排入城镇污水收集管网或者外环境" with
  | none => simp [assess_759fe2726129_26, h]
  | some v => cases v <;> simp [assess_759fe2726129_26, h, and_assoc]
example : assess_759fe2726129_26 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_759fe2726129_26 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_759fe2726129_26 true true false (fun _ => none) = none := by decide
example : assess_759fe2726129_26 true true true (fun _ => some true) = none := by decide
example : assess_759fe2726129_26 true false false (fun _ => some true) = none := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十五条（节选）　必须事先向渔港监督机构提出申请
明示必办分句的履行与缺失
-/
def assess_6749f98a0a72_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "事先向渔港监督机构提出申请").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6749f98a0a72_15 (s c e : Bool) (f : String → Option Bool) :
    assess_6749f98a0a72_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "事先向渔港监督机构提出申请" = some true := by
  cases h : f "事先向渔港监督机构提出申请" with
  | none => simp [assess_6749f98a0a72_15, h]
  | some v => cases v <;> simp [assess_6749f98a0a72_15, h, and_assoc]
example : assess_6749f98a0a72_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6749f98a0a72_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6749f98a0a72_15 true true false (fun _ => none) = none := by decide
example : assess_6749f98a0a72_15 true true true (fun _ => some true) = none := by decide
example : assess_6749f98a0a72_15 true false false (fun _ => some true) = none := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十一条（节选）　应当宽容审慎进行认定、记录和惩戒
明示应办分句的履行与缺失
-/
def assess_3605e77d032a_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "宽容审慎进行认定、记录和惩戒").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3605e77d032a_31 (s c e : Bool) (f : String → Option Bool) :
    assess_3605e77d032a_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "宽容审慎进行认定、记录和惩戒" = some true := by
  cases h : f "宽容审慎进行认定、记录和惩戒" with
  | none => simp [assess_3605e77d032a_31, h]
  | some v => cases v <;> simp [assess_3605e77d032a_31, h, and_assoc]
example : assess_3605e77d032a_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3605e77d032a_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3605e77d032a_31 true true false (fun _ => none) = none := by decide
example : assess_3605e77d032a_31 true true true (fun _ => some true) = none := by decide
example : assess_3605e77d032a_31 true false false (fun _ => some true) = none := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十一条（节选）　鼓励高等院校、科研机构、企业以及科研人员开展科技攻关
明示鼓励分句的参与记录
-/
def assess_7cb127f765c1_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "高等院校、科研机构、企业以及科研人员开展科技攻关").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_7cb127f765c1_11 (s c e : Bool) (f : String → Option Bool) :
    assess_7cb127f765c1_11 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "高等院校、科研机构、企业以及科研人员开展科技攻关" = some true := by
  cases h : f "高等院校、科研机构、企业以及科研人员开展科技攻关" with
  | none => simp [assess_7cb127f765c1_11, h]
  | some v => cases v <;> simp [assess_7cb127f765c1_11, h, and_assoc]
example : assess_7cb127f765c1_11 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_7cb127f765c1_11 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_7cb127f765c1_11 true true false (fun _ => none) = none := by decide
example : assess_7cb127f765c1_11 true true true (fun _ => some true) = none := by decide
example : assess_7cb127f765c1_11 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
