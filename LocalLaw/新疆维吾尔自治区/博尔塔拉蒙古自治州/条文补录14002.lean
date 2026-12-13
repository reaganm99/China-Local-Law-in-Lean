import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第八条（节选）　常务委员会组成人员应当勤勉尽责，认真审议各项议案和报告，严格遵守会议纪律。
同一义务下的连续要求记录
-/
def check_f49b044c4245_8 : Rule :=
  ⟨"常务委员会组成人员", ["勤勉尽责", "认真审议各项议案和报告", "严格遵守会议纪律"]⟩
theorem rule_f49b044c4245_8 (e : Evidence) :
    complete check_f49b044c4245_8 e = true ↔ e.sameCase = true ∧ e.context check_f49b044c4245_8.subject = .yes ∧
      (∃ a ∈ check_f49b044c4245_8.actions, documented check_f49b044c4245_8 e a = true) ∧
      ∀ a ∈ check_f49b044c4245_8.actions, e.applicable a = .no ∨ documented check_f49b044c4245_8 e a = true :=
  complete_iff check_f49b044c4245_8 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十三条（节选）　报告机关对转交的审议意见应当认真研究处理，按照要求向以后的常务委员会会议提出研究处理意见的报告。
同一义务下的连续要求记录
-/
def check_f49b044c4245_33 : Rule :=
  ⟨"报告机关对转交的审议意见", ["认真研究处理", "按照要求向以后的常务委员会会议提出研究处理意见的报告"]⟩
theorem rule_f49b044c4245_33 (e : Evidence) :
    complete check_f49b044c4245_33 e = true ↔ e.sameCase = true ∧ e.context check_f49b044c4245_33.subject = .yes ∧
      (∃ a ∈ check_f49b044c4245_33.actions, documented check_f49b044c4245_33 e a = true) ∧
      ∀ a ∈ check_f49b044c4245_33.actions, e.applicable a = .no ∨ documented check_f49b044c4245_33 e a = true :=
  complete_iff check_f49b044c4245_33 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十二条（节选）　自治州和有关县（市）人民政府及其有关部门应当采取措施，鼓励和支持冷水鱼产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、健康养生、餐饮服务等融合发展，提升冷水鱼产业综合效益。
同一义务下的连续要求记录
-/
def check_474fde3fc94e_12 : Rule :=
  ⟨"自治州和有关县（市）人民政府及其有关部门", ["采取措施", "鼓励和支持冷水鱼产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、健康养生、餐饮服务等融合发展", "提升冷水鱼产业综合效益"]⟩
theorem rule_474fde3fc94e_12 (e : Evidence) :
    complete check_474fde3fc94e_12 e = true ↔ e.sameCase = true ∧ e.context check_474fde3fc94e_12.subject = .yes ∧
      (∃ a ∈ check_474fde3fc94e_12.actions, documented check_474fde3fc94e_12 e a = true) ∧
      ∀ a ∈ check_474fde3fc94e_12.actions, e.applicable a = .no ∨ documented check_474fde3fc94e_12 e a = true :=
  complete_iff check_474fde3fc94e_12 e
set_option maxRecDepth 4096 in
example : tests check_474fde3fc94e_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十三条（节选）　自治州和有关县（市）人民政府及其有关部门应当加强冷水鱼产业科技创新，推进冷水鱼产业科技成果应用，建立冷水鱼科技服务体系，鼓励和引导冷水鱼生产经营主体与高等院校、科研机构共同建立公共科研平台、专家工作站等技术研究机构，促进冷水鱼产业关键技术、设备、产品的研发和科技成果转化。
同一义务下的连续要求记录
-/
def check_474fde3fc94e_13 : Rule :=
  ⟨"自治州和有关县（市）人民政府及其有关部门", ["加强冷水鱼产业科技创新", "推进冷水鱼产业科技成果应用", "建立冷水鱼科技服务体系", "鼓励和引导冷水鱼生产经营主体与高等院校、科研机构共同建立公共科研平台、专家工作站等技术研究机构", "促进冷水鱼产业关键技术、设备、产品的研发和科技成果转化"]⟩
