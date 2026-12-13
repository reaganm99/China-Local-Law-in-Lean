import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第五条（节选）　不得使用暴力或者煽动使用暴力
明示禁止分句的触发与排除
-/
def assess_8fdd60fcc0de_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用暴力或者煽动使用暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_8fdd60fcc0de_5 (s c e : Bool) (f : String → Option Bool) :
    assess_8fdd60fcc0de_5 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用暴力或者煽动使用暴力" = some true := by
  cases h : f "使用暴力或者煽动使用暴力" with
  | none => simp [assess_8fdd60fcc0de_5, h]
  | some v => cases v <;> simp [assess_8fdd60fcc0de_5, h, and_assoc]
example : assess_8fdd60fcc0de_5 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_8fdd60fcc0de_5 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_8fdd60fcc0de_5 true true false (fun _ => none) = none := by decide
example : assess_8fdd60fcc0de_5 true true true (fun _ => some true) = none := by decide
example : assess_8fdd60fcc0de_5 true false false (fun _ => some true) = none := by decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十三条（节选）　应当如实记录
明示应办分句的履行与缺失
-/
def assess_8d38401746cb_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "如实记录").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8d38401746cb_23 (s c e : Bool) (f : String → Option Bool) :
    assess_8d38401746cb_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "如实记录" = some true := by
  cases h : f "如实记录" with
  | none => simp [assess_8d38401746cb_23, h]
  | some v => cases v <;> simp [assess_8d38401746cb_23, h, and_assoc]
example : assess_8d38401746cb_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8d38401746cb_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8d38401746cb_23 true true false (fun _ => none) = none := by decide
example : assess_8d38401746cb_23 true true true (fun _ => some true) = none := by decide
example : assess_8d38401746cb_23 true false false (fun _ => some true) = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四条（节选）　应当给予特殊保护
明示应办分句的履行与缺失
-/
def assess_88c8522c2377_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予特殊保护").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_88c8522c2377_4 (s c e : Bool) (f : String → Option Bool) :
    assess_88c8522c2377_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予特殊保护" = some true := by
  cases h : f "给予特殊保护" with
  | none => simp [assess_88c8522c2377_4, h]
  | some v => cases v <;> simp [assess_88c8522c2377_4, h, and_assoc]
example : assess_88c8522c2377_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_88c8522c2377_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_88c8522c2377_4 true true false (fun _ => none) = none := by decide
example : assess_88c8522c2377_4 true true true (fun _ => some true) = none := by decide
example : assess_88c8522c2377_4 true false false (fun _ => some true) = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十九条（节选）　应当给予批评教育
明示应办分句的履行与缺失
-/
def assess_88c8522c2377_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予批评教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_88c8522c2377_19 (s c e : Bool) (f : String → Option Bool) :
    assess_88c8522c2377_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予批评教育" = some true := by
  cases h : f "给予批评教育" with
  | none => simp [assess_88c8522c2377_19, h]
  | some v => cases v <;> simp [assess_88c8522c2377_19, h, and_assoc]
example : assess_88c8522c2377_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_88c8522c2377_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_88c8522c2377_19 true true false (fun _ => none) = none := by decide
example : assess_88c8522c2377_19 true true true (fun _ => some true) = none := by decide
example : assess_88c8522c2377_19 true false false (fun _ => some true) = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十四条（节选）　应当对监护人予以训诫
明示应办分句的履行与缺失
-/
def assess_88c8522c2377_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对监护人予以训诫").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_88c8522c2377_34 (s c e : Bool) (f : String → Option Bool) :
    assess_88c8522c2377_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对监护人予以训诫" = some true := by
  cases h : f "对监护人予以训诫" with
  | none => simp [assess_88c8522c2377_34, h]
  | some v => cases v <;> simp [assess_88c8522c2377_34, h, and_assoc]
