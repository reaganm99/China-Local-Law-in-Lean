import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第九条（节选）　编制流域、区域规划应当组织进行环境影响评价
明示应办分句的履行与缺失
-/
def assess_7ddfa9096da2_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "组织进行环境影响评价").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7ddfa9096da2_9 (s c e : Bool) (f : String → Option Bool) :
    assess_7ddfa9096da2_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "组织进行环境影响评价" = some true := by
  cases h : f "组织进行环境影响评价" with
  | none => simp [assess_7ddfa9096da2_9, h]
  | some v => cases v <;> simp [assess_7ddfa9096da2_9, h, and_assoc]
example : assess_7ddfa9096da2_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7ddfa9096da2_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7ddfa9096da2_9 true true false (fun _ => none) = none := by decide
example : assess_7ddfa9096da2_9 true true true (fun _ => some true) = none := by decide
example : assess_7ddfa9096da2_9 true false false (fun _ => some true) = none := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十九条（节选）　应当建立并执行从业人员健康管理制度
明示应办分句的履行与缺失
-/
def assess_6697d04bee62_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立并执行从业人员健康管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6697d04bee62_19 (s c e : Bool) (f : String → Option Bool) :
    assess_6697d04bee62_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立并执行从业人员健康管理制度" = some true := by
  cases h : f "建立并执行从业人员健康管理制度" with
  | none => simp [assess_6697d04bee62_19, h]
  | some v => cases v <;> simp [assess_6697d04bee62_19, h, and_assoc]
example : assess_6697d04bee62_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6697d04bee62_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6697d04bee62_19 true true false (fun _ => none) = none := by decide
example : assess_6697d04bee62_19 true true true (fun _ => some true) = none := by decide
example : assess_6697d04bee62_19 true false false (fun _ => some true) = none := by decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第三十四条（节选）　可以参照本条例执行
明示选择分句的行使与保留
-/
def assess_09e86461a432_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "参照本条例执行").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_09e86461a432_34 (s c e : Bool) (f : String → Option Bool) :
    assess_09e86461a432_34 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "参照本条例执行" = some true := by
  cases h : f "参照本条例执行" with
  | none => simp [assess_09e86461a432_34, h]
  | some v => cases v <;> simp [assess_09e86461a432_34, h, and_assoc]
example : assess_09e86461a432_34 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_09e86461a432_34 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_09e86461a432_34 true true false (fun _ => none) = none := by decide
example : assess_09e86461a432_34 true true true (fun _ => some true) = none := by decide
example : assess_09e86461a432_34 true false false (fun _ => some true) = none := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十九条（节选）　应当给予批评教育
明示应办分句的履行与缺失
-/
def assess_ba712d508c39_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予批评教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ba712d508c39_19 (s c e : Bool) (f : String → Option Bool) :
    assess_ba712d508c39_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予批评教育" = some true := by
  cases h : f "给予批评教育" with
  | none => simp [assess_ba712d508c39_19, h]
  | some v => cases v <;> simp [assess_ba712d508c39_19, h, and_assoc]
example : assess_ba712d508c39_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ba712d508c39_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ba712d508c39_19 true true false (fun _ => none) = none := by decide
example : assess_ba712d508c39_19 true true true (fun _ => some true) = none := by decide
example : assess_ba712d508c39_19 true false false (fun _ => some true) = none := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十二条（节选）　家庭暴力加害人不得威胁前款有关单位工作人员的人身安全
明示禁止分句的触发与排除
-/
def assess_ba712d508c39_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "威胁前款有关单位工作人员的人身安全").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ba712d508c39_22 (s c e : Bool) (f : String → Option Bool) :
    assess_ba712d508c39_22 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "威胁前款有关单位工作人员的人身安全" = some true := by
  cases h : f "威胁前款有关单位工作人员的人身安全" with
  | none => simp [assess_ba712d508c39_22, h]
  | some v => cases v <;> simp [assess_ba712d508c39_22, h, and_assoc]
example : assess_ba712d508c39_22 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ba712d508c39_22 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ba712d508c39_22 true true false (fun _ => none) = none := by decide
example : assess_ba712d508c39_22 true true true (fun _ => some true) = none := by decide
example : assess_ba712d508c39_22 true false false (fun _ => some true) = none := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十四条（节选）　应当继续负担相应的赡养、扶养、抚养费用
明示应办分句的履行与缺失
-/
def assess_ba712d508c39_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "继续负担相应的赡养、扶养、抚养费用").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ba712d508c39_34 (s c e : Bool) (f : String → Option Bool) :
    assess_ba712d508c39_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "继续负担相应的赡养、扶养、抚养费用" = some true := by
  cases h : f "继续负担相应的赡养、扶养、抚养费用" with
  | none => simp [assess_ba712d508c39_34, h]
  | some v => cases v <;> simp [assess_ba712d508c39_34, h, and_assoc]
