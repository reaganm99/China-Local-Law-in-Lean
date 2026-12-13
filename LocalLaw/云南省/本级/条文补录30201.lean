import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五条（节选）　鼓励开展全产业链集成创新
明示鼓励分句的参与记录
-/
def assess_91637a509686_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "开展全产业链集成创新").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_91637a509686_5 (s c e : Bool) (f : String → Option Bool) :
    assess_91637a509686_5 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "开展全产业链集成创新" = some true := by
  cases h : f "开展全产业链集成创新" with
  | none => simp [assess_91637a509686_5, h]
  | some v => cases v <;> simp [assess_91637a509686_5, h, and_assoc]
example : assess_91637a509686_5 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_91637a509686_5 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_91637a509686_5 true true false (fun _ => none) = none := by decide
example : assess_91637a509686_5 true true true (fun _ => some true) = none := by decide
example : assess_91637a509686_5 true false false (fun _ => some true) = none := by decide

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十八条（节选）　应当以高于财政经常性支出增长的速度逐年增长
明示应办分句的履行与缺失
-/
def assess_7a5747c9611a_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以高于财政经常性支出增长的速度逐年增长").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7a5747c9611a_38 (s c e : Bool) (f : String → Option Bool) :
    assess_7a5747c9611a_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以高于财政经常性支出增长的速度逐年增长" = some true := by
  cases h : f "以高于财政经常性支出增长的速度逐年增长" with
  | none => simp [assess_7a5747c9611a_38, h]
  | some v => cases v <;> simp [assess_7a5747c9611a_38, h, and_assoc]
example : assess_7a5747c9611a_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7a5747c9611a_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7a5747c9611a_38 true true false (fun _ => none) = none := by decide
example : assess_7a5747c9611a_38 true true true (fun _ => some true) = none := by decide
example : assess_7a5747c9611a_38 true false false (fun _ => some true) = none := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十七条（节选）　不得转移、出售
明示禁止分句的触发与排除
-/
def assess_423421a802a5_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "转移、出售").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_423421a802a5_27 (s c e : Bool) (f : String → Option Bool) :
    assess_423421a802a5_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "转移、出售" = some true := by
  cases h : f "转移、出售" with
  | none => simp [assess_423421a802a5_27, h]
  | some v => cases v <;> simp [assess_423421a802a5_27, h, and_assoc]
example : assess_423421a802a5_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_423421a802a5_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_423421a802a5_27 true true false (fun _ => none) = none := by decide
example : assess_423421a802a5_27 true true true (fun _ => some true) = none := by decide
example : assess_423421a802a5_27 true false false (fun _ => some true) = none := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四条（节选）　禁止任何形式的家庭暴力
禁止性分句的行为核对
-/
def assess_169c35ea7c19_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "任何形式的家庭暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_169c35ea7c19_4 (s c e : Bool) (f : String → Option Bool) :
    assess_169c35ea7c19_4 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "任何形式的家庭暴力" = some true := by
  cases h : f "任何形式的家庭暴力" with
  | none => simp [assess_169c35ea7c19_4, h]
  | some v => cases v <;> simp [assess_169c35ea7c19_4, h, and_assoc]
example : assess_169c35ea7c19_4 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_169c35ea7c19_4 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_169c35ea7c19_4 true true false (fun _ => none) = none := by decide
example : assess_169c35ea7c19_4 true true true (fun _ => some true) = none := by decide
example : assess_169c35ea7c19_4 true false false (fun _ => some true) = none := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第二十一条（节选）　应当给予批评教育
明示应办分句的履行与缺失
-/
def assess_169c35ea7c19_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予批评教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_169c35ea7c19_21 (s c e : Bool) (f : String → Option Bool) :
    assess_169c35ea7c19_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予批评教育" = some true := by
  cases h : f "给予批评教育" with
  | none => simp [assess_169c35ea7c19_21, h]
  | some v => cases v <;> simp [assess_169c35ea7c19_21, h, and_assoc]
