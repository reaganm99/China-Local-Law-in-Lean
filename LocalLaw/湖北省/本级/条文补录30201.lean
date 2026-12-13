import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十八条（节选）　鼓励境内外法律服务机构和人才在自贸试验区开展法律专业服务
明示鼓励分句的参与记录
-/
def assess_42a3bf1a96dd_68 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "境内外法律服务机构和人才在自贸试验区开展法律专业服务").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_42a3bf1a96dd_68 (s c e : Bool) (f : String → Option Bool) :
    assess_42a3bf1a96dd_68 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "境内外法律服务机构和人才在自贸试验区开展法律专业服务" = some true := by
  cases h : f "境内外法律服务机构和人才在自贸试验区开展法律专业服务" with
  | none => simp [assess_42a3bf1a96dd_68, h]
  | some v => cases v <;> simp [assess_42a3bf1a96dd_68, h, and_assoc]
example : assess_42a3bf1a96dd_68 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_42a3bf1a96dd_68 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_42a3bf1a96dd_68 true true false (fun _ => none) = none := by decide
example : assess_42a3bf1a96dd_68 true true true (fun _ => some true) = none := by decide
example : assess_42a3bf1a96dd_68 true false false (fun _ => some true) = none := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十四条（节选）　禁止任何单位和个人强制农民无偿投工投劳
禁止性分句的行为核对
-/
def assess_b9f8042eab38_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "任何单位和个人强制农民无偿投工投劳").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_b9f8042eab38_14 (s c e : Bool) (f : String → Option Bool) :
    assess_b9f8042eab38_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "任何单位和个人强制农民无偿投工投劳" = some true := by
  cases h : f "任何单位和个人强制农民无偿投工投劳" with
  | none => simp [assess_b9f8042eab38_14, h]
  | some v => cases v <;> simp [assess_b9f8042eab38_14, h, and_assoc]
example : assess_b9f8042eab38_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_b9f8042eab38_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_b9f8042eab38_14 true true false (fun _ => none) = none := by decide
example : assess_b9f8042eab38_14 true true true (fun _ => some true) = none := by decide
example : assess_b9f8042eab38_14 true false false (fun _ => some true) = none := by decide

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第四十一条（节选）　可以参照本条例执行
明示选择分句的行使与保留
-/
def assess_e4b29cf23f13_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "参照本条例执行").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_e4b29cf23f13_41 (s c e : Bool) (f : String → Option Bool) :
    assess_e4b29cf23f13_41 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "参照本条例执行" = some true := by
  cases h : f "参照本条例执行" with
  | none => simp [assess_e4b29cf23f13_41, h]
  | some v => cases v <;> simp [assess_e4b29cf23f13_41, h, and_assoc]
example : assess_e4b29cf23f13_41 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_e4b29cf23f13_41 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_e4b29cf23f13_41 true true false (fun _ => none) = none := by decide
example : assess_e4b29cf23f13_41 true true true (fun _ => some true) = none := by decide
example : assess_e4b29cf23f13_41 true false false (fun _ => some true) = none := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十五条（节选）　但选举期间能够行使选举权利的间歇性精神病患者应当予以登记
明示应办分句的履行与缺失
-/
def assess_1baae04b3e56_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以登记").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1baae04b3e56_25 (s c e : Bool) (f : String → Option Bool) :
    assess_1baae04b3e56_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以登记" = some true := by
  cases h : f "予以登记" with
  | none => simp [assess_1baae04b3e56_25, h]
  | some v => cases v <;> simp [assess_1baae04b3e56_25, h, and_assoc]
example : assess_1baae04b3e56_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1baae04b3e56_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1baae04b3e56_25 true true false (fun _ => none) = none := by decide
example : assess_1baae04b3e56_25 true true true (fun _ => some true) = none := by decide
example : assess_1baae04b3e56_25 true false false (fun _ => some true) = none := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十七条（节选）　应当采取有效措施防止污染土壤环境
明示应办分句的履行与缺失
-/
def assess_b306c911ce54_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取有效措施防止污染土壤环境").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b306c911ce54_27 (s c e : Bool) (f : String → Option Bool) :
    assess_b306c911ce54_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取有效措施防止污染土壤环境" = some true := by
  cases h : f "采取有效措施防止污染土壤环境" with
  | none => simp [assess_b306c911ce54_27, h]
  | some v => cases v <;> simp [assess_b306c911ce54_27, h, and_assoc]
example : assess_b306c911ce54_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b306c911ce54_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b306c911ce54_27 true true false (fun _ => none) = none := by decide
example : assess_b306c911ce54_27 true true true (fun _ => some true) = none := by decide
example : assess_b306c911ce54_27 true false false (fun _ => some true) = none := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十六条（节选）　必须取得《母婴保健技术服务执业许可证》
明示必办分句的履行与缺失
-/
def assess_55aa4e3a1c75_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "取得《母婴保健技术服务执业许可证》").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_55aa4e3a1c75_26 (s c e : Bool) (f : String → Option Bool) :
    assess_55aa4e3a1c75_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "取得《母婴保健技术服务执业许可证》" = some true := by
  cases h : f "取得《母婴保健技术服务执业许可证》" with
  | none => simp [assess_55aa4e3a1c75_26, h]
  | some v => cases v <;> simp [assess_55aa4e3a1c75_26, h, and_assoc]
example : assess_55aa4e3a1c75_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_55aa4e3a1c75_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_55aa4e3a1c75_26 true true false (fun _ => none) = none := by decide
example : assess_55aa4e3a1c75_26 true true true (fun _ => some true) = none := by decide
example : assess_55aa4e3a1c75_26 true false false (fun _ => some true) = none := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十三条（节选）　应当给予口头警告后放行
明示应办分句的履行与缺失
-/
def assess_c95c89e21102_63 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予口头警告后放行").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c95c89e21102_63 (s c e : Bool) (f : String → Option Bool) :
    assess_c95c89e21102_63 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予口头警告后放行" = some true := by
  cases h : f "给予口头警告后放行" with
  | none => simp [assess_c95c89e21102_63, h]
  | some v => cases v <;> simp [assess_c95c89e21102_63, h, and_assoc]