theorem rule_474fde3fc94e_13 (e : Evidence) :
    complete check_474fde3fc94e_13 e = true ↔ e.sameCase = true ∧ e.context check_474fde3fc94e_13.subject = .yes ∧
      (∃ a ∈ check_474fde3fc94e_13.actions, documented check_474fde3fc94e_13 e a = true) ∧
      ∀ a ∈ check_474fde3fc94e_13.actions, e.applicable a = .no ∨ documented check_474fde3fc94e_13 e a = true :=
  complete_iff check_474fde3fc94e_13 e
set_option maxRecDepth 4096 in
example : tests check_474fde3fc94e_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第八条（节选）　新闻媒体应当开展博河流域生态环境法律、法规和相关知识的宣传，对环境违法行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_eb6ce32262eb_8 : Rule :=
  ⟨"新闻媒体", ["开展博河流域生态环境法律、法规和相关知识的宣传", "对环境违法行为进行舆论监督"]⟩
theorem rule_eb6ce32262eb_8 (e : Evidence) :
    complete check_eb6ce32262eb_8 e = true ↔ e.sameCase = true ∧ e.context check_eb6ce32262eb_8.subject = .yes ∧
      (∃ a ∈ check_eb6ce32262eb_8.actions, documented check_eb6ce32262eb_8 e a = true) ∧
      ∀ a ∈ check_eb6ce32262eb_8.actions, e.applicable a = .no ∨ documented check_eb6ce32262eb_8 e a = true :=
  complete_iff check_eb6ce32262eb_8 e
set_option maxRecDepth 4096 in
example : tests check_eb6ce32262eb_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十五条（节选）　自治州人民政府应当根据博尔塔拉河来水总量，依据用水总量控制红线、用水效率控制红线、水功能区限制纳污能力红线，制定水量总体分配方案，依法对水资源实行取水许可和有偿使用制度。
同一义务下的连续要求记录
-/
def check_eb6ce32262eb_15 : Rule :=
  ⟨"自治州人民政府", ["根据博尔塔拉河来水总量", "依据用水总量控制红线、用水效率控制红线、水功能区限制纳污能力红线", "制定水量总体分配方案", "依法对水资源实行取水许可和有偿使用制度"]⟩
theorem rule_eb6ce32262eb_15 (e : Evidence) :
    complete check_eb6ce32262eb_15 e = true ↔ e.sameCase = true ∧ e.context check_eb6ce32262eb_15.subject = .yes ∧
      (∃ a ∈ check_eb6ce32262eb_15.actions, documented check_eb6ce32262eb_15 e a = true) ∧
      ∀ a ∈ check_eb6ce32262eb_15.actions, e.applicable a = .no ∨ documented check_eb6ce32262eb_15 e a = true :=
  complete_iff check_eb6ce32262eb_15 e
set_option maxRecDepth 4096 in
example : tests check_eb6ce32262eb_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十七条（节选）　自治州人民政府水行政主管部门应当根据冰封期、平水期、汛期来水量，科学确定博河流域干、支流的生态流量，采取有效措施，保障生态基本流量，保证生态用水需求。
同一义务下的连续要求记录
-/
def check_eb6ce32262eb_17 : Rule :=
  ⟨"自治州人民政府水行政主管部门", ["根据冰封期、平水期、汛期来水量", "科学确定博河流域干、支流的生态流量", "采取有效措施", "保障生态基本流量", "保证生态用水需求"]⟩