example : assess_169c35ea7c19_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_169c35ea7c19_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_169c35ea7c19_21 true true false (fun _ => none) = none := by decide
example : assess_169c35ea7c19_21 true true true (fun _ => some true) = none := by decide
example : assess_169c35ea7c19_21 true false false (fun _ => some true) = none := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十七条（节选）　应当委托有相应资质的单位处置
明示应办分句的履行与缺失
-/
def assess_88f520676101_67 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "委托有相应资质的单位处置").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_88f520676101_67 (s c e : Bool) (f : String → Option Bool) :
    assess_88f520676101_67 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "委托有相应资质的单位处置" = some true := by
  cases h : f "委托有相应资质的单位处置" with
  | none => simp [assess_88f520676101_67, h]
  | some v => cases v <;> simp [assess_88f520676101_67, h, and_assoc]
example : assess_88f520676101_67 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_88f520676101_67 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_88f520676101_67 true true false (fun _ => none) = none := by decide
example : assess_88f520676101_67 true true true (fun _ => some true) = none := by decide
example : assess_88f520676101_67 true false false (fun _ => some true) = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十二条（节选）　鼓励符合国家规定条件的单位申请建立保种或者种源基地
明示鼓励分句的参与记录
-/
def assess_401aef5601ea_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家规定条件的单位申请建立保种或者种源基地").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_401aef5601ea_12 (s c e : Bool) (f : String → Option Bool) :
    assess_401aef5601ea_12 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家规定条件的单位申请建立保种或者种源基地" = some true := by
  cases h : f "符合国家规定条件的单位申请建立保种或者种源基地" with
  | none => simp [assess_401aef5601ea_12, h]
  | some v => cases v <;> simp [assess_401aef5601ea_12, h, and_assoc]
example : assess_401aef5601ea_12 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_401aef5601ea_12 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_401aef5601ea_12 true true false (fun _ => none) = none := by decide
example : assess_401aef5601ea_12 true true true (fun _ => some true) = none := by decide
example : assess_401aef5601ea_12 true false false (fun _ => some true) = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十七条（节选）　不得在同一笼器具内混合装运
明示禁止分句的触发与排除
-/
def assess_401aef5601ea_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在同一笼器具内混合装运").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_401aef5601ea_17 (s c e : Bool) (f : String → Option Bool) :
    assess_401aef5601ea_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在同一笼器具内混合装运" = some true := by
  cases h : f "在同一笼器具内混合装运" with
  | none => simp [assess_401aef5601ea_17, h]
  | some v => cases v <;> simp [assess_401aef5601ea_17, h, and_assoc]
example : assess_401aef5601ea_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_401aef5601ea_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_401aef5601ea_17 true true false (fun _ => none) = none := by decide
example : assess_401aef5601ea_17 true true true (fun _ => some true) = none := by decide
example : assess_401aef5601ea_17 true false false (fun _ => some true) = none := by decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三条（节选）　可以利用业余时间从事技术贸易
明示选择分句的行使与保留
-/
def assess_082ac1a05497_3 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用业余时间从事技术贸易").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_082ac1a05497_3 (s c e : Bool) (f : String → Option Bool) :
    assess_082ac1a05497_3 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用业余时间从事技术贸易" = some true := by
  cases h : f "利用业余时间从事技术贸易" with
  | none => simp [assess_082ac1a05497_3, h]
  | some v => cases v <;> simp [assess_082ac1a05497_3, h, and_assoc]
example : assess_082ac1a05497_3 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_082ac1a05497_3 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_082ac1a05497_3 true true false (fun _ => none) = none := by decide
example : assess_082ac1a05497_3 true true true (fun _ => some true) = none := by decide
example : assess_082ac1a05497_3 true false false (fun _ => some true) = none := by decide

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十二条（节选）　自然资源、发展改革、住房城乡建设等部门规划建设新型城镇应当体现当地民族特色和区域特点
明示应办分句的履行与缺失
-/
def assess_2591f34581ed_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "体现当地民族特色和区域特点").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2591f34581ed_12 (s c e : Bool) (f : String → Option Bool) :
    assess_2591f34581ed_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "体现当地民族特色和区域特点" = some true := by
  cases h : f "体现当地民族特色和区域特点" with
  | none => simp [assess_2591f34581ed_12, h]
  | some v => cases v <;> simp [assess_2591f34581ed_12, h, and_assoc]
