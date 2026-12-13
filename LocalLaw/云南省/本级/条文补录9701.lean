import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十九条（节选）　自贸试验区所在地各级人民政府及其有关部门、片区管理机构应当以经营主体需求为导向，加快转变政府职能，深化简政放权、放管结合、优化服务改革，开展贸易、投资、金融、司法保障等各领域的改革创新，为各类经营主体投资兴业营造市场化、法治化、国际化一流营商环境。
应为事项正反记录核对
-/
def check_91637a509686_49 : Rule :=
  ⟨"自贸试验区所在地各级人民政府及其有关部门、片区管理机构", .duty, "以经营主体需求为导向，加快转变政府职能，深化简政放权、放管结合、优化服务改革，开展贸易、投资、金融、司法保障等各领域的改革创新，为各类经营主体投资兴业营造市场化、法治化、国际化一流营商环境"⟩
theorem rule_91637a509686_49 (e : Evidence) :
    (review check_91637a509686_49 e = present check_91637a509686_49.mode ↔ eligible check_91637a509686_49 e ∧
      e.confirms check_91637a509686_49.conduct = .yes ∧ e.refutes check_91637a509686_49.conduct = .no) ∧
    (review check_91637a509686_49 e = absent check_91637a509686_49.mode ↔ eligible check_91637a509686_49 e ∧
      e.confirms check_91637a509686_49.conduct = .no ∧ e.refutes check_91637a509686_49.conduct = .yes) ∧
    (review check_91637a509686_49 e = .conflict ↔ eligible check_91637a509686_49 e ∧
      e.confirms check_91637a509686_49.conduct = .yes ∧ e.refutes check_91637a509686_49.conduct = .yes) :=
  outcomes check_91637a509686_49 e
example : tests check_91637a509686_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第六条（节选）　申请开办个体工商户或者私营企业的公民，凡符合法定经营条件的，有关部门应当予以批准。
应为事项正反记录核对
-/
def check_0ba4a75d5e8c_6 : Rule :=
  ⟨"申请开办个体工商户或者私营企业的公民，凡符合法定经营条件的，有关部门", .duty, "予以批准"⟩
theorem rule_0ba4a75d5e8c_6 (e : Evidence) :
    (review check_0ba4a75d5e8c_6 e = present check_0ba4a75d5e8c_6.mode ↔ eligible check_0ba4a75d5e8c_6 e ∧
      e.confirms check_0ba4a75d5e8c_6.conduct = .yes ∧ e.refutes check_0ba4a75d5e8c_6.conduct = .no) ∧
    (review check_0ba4a75d5e8c_6 e = absent check_0ba4a75d5e8c_6.mode ↔ eligible check_0ba4a75d5e8c_6 e ∧
      e.confirms check_0ba4a75d5e8c_6.conduct = .no ∧ e.refutes check_0ba4a75d5e8c_6.conduct = .yes) ∧
    (review check_0ba4a75d5e8c_6 e = .conflict ↔ eligible check_0ba4a75d5e8c_6 e ∧
      e.confirms check_0ba4a75d5e8c_6.conduct = .yes ∧ e.refutes check_0ba4a75d5e8c_6.conduct = .yes) :=
  outcomes check_0ba4a75d5e8c_6 e
example : tests check_0ba4a75d5e8c_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十条（节选）　丽江古城的修建活动应当按照保护规划进行，保持原有的总体布局、形式、风格、风貌。
应为事项正反记录核对
-/
def check_94c6a4fb732b_10 : Rule :=
  ⟨"丽江古城的修建活动", .duty, "按照保护规划进行，保持原有的总体布局、形式、风格、风貌"⟩
theorem rule_94c6a4fb732b_10 (e : Evidence) :
    (review check_94c6a4fb732b_10 e = present check_94c6a4fb732b_10.mode ↔ eligible check_94c6a4fb732b_10 e ∧
      e.confirms check_94c6a4fb732b_10.conduct = .yes ∧ e.refutes check_94c6a4fb732b_10.conduct = .no) ∧
    (review check_94c6a4fb732b_10 e = absent check_94c6a4fb732b_10.mode ↔ eligible check_94c6a4fb732b_10 e ∧
      e.confirms check_94c6a4fb732b_10.conduct = .no ∧ e.refutes check_94c6a4fb732b_10.conduct = .yes) ∧
    (review check_94c6a4fb732b_10 e = .conflict ↔ eligible check_94c6a4fb732b_10 e ∧
      e.confirms check_94c6a4fb732b_10.conduct = .yes ∧ e.refutes check_94c6a4fb732b_10.conduct = .yes) :=
  outcomes check_94c6a4fb732b_10 e
example : tests check_94c6a4fb732b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第三条（节选）　代表为提出议案开展的调查研究等活动，有关机关、组织和个人应当给予支持。
应为事项正反记录核对
-/
def check_e9109e2158a0_3 : Rule :=
  ⟨"代表为提出议案开展的调查研究等活动，有关机关、组织和个人", .duty, "给予支持"⟩
theorem rule_e9109e2158a0_3 (e : Evidence) :
    (review check_e9109e2158a0_3 e = present check_e9109e2158a0_3.mode ↔ eligible check_e9109e2158a0_3 e ∧
      e.confirms check_e9109e2158a0_3.conduct = .yes ∧ e.refutes check_e9109e2158a0_3.conduct = .no) ∧
    (review check_e9109e2158a0_3 e = absent check_e9109e2158a0_3.mode ↔ eligible check_e9109e2158a0_3 e ∧
      e.confirms check_e9109e2158a0_3.conduct = .no ∧ e.refutes check_e9109e2158a0_3.conduct = .yes) ∧
    (review check_e9109e2158a0_3 e = .conflict ↔ eligible check_e9109e2158a0_3 e ∧
      e.confirms check_e9109e2158a0_3.conduct = .yes ∧ e.refutes check_e9109e2158a0_3.conduct = .yes) :=
  outcomes check_e9109e2158a0_3 e
example : tests check_e9109e2158a0_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_97c3cc85b930_6 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_97c3cc85b930_6 (e : Evidence) :
    (review check_97c3cc85b930_6 e = present check_97c3cc85b930_6.mode ↔ eligible check_97c3cc85b930_6 e ∧
      e.confirms check_97c3cc85b930_6.conduct = .yes ∧ e.refutes check_97c3cc85b930_6.conduct = .no) ∧
    (review check_97c3cc85b930_6 e = absent check_97c3cc85b930_6.mode ↔ eligible check_97c3cc85b930_6 e ∧
      e.confirms check_97c3cc85b930_6.conduct = .no ∧ e.refutes check_97c3cc85b930_6.conduct = .yes) ∧
    (review check_97c3cc85b930_6 e = .conflict ↔ eligible check_97c3cc85b930_6 e ∧
      e.confirms check_97c3cc85b930_6.conduct = .yes ∧ e.refutes check_97c3cc85b930_6.conduct = .yes) :=
  outcomes check_97c3cc85b930_6 e
example : tests check_97c3cc85b930_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_97c3cc85b930_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_97c3cc85b930_7 (e : Evidence) :
    (review check_97c3cc85b930_7 e = present check_97c3cc85b930_7.mode ↔ eligible check_97c3cc85b930_7 e ∧
      e.confirms check_97c3cc85b930_7.conduct = .yes ∧ e.refutes check_97c3cc85b930_7.conduct = .no) ∧
    (review check_97c3cc85b930_7 e = absent check_97c3cc85b930_7.mode ↔ eligible check_97c3cc85b930_7 e ∧
      e.confirms check_97c3cc85b930_7.conduct = .no ∧ e.refutes check_97c3cc85b930_7.conduct = .yes) ∧
    (review check_97c3cc85b930_7 e = .conflict ↔ eligible check_97c3cc85b930_7 e ∧
      e.confirms check_97c3cc85b930_7.conduct = .yes ∧ e.refutes check_97c3cc85b930_7.conduct = .yes) :=
  outcomes check_97c3cc85b930_7 e
example : tests check_97c3cc85b930_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_97c3cc85b930_49 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_97c3cc85b930_49 (e : Evidence) :
    (review check_97c3cc85b930_49 e = present check_97c3cc85b930_49.mode ↔ eligible check_97c3cc85b930_49 e ∧
      e.confirms check_97c3cc85b930_49.conduct = .yes ∧ e.refutes check_97c3cc85b930_49.conduct = .no) ∧
    (review check_97c3cc85b930_49 e = absent check_97c3cc85b930_49.mode ↔ eligible check_97c3cc85b930_49 e ∧
      e.confirms check_97c3cc85b930_49.conduct = .no ∧ e.refutes check_97c3cc85b930_49.conduct = .yes) ∧
    (review check_97c3cc85b930_49 e = .conflict ↔ eligible check_97c3cc85b930_49 e ∧
      e.confirms check_97c3cc85b930_49.conduct = .yes ∧ e.refutes check_97c3cc85b930_49.conduct = .yes) :=
  outcomes check_97c3cc85b930_49 e
example : tests check_97c3cc85b930_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十七条（节选）　省人大代表依法参加省人大常委会组织或者委托组织的代表活动，其所在单位应当按照正常出勤给予时间、工资、奖金和其他福利待遇等保障。
应为事项正反记录核对
-/
def check_801d57c97d13_17 : Rule :=
  ⟨"省人大代表依法参加省人大常委会组织或者委托组织的代表活动，其所在单位", .duty, "按照正常出勤给予时间、工资、奖金和其他福利待遇等保障"⟩
theorem rule_801d57c97d13_17 (e : Evidence) :
    (review check_801d57c97d13_17 e = present check_801d57c97d13_17.mode ↔ eligible check_801d57c97d13_17 e ∧
      e.confirms check_801d57c97d13_17.conduct = .yes ∧ e.refutes check_801d57c97d13_17.conduct = .no) ∧
    (review check_801d57c97d13_17 e = absent check_801d57c97d13_17.mode ↔ eligible check_801d57c97d13_17 e ∧
      e.confirms check_801d57c97d13_17.conduct = .no ∧ e.refutes check_801d57c97d13_17.conduct = .yes) ∧
    (review check_801d57c97d13_17 e = .conflict ↔ eligible check_801d57c97d13_17 e ∧
      e.confirms check_801d57c97d13_17.conduct = .yes ∧ e.refutes check_801d57c97d13_17.conduct = .yes) :=
  outcomes check_801d57c97d13_17 e
example : tests check_801d57c97d13_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五条（节选）　省人民代表大会应当充分发扬民主，严格依法办事，按照民主集中制的原则，集体行使职权。
应为事项正反记录核对
-/
def check_b8a7c30951b7_5 : Rule :=
  ⟨"省人民代表大会", .duty, "充分发扬民主，严格依法办事，按照民主集中制的原则，集体行使职权"⟩
theorem rule_b8a7c30951b7_5 (e : Evidence) :
    (review check_b8a7c30951b7_5 e = present check_b8a7c30951b7_5.mode ↔ eligible check_b8a7c30951b7_5 e ∧
      e.confirms check_b8a7c30951b7_5.conduct = .yes ∧ e.refutes check_b8a7c30951b7_5.conduct = .no) ∧
    (review check_b8a7c30951b7_5 e = absent check_b8a7c30951b7_5.mode ↔ eligible check_b8a7c30951b7_5 e ∧
      e.confirms check_b8a7c30951b7_5.conduct = .no ∧ e.refutes check_b8a7c30951b7_5.conduct = .yes) ∧
    (review check_b8a7c30951b7_5 e = .conflict ↔ eligible check_b8a7c30951b7_5 e ∧
      e.confirms check_b8a7c30951b7_5.conduct = .yes ∧ e.refutes check_b8a7c30951b7_5.conduct = .yes) :=
  outcomes check_b8a7c30951b7_5 e
example : tests check_b8a7c30951b7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十八条（节选）　省人民代表大会举行会议时，大会秘书处和有关的代表团，应当根据需要为少数民族代表提供翻译服务。
应为事项正反记录核对
-/
def check_b8a7c30951b7_28 : Rule :=
  ⟨"省人民代表大会举行会议时，大会秘书处和有关的代表团，", .duty, "根据需要为少数民族代表提供翻译服务"⟩
theorem rule_b8a7c30951b7_28 (e : Evidence) :
    (review check_b8a7c30951b7_28 e = present check_b8a7c30951b7_28.mode ↔ eligible check_b8a7c30951b7_28 e ∧
      e.confirms check_b8a7c30951b7_28.conduct = .yes ∧ e.refutes check_b8a7c30951b7_28.conduct = .no) ∧
    (review check_b8a7c30951b7_28 e = absent check_b8a7c30951b7_28.mode ↔ eligible check_b8a7c30951b7_28 e ∧
      e.confirms check_b8a7c30951b7_28.conduct = .no ∧ e.refutes check_b8a7c30951b7_28.conduct = .yes) ∧
    (review check_b8a7c30951b7_28 e = .conflict ↔ eligible check_b8a7c30951b7_28 e ∧
      e.confirms check_b8a7c30951b7_28.conduct = .yes ∧ e.refutes check_b8a7c30951b7_28.conduct = .yes) :=
  outcomes check_b8a7c30951b7_28 e
example : tests check_b8a7c30951b7_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十五条（节选）　确因工作需要变更职工方协商代表工作岗位的，应当事先征求企业工会或者上级工会的意见，并征得职工方协商代表本人同意。
应为事项正反记录核对
-/
def check_0cffaca70271_15 : Rule :=
  ⟨"确因工作需要变更职工方协商代表工作岗位的，", .duty, "事先征求企业工会或者上级工会的意见，并征得职工方协商代表本人同意"⟩