theorem rule_eb6ce32262eb_17 (e : Evidence) :
    complete check_eb6ce32262eb_17 e = true ↔ e.sameCase = true ∧ e.context check_eb6ce32262eb_17.subject = .yes ∧
      (∃ a ∈ check_eb6ce32262eb_17.actions, documented check_eb6ce32262eb_17 e a = true) ∧
      ∀ a ∈ check_eb6ce32262eb_17.actions, e.applicable a = .no ∨ documented check_eb6ce32262eb_17 e a = true :=
  complete_iff check_eb6ce32262eb_17 e
set_option maxRecDepth 4096 in
example : tests check_eb6ce32262eb_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第四条（节选）　自治州康养旅游促进工作应当坚持以铸牢中华民族共同体意识为主线，实行政府推动、市场主导、社会参与、行业自律，坚持保护和合理利用旅游资源，促进各民族交往交流交融，实现生态效益、社会效益、经济效益相统一。
同一义务下的连续要求记录
-/
def check_326fc78b2464_4 : Rule :=
  ⟨"自治州康养旅游促进工作", ["坚持以铸牢中华民族共同体意识为主线", "实行政府推动、市场主导、社会参与、行业自律", "坚持保护和合理利用旅游资源", "促进各民族交往交流交融", "实现生态效益、社会效益、经济效益相统一"]⟩
theorem rule_326fc78b2464_4 (e : Evidence) :
    complete check_326fc78b2464_4 e = true ↔ e.sameCase = true ∧ e.context check_326fc78b2464_4.subject = .yes ∧
      (∃ a ∈ check_326fc78b2464_4.actions, documented check_326fc78b2464_4 e a = true) ∧
      ∀ a ∈ check_326fc78b2464_4.actions, e.applicable a = .no ∨ documented check_326fc78b2464_4 e a = true :=
  complete_iff check_326fc78b2464_4 e
set_option maxRecDepth 4096 in
example : tests check_326fc78b2464_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十条（节选）　自治州、县（市）人民政府应当健全康养旅游公共服务体系，加快推进景区电力及配套设施、通讯基站等基础设施建设，完善游客中心、休闲驿站、交通集散服务设施、停车场等配套设施，促进康养旅游设施改造升级。
同一义务下的连续要求记录
-/
def check_326fc78b2464_10 : Rule :=
  ⟨"自治州、县（市）人民政府", ["健全康养旅游公共服务体系", "加快推进景区电力及配套设施、通讯基站等基础设施建设", "完善游客中心、休闲驿站、交通集散服务设施、停车场等配套设施", "促进康养旅游设施改造升级"]⟩
theorem rule_326fc78b2464_10 (e : Evidence) :
    complete check_326fc78b2464_10 e = true ↔ e.sameCase = true ∧ e.context check_326fc78b2464_10.subject = .yes ∧
      (∃ a ∈ check_326fc78b2464_10.actions, documented check_326fc78b2464_10 e a = true) ∧
      ∀ a ∈ check_326fc78b2464_10.actions, e.applicable a = .no ∨ documented check_326fc78b2464_10 e a = true :=
  complete_iff check_326fc78b2464_10 e
set_option maxRecDepth 4096 in
example : tests check_326fc78b2464_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十八条（节选）　自治州、县（市）人民政府应当因地制宜推动冰雪旅游，鼓励开发娱乐性、体验性冰雪旅游项目，支持冰雪风情、冬捕等节庆活动、拓展冬季康养旅游业态。
同一义务下的连续要求记录
-/
def check_326fc78b2464_18 : Rule :=
  ⟨"自治州、县（市）人民政府", ["因地制宜推动冰雪旅游", "鼓励开发娱乐性、体验性冰雪旅游项目", "支持冰雪风情、冬捕等节庆活动、拓展冬季康养旅游业态"]⟩
theorem rule_326fc78b2464_18 (e : Evidence) :
    complete check_326fc78b2464_18 e = true ↔ e.sameCase = true ∧ e.context check_326fc78b2464_18.subject = .yes ∧
      (∃ a ∈ check_326fc78b2464_18.actions, documented check_326fc78b2464_18 e a = true) ∧
      ∀ a ∈ check_326fc78b2464_18.actions, e.applicable a = .no ∨ documented check_326fc78b2464_18 e a = true :=
  complete_iff check_326fc78b2464_18 e