example : assess_88c8522c2377_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_88c8522c2377_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_88c8522c2377_34 true true false (fun _ => none) = none := by decide
example : assess_88c8522c2377_34 true true true (fun _ => some true) = none := by decide
example : assess_88c8522c2377_34 true false false (fun _ => some true) = none := by decide

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第六条（节选）　鼓励运用大数据、人工智能等现代信息技术
明示鼓励分句的参与记录
-/
def assess_d8803f276de1_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "运用大数据、人工智能等现代信息技术").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_d8803f276de1_6 (s c e : Bool) (f : String → Option Bool) :
    assess_d8803f276de1_6 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "运用大数据、人工智能等现代信息技术" = some true := by
  cases h : f "运用大数据、人工智能等现代信息技术" with
  | none => simp [assess_d8803f276de1_6, h]
  | some v => cases v <;> simp [assess_d8803f276de1_6, h, and_assoc]
example : assess_d8803f276de1_6 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_d8803f276de1_6 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_d8803f276de1_6 true true false (fun _ => none) = none := by decide
example : assess_d8803f276de1_6 true true true (fun _ => some true) = none := by decide
example : assess_d8803f276de1_6 true false false (fun _ => some true) = none := by decide

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十三条（节选）　农业科研单位和有关学校应当把农业生产中需要解决的技术问题列为研究课题
明示应办分句的履行与缺失
-/
def assess_961dcc051eac_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "把农业生产中需要解决的技术问题列为研究课题").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_961dcc051eac_13 (s c e : Bool) (f : String → Option Bool) :
    assess_961dcc051eac_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "把农业生产中需要解决的技术问题列为研究课题" = some true := by
  cases h : f "把农业生产中需要解决的技术问题列为研究课题" with
  | none => simp [assess_961dcc051eac_13, h]
  | some v => cases v <;> simp [assess_961dcc051eac_13, h, and_assoc]
example : assess_961dcc051eac_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_961dcc051eac_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_961dcc051eac_13 true true false (fun _ => none) = none := by decide
example : assess_961dcc051eac_13 true true true (fun _ => some true) = none := by decide
example : assess_961dcc051eac_13 true false false (fun _ => some true) = none := by decide

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第四条（节选）　鼓励开展各种形式的技术贸易活动
明示鼓励分句的参与记录
-/
def assess_d08c58887238_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "开展各种形式的技术贸易活动").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_d08c58887238_4 (s c e : Bool) (f : String → Option Bool) :
    assess_d08c58887238_4 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "开展各种形式的技术贸易活动" = some true := by
  cases h : f "开展各种形式的技术贸易活动" with
  | none => simp [assess_d08c58887238_4, h]
  | some v => cases v <;> simp [assess_d08c58887238_4, h, and_assoc]
example : assess_d08c58887238_4 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_d08c58887238_4 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_d08c58887238_4 true true false (fun _ => none) = none := by decide
example : assess_d08c58887238_4 true true true (fun _ => some true) = none := by decide
example : assess_d08c58887238_4 true false false (fun _ => some true) = none := by decide

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十一条（节选）　鼓励各类媒体和个人及时准确传播气象预报预警信息
明示鼓励分句的参与记录
-/
def assess_f6cfb5b52b2d_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "各类媒体和个人及时准确传播气象预报预警信息").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_f6cfb5b52b2d_11 (s c e : Bool) (f : String → Option Bool) :
    assess_f6cfb5b52b2d_11 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "各类媒体和个人及时准确传播气象预报预警信息" = some true := by
  cases h : f "各类媒体和个人及时准确传播气象预报预警信息" with
  | none => simp [assess_f6cfb5b52b2d_11, h]
  | some v => cases v <;> simp [assess_f6cfb5b52b2d_11, h, and_assoc]