theorem rule_0cffaca70271_15 (e : Evidence) :
    (review check_0cffaca70271_15 e = present check_0cffaca70271_15.mode ↔ eligible check_0cffaca70271_15 e ∧
      e.confirms check_0cffaca70271_15.conduct = .yes ∧ e.refutes check_0cffaca70271_15.conduct = .no) ∧
    (review check_0cffaca70271_15 e = absent check_0cffaca70271_15.mode ↔ eligible check_0cffaca70271_15 e ∧
      e.confirms check_0cffaca70271_15.conduct = .no ∧ e.refutes check_0cffaca70271_15.conduct = .yes) ∧
    (review check_0cffaca70271_15 e = .conflict ↔ eligible check_0cffaca70271_15 e ∧
      e.confirms check_0cffaca70271_15.conduct = .yes ∧ e.refutes check_0cffaca70271_15.conduct = .yes) :=
  outcomes check_0cffaca70271_15 e
example : tests check_0cffaca70271_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十四条（节选）　依法签订的工资专项集体合同对企业或者本区域、本行业内的企业以及企业全体职工具有约束力，企业和职工应当全面履行。
应为事项正反记录核对
-/
def check_0cffaca70271_34 : Rule :=
  ⟨"依法签订的工资专项集体合同对企业或者本区域、本行业内的企业以及企业全体职工具有约束力，企业和职工", .duty, "全面履行"⟩
theorem rule_0cffaca70271_34 (e : Evidence) :
    (review check_0cffaca70271_34 e = present check_0cffaca70271_34.mode ↔ eligible check_0cffaca70271_34 e ∧
      e.confirms check_0cffaca70271_34.conduct = .yes ∧ e.refutes check_0cffaca70271_34.conduct = .no) ∧
    (review check_0cffaca70271_34 e = absent check_0cffaca70271_34.mode ↔ eligible check_0cffaca70271_34 e ∧
      e.confirms check_0cffaca70271_34.conduct = .no ∧ e.refutes check_0cffaca70271_34.conduct = .yes) ∧
    (review check_0cffaca70271_34 e = .conflict ↔ eligible check_0cffaca70271_34 e ∧
      e.confirms check_0cffaca70271_34.conduct = .yes ∧ e.refutes check_0cffaca70271_34.conduct = .yes) :=
  outcomes check_0cffaca70271_34 e
example : tests check_0cffaca70271_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十三条（节选）　跨省转移时，按国家有关规定，转出地社会保险机构应当向转入地的社会保险机构转移其基本养老保险关系和基本养老保险个人帐户中的全部储存额。
应为事项正反记录核对
-/
def check_b22d08aeb300_13 : Rule :=
  ⟨"跨省转移时，按国家有关规定，转出地社会保险机构", .duty, "向转入地的社会保险机构转移其基本养老保险关系和基本养老保险个人帐户中的全部储存额"⟩
theorem rule_b22d08aeb300_13 (e : Evidence) :
    (review check_b22d08aeb300_13 e = present check_b22d08aeb300_13.mode ↔ eligible check_b22d08aeb300_13 e ∧
      e.confirms check_b22d08aeb300_13.conduct = .yes ∧ e.refutes check_b22d08aeb300_13.conduct = .no) ∧
    (review check_b22d08aeb300_13 e = absent check_b22d08aeb300_13.mode ↔ eligible check_b22d08aeb300_13 e ∧
      e.confirms check_b22d08aeb300_13.conduct = .no ∧ e.refutes check_b22d08aeb300_13.conduct = .yes) ∧
    (review check_b22d08aeb300_13 e = .conflict ↔ eligible check_b22d08aeb300_13 e ∧
      e.confirms check_b22d08aeb300_13.conduct = .yes ∧ e.refutes check_b22d08aeb300_13.conduct = .yes) :=
  outcomes check_b22d08aeb300_13 e
example : tests check_b22d08aeb300_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十九条（节选）　基本养老保险基金纳入财政专户，实行收支两条线管理，任何单位和个人不得侵占和挪用。
禁止事项正反记录核对
-/
def check_b22d08aeb300_19 : Rule :=
  ⟨"基本养老保险基金纳入财政专户，实行收支两条线管理，任何单位和个人", .ban, "侵占和挪用"⟩
theorem rule_b22d08aeb300_19 (e : Evidence) :
    (review check_b22d08aeb300_19 e = present check_b22d08aeb300_19.mode ↔ eligible check_b22d08aeb300_19 e ∧
      e.confirms check_b22d08aeb300_19.conduct = .yes ∧ e.refutes check_b22d08aeb300_19.conduct = .no) ∧
    (review check_b22d08aeb300_19 e = absent check_b22d08aeb300_19.mode ↔ eligible check_b22d08aeb300_19 e ∧
      e.confirms check_b22d08aeb300_19.conduct = .no ∧ e.refutes check_b22d08aeb300_19.conduct = .yes) ∧
    (review check_b22d08aeb300_19 e = .conflict ↔ eligible check_b22d08aeb300_19 e ∧
      e.confirms check_b22d08aeb300_19.conduct = .yes ∧ e.refutes check_b22d08aeb300_19.conduct = .yes) :=
  outcomes check_b22d08aeb300_19 e
example : tests check_b22d08aeb300_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十三条（节选）　政务服务实施机构应当对申请人履行承诺情况进行事中事后核查。
应为事项正反记录核对
-/
def check_dbcf27b4b922_23 : Rule :=
  ⟨"政务服务实施机构", .duty, "对申请人履行承诺情况进行事中事后核查"⟩
theorem rule_dbcf27b4b922_23 (e : Evidence) :
    (review check_dbcf27b4b922_23 e = present check_dbcf27b4b922_23.mode ↔ eligible check_dbcf27b4b922_23 e ∧
      e.confirms check_dbcf27b4b922_23.conduct = .yes ∧ e.refutes check_dbcf27b4b922_23.conduct = .no) ∧
    (review check_dbcf27b4b922_23 e = absent check_dbcf27b4b922_23.mode ↔ eligible check_dbcf27b4b922_23 e ∧
      e.confirms check_dbcf27b4b922_23.conduct = .no ∧ e.refutes check_dbcf27b4b922_23.conduct = .yes) ∧
    (review check_dbcf27b4b922_23 e = .conflict ↔ eligible check_dbcf27b4b922_23 e ∧
      e.confirms check_dbcf27b4b922_23.conduct = .yes ∧ e.refutes check_dbcf27b4b922_23.conduct = .yes) :=
  outcomes check_dbcf27b4b922_23 e
example : tests check_dbcf27b4b922_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十六条（节选）　用户对计量结果有异议的，可以依法向其他法定计量检定机构申请检定。
可选事项正反记录核对
-/
def check_84dfb87b5f1a_16 : Rule :=
  ⟨"用户对计量结果有异议的，", .choice, "依法向其他法定计量检定机构申请检定"⟩
theorem rule_84dfb87b5f1a_16 (e : Evidence) :
    (review check_84dfb87b5f1a_16 e = present check_84dfb87b5f1a_16.mode ↔ eligible check_84dfb87b5f1a_16 e ∧
      e.confirms check_84dfb87b5f1a_16.conduct = .yes ∧ e.refutes check_84dfb87b5f1a_16.conduct = .no) ∧
    (review check_84dfb87b5f1a_16 e = absent check_84dfb87b5f1a_16.mode ↔ eligible check_84dfb87b5f1a_16 e ∧
      e.confirms check_84dfb87b5f1a_16.conduct = .no ∧ e.refutes check_84dfb87b5f1a_16.conduct = .yes) ∧
    (review check_84dfb87b5f1a_16 e = .conflict ↔ eligible check_84dfb87b5f1a_16 e ∧
      e.confirms check_84dfb87b5f1a_16.conduct = .yes ∧ e.refutes check_84dfb87b5f1a_16.conduct = .yes) :=
  outcomes check_84dfb87b5f1a_16 e
example : tests check_84dfb87b5f1a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三条（节选）　公共文化服务应当以人民为中心，坚持政府主导、社会参与、共建共享、面向基层、服务大众，体现公益性、基本性、均等性、便利性。
应为事项正反记录核对
-/
def check_e2cb45fe740c_3 : Rule :=
  ⟨"公共文化服务", .duty, "以人民为中心，坚持政府主导、社会参与、共建共享、面向基层、服务大众，体现公益性、基本性、均等性、便利性"⟩
theorem rule_e2cb45fe740c_3 (e : Evidence) :
    (review check_e2cb45fe740c_3 e = present check_e2cb45fe740c_3.mode ↔ eligible check_e2cb45fe740c_3 e ∧
      e.confirms check_e2cb45fe740c_3.conduct = .yes ∧ e.refutes check_e2cb45fe740c_3.conduct = .no) ∧
    (review check_e2cb45fe740c_3 e = absent check_e2cb45fe740c_3.mode ↔ eligible check_e2cb45fe740c_3 e ∧
      e.confirms check_e2cb45fe740c_3.conduct = .no ∧ e.refutes check_e2cb45fe740c_3.conduct = .yes) ∧
    (review check_e2cb45fe740c_3 e = .conflict ↔ eligible check_e2cb45fe740c_3 e ∧
      e.confirms check_e2cb45fe740c_3.conduct = .yes ∧ e.refutes check_e2cb45fe740c_3.conduct = .yes) :=
  outcomes check_e2cb45fe740c_3 e
example : tests check_e2cb45fe740c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第九条（节选）　各级人民政府鼓励农业机械跨区作业，农机监理机构和有关部门应当为其办理有关手续，提供服务。
应为事项正反记录核对
-/
def check_20cb3e65ad13_9 : Rule :=
  ⟨"各级人民政府鼓励农业机械跨区作业，农机监理机构和有关部门", .duty, "为其办理有关手续，提供服务"⟩
theorem rule_20cb3e65ad13_9 (e : Evidence) :
    (review check_20cb3e65ad13_9 e = present check_20cb3e65ad13_9.mode ↔ eligible check_20cb3e65ad13_9 e ∧
      e.confirms check_20cb3e65ad13_9.conduct = .yes ∧ e.refutes check_20cb3e65ad13_9.conduct = .no) ∧
    (review check_20cb3e65ad13_9 e = absent check_20cb3e65ad13_9.mode ↔ eligible check_20cb3e65ad13_9 e ∧
      e.confirms check_20cb3e65ad13_9.conduct = .no ∧ e.refutes check_20cb3e65ad13_9.conduct = .yes) ∧
    (review check_20cb3e65ad13_9 e = .conflict ↔ eligible check_20cb3e65ad13_9 e ∧
      e.confirms check_20cb3e65ad13_9.conduct = .yes ∧ e.refutes check_20cb3e65ad13_9.conduct = .yes) :=
  outcomes check_20cb3e65ad13_9 e
example : tests check_20cb3e65ad13_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十八条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以获得赞成票多的当选。
应为事项正反记录核对
-/
def check_dbd3652ddcc7_48 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以获得赞成票多的当选"⟩
theorem rule_dbd3652ddcc7_48 (e : Evidence) :
    (review check_dbd3652ddcc7_48 e = present check_dbd3652ddcc7_48.mode ↔ eligible check_dbd3652ddcc7_48 e ∧
      e.confirms check_dbd3652ddcc7_48.conduct = .yes ∧ e.refutes check_dbd3652ddcc7_48.conduct = .no) ∧
    (review check_dbd3652ddcc7_48 e = absent check_dbd3652ddcc7_48.mode ↔ eligible check_dbd3652ddcc7_48 e ∧
      e.confirms check_dbd3652ddcc7_48.conduct = .no ∧ e.refutes check_dbd3652ddcc7_48.conduct = .yes) ∧
    (review check_dbd3652ddcc7_48 e = .conflict ↔ eligible check_dbd3652ddcc7_48 e ∧
      e.confirms check_dbd3652ddcc7_48.conduct = .yes ∧ e.refutes check_dbd3652ddcc7_48.conduct = .yes) :=
  outcomes check_dbd3652ddcc7_48 e
example : tests check_dbd3652ddcc7_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第六条（节选）　土地利用总体规划、城乡规划应当依据规划纲要制定或者修改。
应为事项正反记录核对
-/
def check_d41f376829e3_6 : Rule :=
  ⟨"土地利用总体规划、城乡规划", .duty, "依据规划纲要制定或者修改"⟩
theorem rule_d41f376829e3_6 (e : Evidence) :
    (review check_d41f376829e3_6 e = present check_d41f376829e3_6.mode ↔ eligible check_d41f376829e3_6 e ∧
      e.confirms check_d41f376829e3_6.conduct = .yes ∧ e.refutes check_d41f376829e3_6.conduct = .no) ∧
    (review check_d41f376829e3_6 e = absent check_d41f376829e3_6.mode ↔ eligible check_d41f376829e3_6 e ∧
      e.confirms check_d41f376829e3_6.conduct = .no ∧ e.refutes check_d41f376829e3_6.conduct = .yes) ∧
    (review check_d41f376829e3_6 e = .conflict ↔ eligible check_d41f376829e3_6 e ∧
      e.confirms check_d41f376829e3_6.conduct = .yes ∧ e.refutes check_d41f376829e3_6.conduct = .yes) :=
  outcomes check_d41f376829e3_6 e
example : tests check_d41f376829e3_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第二十条（节选）　县级以上人民代表大会常务委员会及其备案审查工作机构应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制。
应为事项正反记录核对
-/
def check_82e591382a37_20 : Rule :=
  ⟨"县级以上人民代表大会常务委员会及其备案审查工作机构", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制"⟩
theorem rule_82e591382a37_20 (e : Evidence) :
    (review check_82e591382a37_20 e = present check_82e591382a37_20.mode ↔ eligible check_82e591382a37_20 e ∧
      e.confirms check_82e591382a37_20.conduct = .yes ∧ e.refutes check_82e591382a37_20.conduct = .no) ∧
    (review check_82e591382a37_20 e = absent check_82e591382a37_20.mode ↔ eligible check_82e591382a37_20 e ∧
      e.confirms check_82e591382a37_20.conduct = .no ∧ e.refutes check_82e591382a37_20.conduct = .yes) ∧
    (review check_82e591382a37_20 e = .conflict ↔ eligible check_82e591382a37_20 e ∧
      e.confirms check_82e591382a37_20.conduct = .yes ∧ e.refutes check_82e591382a37_20.conduct = .yes) :=
  outcomes check_82e591382a37_20 e
