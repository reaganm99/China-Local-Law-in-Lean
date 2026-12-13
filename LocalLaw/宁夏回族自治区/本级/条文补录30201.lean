import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十七条（节选）　交通运输主管部门应当推行非现场监管
明示应办分句的履行与缺失
-/
def assess_8c9d85b768dd_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "推行非现场监管").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8c9d85b768dd_17 (s c e : Bool) (f : String → Option Bool) :
    assess_8c9d85b768dd_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "推行非现场监管" = some true := by
  cases h : f "推行非现场监管" with
  | none => simp [assess_8c9d85b768dd_17, h]
  | some v => cases v <;> simp [assess_8c9d85b768dd_17, h, and_assoc]
example : assess_8c9d85b768dd_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8c9d85b768dd_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8c9d85b768dd_17 true true false (fun _ => none) = none := by decide
example : assess_8c9d85b768dd_17 true true true (fun _ => some true) = none := by decide
example : assess_8c9d85b768dd_17 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十五条（节选）　不得随意处置
明示禁止分句的触发与排除
-/
def assess_4a2c796ccf81_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意处置").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4a2c796ccf81_15 (s c e : Bool) (f : String → Option Bool) :
    assess_4a2c796ccf81_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意处置" = some true := by
  cases h : f "随意处置" with
  | none => simp [assess_4a2c796ccf81_15, h]
  | some v => cases v <;> simp [assess_4a2c796ccf81_15, h, and_assoc]
example : assess_4a2c796ccf81_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4a2c796ccf81_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4a2c796ccf81_15 true true false (fun _ => none) = none := by decide
example : assess_4a2c796ccf81_15 true true true (fun _ => some true) = none := by decide
example : assess_4a2c796ccf81_15 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十条（节选）　应当立即派人到现场进行调查
明示应办分句的履行与缺失
-/
def assess_4a2c796ccf81_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即派人到现场进行调查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4a2c796ccf81_20 (s c e : Bool) (f : String → Option Bool) :
    assess_4a2c796ccf81_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即派人到现场进行调查" = some true := by
  cases h : f "立即派人到现场进行调查" with
  | none => simp [assess_4a2c796ccf81_20, h]
  | some v => cases v <;> simp [assess_4a2c796ccf81_20, h, and_assoc]
example : assess_4a2c796ccf81_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4a2c796ccf81_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4a2c796ccf81_20 true true false (fun _ => none) = none := by decide
example : assess_4a2c796ccf81_20 true true true (fun _ => some true) = none := by decide
example : assess_4a2c796ccf81_20 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十一条（节选）　劳动合同应当载明用人单位的名称、性质、合同履行地以及劳动者的姓名、性别、年龄、民族、居民身份证号码等基本情况
明示应办分句的履行与缺失
-/
def assess_99e644f36e45_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "载明用人单位的名称、性质、合同履行地以及劳动者的姓名、性别、年龄、民族、居民身份证号码等基本情况").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_99e644f36e45_11 (s c e : Bool) (f : String → Option Bool) :
    assess_99e644f36e45_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "载明用人单位的名称、性质、合同履行地以及劳动者的姓名、性别、年龄、民族、居民身份证号码等基本情况" = some true := by
  cases h : f "载明用人单位的名称、性质、合同履行地以及劳动者的姓名、性别、年龄、民族、居民身份证号码等基本情况" with
  | none => simp [assess_99e644f36e45_11, h]
  | some v => cases v <;> simp [assess_99e644f36e45_11, h, and_assoc]
example : assess_99e644f36e45_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_99e644f36e45_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_99e644f36e45_11 true true false (fun _ => none) = none := by decide
example : assess_99e644f36e45_11 true true true (fun _ => some true) = none := by decide
example : assess_99e644f36e45_11 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十四条（节选）　应当保持外形整洁、美观
明示应办分句的履行与缺失
-/
def assess_788d88d6087e_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "保持外形整洁、美观").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_788d88d6087e_24 (s c e : Bool) (f : String → Option Bool) :
    assess_788d88d6087e_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "保持外形整洁、美观" = some true := by
  cases h : f "保持外形整洁、美观" with
  | none => simp [assess_788d88d6087e_24, h]
  | some v => cases v <;> simp [assess_788d88d6087e_24, h, and_assoc]
example : assess_788d88d6087e_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_788d88d6087e_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_788d88d6087e_24 true true false (fun _ => none) = none := by decide
example : assess_788d88d6087e_24 true true true (fun _ => some true) = none := by decide
example : assess_788d88d6087e_24 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十二条（节选）　可以收取车辆通行费
明示选择分句的行使与保留
-/
def assess_7c328f5835db_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "收取车辆通行费").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_7c328f5835db_12 (s c e : Bool) (f : String → Option Bool) :
    assess_7c328f5835db_12 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "收取车辆通行费" = some true := by
  cases h : f "收取车辆通行费" with
  | none => simp [assess_7c328f5835db_12, h]
  | some v => cases v <;> simp [assess_7c328f5835db_12, h, and_assoc]