example : assess_ba712d508c39_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ba712d508c39_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ba712d508c39_34 true true false (fun _ => none) = none := by decide
example : assess_ba712d508c39_34 true true true (fun _ => some true) = none := by decide
example : assess_ba712d508c39_34 true false false (fun _ => some true) = none := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十八条（节选）　应当签收并出具收件凭证
明示应办分句的履行与缺失
-/
def assess_3f7309f9e04f_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "签收并出具收件凭证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3f7309f9e04f_38 (s c e : Bool) (f : String → Option Bool) :
    assess_3f7309f9e04f_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "签收并出具收件凭证" = some true := by
  cases h : f "签收并出具收件凭证" with
  | none => simp [assess_3f7309f9e04f_38, h]
  | some v => cases v <;> simp [assess_3f7309f9e04f_38, h, and_assoc]
example : assess_3f7309f9e04f_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3f7309f9e04f_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3f7309f9e04f_38 true true false (fun _ => none) = none := by decide
example : assess_3f7309f9e04f_38 true true true (fun _ => some true) = none := by decide
example : assess_3f7309f9e04f_38 true false false (fun _ => some true) = none := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十八条（节选）　应当遵照国家有关规定
明示应办分句的履行与缺失
-/
def assess_ffc39548f648_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵照国家有关规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ffc39548f648_28 (s c e : Bool) (f : String → Option Bool) :
    assess_ffc39548f648_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵照国家有关规定" = some true := by
  cases h : f "遵照国家有关规定" with
  | none => simp [assess_ffc39548f648_28, h]
  | some v => cases v <;> simp [assess_ffc39548f648_28, h, and_assoc]
example : assess_ffc39548f648_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ffc39548f648_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ffc39548f648_28 true true false (fun _ => none) = none := by decide
example : assess_ffc39548f648_28 true true true (fun _ => some true) = none := by decide
example : assess_ffc39548f648_28 true false false (fun _ => some true) = none := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十二条（节选）　不得淘汰符合送检条件的应征公民
明示禁止分句的触发与排除
-/
def assess_6d95c28e5955_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "淘汰符合送检条件的应征公民").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6d95c28e5955_12 (s c e : Bool) (f : String → Option Bool) :
    assess_6d95c28e5955_12 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "淘汰符合送检条件的应征公民" = some true := by
  cases h : f "淘汰符合送检条件的应征公民" with
  | none => simp [assess_6d95c28e5955_12, h]
  | some v => cases v <;> simp [assess_6d95c28e5955_12, h, and_assoc]
example : assess_6d95c28e5955_12 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6d95c28e5955_12 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6d95c28e5955_12 true true false (fun _ => none) = none := by decide
example : assess_6d95c28e5955_12 true true true (fun _ => some true) = none := by decide
example : assess_6d95c28e5955_12 true false false (fun _ => some true) = none := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十六条（节选）　不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员
明示禁止分句的触发与排除
-/
def assess_6d95c28e5955_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6d95c28e5955_26 (s c e : Bool) (f : String → Option Bool) :
    assess_6d95c28e5955_26 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员" = some true := by
  cases h : f "录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员" with
  | none => simp [assess_6d95c28e5955_26, h]
  | some v => cases v <;> simp [assess_6d95c28e5955_26, h, and_assoc]
example : assess_6d95c28e5955_26 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6d95c28e5955_26 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6d95c28e5955_26 true true false (fun _ => none) = none := by decide
example : assess_6d95c28e5955_26 true true true (fun _ => some true) = none := by decide
example : assess_6d95c28e5955_26 true false false (fun _ => some true) = none := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十二条（节选）　不得拒绝、推诿
明示禁止分句的触发与排除
-/
def assess_a2efe1393b67_52 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝、推诿").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a2efe1393b67_52 (s c e : Bool) (f : String → Option Bool) :
    assess_a2efe1393b67_52 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝、推诿" = some true := by
  cases h : f "拒绝、推诿" with
  | none => simp [assess_a2efe1393b67_52, h]
  | some v => cases v <;> simp [assess_a2efe1393b67_52, h, and_assoc]