example : tests check_82e591382a37_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二十五条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求。
应为事项正反记录核对
-/
def check_88f520676101_25 : Rule :=
  ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求"⟩
theorem rule_88f520676101_25 (e : Evidence) :
    (review check_88f520676101_25 e = present check_88f520676101_25.mode ↔ eligible check_88f520676101_25 e ∧
      e.confirms check_88f520676101_25.conduct = .yes ∧ e.refutes check_88f520676101_25.conduct = .no) ∧
    (review check_88f520676101_25 e = absent check_88f520676101_25.mode ↔ eligible check_88f520676101_25 e ∧
      e.confirms check_88f520676101_25.conduct = .no ∧ e.refutes check_88f520676101_25.conduct = .yes) ∧
    (review check_88f520676101_25 e = .conflict ↔ eligible check_88f520676101_25 e ∧
      e.confirms check_88f520676101_25.conduct = .yes ∧ e.refutes check_88f520676101_25.conduct = .yes) :=
  outcomes check_88f520676101_25 e
example : tests check_88f520676101_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十五条（节选）　电器电子、机动车、铅蓄电池、动力电池等产品的生产者应当按照国家规定以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系，并向社会公开回收渠道和相关信息，履行回收和利用责任，实现废旧产品有效回收和利用。
应为事项正反记录核对
-/
def check_88f520676101_65 : Rule :=
  ⟨"电器电子、机动车、铅蓄电池、动力电池等产品的生产者", .duty, "按照国家规定以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系，并向社会公开回收渠道和相关信息，履行回收和利用责任，实现废旧产品有效回收和利用"⟩
theorem rule_88f520676101_65 (e : Evidence) :
    (review check_88f520676101_65 e = present check_88f520676101_65.mode ↔ eligible check_88f520676101_65 e ∧
      e.confirms check_88f520676101_65.conduct = .yes ∧ e.refutes check_88f520676101_65.conduct = .no) ∧
    (review check_88f520676101_65 e = absent check_88f520676101_65.mode ↔ eligible check_88f520676101_65 e ∧
      e.confirms check_88f520676101_65.conduct = .no ∧ e.refutes check_88f520676101_65.conduct = .yes) ∧
    (review check_88f520676101_65 e = .conflict ↔ eligible check_88f520676101_65 e ∧
      e.confirms check_88f520676101_65.conduct = .yes ∧ e.refutes check_88f520676101_65.conduct = .yes) :=
  outcomes check_88f520676101_65 e
example : tests check_88f520676101_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十九条（节选）　在国家公园内开展科学研究的单位和个人，应当与国家公园管理机构签订协议，明确资源使用的权利、义务。
应为事项正反记录核对
-/
def check_2a1f5f75a109_19 : Rule :=
  ⟨"在国家公园内开展科学研究的单位和个人，", .duty, "与国家公园管理机构签订协议，明确资源使用的权利、义务"⟩
theorem rule_2a1f5f75a109_19 (e : Evidence) :
    (review check_2a1f5f75a109_19 e = present check_2a1f5f75a109_19.mode ↔ eligible check_2a1f5f75a109_19 e ∧
      e.confirms check_2a1f5f75a109_19.conduct = .yes ∧ e.refutes check_2a1f5f75a109_19.conduct = .no) ∧
    (review check_2a1f5f75a109_19 e = absent check_2a1f5f75a109_19.mode ↔ eligible check_2a1f5f75a109_19 e ∧
      e.confirms check_2a1f5f75a109_19.conduct = .no ∧ e.refutes check_2a1f5f75a109_19.conduct = .yes) ∧
    (review check_2a1f5f75a109_19 e = .conflict ↔ eligible check_2a1f5f75a109_19 e ∧
      e.confirms check_2a1f5f75a109_19.conduct = .yes ∧ e.refutes check_2a1f5f75a109_19.conduct = .yes) :=
  outcomes check_2a1f5f75a109_19 e
example : tests check_2a1f5f75a109_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十四条（节选）　社会稳定风险评估应当有被征收土地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加。
应为事项正反记录核对
-/
def check_05f6355fd45e_34 : Rule :=
  ⟨"社会稳定风险评估", .duty, "有被征收土地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加"⟩
theorem rule_05f6355fd45e_34 (e : Evidence) :
    (review check_05f6355fd45e_34 e = present check_05f6355fd45e_34.mode ↔ eligible check_05f6355fd45e_34 e ∧
      e.confirms check_05f6355fd45e_34.conduct = .yes ∧ e.refutes check_05f6355fd45e_34.conduct = .no) ∧
    (review check_05f6355fd45e_34 e = absent check_05f6355fd45e_34.mode ↔ eligible check_05f6355fd45e_34 e ∧
      e.confirms check_05f6355fd45e_34.conduct = .no ∧ e.refutes check_05f6355fd45e_34.conduct = .yes) ∧
    (review check_05f6355fd45e_34 e = .conflict ↔ eligible check_05f6355fd45e_34 e ∧
      e.confirms check_05f6355fd45e_34.conduct = .yes ∧ e.refutes check_05f6355fd45e_34.conduct = .yes) :=
  outcomes check_05f6355fd45e_34 e
example : tests check_05f6355fd45e_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十条（节选）　排污单位应当遵守重点大气污染物排放总量控制要求。
应为事项正反记录核对
-/
def check_7174976d2d29_10 : Rule :=
  ⟨"排污单位", .duty, "遵守重点大气污染物排放总量控制要求"⟩
theorem rule_7174976d2d29_10 (e : Evidence) :
    (review check_7174976d2d29_10 e = present check_7174976d2d29_10.mode ↔ eligible check_7174976d2d29_10 e ∧
      e.confirms check_7174976d2d29_10.conduct = .yes ∧ e.refutes check_7174976d2d29_10.conduct = .no) ∧
    (review check_7174976d2d29_10 e = absent check_7174976d2d29_10.mode ↔ eligible check_7174976d2d29_10 e ∧
      e.confirms check_7174976d2d29_10.conduct = .no ∧ e.refutes check_7174976d2d29_10.conduct = .yes) ∧
    (review check_7174976d2d29_10 e = .conflict ↔ eligible check_7174976d2d29_10 e ∧
      e.confirms check_7174976d2d29_10.conduct = .yes ∧ e.refutes check_7174976d2d29_10.conduct = .yes) :=
  outcomes check_7174976d2d29_10 e
example : tests check_7174976d2d29_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三十三条（节选）　县级以上人民政府对提供普惠性服务的民办学前教育机构，可以通过购买服务、以奖代补、减免租金、安排公办教师到民办学前教育机构任教、支教等方式予以扶持。
可选事项正反记录核对
-/
def check_f8a63c1ff232_33 : Rule :=
  ⟨"县级以上人民政府对提供普惠性服务的民办学前教育机构，", .choice, "通过购买服务、以奖代补、减免租金、安排公办教师到民办学前教育机构任教、支教等方式予以扶持"⟩
theorem rule_f8a63c1ff232_33 (e : Evidence) :
    (review check_f8a63c1ff232_33 e = present check_f8a63c1ff232_33.mode ↔ eligible check_f8a63c1ff232_33 e ∧
      e.confirms check_f8a63c1ff232_33.conduct = .yes ∧ e.refutes check_f8a63c1ff232_33.conduct = .no) ∧
    (review check_f8a63c1ff232_33 e = absent check_f8a63c1ff232_33.mode ↔ eligible check_f8a63c1ff232_33 e ∧
      e.confirms check_f8a63c1ff232_33.conduct = .no ∧ e.refutes check_f8a63c1ff232_33.conduct = .yes) ∧
    (review check_f8a63c1ff232_33 e = .conflict ↔ eligible check_f8a63c1ff232_33 e ∧
      e.confirms check_f8a63c1ff232_33.conduct = .yes ∧ e.refutes check_f8a63c1ff232_33.conduct = .yes) :=
  outcomes check_f8a63c1ff232_33 e
example : tests check_f8a63c1ff232_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二十六条（节选）　新聘用的教师应当具有专科以上学历和相应的教师资格、教学能力。
应为事项正反记录核对
-/
def check_e8176409a317_26 : Rule :=
  ⟨"新聘用的教师", .duty, "具有专科以上学历和相应的教师资格、教学能力"⟩
theorem rule_e8176409a317_26 (e : Evidence) :
    (review check_e8176409a317_26 e = present check_e8176409a317_26.mode ↔ eligible check_e8176409a317_26 e ∧
      e.confirms check_e8176409a317_26.conduct = .yes ∧ e.refutes check_e8176409a317_26.conduct = .no) ∧
    (review check_e8176409a317_26 e = absent check_e8176409a317_26.mode ↔ eligible check_e8176409a317_26 e ∧
      e.confirms check_e8176409a317_26.conduct = .no ∧ e.refutes check_e8176409a317_26.conduct = .yes) ∧
    (review check_e8176409a317_26 e = .conflict ↔ eligible check_e8176409a317_26 e ∧
      e.confirms check_e8176409a317_26.conduct = .yes ∧ e.refutes check_e8176409a317_26.conduct = .yes) :=
  outcomes check_e8176409a317_26 e
example : tests check_e8176409a317_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第十一条（节选）　计划、规划和建设部门应当按照上述要求，审查建筑项目。
应为事项正反记录核对
-/
def check_18edefbcb7cf_11 : Rule :=
  ⟨"计划、规划和建设部门", .duty, "按照上述要求，审查建筑项目"⟩
theorem rule_18edefbcb7cf_11 (e : Evidence) :
    (review check_18edefbcb7cf_11 e = present check_18edefbcb7cf_11.mode ↔ eligible check_18edefbcb7cf_11 e ∧
      e.confirms check_18edefbcb7cf_11.conduct = .yes ∧ e.refutes check_18edefbcb7cf_11.conduct = .no) ∧
    (review check_18edefbcb7cf_11 e = absent check_18edefbcb7cf_11.mode ↔ eligible check_18edefbcb7cf_11 e ∧
      e.confirms check_18edefbcb7cf_11.conduct = .no ∧ e.refutes check_18edefbcb7cf_11.conduct = .yes) ∧
    (review check_18edefbcb7cf_11 e = .conflict ↔ eligible check_18edefbcb7cf_11 e ∧
      e.confirms check_18edefbcb7cf_11.conduct = .yes ∧ e.refutes check_18edefbcb7cf_11.conduct = .yes) :=
  outcomes check_18edefbcb7cf_11 e
example : tests check_18edefbcb7cf_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十四条（节选）　根据本级人民代表大会常务委员会的安排，省、自治州、设区的市的人民代表大会代表可以在本行政区域内跨原选举单位进行视察。
可选事项正反记录核对
-/
def check_45c62a798ac7_24 : Rule :=
  ⟨"根据本级人民代表大会常务委员会的安排，省、自治州、设区的市的人民代表大会代表", .choice, "在本行政区域内跨原选举单位进行视察"⟩
theorem rule_45c62a798ac7_24 (e : Evidence) :
    (review check_45c62a798ac7_24 e = present check_45c62a798ac7_24.mode ↔ eligible check_45c62a798ac7_24 e ∧
      e.confirms check_45c62a798ac7_24.conduct = .yes ∧ e.refutes check_45c62a798ac7_24.conduct = .no) ∧
    (review check_45c62a798ac7_24 e = absent check_45c62a798ac7_24.mode ↔ eligible check_45c62a798ac7_24 e ∧
      e.confirms check_45c62a798ac7_24.conduct = .no ∧ e.refutes check_45c62a798ac7_24.conduct = .yes) ∧
    (review check_45c62a798ac7_24 e = .conflict ↔ eligible check_45c62a798ac7_24 e ∧
      e.confirms check_45c62a798ac7_24.conduct = .yes ∧ e.refutes check_45c62a798ac7_24.conduct = .yes) :=
  outcomes check_45c62a798ac7_24 e
example : tests check_45c62a798ac7_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十六条（节选）　根据本级人民代表大会常务委员会的安排，省、自治州、设区的市的人民代表大会代表可以在本行政区域内跨原选举单位开展专题调研。
可选事项正反记录核对
-/
def check_45c62a798ac7_26 : Rule :=
  ⟨"根据本级人民代表大会常务委员会的安排，省、自治州、设区的市的人民代表大会代表", .choice, "在本行政区域内跨原选举单位开展专题调研"⟩
theorem rule_45c62a798ac7_26 (e : Evidence) :
    (review check_45c62a798ac7_26 e = present check_45c62a798ac7_26.mode ↔ eligible check_45c62a798ac7_26 e ∧
      e.confirms check_45c62a798ac7_26.conduct = .yes ∧ e.refutes check_45c62a798ac7_26.conduct = .no) ∧
    (review check_45c62a798ac7_26 e = absent check_45c62a798ac7_26.mode ↔ eligible check_45c62a798ac7_26 e ∧
      e.confirms check_45c62a798ac7_26.conduct = .no ∧ e.refutes check_45c62a798ac7_26.conduct = .yes) ∧
    (review check_45c62a798ac7_26 e = .conflict ↔ eligible check_45c62a798ac7_26 e ∧
      e.confirms check_45c62a798ac7_26.conduct = .yes ∧ e.refutes check_45c62a798ac7_26.conduct = .yes) :=
  outcomes check_45c62a798ac7_26 e
example : tests check_45c62a798ac7_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十三条（节选）　执法检查方案应当包括检查的对象、内容、方式、时间安排、检查组的组成人员等。
应为事项正反记录核对
-/
def check_3bc990566fe4_33 : Rule :=
  ⟨"执法检查方案", .duty, "包括检查的对象、内容、方式、时间安排、检查组的组成人员等"⟩
