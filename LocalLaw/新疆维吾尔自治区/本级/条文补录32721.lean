import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第五条（节选）　县级以上人民政府应当把义务植树工作纳入国民经济和社会发展规划
明示应办分句的履行与缺失
-/
def assess_0c077ca88687_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "把义务植树工作纳入国民经济和社会发展规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0c077ca88687_5 (s c e : Bool) (f : String → Option Bool) :
    assess_0c077ca88687_5 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "把义务植树工作纳入国民经济和社会发展规划" = some true := by
  cases h : f "把义务植树工作纳入国民经济和社会发展规划" with
  | none => simp [assess_0c077ca88687_5, h]
  | some v => cases v <;> simp [assess_0c077ca88687_5, h, and_assoc]
example : assess_0c077ca88687_5 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0c077ca88687_5 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0c077ca88687_5 true true false (fun _ => none) = none := by decide
example : assess_0c077ca88687_5 true true true (fun _ => some true) = none := by decide
example : assess_0c077ca88687_5 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十条（节选）　县级以上人民政府绿化委员会办事机构应当对义务植树实施栽植指导
明示应办分句的履行与缺失
-/
def assess_0c077ca88687_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对义务植树实施栽植指导").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0c077ca88687_10 (s c e : Bool) (f : String → Option Bool) :
    assess_0c077ca88687_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对义务植树实施栽植指导" = some true := by
  cases h : f "对义务植树实施栽植指导" with
  | none => simp [assess_0c077ca88687_10, h]
  | some v => cases v <;> simp [assess_0c077ca88687_10, h, and_assoc]
example : assess_0c077ca88687_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0c077ca88687_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0c077ca88687_10 true true false (fun _ => none) = none := by decide
example : assess_0c077ca88687_10 true true true (fun _ => some true) = none := by decide
example : assess_0c077ca88687_10 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十六条（节选）　任何单位和个人都应当爱护树木
明示应办分句的履行与缺失
-/
def assess_0c077ca88687_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "爱护树木").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0c077ca88687_16 (s c e : Bool) (f : String → Option Bool) :
    assess_0c077ca88687_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "爱护树木" = some true := by
  cases h : f "爱护树木" with
  | none => simp [assess_0c077ca88687_16, h]
  | some v => cases v <;> simp [assess_0c077ca88687_16, h, and_assoc]
example : assess_0c077ca88687_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0c077ca88687_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0c077ca88687_16 true true false (fun _ => none) = none := by decide
example : assess_0c077ca88687_16 true true true (fun _ => some true) = none := by decide
example : assess_0c077ca88687_16 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十五条（节选）　应当依法划定自然保护区
明示应办分句的履行与缺失
-/
def assess_4bcab60e3e1d_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法划定自然保护区").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4bcab60e3e1d_15 (s c e : Bool) (f : String → Option Bool) :
    assess_4bcab60e3e1d_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法划定自然保护区" = some true := by
  cases h : f "依法划定自然保护区" with
  | none => simp [assess_4bcab60e3e1d_15, h]
  | some v => cases v <;> simp [assess_4bcab60e3e1d_15, h, and_assoc]
example : assess_4bcab60e3e1d_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4bcab60e3e1d_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4bcab60e3e1d_15 true true false (fun _ => none) = none := by decide
example : assess_4bcab60e3e1d_15 true true true (fun _ => some true) = none := by decide
example : assess_4bcab60e3e1d_15 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十条（节选）　应当统筹安排平原天然林用水
明示应办分句的履行与缺失
-/
def assess_4bcab60e3e1d_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统筹安排平原天然林用水").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4bcab60e3e1d_20 (s c e : Bool) (f : String → Option Bool) :
    assess_4bcab60e3e1d_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统筹安排平原天然林用水" = some true := by
  cases h : f "统筹安排平原天然林用水" with
  | none => simp [assess_4bcab60e3e1d_20, h]
  | some v => cases v <;> simp [assess_4bcab60e3e1d_20, h, and_assoc]
example : assess_4bcab60e3e1d_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4bcab60e3e1d_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4bcab60e3e1d_20 true true false (fun _ => none) = none := by decide
example : assess_4bcab60e3e1d_20 true true true (fun _ => some true) = none := by decide
example : assess_4bcab60e3e1d_20 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第八条（节选）　应当对志愿者进行专门服务的知识、技能培训和安全教育
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对志愿者进行专门服务的知识、技能培训和安全教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_8 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对志愿者进行专门服务的知识、技能培训和安全教育" = some true := by
  cases h : f "对志愿者进行专门服务的知识、技能培训和安全教育" with
  | none => simp [assess_141abe6d9494_8, h]
  | some v => cases v <;> simp [assess_141abe6d9494_8, h, and_assoc]
example : assess_141abe6d9494_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_8 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_8 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_8 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第九条（节选）　志愿者组织应当建立志愿者注册制度
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立志愿者注册制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_9 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立志愿者注册制度" = some true := by
  cases h : f "建立志愿者注册制度" with
  | none => simp [assess_141abe6d9494_9, h]
  | some v => cases v <;> simp [assess_141abe6d9494_9, h, and_assoc]
example : assess_141abe6d9494_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_9 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_9 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_9 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十条（节选）　县级以上人民政府应当将志愿服务事业纳入国民经济和社会发展规划
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将志愿服务事业纳入国民经济和社会发展规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_20 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将志愿服务事业纳入国民经济和社会发展规划" = some true := by
  cases h : f "将志愿服务事业纳入国民经济和社会发展规划" with
  | none => simp [assess_141abe6d9494_20, h]
  | some v => cases v <;> simp [assess_141abe6d9494_20, h, and_assoc]