set_option maxRecDepth 4096 in
example : tests check_326fc78b2464_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十九条（节选）　自治州、县（市）人民政府应当营造公平公正的营商环境，推动发挥旅游经营者在投资康养旅游设施、开发康养旅游产业、创新康养旅游产品、扩大客源市场方面的主体作用。
同一义务下的连续要求记录
-/
def check_326fc78b2464_19 : Rule :=
  ⟨"自治州、县（市）人民政府", ["营造公平公正的营商环境", "推动发挥旅游经营者在投资康养旅游设施、开发康养旅游产业、创新康养旅游产品、扩大客源市场方面的主体作用"]⟩
theorem rule_326fc78b2464_19 (e : Evidence) :
    complete check_326fc78b2464_19 e = true ↔ e.sameCase = true ∧ e.context check_326fc78b2464_19.subject = .yes ∧
      (∃ a ∈ check_326fc78b2464_19.actions, documented check_326fc78b2464_19 e a = true) ∧
      ∀ a ∈ check_326fc78b2464_19.actions, e.applicable a = .no ∨ documented check_326fc78b2464_19 e a = true :=
  complete_iff check_326fc78b2464_19 e
set_option maxRecDepth 4096 in
example : tests check_326fc78b2464_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十条（节选）　自治州和有关县（市）人民政府应当加强精河枸杞产业技术推广，建立健全技术推广体系，推进精河枸杞产业科技成果应用。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_10 : Rule :=
  ⟨"自治州和有关县（市）人民政府", ["加强精河枸杞产业技术推广", "建立健全技术推广体系", "推进精河枸杞产业科技成果应用"]⟩
theorem rule_f9c3cbbd5bd4_10 (e : Evidence) :
    complete check_f9c3cbbd5bd4_10 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_10.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_10.actions, documented check_f9c3cbbd5bd4_10 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_10.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_10 e a = true :=
  complete_iff check_f9c3cbbd5bd4_10 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十六条（节选）　自治州和有关县（市）人民政府应当优化营商环境，做好招商引资信息咨询、政策指导、项目推介等服务，积极引进投资者从事精河枸杞生产经营活动。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_16 : Rule :=
  ⟨"自治州和有关县（市）人民政府", ["优化营商环境", "做好招商引资信息咨询、政策指导、项目推介等服务", "积极引进投资者从事精河枸杞生产经营活动"]⟩
theorem rule_f9c3cbbd5bd4_16 (e : Evidence) :
    complete check_f9c3cbbd5bd4_16 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_16.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_16.actions, documented check_f9c3cbbd5bd4_16 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_16.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_16 e a = true :=
  complete_iff check_f9c3cbbd5bd4_16 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十八条（节选）　自治州和精河县人民政府应当按照尊重历史、因地制宜、农民受益、产业振兴的原则，依法对精河枸杞种植进行科学合理布局，促进精河枸杞产业健康有序发展。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_18 : Rule :=
  ⟨"自治州和精河县人民政府", ["按照尊重历史、因地制宜、农民受益、产业振兴的原则", "依法对精河枸杞种植进行科学合理布局", "促进精河枸杞产业健康有序发展"]⟩
theorem rule_f9c3cbbd5bd4_18 (e : Evidence) :
    complete check_f9c3cbbd5bd4_18 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_18.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_18.actions, documented check_f9c3cbbd5bd4_18 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_18.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_18 e a = true :=
  complete_iff check_f9c3cbbd5bd4_18 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十二条（节选）　自治州和精河县人民政府应当加强水利基础设施建设和维护，将精河枸杞灌溉设施建设纳入水利设施建设规划，建立精河枸杞种植配水制度，推广节水抗旱种植技术，保障灌溉用水。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_22 : Rule :=
  ⟨"自治州和精河县人民政府", ["加强水利基础设施建设和维护", "将精河枸杞灌溉设施建设纳入水利设施建设规划", "建立精河枸杞种植配水制度", "推广节水抗旱种植技术", "保障灌溉用水"]⟩