theorem rule_3bc990566fe4_33 (e : Evidence) :
    (review check_3bc990566fe4_33 e = present check_3bc990566fe4_33.mode ↔ eligible check_3bc990566fe4_33 e ∧
      e.confirms check_3bc990566fe4_33.conduct = .yes ∧ e.refutes check_3bc990566fe4_33.conduct = .no) ∧
    (review check_3bc990566fe4_33 e = absent check_3bc990566fe4_33.mode ↔ eligible check_3bc990566fe4_33 e ∧
      e.confirms check_3bc990566fe4_33.conduct = .no ∧ e.refutes check_3bc990566fe4_33.conduct = .yes) ∧
    (review check_3bc990566fe4_33 e = .conflict ↔ eligible check_3bc990566fe4_33 e ∧
      e.confirms check_3bc990566fe4_33.conduct = .yes ∧ e.refutes check_3bc990566fe4_33.conduct = .yes) :=
  outcomes check_3bc990566fe4_33 e
example : tests check_3bc990566fe4_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十二条（节选）　选举工作委员会应当将全部候选人名单交居民小组酝酿，根据较多数居民的意见确定正式候选人名单。
应为事项正反记录核对
-/
def check_ec663dc1983d_12 : Rule :=
  ⟨"选举工作委员会", .duty, "将全部候选人名单交居民小组酝酿，根据较多数居民的意见确定正式候选人名单"⟩
theorem rule_ec663dc1983d_12 (e : Evidence) :
    (review check_ec663dc1983d_12 e = present check_ec663dc1983d_12.mode ↔ eligible check_ec663dc1983d_12 e ∧
      e.confirms check_ec663dc1983d_12.conduct = .yes ∧ e.refutes check_ec663dc1983d_12.conduct = .no) ∧
    (review check_ec663dc1983d_12 e = absent check_ec663dc1983d_12.mode ↔ eligible check_ec663dc1983d_12 e ∧
      e.confirms check_ec663dc1983d_12.conduct = .no ∧ e.refutes check_ec663dc1983d_12.conduct = .yes) ∧
    (review check_ec663dc1983d_12 e = .conflict ↔ eligible check_ec663dc1983d_12 e ∧
      e.confirms check_ec663dc1983d_12.conduct = .yes ∧ e.refutes check_ec663dc1983d_12.conduct = .yes) :=
  outcomes check_ec663dc1983d_12 e
example : tests check_ec663dc1983d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二条（节选）　本省行政区域内的国家机关、事业单位、社会团体、企业、个体经济组织、民办非企业单位等组织和城乡基层群众性自治组织应当采取有效措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视，保障妇女在政治、经济、文化、社会和家庭生活等方面享有与男子平等的权利，保护妇女依法享有的特殊权益。
应为事项正反记录核对
-/
def check_8db231baf677_2 : Rule :=
  ⟨"本省行政区域内的国家机关、事业单位、社会团体、企业、个体经济组织、民办非企业单位等组织和城乡基层群众性自治组织", .duty, "采取有效措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视，保障妇女在政治、经济、文化、社会和家庭生活等方面享有与男子平等的权利，保护妇女依法享有的特殊权益"⟩
theorem rule_8db231baf677_2 (e : Evidence) :
    (review check_8db231baf677_2 e = present check_8db231baf677_2.mode ↔ eligible check_8db231baf677_2 e ∧
      e.confirms check_8db231baf677_2.conduct = .yes ∧ e.refutes check_8db231baf677_2.conduct = .no) ∧
    (review check_8db231baf677_2 e = absent check_8db231baf677_2.mode ↔ eligible check_8db231baf677_2 e ∧
      e.confirms check_8db231baf677_2.conduct = .no ∧ e.refutes check_8db231baf677_2.conduct = .yes) ∧
    (review check_8db231baf677_2 e = .conflict ↔ eligible check_8db231baf677_2 e ∧
      e.confirms check_8db231baf677_2.conduct = .yes ∧ e.refutes check_8db231baf677_2.conduct = .yes) :=
  outcomes check_8db231baf677_2 e
example : tests check_8db231baf677_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十八条（节选）　各级各类学校应当根据女性特点，将青春期生理、心理和自我保护教育列入教育内容，在教育方式、管理制度、设施配置等方面采取措施，保障女性青少年身心健康发展。
应为事项正反记录核对
-/
def check_8db231baf677_18 : Rule :=
  ⟨"各级各类学校", .duty, "根据女性特点，将青春期生理、心理和自我保护教育列入教育内容，在教育方式、管理制度、设施配置等方面采取措施，保障女性青少年身心健康发展"⟩
theorem rule_8db231baf677_18 (e : Evidence) :
    (review check_8db231baf677_18 e = present check_8db231baf677_18.mode ↔ eligible check_8db231baf677_18 e ∧
      e.confirms check_8db231baf677_18.conduct = .yes ∧ e.refutes check_8db231baf677_18.conduct = .no) ∧
    (review check_8db231baf677_18 e = absent check_8db231baf677_18.mode ↔ eligible check_8db231baf677_18 e ∧
      e.confirms check_8db231baf677_18.conduct = .no ∧ e.refutes check_8db231baf677_18.conduct = .yes) ∧
    (review check_8db231baf677_18 e = .conflict ↔ eligible check_8db231baf677_18 e ∧
      e.confirms check_8db231baf677_18.conduct = .yes ∧ e.refutes check_8db231baf677_18.conduct = .yes) :=
  outcomes check_8db231baf677_18 e
example : tests check_8db231baf677_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十五条（节选）　职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
应为事项正反记录核对
-/
def check_422f3b11db0d_15 : Rule :=
  ⟨"职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会", .duty, "给予支持和帮助"⟩
theorem rule_422f3b11db0d_15 (e : Evidence) :
    (review check_422f3b11db0d_15 e = present check_422f3b11db0d_15.mode ↔ eligible check_422f3b11db0d_15 e ∧
      e.confirms check_422f3b11db0d_15.conduct = .yes ∧ e.refutes check_422f3b11db0d_15.conduct = .no) ∧
    (review check_422f3b11db0d_15 e = absent check_422f3b11db0d_15.mode ↔ eligible check_422f3b11db0d_15 e ∧
      e.confirms check_422f3b11db0d_15.conduct = .no ∧ e.refutes check_422f3b11db0d_15.conduct = .yes) ∧
    (review check_422f3b11db0d_15 e = .conflict ↔ eligible check_422f3b11db0d_15 e ∧
      e.confirms check_422f3b11db0d_15.conduct = .yes ∧ e.refutes check_422f3b11db0d_15.conduct = .yes) :=
  outcomes check_422f3b11db0d_15 e
example : tests check_422f3b11db0d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第七条（节选）　归侨、侨眷依法成立的社会团体，可以经同级归国华侨联合会批准成为其团体会员。
可选事项正反记录核对
-/
def check_e50a3e8d0d6a_7 : Rule :=
  ⟨"归侨、侨眷依法成立的社会团体，", .choice, "经同级归国华侨联合会批准成为其团体会员"⟩
theorem rule_e50a3e8d0d6a_7 (e : Evidence) :
    (review check_e50a3e8d0d6a_7 e = present check_e50a3e8d0d6a_7.mode ↔ eligible check_e50a3e8d0d6a_7 e ∧
      e.confirms check_e50a3e8d0d6a_7.conduct = .yes ∧ e.refutes check_e50a3e8d0d6a_7.conduct = .no) ∧
    (review check_e50a3e8d0d6a_7 e = absent check_e50a3e8d0d6a_7.mode ↔ eligible check_e50a3e8d0d6a_7 e ∧
      e.confirms check_e50a3e8d0d6a_7.conduct = .no ∧ e.refutes check_e50a3e8d0d6a_7.conduct = .yes) ∧
    (review check_e50a3e8d0d6a_7 e = .conflict ↔ eligible check_e50a3e8d0d6a_7 e ∧
      e.confirms check_e50a3e8d0d6a_7.conduct = .yes ∧ e.refutes check_e50a3e8d0d6a_7.conduct = .yes) :=
  outcomes check_e50a3e8d0d6a_7 e
example : tests check_e50a3e8d0d6a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十一条（节选）　对华侨农场、林场的专项扶持资金，任何单位或者个人不得截留、挪用。
禁止事项正反记录核对
-/
def check_e50a3e8d0d6a_11 : Rule :=
  ⟨"对华侨农场、林场的专项扶持资金，任何单位或者个人", .ban, "截留、挪用"⟩
theorem rule_e50a3e8d0d6a_11 (e : Evidence) :
    (review check_e50a3e8d0d6a_11 e = present check_e50a3e8d0d6a_11.mode ↔ eligible check_e50a3e8d0d6a_11 e ∧
      e.confirms check_e50a3e8d0d6a_11.conduct = .yes ∧ e.refutes check_e50a3e8d0d6a_11.conduct = .no) ∧
    (review check_e50a3e8d0d6a_11 e = absent check_e50a3e8d0d6a_11.mode ↔ eligible check_e50a3e8d0d6a_11 e ∧
      e.confirms check_e50a3e8d0d6a_11.conduct = .no ∧ e.refutes check_e50a3e8d0d6a_11.conduct = .yes) ∧
    (review check_e50a3e8d0d6a_11 e = .conflict ↔ eligible check_e50a3e8d0d6a_11 e ∧
      e.confirms check_e50a3e8d0d6a_11.conduct = .yes ∧ e.refutes check_e50a3e8d0d6a_11.conduct = .yes) :=
  outcomes check_e50a3e8d0d6a_11 e
example : tests check_e50a3e8d0d6a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十三条（节选）　村民代表会议所作的决定不得与村民会议所作决定相抵触。
禁止事项正反记录核对
-/
def check_338b9f9fd12f_23 : Rule :=
  ⟨"村民代表会议所作的决定", .ban, "与村民会议所作决定相抵触"⟩
theorem rule_338b9f9fd12f_23 (e : Evidence) :
    (review check_338b9f9fd12f_23 e = present check_338b9f9fd12f_23.mode ↔ eligible check_338b9f9fd12f_23 e ∧
      e.confirms check_338b9f9fd12f_23.conduct = .yes ∧ e.refutes check_338b9f9fd12f_23.conduct = .no) ∧
    (review check_338b9f9fd12f_23 e = absent check_338b9f9fd12f_23.mode ↔ eligible check_338b9f9fd12f_23 e ∧
      e.confirms check_338b9f9fd12f_23.conduct = .no ∧ e.refutes check_338b9f9fd12f_23.conduct = .yes) ∧
    (review check_338b9f9fd12f_23 e = .conflict ↔ eligible check_338b9f9fd12f_23 e ∧
      e.confirms check_338b9f9fd12f_23.conduct = .yes ∧ e.refutes check_338b9f9fd12f_23.conduct = .yes) :=
  outcomes check_338b9f9fd12f_23 e
example : tests check_338b9f9fd12f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十八条（节选）　直接从江河、湖泊或者地下取用水资源的单位和个人，应当依法向水行政主管部门申请领取取水许可证，按照取水许可证的规定取用水，并按规定缴纳水资源费。
应为事项正反记录核对
-/
def check_69744c08ff10_28 : Rule :=
  ⟨"直接从江河、湖泊或者地下取用水资源的单位和个人，", .duty, "依法向水行政主管部门申请领取取水许可证，按照取水许可证的规定取用水，并按规定缴纳水资源费"⟩
theorem rule_69744c08ff10_28 (e : Evidence) :
    (review check_69744c08ff10_28 e = present check_69744c08ff10_28.mode ↔ eligible check_69744c08ff10_28 e ∧
      e.confirms check_69744c08ff10_28.conduct = .yes ∧ e.refutes check_69744c08ff10_28.conduct = .no) ∧
    (review check_69744c08ff10_28 e = absent check_69744c08ff10_28.mode ↔ eligible check_69744c08ff10_28 e ∧
      e.confirms check_69744c08ff10_28.conduct = .no ∧ e.refutes check_69744c08ff10_28.conduct = .yes) ∧
    (review check_69744c08ff10_28 e = .conflict ↔ eligible check_69744c08ff10_28 e ∧
      e.confirms check_69744c08ff10_28.conduct = .yes ∧ e.refutes check_69744c08ff10_28.conduct = .yes) :=
  outcomes check_69744c08ff10_28 e
example : tests check_69744c08ff10_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十一条（节选）　父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，自觉学习家庭教育知识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
应为事项正反记录核对
-/
def check_d0a85bb772f3_11 : Rule :=
  ⟨"父母或者其他监护人", .duty, "树立家庭是第一个课堂、家长是第一任老师的责任意识，自觉学习家庭教育知识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯"⟩
theorem rule_d0a85bb772f3_11 (e : Evidence) :
    (review check_d0a85bb772f3_11 e = present check_d0a85bb772f3_11.mode ↔ eligible check_d0a85bb772f3_11 e ∧
      e.confirms check_d0a85bb772f3_11.conduct = .yes ∧ e.refutes check_d0a85bb772f3_11.conduct = .no) ∧
    (review check_d0a85bb772f3_11 e = absent check_d0a85bb772f3_11.mode ↔ eligible check_d0a85bb772f3_11 e ∧
      e.confirms check_d0a85bb772f3_11.conduct = .no ∧ e.refutes check_d0a85bb772f3_11.conduct = .yes) ∧
    (review check_d0a85bb772f3_11 e = .conflict ↔ eligible check_d0a85bb772f3_11 e ∧
      e.confirms check_d0a85bb772f3_11.conduct = .yes ∧ e.refutes check_d0a85bb772f3_11.conduct = .yes) :=
  outcomes check_d0a85bb772f3_11 e
example : tests check_d0a85bb772f3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第二十条（节选）　少数民族语言文字出版物、广播影视作品在出版、播出前，出版、制作单位或者主管部门认为确需审定的，应当报所在地县级以上民族事务主管部门审定。
应为事项正反记录核对
-/
def check_8eb53944d164_20 : Rule :=
  ⟨"少数民族语言文字出版物、广播影视作品在出版、播出前，出版、制作单位或者主管部门认为确需审定的，", .duty, "报所在地县级以上民族事务主管部门审定"⟩