example : assess_a2efe1393b67_52 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a2efe1393b67_52 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a2efe1393b67_52 true true false (fun _ => none) = none := by decide
example : assess_a2efe1393b67_52 true true true (fun _ => some true) = none := by decide
example : assess_a2efe1393b67_52 true false false (fun _ => some true) = none := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十六条（节选）　应当符合国家和省的有关标准与规定
明示应办分句的履行与缺失
-/
def assess_27e71cb82a11_46 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家和省的有关标准与规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_27e71cb82a11_46 (s c e : Bool) (f : String → Option Bool) :
    assess_27e71cb82a11_46 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家和省的有关标准与规定" = some true := by
  cases h : f "符合国家和省的有关标准与规定" with
  | none => simp [assess_27e71cb82a11_46, h]
  | some v => cases v <;> simp [assess_27e71cb82a11_46, h, and_assoc]
example : assess_27e71cb82a11_46 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_27e71cb82a11_46 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_27e71cb82a11_46 true true false (fun _ => none) = none := by decide
example : assess_27e71cb82a11_46 true true true (fun _ => some true) = none := by decide
example : assess_27e71cb82a11_46 true false false (fun _ => some true) = none := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十二条（节选）　禁止擅自圈围、侵占、填堵水面、沼泽、滩涂、洼地
禁止性分句的行为核对
-/
def assess_64dad8361302_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自圈围、侵占、填堵水面、沼泽、滩涂、洼地").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_64dad8361302_12 (s c e : Bool) (f : String → Option Bool) :
    assess_64dad8361302_12 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自圈围、侵占、填堵水面、沼泽、滩涂、洼地" = some true := by
  cases h : f "擅自圈围、侵占、填堵水面、沼泽、滩涂、洼地" with
  | none => simp [assess_64dad8361302_12, h]
  | some v => cases v <;> simp [assess_64dad8361302_12, h, and_assoc]
example : assess_64dad8361302_12 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_64dad8361302_12 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_64dad8361302_12 true true false (fun _ => none) = none := by decide
example : assess_64dad8361302_12 true true true (fun _ => some true) = none := by decide
example : assess_64dad8361302_12 true false false (fun _ => some true) = none := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四条（节选）　不得危害国家主权、安全和发展利益
明示禁止分句的触发与排除
-/
def assess_f33edbcd2fa9_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "危害国家主权、安全和发展利益").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f33edbcd2fa9_4 (s c e : Bool) (f : String → Option Bool) :
    assess_f33edbcd2fa9_4 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "危害国家主权、安全和发展利益" = some true := by
  cases h : f "危害国家主权、安全和发展利益" with
  | none => simp [assess_f33edbcd2fa9_4, h]
  | some v => cases v <;> simp [assess_f33edbcd2fa9_4, h, and_assoc]
example : assess_f33edbcd2fa9_4 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f33edbcd2fa9_4 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f33edbcd2fa9_4 true true false (fun _ => none) = none := by decide
example : assess_f33edbcd2fa9_4 true true true (fun _ => some true) = none := by decide
example : assess_f33edbcd2fa9_4 true false false (fun _ => some true) = none := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第四条（节选）　应当做到反应及时、沉着应对
明示应办分句的履行与缺失
-/
def assess_e2a7e3873933_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "做到反应及时、沉着应对").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e2a7e3873933_4 (s c e : Bool) (f : String → Option Bool) :
    assess_e2a7e3873933_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "做到反应及时、沉着应对" = some true := by
  cases h : f "做到反应及时、沉着应对" with
  | none => simp [assess_e2a7e3873933_4, h]
  | some v => cases v <;> simp [assess_e2a7e3873933_4, h, and_assoc]
example : assess_e2a7e3873933_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e2a7e3873933_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e2a7e3873933_4 true true false (fun _ => none) = none := by decide
example : assess_e2a7e3873933_4 true true true (fun _ => some true) = none := by decide
example : assess_e2a7e3873933_4 true false false (fun _ => some true) = none := by decide

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十二条（节选）　不得重复搜集
明示禁止分句的触发与排除
-/
def assess_61ad0282761c_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "重复搜集").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_61ad0282761c_22 (s c e : Bool) (f : String → Option Bool) :
    assess_61ad0282761c_22 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "重复搜集" = some true := by
  cases h : f "重复搜集" with
  | none => simp [assess_61ad0282761c_22, h]
  | some v => cases v <;> simp [assess_61ad0282761c_22, h, and_assoc]
example : assess_61ad0282761c_22 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_61ad0282761c_22 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_61ad0282761c_22 true true false (fun _ => none) = none := by decide
example : assess_61ad0282761c_22 true true true (fun _ => some true) = none := by decide
example : assess_61ad0282761c_22 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