theorem rule_f9c3cbbd5bd4_22 (e : Evidence) :
    complete check_f9c3cbbd5bd4_22 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_22.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_22.actions, documented check_f9c3cbbd5bd4_22 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_22.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_22 e a = true :=
  complete_iff check_f9c3cbbd5bd4_22 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十六条（节选）　自治州和有关县（市）人民政府工业和信息化主管部门应当加强对精河枸杞加工的指导和服务，支持精河枸杞生产经营主体进行技术改造、设备更新和工艺提升，开展专业化、标准化、集约化生产。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_26 : Rule :=
  ⟨"自治州和有关县（市）人民政府工业和信息化主管部门", ["加强对精河枸杞加工的指导和服务", "支持精河枸杞生产经营主体进行技术改造、设备更新和工艺提升", "开展专业化、标准化、集约化生产"]⟩
theorem rule_f9c3cbbd5bd4_26 (e : Evidence) :
    complete check_f9c3cbbd5bd4_26 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_26.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_26.actions, documented check_f9c3cbbd5bd4_26 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_26.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_26 e a = true :=
  complete_iff check_f9c3cbbd5bd4_26 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十条（节选）　自治州和有关县（市）人民政府农业农村主管部门应当建立健全随机抽查机制，制定精河枸杞质量安全监督抽查计划，开展精河枸杞质量安全监督抽查。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_30 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村主管部门", ["建立健全随机抽查机制", "制定精河枸杞质量安全监督抽查计划", "开展精河枸杞质量安全监督抽查"]⟩
theorem rule_f9c3cbbd5bd4_30 (e : Evidence) :
    complete check_f9c3cbbd5bd4_30 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_30.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_30.actions, documented check_f9c3cbbd5bd4_30 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_30.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_30 e a = true :=
  complete_iff check_f9c3cbbd5bd4_30 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十二条（节选）　自治州和有关县（市）人民政府应当支持精河枸杞生产经营企业申请质量管理体系认证、危害分析与关键控制点认证以及绿色食品、有机农产品等认证，提升精河枸杞产品质量安全管理水平。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_32 : Rule :=
  ⟨"自治州和有关县（市）人民政府", ["支持精河枸杞生产经营企业申请质量管理体系认证、危害分析与关键控制点认证以及绿色食品、有机农产品等认证", "提升精河枸杞产品质量安全管理水平"]⟩
theorem rule_f9c3cbbd5bd4_32 (e : Evidence) :
    complete check_f9c3cbbd5bd4_32 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_32.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_32.actions, documented check_f9c3cbbd5bd4_32 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_32.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_32 e a = true :=
  complete_iff check_f9c3cbbd5bd4_32 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十五条（节选）　自治州和有关县（市）人民政府应当建立健全精河枸杞品牌运营管理制度，完善精河枸杞区域公用品牌、企业品牌和产品品牌培育、推介、保护机制，增强品牌市场竞争力。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_35 : Rule :=
  ⟨"自治州和有关县（市）人民政府", ["建立健全精河枸杞品牌运营管理制度", "完善精河枸杞区域公用品牌、企业品牌和产品品牌培育、推介、保护机制", "增强品牌市场竞争力"]⟩
theorem rule_f9c3cbbd5bd4_35 (e : Evidence) :
    complete check_f9c3cbbd5bd4_35 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_35.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_35.actions, documented check_f9c3cbbd5bd4_35 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_35.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_35 e a = true :=
  complete_iff check_f9c3cbbd5bd4_35 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第四条（节选）　赛里木湖保护应当坚持保护优先、科学规划、统一管理、合理利用、持续发展、全面监督，实现区域经济发展与生态环境保护相协调。