theorem rule_8eb53944d164_20 (e : Evidence) :
    (review check_8eb53944d164_20 e = present check_8eb53944d164_20.mode ↔ eligible check_8eb53944d164_20 e ∧
      e.confirms check_8eb53944d164_20.conduct = .yes ∧ e.refutes check_8eb53944d164_20.conduct = .no) ∧
    (review check_8eb53944d164_20 e = absent check_8eb53944d164_20.mode ↔ eligible check_8eb53944d164_20 e ∧
      e.confirms check_8eb53944d164_20.conduct = .no ∧ e.refutes check_8eb53944d164_20.conduct = .yes) ∧
    (review check_8eb53944d164_20 e = .conflict ↔ eligible check_8eb53944d164_20 e ∧
      e.confirms check_8eb53944d164_20.conduct = .yes ∧ e.refutes check_8eb53944d164_20.conduct = .yes) :=
  outcomes check_8eb53944d164_20 e
example : tests check_8eb53944d164_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十三条（节选）　有线广播电视传输覆盖网的使用及网络频道的分配和使用方案应当报上一级广播电视行政主管部门批准。
应为事项正反记录核对
-/
def check_729dd2e81900_23 : Rule :=
  ⟨"有线广播电视传输覆盖网的使用及网络频道的分配和使用方案", .duty, "报上一级广播电视行政主管部门批准"⟩
theorem rule_729dd2e81900_23 (e : Evidence) :
    (review check_729dd2e81900_23 e = present check_729dd2e81900_23.mode ↔ eligible check_729dd2e81900_23 e ∧
      e.confirms check_729dd2e81900_23.conduct = .yes ∧ e.refutes check_729dd2e81900_23.conduct = .no) ∧
    (review check_729dd2e81900_23 e = absent check_729dd2e81900_23.mode ↔ eligible check_729dd2e81900_23 e ∧
      e.confirms check_729dd2e81900_23.conduct = .no ∧ e.refutes check_729dd2e81900_23.conduct = .yes) ∧
    (review check_729dd2e81900_23 e = .conflict ↔ eligible check_729dd2e81900_23 e ∧
      e.confirms check_729dd2e81900_23.conduct = .yes ∧ e.refutes check_729dd2e81900_23.conduct = .yes) :=
  outcomes check_729dd2e81900_23 e
example : tests check_729dd2e81900_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十九条（节选）　实行总承包的工程，总包单位可以将需要分包的工程分包给具有相应资质证书的单位。
可选事项正反记录核对
-/
def check_5ef6de54a6c4_19 : Rule :=
  ⟨"实行总承包的工程，总包单位", .choice, "将需要分包的工程分包给具有相应资质证书的单位"⟩
theorem rule_5ef6de54a6c4_19 (e : Evidence) :
    (review check_5ef6de54a6c4_19 e = present check_5ef6de54a6c4_19.mode ↔ eligible check_5ef6de54a6c4_19 e ∧
      e.confirms check_5ef6de54a6c4_19.conduct = .yes ∧ e.refutes check_5ef6de54a6c4_19.conduct = .no) ∧
    (review check_5ef6de54a6c4_19 e = absent check_5ef6de54a6c4_19.mode ↔ eligible check_5ef6de54a6c4_19 e ∧
      e.confirms check_5ef6de54a6c4_19.conduct = .no ∧ e.refutes check_5ef6de54a6c4_19.conduct = .yes) ∧
    (review check_5ef6de54a6c4_19 e = .conflict ↔ eligible check_5ef6de54a6c4_19 e ∧
      e.confirms check_5ef6de54a6c4_19.conduct = .yes ∧ e.refutes check_5ef6de54a6c4_19.conduct = .yes) :=
  outcomes check_5ef6de54a6c4_19 e
example : tests check_5ef6de54a6c4_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第七条（节选）　取得建设工程勘察、工程设计资质证书的企业，可以从事资质证书许可范围内相应的建设工程总承包业务、工程项目管理和相关的技术与管理服务。
可选事项正反记录核对
-/
def check_15849bb47fa9_7 : Rule :=
  ⟨"取得建设工程勘察、工程设计资质证书的企业，", .choice, "从事资质证书许可范围内相应的建设工程总承包业务、工程项目管理和相关的技术与管理服务"⟩
theorem rule_15849bb47fa9_7 (e : Evidence) :
    (review check_15849bb47fa9_7 e = present check_15849bb47fa9_7.mode ↔ eligible check_15849bb47fa9_7 e ∧
      e.confirms check_15849bb47fa9_7.conduct = .yes ∧ e.refutes check_15849bb47fa9_7.conduct = .no) ∧
    (review check_15849bb47fa9_7 e = absent check_15849bb47fa9_7.mode ↔ eligible check_15849bb47fa9_7 e ∧
      e.confirms check_15849bb47fa9_7.conduct = .no ∧ e.refutes check_15849bb47fa9_7.conduct = .yes) ∧
    (review check_15849bb47fa9_7 e = .conflict ↔ eligible check_15849bb47fa9_7 e ∧
      e.confirms check_15849bb47fa9_7.conduct = .yes ∧ e.refutes check_15849bb47fa9_7.conduct = .yes) :=
  outcomes check_15849bb47fa9_7 e
example : tests check_15849bb47fa9_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十七条（节选）　建设工程质量监督机构出具的工程质量监督报告应当含有抗震设防内容。
应为事项正反记录核对
-/
def check_6f45621a6835_27 : Rule :=
  ⟨"建设工程质量监督机构出具的工程质量监督报告", .duty, "含有抗震设防内容"⟩
theorem rule_6f45621a6835_27 (e : Evidence) :
    (review check_6f45621a6835_27 e = present check_6f45621a6835_27.mode ↔ eligible check_6f45621a6835_27 e ∧
      e.confirms check_6f45621a6835_27.conduct = .yes ∧ e.refutes check_6f45621a6835_27.conduct = .no) ∧
    (review check_6f45621a6835_27 e = absent check_6f45621a6835_27.mode ↔ eligible check_6f45621a6835_27 e ∧
      e.confirms check_6f45621a6835_27.conduct = .no ∧ e.refutes check_6f45621a6835_27.conduct = .yes) ∧
    (review check_6f45621a6835_27 e = .conflict ↔ eligible check_6f45621a6835_27 e ∧
      e.confirms check_6f45621a6835_27.conduct = .yes ∧ e.refutes check_6f45621a6835_27.conduct = .yes) :=
  outcomes check_6f45621a6835_27 e
example : tests check_6f45621a6835_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十六条（节选）　施工单位自接到保修通知书之日起，必须在七日内到达现场与建设单位共同商议返修项目。
应为事项正反记录核对
-/
def check_4b13c7f8c6f2_36 : Rule :=
  ⟨"施工单位自接到保修通知书之日起，", .duty, "在七日内到达现场与建设单位共同商议返修项目"⟩
theorem rule_4b13c7f8c6f2_36 (e : Evidence) :
    (review check_4b13c7f8c6f2_36 e = present check_4b13c7f8c6f2_36.mode ↔ eligible check_4b13c7f8c6f2_36 e ∧
      e.confirms check_4b13c7f8c6f2_36.conduct = .yes ∧ e.refutes check_4b13c7f8c6f2_36.conduct = .no) ∧
    (review check_4b13c7f8c6f2_36 e = absent check_4b13c7f8c6f2_36.mode ↔ eligible check_4b13c7f8c6f2_36 e ∧
      e.confirms check_4b13c7f8c6f2_36.conduct = .no ∧ e.refutes check_4b13c7f8c6f2_36.conduct = .yes) ∧
    (review check_4b13c7f8c6f2_36 e = .conflict ↔ eligible check_4b13c7f8c6f2_36 e ∧
      e.confirms check_4b13c7f8c6f2_36.conduct = .yes ∧ e.refutes check_4b13c7f8c6f2_36.conduct = .yes) :=
  outcomes check_4b13c7f8c6f2_36 e
example : tests check_4b13c7f8c6f2_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十一条（节选）　施工图预算应当根据施工图和施工组织方案，按照建设工程标准定额及预算编制办法进行编制。
应为事项正反记录核对
-/
def check_1822cd00a144_11 : Rule :=
  ⟨"施工图预算", .duty, "根据施工图和施工组织方案，按照建设工程标准定额及预算编制办法进行编制"⟩
theorem rule_1822cd00a144_11 (e : Evidence) :
    (review check_1822cd00a144_11 e = present check_1822cd00a144_11.mode ↔ eligible check_1822cd00a144_11 e ∧
      e.confirms check_1822cd00a144_11.conduct = .yes ∧ e.refutes check_1822cd00a144_11.conduct = .no) ∧
    (review check_1822cd00a144_11 e = absent check_1822cd00a144_11.mode ↔ eligible check_1822cd00a144_11 e ∧
      e.confirms check_1822cd00a144_11.conduct = .no ∧ e.refutes check_1822cd00a144_11.conduct = .yes) ∧
    (review check_1822cd00a144_11 e = .conflict ↔ eligible check_1822cd00a144_11 e ∧
      e.confirms check_1822cd00a144_11.conduct = .yes ∧ e.refutes check_1822cd00a144_11.conduct = .yes) :=
  outcomes check_1822cd00a144_11 e
example : tests check_1822cd00a144_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十二条（节选）　从事技术贸易活动必须按照《中华人民共和国合同法》的规定订立书面合同。
应为事项正反记录核对
-/
def check_082ac1a05497_22 : Rule :=
  ⟨"从事技术贸易活动", .duty, "按照《中华人民共和国合同法》的规定订立书面合同"⟩
theorem rule_082ac1a05497_22 (e : Evidence) :
    (review check_082ac1a05497_22 e = present check_082ac1a05497_22.mode ↔ eligible check_082ac1a05497_22 e ∧
      e.confirms check_082ac1a05497_22.conduct = .yes ∧ e.refutes check_082ac1a05497_22.conduct = .no) ∧
    (review check_082ac1a05497_22 e = absent check_082ac1a05497_22.mode ↔ eligible check_082ac1a05497_22 e ∧
      e.confirms check_082ac1a05497_22.conduct = .no ∧ e.refutes check_082ac1a05497_22.conduct = .yes) ∧
    (review check_082ac1a05497_22 e = .conflict ↔ eligible check_082ac1a05497_22 e ∧
      e.confirms check_082ac1a05497_22.conduct = .yes ∧ e.refutes check_082ac1a05497_22.conduct = .yes) :=
  outcomes check_082ac1a05497_22 e
example : tests check_082ac1a05497_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十条（节选）　省人民政府确定的地方重点项目邀请招标的，应当经省人民政府批准。
应为事项正反记录核对
-/
def check_9f542fa7761f_10 : Rule :=
  ⟨"省人民政府确定的地方重点项目邀请招标的，", .duty, "经省人民政府批准"⟩
theorem rule_9f542fa7761f_10 (e : Evidence) :
    (review check_9f542fa7761f_10 e = present check_9f542fa7761f_10.mode ↔ eligible check_9f542fa7761f_10 e ∧
      e.confirms check_9f542fa7761f_10.conduct = .yes ∧ e.refutes check_9f542fa7761f_10.conduct = .no) ∧
    (review check_9f542fa7761f_10 e = absent check_9f542fa7761f_10.mode ↔ eligible check_9f542fa7761f_10 e ∧
      e.confirms check_9f542fa7761f_10.conduct = .no ∧ e.refutes check_9f542fa7761f_10.conduct = .yes) ∧
    (review check_9f542fa7761f_10 e = .conflict ↔ eligible check_9f542fa7761f_10 e ∧
      e.confirms check_9f542fa7761f_10.conduct = .yes ∧ e.refutes check_9f542fa7761f_10.conduct = .yes) :=
  outcomes check_9f542fa7761f_10 e
example : tests check_9f542fa7761f_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十八条（节选）　招标人发现评标委员会成员有前两款规定情形的，应当予以更换。
应为事项正反记录核对
-/
def check_9f542fa7761f_28 : Rule :=
  ⟨"招标人发现评标委员会成员有前两款规定情形的，", .duty, "予以更换"⟩
theorem rule_9f542fa7761f_28 (e : Evidence) :
    (review check_9f542fa7761f_28 e = present check_9f542fa7761f_28.mode ↔ eligible check_9f542fa7761f_28 e ∧
      e.confirms check_9f542fa7761f_28.conduct = .yes ∧ e.refutes check_9f542fa7761f_28.conduct = .no) ∧
    (review check_9f542fa7761f_28 e = absent check_9f542fa7761f_28.mode ↔ eligible check_9f542fa7761f_28 e ∧
      e.confirms check_9f542fa7761f_28.conduct = .no ∧ e.refutes check_9f542fa7761f_28.conduct = .yes) ∧
    (review check_9f542fa7761f_28 e = .conflict ↔ eligible check_9f542fa7761f_28 e ∧
      e.confirms check_9f542fa7761f_28.conduct = .yes ∧ e.refutes check_9f542fa7761f_28.conduct = .yes) :=
  outcomes check_9f542fa7761f_28 e
example : tests check_9f542fa7761f_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十六条（节选）　招标人应当在中标通知书发出后5日内，将投标保证金及同期银行存款利息一次性退还未中标人，在与中标人签订合同后5日内向中标人一次性退还投标保证金及同期银行存款利息。
应为事项正反记录核对
-/
def check_9f542fa7761f_36 : Rule :=
  ⟨"招标人", .duty, "在中标通知书发出后5日内，将投标保证金及同期银行存款利息一次性退还未中标人，在与中标人签订合同后5日内向中标人一次性退还投标保证金及同期银行存款利息"⟩
theorem rule_9f542fa7761f_36 (e : Evidence) :
    (review check_9f542fa7761f_36 e = present check_9f542fa7761f_36.mode ↔ eligible check_9f542fa7761f_36 e ∧
      e.confirms check_9f542fa7761f_36.conduct = .yes ∧ e.refutes check_9f542fa7761f_36.conduct = .no) ∧
    (review check_9f542fa7761f_36 e = absent check_9f542fa7761f_36.mode ↔ eligible check_9f542fa7761f_36 e ∧
      e.confirms check_9f542fa7761f_36.conduct = .no ∧ e.refutes check_9f542fa7761f_36.conduct = .yes) ∧
    (review check_9f542fa7761f_36 e = .conflict ↔ eligible check_9f542fa7761f_36 e ∧
      e.confirms check_9f542fa7761f_36.conduct = .yes ∧ e.refutes check_9f542fa7761f_36.conduct = .yes) :=
  outcomes check_9f542fa7761f_36 e