example : assess_7c328f5835db_12 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_7c328f5835db_12 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_7c328f5835db_12 true true false (fun _ => none) = none := by decide
example : assess_7c328f5835db_12 true true true (fun _ => some true) = none := by decide
example : assess_7c328f5835db_12 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十四条（节选）　应当真实标明产区名称
明示应办分句的履行与缺失
-/
def assess_acb9fa39af93_44 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "真实标明产区名称").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_acb9fa39af93_44 (s c e : Bool) (f : String → Option Bool) :
    assess_acb9fa39af93_44 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "真实标明产区名称" = some true := by
  cases h : f "真实标明产区名称" with
  | none => simp [assess_acb9fa39af93_44, h]
  | some v => cases v <;> simp [assess_acb9fa39af93_44, h, and_assoc]
example : assess_acb9fa39af93_44 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_acb9fa39af93_44 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_acb9fa39af93_44 true true false (fun _ => none) = none := by decide
example : assess_acb9fa39af93_44 true true true (fun _ => some true) = none := by decide
example : assess_acb9fa39af93_44 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十二条（节选）　应当在其清真食品包装物上打印《清真食品准营证》号码
明示应办分句的履行与缺失
-/
def assess_90ce0cc03161_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在其清真食品包装物上打印《清真食品准营证》号码").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_90ce0cc03161_12 (s c e : Bool) (f : String → Option Bool) :
    assess_90ce0cc03161_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在其清真食品包装物上打印《清真食品准营证》号码" = some true := by
  cases h : f "在其清真食品包装物上打印《清真食品准营证》号码" with
  | none => simp [assess_90ce0cc03161_12, h]
  | some v => cases v <;> simp [assess_90ce0cc03161_12, h, and_assoc]
example : assess_90ce0cc03161_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_90ce0cc03161_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_90ce0cc03161_12 true true false (fun _ => none) = none := by decide
example : assess_90ce0cc03161_12 true true true (fun _ => some true) = none := by decide
example : assess_90ce0cc03161_12 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十四条（节选）　不得在其生产的产品及包装物上使用清真标志或者象征清真意义的文字、图案
明示禁止分句的触发与排除
-/
def assess_90ce0cc03161_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在其生产的产品及包装物上使用清真标志或者象征清真意义的文字、图案").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_90ce0cc03161_14 (s c e : Bool) (f : String → Option Bool) :
    assess_90ce0cc03161_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在其生产的产品及包装物上使用清真标志或者象征清真意义的文字、图案" = some true := by
  cases h : f "在其生产的产品及包装物上使用清真标志或者象征清真意义的文字、图案" with
  | none => simp [assess_90ce0cc03161_14, h]
  | some v => cases v <;> simp [assess_90ce0cc03161_14, h, and_assoc]
example : assess_90ce0cc03161_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_90ce0cc03161_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_90ce0cc03161_14 true true false (fun _ => none) = none := by decide
example : assess_90ce0cc03161_14 true true true (fun _ => some true) = none := by decide
example : assess_90ce0cc03161_14 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十五条（节选）　不得同时载人
明示禁止分句的触发与排除
-/
def assess_26f009961dfc_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "同时载人").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_26f009961dfc_15 (s c e : Bool) (f : String → Option Bool) :
    assess_26f009961dfc_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "同时载人" = some true := by
  cases h : f "同时载人" with
  | none => simp [assess_26f009961dfc_15, h]
  | some v => cases v <;> simp [assess_26f009961dfc_15, h, and_assoc]
example : assess_26f009961dfc_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_26f009961dfc_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_26f009961dfc_15 true true false (fun _ => none) = none := by decide
example : assess_26f009961dfc_15 true true true (fun _ => some true) = none := by decide
example : assess_26f009961dfc_15 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十五条（节选）　应当立即报告公安机关
明示应办分句的履行与缺失
-/
def assess_031f7a523a6c_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即报告公安机关").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_031f7a523a6c_25 (s c e : Bool) (f : String → Option Bool) :
    assess_031f7a523a6c_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即报告公安机关" = some true := by
  cases h : f "立即报告公安机关" with
  | none => simp [assess_031f7a523a6c_25, h]
  | some v => cases v <;> simp [assess_031f7a523a6c_25, h, and_assoc]
example : assess_031f7a523a6c_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_031f7a523a6c_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_031f7a523a6c_25 true true false (fun _ => none) = none := by decide
example : assess_031f7a523a6c_25 true true true (fun _ => some true) = none := by decide
example : assess_031f7a523a6c_25 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十六条（节选）　应当将其从事科协、学会工作的实绩视为本职工作业绩
明示应办分句的履行与缺失
-/
def assess_ae48ca3e0447_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将其从事科协、学会工作的实绩视为本职工作业绩").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ae48ca3e0447_26 (s c e : Bool) (f : String → Option Bool) :
    assess_ae48ca3e0447_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将其从事科协、学会工作的实绩视为本职工作业绩" = some true := by
  cases h : f "将其从事科协、学会工作的实绩视为本职工作业绩" with
  | none => simp [assess_ae48ca3e0447_26, h]
  | some v => cases v <;> simp [assess_ae48ca3e0447_26, h, and_assoc]