example : assess_f6cfb5b52b2d_11 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_f6cfb5b52b2d_11 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_f6cfb5b52b2d_11 true true false (fun _ => none) = none := by decide
example : assess_f6cfb5b52b2d_11 true true true (fun _ => some true) = none := by decide
example : assess_f6cfb5b52b2d_11 true false false (fun _ => some true) = none := by decide

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十五条（节选）　必须向当地空域管制部门履行申报手续
明示必办分句的履行与缺失
-/
def assess_62eec632d8a4_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向当地空域管制部门履行申报手续").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_62eec632d8a4_25 (s c e : Bool) (f : String → Option Bool) :
    assess_62eec632d8a4_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向当地空域管制部门履行申报手续" = some true := by
  cases h : f "向当地空域管制部门履行申报手续" with
  | none => simp [assess_62eec632d8a4_25, h]
  | some v => cases v <;> simp [assess_62eec632d8a4_25, h, and_assoc]
example : assess_62eec632d8a4_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_62eec632d8a4_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_62eec632d8a4_25 true true false (fun _ => none) = none := by decide
example : assess_62eec632d8a4_25 true true true (fun _ => some true) = none := by decide
example : assess_62eec632d8a4_25 true false false (fun _ => some true) = none := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十五条（节选）　必须符合国家标准或者行业标准
明示必办分句的履行与缺失
-/
def assess_8ea8d7d183af_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家标准或者行业标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8ea8d7d183af_25 (s c e : Bool) (f : String → Option Bool) :
    assess_8ea8d7d183af_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家标准或者行业标准" = some true := by
  cases h : f "符合国家标准或者行业标准" with
  | none => simp [assess_8ea8d7d183af_25, h]
  | some v => cases v <;> simp [assess_8ea8d7d183af_25, h, and_assoc]
example : assess_8ea8d7d183af_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8ea8d7d183af_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8ea8d7d183af_25 true true false (fun _ => none) = none := by decide
example : assess_8ea8d7d183af_25 true true true (fun _ => some true) = none := by decide
example : assess_8ea8d7d183af_25 true false false (fun _ => some true) = none := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十五条（节选）　应当立即采取补救措施
明示应办分句的履行与缺失
-/
def assess_c2668f00ea28_45 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即采取补救措施").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c2668f00ea28_45 (s c e : Bool) (f : String → Option Bool) :
    assess_c2668f00ea28_45 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即采取补救措施" = some true := by
  cases h : f "立即采取补救措施" with
  | none => simp [assess_c2668f00ea28_45, h]
  | some v => cases v <;> simp [assess_c2668f00ea28_45, h, and_assoc]
example : assess_c2668f00ea28_45 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c2668f00ea28_45 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c2668f00ea28_45 true true false (fun _ => none) = none := by decide
example : assess_c2668f00ea28_45 true true true (fun _ => some true) = none := by decide
example : assess_c2668f00ea28_45 true false false (fun _ => some true) = none := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十八条（节选）　河南省科学院应当突出知识价值导向
明示应办分句的履行与缺失
-/
def assess_beedab703199_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "突出知识价值导向").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_beedab703199_28 (s c e : Bool) (f : String → Option Bool) :
    assess_beedab703199_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "突出知识价值导向" = some true := by
  cases h : f "突出知识价值导向" with
  | none => simp [assess_beedab703199_28, h]
  | some v => cases v <;> simp [assess_beedab703199_28, h, and_assoc]
example : assess_beedab703199_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_beedab703199_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_beedab703199_28 true true false (fun _ => none) = none := by decide
example : assess_beedab703199_28 true true true (fun _ => some true) = none := by decide
example : assess_beedab703199_28 true false false (fun _ => some true) = none := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十二条（节选）　鼓励道路、铁路、水路、航空、城市轨道等运输企业开展合作
明示鼓励分句的参与记录
-/
def assess_aaf8dcfed04b_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "道路、铁路、水路、航空、城市轨道等运输企业开展合作").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_aaf8dcfed04b_12 (s c e : Bool) (f : String → Option Bool) :
    assess_aaf8dcfed04b_12 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "道路、铁路、水路、航空、城市轨道等运输企业开展合作" = some true := by
  cases h : f "道路、铁路、水路、航空、城市轨道等运输企业开展合作" with
  | none => simp [assess_aaf8dcfed04b_12, h]
  | some v => cases v <;> simp [assess_aaf8dcfed04b_12, h, and_assoc]