example : tests check_9f542fa7761f_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三条（节选）　旅游业发展应当突出地方特色，坚持政府引导、市场运作、社会参与、行业自律的原则，实现社会效益、经济效益和生态效益的统一。
应为事项正反记录核对
-/
def check_2b4b74dd4243_3 : Rule :=
  ⟨"旅游业发展", .duty, "突出地方特色，坚持政府引导、市场运作、社会参与、行业自律的原则，实现社会效益、经济效益和生态效益的统一"⟩
theorem rule_2b4b74dd4243_3 (e : Evidence) :
    (review check_2b4b74dd4243_3 e = present check_2b4b74dd4243_3.mode ↔ eligible check_2b4b74dd4243_3 e ∧
      e.confirms check_2b4b74dd4243_3.conduct = .yes ∧ e.refutes check_2b4b74dd4243_3.conduct = .no) ∧
    (review check_2b4b74dd4243_3 e = absent check_2b4b74dd4243_3.mode ↔ eligible check_2b4b74dd4243_3 e ∧
      e.confirms check_2b4b74dd4243_3.conduct = .no ∧ e.refutes check_2b4b74dd4243_3.conduct = .yes) ∧
    (review check_2b4b74dd4243_3 e = .conflict ↔ eligible check_2b4b74dd4243_3 e ∧
      e.confirms check_2b4b74dd4243_3.conduct = .yes ∧ e.refutes check_2b4b74dd4243_3.conduct = .yes) :=
  outcomes check_2b4b74dd4243_3 e
example : tests check_2b4b74dd4243_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三条（节选）　城市管理应当坚持以人为本、规划统领、分级负责、公众参与、社会监督的原则。
应为事项正反记录核对
-/
def check_1b5e79f708cb_3 : Rule :=
  ⟨"城市管理", .duty, "坚持以人为本、规划统领、分级负责、公众参与、社会监督的原则"⟩
theorem rule_1b5e79f708cb_3 (e : Evidence) :
    (review check_1b5e79f708cb_3 e = present check_1b5e79f708cb_3.mode ↔ eligible check_1b5e79f708cb_3 e ∧
      e.confirms check_1b5e79f708cb_3.conduct = .yes ∧ e.refutes check_1b5e79f708cb_3.conduct = .no) ∧
    (review check_1b5e79f708cb_3 e = absent check_1b5e79f708cb_3.mode ↔ eligible check_1b5e79f708cb_3 e ∧
      e.confirms check_1b5e79f708cb_3.conduct = .no ∧ e.refutes check_1b5e79f708cb_3.conduct = .yes) ∧
    (review check_1b5e79f708cb_3 e = .conflict ↔ eligible check_1b5e79f708cb_3 e ∧
      e.confirms check_1b5e79f708cb_3.conduct = .yes ∧ e.refutes check_1b5e79f708cb_3.conduct = .yes) :=
  outcomes check_1b5e79f708cb_3 e
example : tests check_1b5e79f708cb_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十六条（节选）　如票数相等不能确定当选人时，应当在当日或者次日就得票数相等的人再次进行投票，以得赞成票多的当选。
应为事项正反记录核对
-/
def check_b17795a7fa49_26 : Rule :=
  ⟨"如票数相等不能确定当选人时，", .duty, "在当日或者次日就得票数相等的人再次进行投票，以得赞成票多的当选"⟩
theorem rule_b17795a7fa49_26 (e : Evidence) :
    (review check_b17795a7fa49_26 e = present check_b17795a7fa49_26.mode ↔ eligible check_b17795a7fa49_26 e ∧
      e.confirms check_b17795a7fa49_26.conduct = .yes ∧ e.refutes check_b17795a7fa49_26.conduct = .no) ∧
    (review check_b17795a7fa49_26 e = absent check_b17795a7fa49_26.mode ↔ eligible check_b17795a7fa49_26 e ∧
      e.confirms check_b17795a7fa49_26.conduct = .no ∧ e.refutes check_b17795a7fa49_26.conduct = .yes) ∧
    (review check_b17795a7fa49_26 e = .conflict ↔ eligible check_b17795a7fa49_26 e ∧
      e.confirms check_b17795a7fa49_26.conduct = .yes ∧ e.refutes check_b17795a7fa49_26.conduct = .yes) :=
  outcomes check_b17795a7fa49_26 e
example : tests check_b17795a7fa49_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第八条（节选）　在林地保护、管理、开发和利用工作中作出突出成绩的单位和个人，县级以上人民政府应当给予表彰或者奖励。
应为事项正反记录核对
-/
def check_728fa0ad8392_8 : Rule :=
  ⟨"在林地保护、管理、开发和利用工作中作出突出成绩的单位和个人，县级以上人民政府", .duty, "给予表彰或者奖励"⟩
theorem rule_728fa0ad8392_8 (e : Evidence) :
    (review check_728fa0ad8392_8 e = present check_728fa0ad8392_8.mode ↔ eligible check_728fa0ad8392_8 e ∧
      e.confirms check_728fa0ad8392_8.conduct = .yes ∧ e.refutes check_728fa0ad8392_8.conduct = .no) ∧
    (review check_728fa0ad8392_8 e = absent check_728fa0ad8392_8.mode ↔ eligible check_728fa0ad8392_8 e ∧
      e.confirms check_728fa0ad8392_8.conduct = .no ∧ e.refutes check_728fa0ad8392_8.conduct = .yes) ∧
    (review check_728fa0ad8392_8 e = .conflict ↔ eligible check_728fa0ad8392_8 e ∧
      e.confirms check_728fa0ad8392_8.conduct = .yes ∧ e.refutes check_728fa0ad8392_8.conduct = .yes) :=
  outcomes check_728fa0ad8392_8 e
example : tests check_728fa0ad8392_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当收集、整理和保护好各民族在交往交流交融等活动中形成的档案资料，以及反映地方文化习俗、民族风貌、历史人物、历史事件、自然和文化遗产、特色品牌等具有地域特色的档案资料，发挥档案价值作用，推动铸牢中华民族共同体意识。
应为事项正反记录核对
-/
def check_771023c484ae_24 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .duty, "收集、整理和保护好各民族在交往交流交融等活动中形成的档案资料，以及反映地方文化习俗、民族风貌、历史人物、历史事件、自然和文化遗产、特色品牌等具有地域特色的档案资料，发挥档案价值作用，推动铸牢中华民族共同体意识"⟩
theorem rule_771023c484ae_24 (e : Evidence) :
    (review check_771023c484ae_24 e = present check_771023c484ae_24.mode ↔ eligible check_771023c484ae_24 e ∧
      e.confirms check_771023c484ae_24.conduct = .yes ∧ e.refutes check_771023c484ae_24.conduct = .no) ∧
    (review check_771023c484ae_24 e = absent check_771023c484ae_24.mode ↔ eligible check_771023c484ae_24 e ∧
      e.confirms check_771023c484ae_24.conduct = .no ∧ e.refutes check_771023c484ae_24.conduct = .yes) ∧
    (review check_771023c484ae_24 e = .conflict ↔ eligible check_771023c484ae_24 e ∧
      e.confirms check_771023c484ae_24.conduct = .yes ∧ e.refutes check_771023c484ae_24.conduct = .yes) :=
  outcomes check_771023c484ae_24 e
example : tests check_771023c484ae_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第十七条（节选）　森林、林木、林地的经营单位和个人，应当在当地森林防火指挥机构的指导下，按照森林防火的计划烧除规程，实施计划烧除和清除林内可燃物。
应为事项正反记录核对
-/
def check_329dec0875f5_17 : Rule :=
  ⟨"森林、林木、林地的经营单位和个人，", .duty, "在当地森林防火指挥机构的指导下，按照森林防火的计划烧除规程，实施计划烧除和清除林内可燃物"⟩
theorem rule_329dec0875f5_17 (e : Evidence) :
    (review check_329dec0875f5_17 e = present check_329dec0875f5_17.mode ↔ eligible check_329dec0875f5_17 e ∧
      e.confirms check_329dec0875f5_17.conduct = .yes ∧ e.refutes check_329dec0875f5_17.conduct = .no) ∧
    (review check_329dec0875f5_17 e = absent check_329dec0875f5_17.mode ↔ eligible check_329dec0875f5_17 e ∧
      e.confirms check_329dec0875f5_17.conduct = .no ∧ e.refutes check_329dec0875f5_17.conduct = .yes) ∧
    (review check_329dec0875f5_17 e = .conflict ↔ eligible check_329dec0875f5_17 e ∧
      e.confirms check_329dec0875f5_17.conduct = .yes ∧ e.refutes check_329dec0875f5_17.conduct = .yes) :=
  outcomes check_329dec0875f5_17 e
example : tests check_329dec0875f5_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第三条（节选）　民办学校应当遵守法律、法规，贯彻国家教育方针，提高教育管理水平，保证教育教学质量，培养符合经济社会发展需要的各类人才。
应为事项正反记录核对
-/
def check_3235798723b2_3 : Rule :=
  ⟨"民办学校", .duty, "遵守法律、法规，贯彻国家教育方针，提高教育管理水平，保证教育教学质量，培养符合经济社会发展需要的各类人才"⟩
theorem rule_3235798723b2_3 (e : Evidence) :
    (review check_3235798723b2_3 e = present check_3235798723b2_3.mode ↔ eligible check_3235798723b2_3 e ∧
      e.confirms check_3235798723b2_3.conduct = .yes ∧ e.refutes check_3235798723b2_3.conduct = .no) ∧
    (review check_3235798723b2_3 e = absent check_3235798723b2_3.mode ↔ eligible check_3235798723b2_3 e ∧
      e.confirms check_3235798723b2_3.conduct = .no ∧ e.refutes check_3235798723b2_3.conduct = .yes) ∧
    (review check_3235798723b2_3 e = .conflict ↔ eligible check_3235798723b2_3 e ∧
      e.confirms check_3235798723b2_3.conduct = .yes ∧ e.refutes check_3235798723b2_3.conduct = .yes) :=
  outcomes check_3235798723b2_3 e
example : tests check_3235798723b2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十条（节选）　民办学校的教师和公办学校的教师应当在社会保障、教育教学管理、教师资格认定、进修培训、职称评定、科研项目申请、考核评价、表彰奖励等方面享受同等待遇。
应为事项正反记录核对
-/
def check_3235798723b2_20 : Rule :=
  ⟨"民办学校的教师和公办学校的教师", .duty, "在社会保障、教育教学管理、教师资格认定、进修培训、职称评定、科研项目申请、考核评价、表彰奖励等方面享受同等待遇"⟩
theorem rule_3235798723b2_20 (e : Evidence) :
    (review check_3235798723b2_20 e = present check_3235798723b2_20.mode ↔ eligible check_3235798723b2_20 e ∧
      e.confirms check_3235798723b2_20.conduct = .yes ∧ e.refutes check_3235798723b2_20.conduct = .no) ∧
    (review check_3235798723b2_20 e = absent check_3235798723b2_20.mode ↔ eligible check_3235798723b2_20 e ∧
      e.confirms check_3235798723b2_20.conduct = .no ∧ e.refutes check_3235798723b2_20.conduct = .yes) ∧
    (review check_3235798723b2_20 e = .conflict ↔ eligible check_3235798723b2_20 e ∧
      e.confirms check_3235798723b2_20.conduct = .yes ∧ e.refutes check_3235798723b2_20.conduct = .yes) :=
  outcomes check_3235798723b2_20 e
example : tests check_3235798723b2_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十一条（节选）　机场管理机构、各机场驻场单位应当根据保护规划，按照国家标准划定并公布具体保护范围，设置保护标志、标识。
应为事项正反记录核对
-/
def check_bbc689f75d0d_11 : Rule :=
  ⟨"机场管理机构、各机场驻场单位", .duty, "根据保护规划，按照国家标准划定并公布具体保护范围，设置保护标志、标识"⟩
theorem rule_bbc689f75d0d_11 (e : Evidence) :
    (review check_bbc689f75d0d_11 e = present check_bbc689f75d0d_11.mode ↔ eligible check_bbc689f75d0d_11 e ∧
      e.confirms check_bbc689f75d0d_11.conduct = .yes ∧ e.refutes check_bbc689f75d0d_11.conduct = .no) ∧
    (review check_bbc689f75d0d_11 e = absent check_bbc689f75d0d_11.mode ↔ eligible check_bbc689f75d0d_11 e ∧
      e.confirms check_bbc689f75d0d_11.conduct = .no ∧ e.refutes check_bbc689f75d0d_11.conduct = .yes) ∧
    (review check_bbc689f75d0d_11 e = .conflict ↔ eligible check_bbc689f75d0d_11 e ∧
      e.confirms check_bbc689f75d0d_11.conduct = .yes ∧ e.refutes check_bbc689f75d0d_11.conduct = .yes) :=
  outcomes check_bbc689f75d0d_11 e
example : tests check_bbc689f75d0d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十九条（节选）　入湖船只及人员应当遵守水上交通安全管理的有关规定。
应为事项正反记录核对
-/
def check_73344a18beca_29 : Rule :=
  ⟨"入湖船只及人员", .duty, "遵守水上交通安全管理的有关规定"⟩