example : assess_2591f34581ed_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2591f34581ed_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2591f34581ed_12 true true false (fun _ => none) = none := by decide
example : assess_2591f34581ed_12 true true true (fun _ => some true) = none := by decide
example : assess_2591f34581ed_12 true false false (fun _ => some true) = none := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十六条（节选）　应当符合国家电力线路设计规范和技术规程
明示应办分句的履行与缺失
-/
def assess_b5cedd6ce132_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家电力线路设计规范和技术规程").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b5cedd6ce132_16 (s c e : Bool) (f : String → Option Bool) :
    assess_b5cedd6ce132_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家电力线路设计规范和技术规程" = some true := by
  cases h : f "符合国家电力线路设计规范和技术规程" with
  | none => simp [assess_b5cedd6ce132_16, h]
  | some v => cases v <;> simp [assess_b5cedd6ce132_16, h, and_assoc]
example : assess_b5cedd6ce132_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b5cedd6ce132_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b5cedd6ce132_16 true true false (fun _ => none) = none := by decide
example : assess_b5cedd6ce132_16 true true true (fun _ => some true) = none := by decide
example : assess_b5cedd6ce132_16 true false false (fun _ => some true) = none := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十九条（节选）　应当执行国家有关许可、备案等规定
明示应办分句的履行与缺失
-/
def assess_0b7bf317dc4a_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "执行国家有关许可、备案等规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0b7bf317dc4a_29 (s c e : Bool) (f : String → Option Bool) :
    assess_0b7bf317dc4a_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "执行国家有关许可、备案等规定" = some true := by
  cases h : f "执行国家有关许可、备案等规定" with
  | none => simp [assess_0b7bf317dc4a_29, h]
  | some v => cases v <;> simp [assess_0b7bf317dc4a_29, h, and_assoc]
example : assess_0b7bf317dc4a_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0b7bf317dc4a_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0b7bf317dc4a_29 true true false (fun _ => none) = none := by decide
example : assess_0b7bf317dc4a_29 true true true (fun _ => some true) = none := by decide
example : assess_0b7bf317dc4a_29 true false false (fun _ => some true) = none := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十四条（节选）　不得发布广告
明示禁止分句的触发与排除
-/
def assess_517a249f2352_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "发布广告").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_517a249f2352_24 (s c e : Bool) (f : String → Option Bool) :
    assess_517a249f2352_24 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "发布广告" = some true := by
  cases h : f "发布广告" with
  | none => simp [assess_517a249f2352_24, h]
  | some v => cases v <;> simp [assess_517a249f2352_24, h, and_assoc]
example : assess_517a249f2352_24 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_517a249f2352_24 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_517a249f2352_24 true true false (fun _ => none) = none := by decide
example : assess_517a249f2352_24 true true true (fun _ => some true) = none := by decide
example : assess_517a249f2352_24 true false false (fun _ => some true) = none := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第八条（节选）　行业协会名称应当表明其所属行业
明示应办分句的履行与缺失
-/
def assess_a92ef30ec1ab_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "表明其所属行业").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a92ef30ec1ab_8 (s c e : Bool) (f : String → Option Bool) :
    assess_a92ef30ec1ab_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "表明其所属行业" = some true := by
  cases h : f "表明其所属行业" with
  | none => simp [assess_a92ef30ec1ab_8, h]
  | some v => cases v <;> simp [assess_a92ef30ec1ab_8, h, and_assoc]
example : assess_a92ef30ec1ab_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a92ef30ec1ab_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a92ef30ec1ab_8 true true false (fun _ => none) = none := by decide
example : assess_a92ef30ec1ab_8 true true true (fun _ => some true) = none := by decide
example : assess_a92ef30ec1ab_8 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