同一义务下的连续要求记录
-/
def check_3f5eb158991d_4 : Rule :=
  ⟨"赛里木湖保护", ["坚持保护优先、科学规划、统一管理、合理利用、持续发展、全面监督", "实现区域经济发展与生态环境保护相协调"]⟩
theorem rule_3f5eb158991d_4 (e : Evidence) :
    complete check_3f5eb158991d_4 e = true ↔ e.sameCase = true ∧ e.context check_3f5eb158991d_4.subject = .yes ∧
      (∃ a ∈ check_3f5eb158991d_4.actions, documented check_3f5eb158991d_4 e a = true) ∧
      ∀ a ∈ check_3f5eb158991d_4.actions, e.applicable a = .no ∨ documented check_3f5eb158991d_4 e a = true :=
  complete_iff check_3f5eb158991d_4 e
set_option maxRecDepth 4096 in
example : tests check_3f5eb158991d_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当支持学校、群团组织和其他社会组织，将古城遗址作为开展民族团结进步、铸牢中华民族共同体意识、爱国主义教育的实践基地，引导各族群众增强“五个认同”。
同一义务下的连续要求记录
-/
def check_3c7bcf4807aa_22 : Rule :=
  ⟨"自治州、县（市）人民政府", ["支持学校、群团组织和其他社会组织", "将古城遗址作为开展民族团结进步、铸牢中华民族共同体意识、爱国主义教育的实践基地", "引导各族群众增强“五个认同”"]⟩
theorem rule_3c7bcf4807aa_22 (e : Evidence) :
    complete check_3c7bcf4807aa_22 e = true ↔ e.sameCase = true ∧ e.context check_3c7bcf4807aa_22.subject = .yes ∧
      (∃ a ∈ check_3c7bcf4807aa_22.actions, documented check_3c7bcf4807aa_22 e a = true) ∧
      ∀ a ∈ check_3c7bcf4807aa_22.actions, e.applicable a = .no ∨ documented check_3c7bcf4807aa_22 e a = true :=
  complete_iff check_3c7bcf4807aa_22 e
set_option maxRecDepth 4096 in
example : tests check_3c7bcf4807aa_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第三条（节选）　自治州人民政府应当加强对综保区建设发展工作的统筹和领导，将综保区发展纳入国民经济和社会发展规划，建立健全综合协调机制，及时研究解决综保区建设发展过程中的重大问题。
同一义务下的连续要求记录
-/
def check_f42c88df1007_3 : Rule :=
  ⟨"自治州人民政府", ["加强对综保区建设发展工作的统筹和领导", "将综保区发展纳入国民经济和社会发展规划", "建立健全综合协调机制", "及时研究解决综保区建设发展过程中的重大问题"]⟩
theorem rule_f42c88df1007_3 (e : Evidence) :
    complete check_f42c88df1007_3 e = true ↔ e.sameCase = true ∧ e.context check_f42c88df1007_3.subject = .yes ∧
      (∃ a ∈ check_f42c88df1007_3.actions, documented check_f42c88df1007_3 e a = true) ∧
      ∀ a ∈ check_f42c88df1007_3.actions, e.applicable a = .no ∨ documented check_f42c88df1007_3 e a = true :=
  complete_iff check_f42c88df1007_3 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十一条（节选）　自治州人民政府应当综合运用政府购买服务、奖励等方式，支持国家产业创新中心、国家工程研究中心、新型研发机构等研究开发机构在综保区落户，促进“一带一路”发展。
同一义务下的连续要求记录
-/
def check_f42c88df1007_11 : Rule :=
  ⟨"自治州人民政府", ["综合运用政府购买服务、奖励等方式", "支持国家产业创新中心、国家工程研究中心、新型研发机构等研究开发机构在综保区落户", "促进“一带一路”发展"]⟩