example : assess_141abe6d9494_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_20 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_20 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_20 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十七条（节选）　全社会应当尊重志愿者组织和志愿者的劳动
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "尊重志愿者组织和志愿者的劳动").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_27 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "尊重志愿者组织和志愿者的劳动" = some true := by
  cases h : f "尊重志愿者组织和志愿者的劳动" with
  | none => simp [assess_141abe6d9494_27, h]
  | some v => cases v <;> simp [assess_141abe6d9494_27, h, and_assoc]
example : assess_141abe6d9494_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_27 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_27 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_27 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十八条（节选）　接受志愿服务的组织和个人应当尊重志愿者的人格尊严
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "尊重志愿者的人格尊严").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_28 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "尊重志愿者的人格尊严" = some true := by
  cases h : f "尊重志愿者的人格尊严" with
  | none => simp [assess_141abe6d9494_28, h]
  | some v => cases v <;> simp [assess_141abe6d9494_28, h, and_assoc]
example : assess_141abe6d9494_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_28 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_28 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_28 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十九条（节选）　县级以上人民政府或者有关部门应当对表现突出的志愿者组织、志愿者以及对志愿服务事业有突出贡献的其他组织和个人给予表彰和奖励
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对表现突出的志愿者组织、志愿者以及对志愿服务事业有突出贡献的其他组织和个人给予表彰和奖励").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_29 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对表现突出的志愿者组织、志愿者以及对志愿服务事业有突出贡献的其他组织和个人给予表彰和奖励" = some true := by
  cases h : f "对表现突出的志愿者组织、志愿者以及对志愿服务事业有突出贡献的其他组织和个人给予表彰和奖励" with
  | none => simp [assess_141abe6d9494_29, h]
  | some v => cases v <;> simp [assess_141abe6d9494_29, h, and_assoc]
example : assess_141abe6d9494_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_29 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_29 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_29 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十二条（节选）　广播、电视、报刊、网站等媒体应当积极开展志愿服务活动的公益性宣传
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "积极开展志愿服务活动的公益性宣传").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_32 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "积极开展志愿服务活动的公益性宣传" = some true := by
  cases h : f "积极开展志愿服务活动的公益性宣传" with
  | none => simp [assess_141abe6d9494_32, h]
  | some v => cases v <;> simp [assess_141abe6d9494_32, h, and_assoc]
example : assess_141abe6d9494_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_32 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_32 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_32 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十四条（节选）　应当依法承担责任
明示应办分句的履行与缺失
-/
def assess_141abe6d9494_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法承担责任").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_141abe6d9494_34 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法承担责任" = some true := by
  cases h : f "依法承担责任" with
  | none => simp [assess_141abe6d9494_34, h]
  | some v => cases v <;> simp [assess_141abe6d9494_34, h, and_assoc]
example : assess_141abe6d9494_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_141abe6d9494_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_141abe6d9494_34 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_34 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_34 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第九条（节选）　应当建立和完善木卡姆艺术专业传承机制
明示应办分句的履行与缺失
-/
def assess_76852e1327f0_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立和完善木卡姆艺术专业传承机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_76852e1327f0_9 (s c e : Bool) (f : String → Option Bool) :
    assess_76852e1327f0_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立和完善木卡姆艺术专业传承机制" = some true := by
  cases h : f "建立和完善木卡姆艺术专业传承机制" with
  | none => simp [assess_76852e1327f0_9, h]
  | some v => cases v <;> simp [assess_76852e1327f0_9, h, and_assoc]
example : assess_76852e1327f0_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_76852e1327f0_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_76852e1327f0_9 true true false (fun _ => none) = none := by decide
example : assess_76852e1327f0_9 true true true (fun _ => some true) = none := by decide
example : assess_76852e1327f0_9 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十二条（节选）　新闻出版、广播电视、互联网等公共传媒应当采取多种形式宣传木卡姆艺术知识
明示应办分句的履行与缺失
-/
def assess_76852e1327f0_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取多种形式宣传木卡姆艺术知识").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_76852e1327f0_12 (s c e : Bool) (f : String → Option Bool) :
    assess_76852e1327f0_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取多种形式宣传木卡姆艺术知识" = some true := by
  cases h : f "采取多种形式宣传木卡姆艺术知识" with
  | none => simp [assess_76852e1327f0_12, h]
  | some v => cases v <;> simp [assess_76852e1327f0_12, h, and_assoc]
example : assess_76852e1327f0_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_76852e1327f0_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_76852e1327f0_12 true true false (fun _ => none) = none := by decide
example : assess_76852e1327f0_12 true true true (fun _ => some true) = none := by decide
example : assess_76852e1327f0_12 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十条（节选）　应当依法保护木卡姆艺术传承人的知识产权
明示应办分句的履行与缺失
-/
def assess_76852e1327f0_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法保护木卡姆艺术传承人的知识产权").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_76852e1327f0_20 (s c e : Bool) (f : String → Option Bool) :
    assess_76852e1327f0_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法保护木卡姆艺术传承人的知识产权" = some true := by
  cases h : f "依法保护木卡姆艺术传承人的知识产权" with
  | none => simp [assess_76852e1327f0_20, h]
  | some v => cases v <;> simp [assess_76852e1327f0_20, h, and_assoc]
example : assess_76852e1327f0_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_76852e1327f0_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_76852e1327f0_20 true true false (fun _ => none) = none := by decide
example : assess_76852e1327f0_20 true true true (fun _ => some true) = none := by decide
example : assess_76852e1327f0_20 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