theorem rule_73344a18beca_29 (e : Evidence) :
    (review check_73344a18beca_29 e = present check_73344a18beca_29.mode ↔ eligible check_73344a18beca_29 e ∧
      e.confirms check_73344a18beca_29.conduct = .yes ∧ e.refutes check_73344a18beca_29.conduct = .no) ∧
    (review check_73344a18beca_29 e = absent check_73344a18beca_29.mode ↔ eligible check_73344a18beca_29 e ∧
      e.confirms check_73344a18beca_29.conduct = .no ∧ e.refutes check_73344a18beca_29.conduct = .yes) ∧
    (review check_73344a18beca_29 e = .conflict ↔ eligible check_73344a18beca_29 e ∧
      e.confirms check_73344a18beca_29.conduct = .yes ∧ e.refutes check_73344a18beca_29.conduct = .yes) :=
  outcomes check_73344a18beca_29 e
example : tests check_73344a18beca_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十七条（节选）　从事或者提供寄存服务的经营者，应当在收存时向消费者提供寄存凭证，按照约定提供服务，妥善照管。
应为事项正反记录核对
-/
def check_213c6e873c81_27 : Rule :=
  ⟨"从事或者提供寄存服务的经营者，", .duty, "在收存时向消费者提供寄存凭证，按照约定提供服务，妥善照管"⟩
theorem rule_213c6e873c81_27 (e : Evidence) :
    (review check_213c6e873c81_27 e = present check_213c6e873c81_27.mode ↔ eligible check_213c6e873c81_27 e ∧
      e.confirms check_213c6e873c81_27.conduct = .yes ∧ e.refutes check_213c6e873c81_27.conduct = .no) ∧
    (review check_213c6e873c81_27 e = absent check_213c6e873c81_27.mode ↔ eligible check_213c6e873c81_27 e ∧
      e.confirms check_213c6e873c81_27.conduct = .no ∧ e.refutes check_213c6e873c81_27.conduct = .yes) ∧
    (review check_213c6e873c81_27 e = .conflict ↔ eligible check_213c6e873c81_27 e ∧
      e.confirms check_213c6e873c81_27.conduct = .yes ∧ e.refutes check_213c6e873c81_27.conduct = .yes) :=
  outcomes check_213c6e873c81_27 e
example : tests check_213c6e873c81_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第十八条（节选）　昆明市滇池管理综合执法机构应当对县级滇池管理综合执法机构的执法行为进行监督检查及指导。
应为事项正反记录核对
-/
def check_d6c95ee6fdca_18 : Rule :=
  ⟨"昆明市滇池管理综合执法机构", .duty, "对县级滇池管理综合执法机构的执法行为进行监督检查及指导"⟩
theorem rule_d6c95ee6fdca_18 (e : Evidence) :
    (review check_d6c95ee6fdca_18 e = present check_d6c95ee6fdca_18.mode ↔ eligible check_d6c95ee6fdca_18 e ∧
      e.confirms check_d6c95ee6fdca_18.conduct = .yes ∧ e.refutes check_d6c95ee6fdca_18.conduct = .no) ∧
    (review check_d6c95ee6fdca_18 e = absent check_d6c95ee6fdca_18.mode ↔ eligible check_d6c95ee6fdca_18 e ∧
      e.confirms check_d6c95ee6fdca_18.conduct = .no ∧ e.refutes check_d6c95ee6fdca_18.conduct = .yes) ∧
    (review check_d6c95ee6fdca_18 e = .conflict ↔ eligible check_d6c95ee6fdca_18 e ∧
      e.confirms check_d6c95ee6fdca_18.conduct = .yes ∧ e.refutes check_d6c95ee6fdca_18.conduct = .yes) :=
  outcomes check_d6c95ee6fdca_18 e
example : tests check_d6c95ee6fdca_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十条（节选）　燃气经营企业或者其他单位不得收取未予标明的费用。
禁止事项正反记录核对
-/
def check_945afbc0a546_40 : Rule :=
  ⟨"燃气经营企业或者其他单位", .ban, "收取未予标明的费用"⟩
theorem rule_945afbc0a546_40 (e : Evidence) :
    (review check_945afbc0a546_40 e = present check_945afbc0a546_40.mode ↔ eligible check_945afbc0a546_40 e ∧
      e.confirms check_945afbc0a546_40.conduct = .yes ∧ e.refutes check_945afbc0a546_40.conduct = .no) ∧
    (review check_945afbc0a546_40 e = absent check_945afbc0a546_40.mode ↔ eligible check_945afbc0a546_40 e ∧
      e.confirms check_945afbc0a546_40.conduct = .no ∧ e.refutes check_945afbc0a546_40.conduct = .yes) ∧
    (review check_945afbc0a546_40 e = .conflict ↔ eligible check_945afbc0a546_40 e ∧
      e.confirms check_945afbc0a546_40.conduct = .yes ∧ e.refutes check_945afbc0a546_40.conduct = .yes) :=
  outcomes check_945afbc0a546_40 e
example : tests check_945afbc0a546_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十五条（节选）　设置期届满的，应当及时拆除或者办理延期手续。
应为事项正反记录核对
-/
def check_b9e686adc1df_15 : Rule :=
  ⟨"设置期届满的，", .duty, "及时拆除或者办理延期手续"⟩
theorem rule_b9e686adc1df_15 (e : Evidence) :
    (review check_b9e686adc1df_15 e = present check_b9e686adc1df_15.mode ↔ eligible check_b9e686adc1df_15 e ∧
      e.confirms check_b9e686adc1df_15.conduct = .yes ∧ e.refutes check_b9e686adc1df_15.conduct = .no) ∧
    (review check_b9e686adc1df_15 e = absent check_b9e686adc1df_15.mode ↔ eligible check_b9e686adc1df_15 e ∧
      e.confirms check_b9e686adc1df_15.conduct = .no ∧ e.refutes check_b9e686adc1df_15.conduct = .yes) ∧
    (review check_b9e686adc1df_15 e = .conflict ↔ eligible check_b9e686adc1df_15 e ∧
      e.confirms check_b9e686adc1df_15.conduct = .yes ∧ e.refutes check_b9e686adc1df_15.conduct = .yes) :=
  outcomes check_b9e686adc1df_15 e
example : tests check_b9e686adc1df_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四十二条（节选）　市、区人民政府应当为社会公众提供安全舒适、方便快捷、经济环保的城市公共交通服务。
应为事项正反记录核对
-/
def check_b9e686adc1df_42 : Rule :=
  ⟨"市、区人民政府", .duty, "为社会公众提供安全舒适、方便快捷、经济环保的城市公共交通服务"⟩
theorem rule_b9e686adc1df_42 (e : Evidence) :
    (review check_b9e686adc1df_42 e = present check_b9e686adc1df_42.mode ↔ eligible check_b9e686adc1df_42 e ∧
      e.confirms check_b9e686adc1df_42.conduct = .yes ∧ e.refutes check_b9e686adc1df_42.conduct = .no) ∧
    (review check_b9e686adc1df_42 e = absent check_b9e686adc1df_42.mode ↔ eligible check_b9e686adc1df_42 e ∧
      e.confirms check_b9e686adc1df_42.conduct = .no ∧ e.refutes check_b9e686adc1df_42.conduct = .yes) ∧
    (review check_b9e686adc1df_42 e = .conflict ↔ eligible check_b9e686adc1df_42 e ∧
      e.confirms check_b9e686adc1df_42.conduct = .yes ∧ e.refutes check_b9e686adc1df_42.conduct = .yes) :=
  outcomes check_b9e686adc1df_42 e
example : tests check_b9e686adc1df_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十七条（节选）　排放噪声的单位和个人应当采取有效措施，使其排放的噪声符合国家规定的排放标准。
应为事项正反记录核对
-/
def check_7c44ac69deaa_47 : Rule :=
  ⟨"排放噪声的单位和个人", .duty, "采取有效措施，使其排放的噪声符合国家规定的排放标准"⟩
theorem rule_7c44ac69deaa_47 (e : Evidence) :
    (review check_7c44ac69deaa_47 e = present check_7c44ac69deaa_47.mode ↔ eligible check_7c44ac69deaa_47 e ∧
      e.confirms check_7c44ac69deaa_47.conduct = .yes ∧ e.refutes check_7c44ac69deaa_47.conduct = .no) ∧
    (review check_7c44ac69deaa_47 e = absent check_7c44ac69deaa_47.mode ↔ eligible check_7c44ac69deaa_47 e ∧
      e.confirms check_7c44ac69deaa_47.conduct = .no ∧ e.refutes check_7c44ac69deaa_47.conduct = .yes) ∧
    (review check_7c44ac69deaa_47 e = .conflict ↔ eligible check_7c44ac69deaa_47 e ∧
      e.confirms check_7c44ac69deaa_47.conduct = .yes ∧ e.refutes check_7c44ac69deaa_47.conduct = .yes) :=
  outcomes check_7c44ac69deaa_47 e
example : tests check_7c44ac69deaa_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十五条（节选）　第一款所列项目的开发人、所有人和管理人应当为电信业务经营者使用区域内电信设施提供平等的接入和使用条件。
应为事项正反记录核对
-/
def check_8c89f888c171_15 : Rule :=
  ⟨"第一款所列项目的开发人、所有人和管理人", .duty, "为电信业务经营者使用区域内电信设施提供平等的接入和使用条件"⟩
theorem rule_8c89f888c171_15 (e : Evidence) :
    (review check_8c89f888c171_15 e = present check_8c89f888c171_15.mode ↔ eligible check_8c89f888c171_15 e ∧
      e.confirms check_8c89f888c171_15.conduct = .yes ∧ e.refutes check_8c89f888c171_15.conduct = .no) ∧
    (review check_8c89f888c171_15 e = absent check_8c89f888c171_15.mode ↔ eligible check_8c89f888c171_15 e ∧
      e.confirms check_8c89f888c171_15.conduct = .no ∧ e.refutes check_8c89f888c171_15.conduct = .yes) ∧
    (review check_8c89f888c171_15 e = .conflict ↔ eligible check_8c89f888c171_15 e ∧
      e.confirms check_8c89f888c171_15.conduct = .yes ∧ e.refutes check_8c89f888c171_15.conduct = .yes) :=
  outcomes check_8c89f888c171_15 e
example : tests check_8c89f888c171_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十九条（节选）　电信管理机构应当督促电信业务经营者及时清理废弃的电信设施。
应为事项正反记录核对
-/
def check_8c89f888c171_19 : Rule :=
  ⟨"电信管理机构", .duty, "督促电信业务经营者及时清理废弃的电信设施"⟩
theorem rule_8c89f888c171_19 (e : Evidence) :
    (review check_8c89f888c171_19 e = present check_8c89f888c171_19.mode ↔ eligible check_8c89f888c171_19 e ∧
      e.confirms check_8c89f888c171_19.conduct = .yes ∧ e.refutes check_8c89f888c171_19.conduct = .no) ∧
    (review check_8c89f888c171_19 e = absent check_8c89f888c171_19.mode ↔ eligible check_8c89f888c171_19 e ∧
      e.confirms check_8c89f888c171_19.conduct = .no ∧ e.refutes check_8c89f888c171_19.conduct = .yes) ∧
    (review check_8c89f888c171_19 e = .conflict ↔ eligible check_8c89f888c171_19 e ∧
      e.confirms check_8c89f888c171_19.conduct = .yes ∧ e.refutes check_8c89f888c171_19.conduct = .yes) :=
  outcomes check_8c89f888c171_19 e
example : tests check_8c89f888c171_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第十五条（节选）　采矿权申请人应当具备与矿山建设规模相适应的资金、技术和设备条件。
应为事项正反记录核对
-/
def check_6f9021159113_15 : Rule :=
  ⟨"采矿权申请人", .duty, "具备与矿山建设规模相适应的资金、技术和设备条件"⟩
theorem rule_6f9021159113_15 (e : Evidence) :
    (review check_6f9021159113_15 e = present check_6f9021159113_15.mode ↔ eligible check_6f9021159113_15 e ∧
      e.confirms check_6f9021159113_15.conduct = .yes ∧ e.refutes check_6f9021159113_15.conduct = .no) ∧
    (review check_6f9021159113_15 e = absent check_6f9021159113_15.mode ↔ eligible check_6f9021159113_15 e ∧
      e.confirms check_6f9021159113_15.conduct = .no ∧ e.refutes check_6f9021159113_15.conduct = .yes) ∧
    (review check_6f9021159113_15 e = .conflict ↔ eligible check_6f9021159113_15 e ∧
      e.confirms check_6f9021159113_15.conduct = .yes ∧ e.refutes check_6f9021159113_15.conduct = .yes) :=
  outcomes check_6f9021159113_15 e
example : tests check_6f9021159113_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十六条（节选）　认定失信行为应当以具有法律效力的文书为依据。
应为事项正反记录核对
-/
def check_646339c1cae0_26 : Rule :=
  ⟨"认定失信行为", .duty, "以具有法律效力的文书为依据"⟩
theorem rule_646339c1cae0_26 (e : Evidence) :
    (review check_646339c1cae0_26 e = present check_646339c1cae0_26.mode ↔ eligible check_646339c1cae0_26 e ∧
      e.confirms check_646339c1cae0_26.conduct = .yes ∧ e.refutes check_646339c1cae0_26.conduct = .no) ∧
    (review check_646339c1cae0_26 e = absent check_646339c1cae0_26.mode ↔ eligible check_646339c1cae0_26 e ∧
      e.confirms check_646339c1cae0_26.conduct = .no ∧ e.refutes check_646339c1cae0_26.conduct = .yes) ∧
    (review check_646339c1cae0_26 e = .conflict ↔ eligible check_646339c1cae0_26 e ∧
      e.confirms check_646339c1cae0_26.conduct = .yes ∧ e.refutes check_646339c1cae0_26.conduct = .yes) :=
  outcomes check_646339c1cae0_26 e
example : tests check_646339c1cae0_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第四十条（节选）　省科学技术、发展改革、工业和信息化、财政等行政部门应当采取措施，对高新技术企业、创新型企业及其创新能力建设项目给予扶持，促进企业建设和完善技术创新平台，提高企业自主创新能力。
应为事项正反记录核对
-/
def check_44be6c3b5df0_40 : Rule :=
  ⟨"省科学技术、发展改革、工业和信息化、财政等行政部门", .duty, "采取措施，对高新技术企业、创新型企业及其创新能力建设项目给予扶持，促进企业建设和完善技术创新平台，提高企业自主创新能力"⟩