theorem rule_f42c88df1007_11 (e : Evidence) :
    complete check_f42c88df1007_11 e = true ↔ e.sameCase = true ∧ e.context check_f42c88df1007_11.subject = .yes ∧
      (∃ a ∈ check_f42c88df1007_11.actions, documented check_f42c88df1007_11 e a = true) ∧
      ∀ a ∈ check_f42c88df1007_11.actions, e.applicable a = .no ∨ documented check_f42c88df1007_11 e a = true :=
  complete_iff check_f42c88df1007_11 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十七条（节选）　自治州、阿拉山口市人民政府及其有关部门应当加强对综保区水、电、路、气、暖、通信、环保等基础设施的建设，支持综保区根据需要设立食堂、充电桩、停车场等必要的生产性配套服务设施。
同一义务下的连续要求记录
-/
def check_f42c88df1007_17 : Rule :=
  ⟨"自治州、阿拉山口市人民政府及其有关部门", ["加强对综保区水、电、路、气、暖、通信、环保等基础设施的建设", "支持综保区根据需要设立食堂、充电桩、停车场等必要的生产性配套服务设施"]⟩
theorem rule_f42c88df1007_17 (e : Evidence) :
    complete check_f42c88df1007_17 e = true ↔ e.sameCase = true ∧ e.context check_f42c88df1007_17.subject = .yes ∧
      (∃ a ∈ check_f42c88df1007_17.actions, documented check_f42c88df1007_17 e a = true) ∧
      ∀ a ∈ check_f42c88df1007_17.actions, e.applicable a = .no ∨ documented check_f42c88df1007_17 e a = true :=
  complete_iff check_f42c88df1007_17 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十八条（节选）　自治州人民政府、管委会应当推进智慧综保区建设，建立健全信息公开制度，及时准确向社会公布有关信息，推动监管部门、第三方机构和企业的各类数据汇总融合、开放共享。
同一义务下的连续要求记录
-/
def check_f42c88df1007_18 : Rule :=
  ⟨"自治州人民政府、管委会", ["推进智慧综保区建设", "建立健全信息公开制度", "及时准确向社会公布有关信息", "推动监管部门、第三方机构和企业的各类数据汇总融合、开放共享"]⟩
theorem rule_f42c88df1007_18 (e : Evidence) :
    complete check_f42c88df1007_18 e = true ↔ e.sameCase = true ∧ e.context check_f42c88df1007_18.subject = .yes ∧
      (∃ a ∈ check_f42c88df1007_18.actions, documented check_f42c88df1007_18 e a = true) ∧
      ∀ a ∈ check_f42c88df1007_18.actions, e.applicable a = .no ∨ documented check_f42c88df1007_18 e a = true :=
  complete_iff check_f42c88df1007_18 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十八条（节选）　自治州人民政府、管委会应当加强重大风险识别和系统性金融风险防范，依托信息技术创新风险研判和风险防控手段，建立联防联控机制，完善金融分类监管机制，提升金融风险防控能力。
同一义务下的连续要求记录
-/
def check_f42c88df1007_28 : Rule :=
  ⟨"自治州人民政府、管委会", ["加强重大风险识别和系统性金融风险防范", "依托信息技术创新风险研判和风险防控手段", "建立联防联控机制", "完善金融分类监管机制", "提升金融风险防控能力"]⟩
theorem rule_f42c88df1007_28 (e : Evidence) :
    complete check_f42c88df1007_28 e = true ↔ e.sameCase = true ∧ e.context check_f42c88df1007_28.subject = .yes ∧
      (∃ a ∈ check_f42c88df1007_28.actions, documented check_f42c88df1007_28 e a = true) ∧
      ∀ a ∈ check_f42c88df1007_28.actions, e.applicable a = .no ∨ documented check_f42c88df1007_28 e a = true :=
  complete_iff check_f42c88df1007_28 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