example : assess_c95c89e21102_63 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c95c89e21102_63 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c95c89e21102_63 true true false (fun _ => none) = none := by decide
example : assess_c95c89e21102_63 true true true (fun _ => some true) = none := by decide
example : assess_c95c89e21102_63 true false false (fun _ => some true) = none := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十四条（节选）　应当严格依法办事
明示应办分句的履行与缺失
-/
def assess_f5ce9bba9c43_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "严格依法办事").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_f5ce9bba9c43_24 (s c e : Bool) (f : String → Option Bool) :
    assess_f5ce9bba9c43_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "严格依法办事" = some true := by
  cases h : f "严格依法办事" with
  | none => simp [assess_f5ce9bba9c43_24, h]
  | some v => cases v <;> simp [assess_f5ce9bba9c43_24, h, and_assoc]
example : assess_f5ce9bba9c43_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_f5ce9bba9c43_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_f5ce9bba9c43_24 true true false (fun _ => none) = none := by decide
example : assess_f5ce9bba9c43_24 true true true (fun _ => some true) = none := by decide
example : assess_f5ce9bba9c43_24 true false false (fun _ => some true) = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十二条（节选）　应当提供质量合格证
明示应办分句的履行与缺失
-/
def assess_2128ffcf33db_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提供质量合格证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2128ffcf33db_12 (s c e : Bool) (f : String → Option Bool) :
    assess_2128ffcf33db_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提供质量合格证" = some true := by
  cases h : f "提供质量合格证" with
  | none => simp [assess_2128ffcf33db_12, h]
  | some v => cases v <;> simp [assess_2128ffcf33db_12, h, and_assoc]
example : assess_2128ffcf33db_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2128ffcf33db_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2128ffcf33db_12 true true false (fun _ => none) = none := by decide
example : assess_2128ffcf33db_12 true true true (fun _ => some true) = none := by decide
example : assess_2128ffcf33db_12 true false false (fun _ => some true) = none := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十九条（节选）　不得招录、聘用为国有企业和事业单位工作人员
明示禁止分句的触发与排除
-/
def assess_968c326561c4_49 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "招录、聘用为国有企业和事业单位工作人员").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_968c326561c4_49 (s c e : Bool) (f : String → Option Bool) :
    assess_968c326561c4_49 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "招录、聘用为国有企业和事业单位工作人员" = some true := by
  cases h : f "招录、聘用为国有企业和事业单位工作人员" with
  | none => simp [assess_968c326561c4_49, h]
  | some v => cases v <;> simp [assess_968c326561c4_49, h, and_assoc]
example : assess_968c326561c4_49 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_968c326561c4_49 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_968c326561c4_49 true true false (fun _ => none) = none := by decide
example : assess_968c326561c4_49 true true true (fun _ => some true) = none := by decide
example : assess_968c326561c4_49 true false false (fun _ => some true) = none := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十二条（节选）　不得随意弃置
明示禁止分句的触发与排除
-/
def assess_1b3e925060c1_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意弃置").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_1b3e925060c1_22 (s c e : Bool) (f : String → Option Bool) :
    assess_1b3e925060c1_22 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意弃置" = some true := by
  cases h : f "随意弃置" with
  | none => simp [assess_1b3e925060c1_22, h]
  | some v => cases v <;> simp [assess_1b3e925060c1_22, h, and_assoc]
example : assess_1b3e925060c1_22 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_1b3e925060c1_22 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_1b3e925060c1_22 true true false (fun _ => none) = none := by decide
example : assess_1b3e925060c1_22 true true true (fun _ => some true) = none := by decide
example : assess_1b3e925060c1_22 true false false (fun _ => some true) = none := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十条（节选）　应当遵守国家限制性规定
明示应办分句的履行与缺失
-/
def assess_84aaa05e14de_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守国家限制性规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_84aaa05e14de_30 (s c e : Bool) (f : String → Option Bool) :
    assess_84aaa05e14de_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守国家限制性规定" = some true := by
  cases h : f "遵守国家限制性规定" with
  | none => simp [assess_84aaa05e14de_30, h]
  | some v => cases v <;> simp [assess_84aaa05e14de_30, h, and_assoc]
example : assess_84aaa05e14de_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_84aaa05e14de_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_84aaa05e14de_30 true true false (fun _ => none) = none := by decide
example : assess_84aaa05e14de_30 true true true (fun _ => some true) = none := by decide
example : assess_84aaa05e14de_30 true false false (fun _ => some true) = none := by decide

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第三十条（节选）　可以免费乘坐城市公共交通工具
明示选择分句的行使与保留
-/
def assess_0bf31ff8f023_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "免费乘坐城市公共交通工具").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0bf31ff8f023_30 (s c e : Bool) (f : String → Option Bool) :
    assess_0bf31ff8f023_30 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "免费乘坐城市公共交通工具" = some true := by
  cases h : f "免费乘坐城市公共交通工具" with
  | none => simp [assess_0bf31ff8f023_30, h]
  | some v => cases v <;> simp [assess_0bf31ff8f023_30, h, and_assoc]
example : assess_0bf31ff8f023_30 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0bf31ff8f023_30 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0bf31ff8f023_30 true true false (fun _ => none) = none := by decide
example : assess_0bf31ff8f023_30 true true true (fun _ => some true) = none := by decide
example : assess_0bf31ff8f023_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