theorem rule_44be6c3b5df0_40 (e : Evidence) :
    (review check_44be6c3b5df0_40 e = present check_44be6c3b5df0_40.mode ↔ eligible check_44be6c3b5df0_40 e ∧
      e.confirms check_44be6c3b5df0_40.conduct = .yes ∧ e.refutes check_44be6c3b5df0_40.conduct = .no) ∧
    (review check_44be6c3b5df0_40 e = absent check_44be6c3b5df0_40.mode ↔ eligible check_44be6c3b5df0_40 e ∧
      e.confirms check_44be6c3b5df0_40.conduct = .no ∧ e.refutes check_44be6c3b5df0_40.conduct = .yes) ∧
    (review check_44be6c3b5df0_40 e = .conflict ↔ eligible check_44be6c3b5df0_40 e ∧
      e.confirms check_44be6c3b5df0_40.conduct = .yes ∧ e.refutes check_44be6c3b5df0_40.conduct = .yes) :=
  outcomes check_44be6c3b5df0_40 e
example : tests check_44be6c3b5df0_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第八条（节选）　与企业、事业单位建立劳动关系或者人事聘用关系的职工，可以当选为职工代表。
可选事项正反记录核对
-/
def check_70e25de10976_8 : Rule :=
  ⟨"与企业、事业单位建立劳动关系或者人事聘用关系的职工，", .choice, "当选为职工代表"⟩
theorem rule_70e25de10976_8 (e : Evidence) :
    (review check_70e25de10976_8 e = present check_70e25de10976_8.mode ↔ eligible check_70e25de10976_8 e ∧
      e.confirms check_70e25de10976_8.conduct = .yes ∧ e.refutes check_70e25de10976_8.conduct = .no) ∧
    (review check_70e25de10976_8 e = absent check_70e25de10976_8.mode ↔ eligible check_70e25de10976_8 e ∧
      e.confirms check_70e25de10976_8.conduct = .no ∧ e.refutes check_70e25de10976_8.conduct = .yes) ∧
    (review check_70e25de10976_8 e = .conflict ↔ eligible check_70e25de10976_8 e ∧
      e.confirms check_70e25de10976_8.conduct = .yes ∧ e.refutes check_70e25de10976_8.conduct = .yes) :=
  outcomes check_70e25de10976_8 e
example : tests check_70e25de10976_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十八条（节选）　省、有关州市县人民政府应当利用农业产业化资金、科技发展资金、农业综合开发资金及项目贷款贴息资金等，对花卉企业、专业合作组织和农民在基础设施建设、科研、生产、运输、销售等方面予以扶持。
应为事项正反记录核对
-/
def check_a9c82b6ba4c4_18 : Rule :=
  ⟨"省、有关州市县人民政府", .duty, "利用农业产业化资金、科技发展资金、农业综合开发资金及项目贷款贴息资金等，对花卉企业、专业合作组织和农民在基础设施建设、科研、生产、运输、销售等方面予以扶持"⟩
theorem rule_a9c82b6ba4c4_18 (e : Evidence) :
    (review check_a9c82b6ba4c4_18 e = present check_a9c82b6ba4c4_18.mode ↔ eligible check_a9c82b6ba4c4_18 e ∧
      e.confirms check_a9c82b6ba4c4_18.conduct = .yes ∧ e.refutes check_a9c82b6ba4c4_18.conduct = .no) ∧
    (review check_a9c82b6ba4c4_18 e = absent check_a9c82b6ba4c4_18.mode ↔ eligible check_a9c82b6ba4c4_18 e ∧
      e.confirms check_a9c82b6ba4c4_18.conduct = .no ∧ e.refutes check_a9c82b6ba4c4_18.conduct = .yes) ∧
    (review check_a9c82b6ba4c4_18 e = .conflict ↔ eligible check_a9c82b6ba4c4_18 e ∧
      e.confirms check_a9c82b6ba4c4_18.conduct = .yes ∧ e.refutes check_a9c82b6ba4c4_18.conduct = .yes) :=
  outcomes check_a9c82b6ba4c4_18 e
example : tests check_a9c82b6ba4c4_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十三条（节选）　违法建筑处置部门应当将认定为不能实施拆除的城镇违法建筑向社会公示，并报本级人民政府决定。
应为事项正反记录核对
-/
def check_4ed51133e6c5_13 : Rule :=
  ⟨"违法建筑处置部门", .duty, "将认定为不能实施拆除的城镇违法建筑向社会公示，并报本级人民政府决定"⟩
theorem rule_4ed51133e6c5_13 (e : Evidence) :
    (review check_4ed51133e6c5_13 e = present check_4ed51133e6c5_13.mode ↔ eligible check_4ed51133e6c5_13 e ∧
      e.confirms check_4ed51133e6c5_13.conduct = .yes ∧ e.refutes check_4ed51133e6c5_13.conduct = .no) ∧
    (review check_4ed51133e6c5_13 e = absent check_4ed51133e6c5_13.mode ↔ eligible check_4ed51133e6c5_13 e ∧
      e.confirms check_4ed51133e6c5_13.conduct = .no ∧ e.refutes check_4ed51133e6c5_13.conduct = .yes) ∧
    (review check_4ed51133e6c5_13 e = .conflict ↔ eligible check_4ed51133e6c5_13 e ∧
      e.confirms check_4ed51133e6c5_13.conduct = .yes ∧ e.refutes check_4ed51133e6c5_13.conduct = .yes) :=
  outcomes check_4ed51133e6c5_13 e
example : tests check_4ed51133e6c5_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二条（节选）　在本省行政区域内从事道路运输经营和道路运输相关业务的，应当遵守本条例。
应为事项正反记录核对
-/
def check_6110da471c08_2 : Rule :=
  ⟨"在本省行政区域内从事道路运输经营和道路运输相关业务的，", .duty, "遵守本条例"⟩
theorem rule_6110da471c08_2 (e : Evidence) :
    (review check_6110da471c08_2 e = present check_6110da471c08_2.mode ↔ eligible check_6110da471c08_2 e ∧
      e.confirms check_6110da471c08_2.conduct = .yes ∧ e.refutes check_6110da471c08_2.conduct = .no) ∧
    (review check_6110da471c08_2 e = absent check_6110da471c08_2.mode ↔ eligible check_6110da471c08_2 e ∧
      e.confirms check_6110da471c08_2.conduct = .no ∧ e.refutes check_6110da471c08_2.conduct = .yes) ∧
    (review check_6110da471c08_2 e = .conflict ↔ eligible check_6110da471c08_2 e ∧
      e.confirms check_6110da471c08_2.conduct = .yes ∧ e.refutes check_6110da471c08_2.conduct = .yes) :=
  outcomes check_6110da471c08_2 e
example : tests check_6110da471c08_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第五条（节选）　邮政企业、快递企业应当坚持以人为本，加强服务质量管理，建立健全邮件、快件寄递安全保障体系，为用户提供迅速、准确、安全和方便的服务。
应为事项正反记录核对
-/
def check_5332dcce0624_5 : Rule :=
  ⟨"邮政企业、快递企业", .duty, "坚持以人为本，加强服务质量管理，建立健全邮件、快件寄递安全保障体系，为用户提供迅速、准确、安全和方便的服务"⟩
theorem rule_5332dcce0624_5 (e : Evidence) :
    (review check_5332dcce0624_5 e = present check_5332dcce0624_5.mode ↔ eligible check_5332dcce0624_5 e ∧
      e.confirms check_5332dcce0624_5.conduct = .yes ∧ e.refutes check_5332dcce0624_5.conduct = .no) ∧
    (review check_5332dcce0624_5 e = absent check_5332dcce0624_5.mode ↔ eligible check_5332dcce0624_5 e ∧
      e.confirms check_5332dcce0624_5.conduct = .no ∧ e.refutes check_5332dcce0624_5.conduct = .yes) ∧
    (review check_5332dcce0624_5 e = .conflict ↔ eligible check_5332dcce0624_5 e ∧
      e.confirms check_5332dcce0624_5.conduct = .yes ∧ e.refutes check_5332dcce0624_5.conduct = .yes) :=
  outcomes check_5332dcce0624_5 e
example : tests check_5332dcce0624_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十八条（节选）　水库、水电站和湖泊的管理机构，应当根据防御洪水方案、工程实际情况，制定汛期调度运用计划。
应为事项正反记录核对
-/
def check_2ad8874db37a_18 : Rule :=
  ⟨"水库、水电站和湖泊的管理机构，", .duty, "根据防御洪水方案、工程实际情况，制定汛期调度运用计划"⟩
theorem rule_2ad8874db37a_18 (e : Evidence) :
    (review check_2ad8874db37a_18 e = present check_2ad8874db37a_18.mode ↔ eligible check_2ad8874db37a_18 e ∧
      e.confirms check_2ad8874db37a_18.conduct = .yes ∧ e.refutes check_2ad8874db37a_18.conduct = .no) ∧
    (review check_2ad8874db37a_18 e = absent check_2ad8874db37a_18.mode ↔ eligible check_2ad8874db37a_18 e ∧
      e.confirms check_2ad8874db37a_18.conduct = .no ∧ e.refutes check_2ad8874db37a_18.conduct = .yes) ∧
    (review check_2ad8874db37a_18 e = .conflict ↔ eligible check_2ad8874db37a_18 e ∧
      e.confirms check_2ad8874db37a_18.conduct = .yes ∧ e.refutes check_2ad8874db37a_18.conduct = .yes) :=
  outcomes check_2ad8874db37a_18 e
example : tests check_2ad8874db37a_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十九条（节选）　有防汛任务的单位必须在防汛期内坚持每天24小时值班制度。
应为事项正反记录核对
-/
def check_2ad8874db37a_19 : Rule :=
  ⟨"有防汛任务的单位", .duty, "在防汛期内坚持每天24小时值班制度"⟩
theorem rule_2ad8874db37a_19 (e : Evidence) :
    (review check_2ad8874db37a_19 e = present check_2ad8874db37a_19.mode ↔ eligible check_2ad8874db37a_19 e ∧
      e.confirms check_2ad8874db37a_19.conduct = .yes ∧ e.refutes check_2ad8874db37a_19.conduct = .no) ∧
    (review check_2ad8874db37a_19 e = absent check_2ad8874db37a_19.mode ↔ eligible check_2ad8874db37a_19 e ∧
      e.confirms check_2ad8874db37a_19.conduct = .no ∧ e.refutes check_2ad8874db37a_19.conduct = .yes) ∧
    (review check_2ad8874db37a_19 e = .conflict ↔ eligible check_2ad8874db37a_19 e ∧
      e.confirms check_2ad8874db37a_19.conduct = .yes ∧ e.refutes check_2ad8874db37a_19.conduct = .yes) :=
  outcomes check_2ad8874db37a_19 e
example : tests check_2ad8874db37a_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十七条（节选）　对批准设立的民族传统文化生态保护区，上级有关部门和当地人民政府应当给予政策优惠和资金扶持。
应为事项正反记录核对
-/
def check_f5ea3bef7e3b_27 : Rule :=
  ⟨"对批准设立的民族传统文化生态保护区，上级有关部门和当地人民政府", .duty, "给予政策优惠和资金扶持"⟩
theorem rule_f5ea3bef7e3b_27 (e : Evidence) :
    (review check_f5ea3bef7e3b_27 e = present check_f5ea3bef7e3b_27.mode ↔ eligible check_f5ea3bef7e3b_27 e ∧
      e.confirms check_f5ea3bef7e3b_27.conduct = .yes ∧ e.refutes check_f5ea3bef7e3b_27.conduct = .no) ∧
    (review check_f5ea3bef7e3b_27 e = absent check_f5ea3bef7e3b_27.mode ↔ eligible check_f5ea3bef7e3b_27 e ∧
      e.confirms check_f5ea3bef7e3b_27.conduct = .no ∧ e.refutes check_f5ea3bef7e3b_27.conduct = .yes) ∧
    (review check_f5ea3bef7e3b_27 e = .conflict ↔ eligible check_f5ea3bef7e3b_27 e ∧
      e.confirms check_f5ea3bef7e3b_27.conduct = .yes ∧ e.refutes check_f5ea3bef7e3b_27.conduct = .yes) :=
  outcomes check_f5ea3bef7e3b_27 e
example : tests check_f5ea3bef7e3b_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第十二条（节选）　各级人民政府财政部门应当在预算、预算调整、决算、预算执行情况的报告及报表批准后20日内向社会公开。
应为事项正反记录核对
-/
def check_e7cdf2e70fbc_12 : Rule :=
  ⟨"各级人民政府财政部门", .duty, "在预算、预算调整、决算、预算执行情况的报告及报表批准后20日内向社会公开"⟩
theorem rule_e7cdf2e70fbc_12 (e : Evidence) :
    (review check_e7cdf2e70fbc_12 e = present check_e7cdf2e70fbc_12.mode ↔ eligible check_e7cdf2e70fbc_12 e ∧
      e.confirms check_e7cdf2e70fbc_12.conduct = .yes ∧ e.refutes check_e7cdf2e70fbc_12.conduct = .no) ∧
    (review check_e7cdf2e70fbc_12 e = absent check_e7cdf2e70fbc_12.mode ↔ eligible check_e7cdf2e70fbc_12 e ∧
      e.confirms check_e7cdf2e70fbc_12.conduct = .no ∧ e.refutes check_e7cdf2e70fbc_12.conduct = .yes) ∧
    (review check_e7cdf2e70fbc_12 e = .conflict ↔ eligible check_e7cdf2e70fbc_12 e ∧
      e.confirms check_e7cdf2e70fbc_12.conduct = .yes ∧ e.refutes check_e7cdf2e70fbc_12.conduct = .yes) :=
  outcomes check_e7cdf2e70fbc_12 e
example : tests check_e7cdf2e70fbc_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