example : assess_aaf8dcfed04b_12 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_aaf8dcfed04b_12 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_aaf8dcfed04b_12 true true false (fun _ => none) = none := by decide
example : assess_aaf8dcfed04b_12 true true true (fun _ => some true) = none := by decide
example : assess_aaf8dcfed04b_12 true false false (fun _ => some true) = none := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十一条（节选）　不得利用邮件、快件危害国家安全、社会公共利益或者他人合法权益
明示禁止分句的触发与排除
-/
def assess_4bce119aadf3_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用邮件、快件危害国家安全、社会公共利益或者他人合法权益").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4bce119aadf3_31 (s c e : Bool) (f : String → Option Bool) :
    assess_4bce119aadf3_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用邮件、快件危害国家安全、社会公共利益或者他人合法权益" = some true := by
  cases h : f "利用邮件、快件危害国家安全、社会公共利益或者他人合法权益" with
  | none => simp [assess_4bce119aadf3_31, h]
  | some v => cases v <;> simp [assess_4bce119aadf3_31, h, and_assoc]
example : assess_4bce119aadf3_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4bce119aadf3_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4bce119aadf3_31 true true false (fun _ => none) = none := by decide
example : assess_4bce119aadf3_31 true true true (fun _ => some true) = none := by decide
example : assess_4bce119aadf3_31 true false false (fun _ => some true) = none := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十九条（节选）　可以委托具有相应资质的地震安全性评价单位进行人工地震动监测与危害鉴定
明示选择分句的行使与保留
-/
def assess_8ce0bf711ffe_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "委托具有相应资质的地震安全性评价单位进行人工地震动监测与危害鉴定").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_8ce0bf711ffe_39 (s c e : Bool) (f : String → Option Bool) :
    assess_8ce0bf711ffe_39 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "委托具有相应资质的地震安全性评价单位进行人工地震动监测与危害鉴定" = some true := by
  cases h : f "委托具有相应资质的地震安全性评价单位进行人工地震动监测与危害鉴定" with
  | none => simp [assess_8ce0bf711ffe_39, h]
  | some v => cases v <;> simp [assess_8ce0bf711ffe_39, h, and_assoc]
example : assess_8ce0bf711ffe_39 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_8ce0bf711ffe_39 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_8ce0bf711ffe_39 true true false (fun _ => none) = none := by decide
example : assess_8ce0bf711ffe_39 true true true (fun _ => some true) = none := by decide
example : assess_8ce0bf711ffe_39 true false false (fun _ => some true) = none := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十三条（节选）　鼓励社会组织、企业和个人发起设立人才发展基金
明示鼓励分句的参与记录
-/
def assess_06a9b1e47c9b_53 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "社会组织、企业和个人发起设立人才发展基金").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_06a9b1e47c9b_53 (s c e : Bool) (f : String → Option Bool) :
    assess_06a9b1e47c9b_53 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "社会组织、企业和个人发起设立人才发展基金" = some true := by
  cases h : f "社会组织、企业和个人发起设立人才发展基金" with
  | none => simp [assess_06a9b1e47c9b_53, h]
  | some v => cases v <;> simp [assess_06a9b1e47c9b_53, h, and_assoc]
example : assess_06a9b1e47c9b_53 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_06a9b1e47c9b_53 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_06a9b1e47c9b_53 true true false (fun _ => none) = none := by decide
example : assess_06a9b1e47c9b_53 true true true (fun _ => some true) = none := by decide
example : assess_06a9b1e47c9b_53 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