example : assess_ae48ca3e0447_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ae48ca3e0447_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ae48ca3e0447_26 true true false (fun _ => none) = none := by decide
example : assess_ae48ca3e0447_26 true true true (fun _ => some true) = none := by decide
example : assess_ae48ca3e0447_26 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十七条（节选）　不得迟报、谎报、瞒报、漏报
明示禁止分句的触发与排除
-/
def assess_92ca26063da8_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "迟报、谎报、瞒报、漏报").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_92ca26063da8_27 (s c e : Bool) (f : String → Option Bool) :
    assess_92ca26063da8_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "迟报、谎报、瞒报、漏报" = some true := by
  cases h : f "迟报、谎报、瞒报、漏报" with
  | none => simp [assess_92ca26063da8_27, h]
  | some v => cases v <;> simp [assess_92ca26063da8_27, h, and_assoc]
example : assess_92ca26063da8_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_92ca26063da8_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_92ca26063da8_27 true true false (fun _ => none) = none := by decide
example : assess_92ca26063da8_27 true true true (fun _ => some true) = none := by decide
example : assess_92ca26063da8_27 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十三条（节选）　不得公开、泄露用户注册信息
明示禁止分句的触发与排除
-/
def assess_9eda0f7342eb_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开、泄露用户注册信息").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9eda0f7342eb_23 (s c e : Bool) (f : String → Option Bool) :
    assess_9eda0f7342eb_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开、泄露用户注册信息" = some true := by
  cases h : f "公开、泄露用户注册信息" with
  | none => simp [assess_9eda0f7342eb_23, h]
  | some v => cases v <;> simp [assess_9eda0f7342eb_23, h, and_assoc]
example : assess_9eda0f7342eb_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9eda0f7342eb_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9eda0f7342eb_23 true true false (fun _ => none) = none := by decide
example : assess_9eda0f7342eb_23 true true true (fun _ => some true) = none := by decide
example : assess_9eda0f7342eb_23 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十九条（节选）　不得允许禁限车辆、行人进入高速公路
明示禁止分句的触发与排除
-/
def assess_50e39f718b2e_59 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "允许禁限车辆、行人进入高速公路").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_50e39f718b2e_59 (s c e : Bool) (f : String → Option Bool) :
    assess_50e39f718b2e_59 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "允许禁限车辆、行人进入高速公路" = some true := by
  cases h : f "允许禁限车辆、行人进入高速公路" with
  | none => simp [assess_50e39f718b2e_59, h]
  | some v => cases v <;> simp [assess_50e39f718b2e_59, h, and_assoc]
example : assess_50e39f718b2e_59 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_50e39f718b2e_59 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_50e39f718b2e_59 true true false (fun _ => none) = none := by decide
example : assess_50e39f718b2e_59 true true true (fun _ => some true) = none := by decide
example : assess_50e39f718b2e_59 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十四条（节选）　出租汽车应当喷涂车辆标志色
明示应办分句的履行与缺失
-/
def assess_3e211e1dfab8_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "喷涂车辆标志色").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3e211e1dfab8_24 (s c e : Bool) (f : String → Option Bool) :
    assess_3e211e1dfab8_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "喷涂车辆标志色" = some true := by
  cases h : f "喷涂车辆标志色" with
  | none => simp [assess_3e211e1dfab8_24, h]
  | some v => cases v <;> simp [assess_3e211e1dfab8_24, h, and_assoc]
example : assess_3e211e1dfab8_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3e211e1dfab8_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3e211e1dfab8_24 true true false (fun _ => none) = none := by decide
example : assess_3e211e1dfab8_24 true true true (fun _ => some true) = none := by decide
example : assess_3e211e1dfab8_24 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十八条（节选）　不得收取任何费用
明示禁止分句的触发与排除
-/
def assess_e7c441122edf_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "收取任何费用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e7c441122edf_18 (s c e : Bool) (f : String → Option Bool) :
    assess_e7c441122edf_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "收取任何费用" = some true := by
  cases h : f "收取任何费用" with
  | none => simp [assess_e7c441122edf_18, h]
  | some v => cases v <;> simp [assess_e7c441122edf_18, h, and_assoc]
example : assess_e7c441122edf_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e7c441122edf_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e7c441122edf_18 true true false (fun _ => none) = none := by decide
example : assess_e7c441122edf_18 true true true (fun _ => some true) = none := by decide
example : assess_e7c441122edf_18 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
