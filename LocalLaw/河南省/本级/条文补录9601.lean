import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十三条（节选）　自贸试验区应当遵循税制改革和国际惯例要求，实施促进投资和贸易的有关税收政策，落实境外所得税收抵免的税收政策。
核对同一事项的多项行动记录
-/
def check_47349151b751_53 : Rule :=
  ⟨"自贸试验区应当", ["遵循税制改革和国际惯例要求", "实施促进投资和贸易的有关税收政策", "落实境外所得税收抵免的税收政策"]⟩
theorem rule_47349151b751_53 (e : Evidence) :
    (review check_47349151b751_53 e = .supported ↔
      check_47349151b751_53.actions ≠ [] ∧ e.scope check_47349151b751_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47349151b751_53.actions, e.action s = .yes) ∧
    (review check_47349151b751_53 e = .gap ↔
      check_47349151b751_53.actions ≠ [] ∧ e.scope check_47349151b751_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47349151b751_53.actions, e.action s = .no) :=
  outcomes check_47349151b751_53 e
example : tests check_47349151b751_53 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十二条（节选）　中原农谷管委会应当编制和实施中原农谷种业及相关产业创新发展规划，明确中原农谷创新发展的主攻方向、目标任务、支持政策、激励手段和具体措施。
核对同一事项的多项行动记录
-/
def check_1fe9cc259ca2_32 : Rule :=
  ⟨"中原农谷管委会应当", ["编制和实施中原农谷种业及相关产业创新发展规划", "明确中原农谷创新发展的主攻方向、目标任务、支持政策、激励手段和具体措施"]⟩
theorem rule_1fe9cc259ca2_32 (e : Evidence) :
    (review check_1fe9cc259ca2_32 e = .supported ↔
      check_1fe9cc259ca2_32.actions ≠ [] ∧ e.scope check_1fe9cc259ca2_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1fe9cc259ca2_32.actions, e.action s = .yes) ∧
    (review check_1fe9cc259ca2_32 e = .gap ↔
      check_1fe9cc259ca2_32.actions ≠ [] ∧ e.scope check_1fe9cc259ca2_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1fe9cc259ca2_32.actions, e.action s = .no) :=
  outcomes check_1fe9cc259ca2_32 e
example : tests check_1fe9cc259ca2_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四条（节选）　促进乡村振兴应当坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，采取措施促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推动城乡融合发展，促进农民农村共同富裕。
核对同一事项的多项行动记录
-/
def check_5f8b6588fa94_4 : Rule :=
  ⟨"促进乡村振兴应当", ["坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进", "采取措施促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴", "推动城乡融合发展", "促进农民农村共同富裕"]⟩
theorem rule_5f8b6588fa94_4 (e : Evidence) :
    (review check_5f8b6588fa94_4 e = .supported ↔
      check_5f8b6588fa94_4.actions ≠ [] ∧ e.scope check_5f8b6588fa94_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f8b6588fa94_4.actions, e.action s = .yes) ∧
    (review check_5f8b6588fa94_4 e = .gap ↔
      check_5f8b6588fa94_4.actions ≠ [] ∧ e.scope check_5f8b6588fa94_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f8b6588fa94_4.actions, e.action s = .no) :=
  outcomes check_5f8b6588fa94_4 e
example : tests check_5f8b6588fa94_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第十二条（节选）　济源示范区人大工委应当加强与济源产城融合示范区管委会、济源产城融合示范区监察工作委员会、济源中级人民法院、河南省人民检察院济源分院的沟通联系，提出工作意见建议，提升监督质效。
核对同一事项的多项行动记录
-/
def check_c4b9f16e0b73_12 : Rule :=
  ⟨"济源示范区人大工委应当", ["加强与济源产城融合示范区管委会、济源产城融合示范区监察工作委员会、济源中级人民法院、河南省人民检察院济源分院的沟通联系", "提出工作意见建议", "提升监督质效"]⟩
theorem rule_c4b9f16e0b73_12 (e : Evidence) :
    (review check_c4b9f16e0b73_12 e = .supported ↔
      check_c4b9f16e0b73_12.actions ≠ [] ∧ e.scope check_c4b9f16e0b73_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c4b9f16e0b73_12.actions, e.action s = .yes) ∧
    (review check_c4b9f16e0b73_12 e = .gap ↔
      check_c4b9f16e0b73_12.actions ≠ [] ∧ e.scope check_c4b9f16e0b73_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c4b9f16e0b73_12.actions, e.action s = .no) :=
  outcomes check_c4b9f16e0b73_12 e
example : tests check_c4b9f16e0b73_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十八条（节选）　供销合作社应当培育壮大骨干农资企业，健全农资保供机制，推动农资科技创新，构建上下贯通的现代化农资经营服务网络，服务保障国家粮食安全。
核对同一事项的多项行动记录
-/
def check_c61d383ebe2d_18 : Rule :=
  ⟨"供销合作社应当", ["培育壮大骨干农资企业", "健全农资保供机制", "推动农资科技创新", "构建上下贯通的现代化农资经营服务网络", "服务保障国家粮食安全"]⟩
theorem rule_c61d383ebe2d_18 (e : Evidence) :
    (review check_c61d383ebe2d_18 e = .supported ↔
      check_c61d383ebe2d_18.actions ≠ [] ∧ e.scope check_c61d383ebe2d_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c61d383ebe2d_18.actions, e.action s = .yes) ∧
    (review check_c61d383ebe2d_18 e = .gap ↔
      check_c61d383ebe2d_18.actions ≠ [] ∧ e.scope check_c61d383ebe2d_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c61d383ebe2d_18.actions, e.action s = .no) :=
  outcomes check_c61d383ebe2d_18 e
example : tests check_c61d383ebe2d_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十八条（节选）　供销合作社应当坚持社会主义市场经济改革方向，坚持社有资产为农服务属性，提升社有资产使用效能，建立健全产权清晰、管理规范、运行高效、监督有力的社有资产管理制度体系，促进社有资产保值增值，防止社有资产流失。
核对同一事项的多项行动记录
-/
def check_c61d383ebe2d_28 : Rule :=
  ⟨"供销合作社应当", ["坚持社会主义市场经济改革方向", "坚持社有资产为农服务属性", "提升社有资产使用效能", "建立健全产权清晰、管理规范、运行高效、监督有力的社有资产管理制度体系", "促进社有资产保值增值", "防止社有资产流失"]⟩
theorem rule_c61d383ebe2d_28 (e : Evidence) :
    (review check_c61d383ebe2d_28 e = .supported ↔
      check_c61d383ebe2d_28.actions ≠ [] ∧ e.scope check_c61d383ebe2d_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c61d383ebe2d_28.actions, e.action s = .yes) ∧
    (review check_c61d383ebe2d_28 e = .gap ↔
      check_c61d383ebe2d_28.actions ≠ [] ∧ e.scope check_c61d383ebe2d_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c61d383ebe2d_28.actions, e.action s = .no) :=
  outcomes check_c61d383ebe2d_28 e
example : tests check_c61d383ebe2d_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三条（节选）　固体废物污染环境防治应当坚持减量化、资源化、无害化，落实污染担责要求，加强产生、收集、贮存、运输、利用、处置等全过程管控。
核对同一事项的多项行动记录
-/
def check_044d9136fc0b_3 : Rule :=
  ⟨"固体废物污染环境防治应当", ["坚持减量化、资源化、无害化", "落实污染担责要求", "加强产生、收集、贮存、运输、利用、处置等全过程管控"]⟩
theorem rule_044d9136fc0b_3 (e : Evidence) :
    (review check_044d9136fc0b_3 e = .supported ↔
      check_044d9136fc0b_3.actions ≠ [] ∧ e.scope check_044d9136fc0b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_044d9136fc0b_3.actions, e.action s = .yes) ∧
    (review check_044d9136fc0b_3 e = .gap ↔
      check_044d9136fc0b_3.actions ≠ [] ∧ e.scope check_044d9136fc0b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_044d9136fc0b_3.actions, e.action s = .no) :=
  outcomes check_044d9136fc0b_3 e
example : tests check_044d9136fc0b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强固体废物污染环境防治宣传教育和科学普及，倡导绿色低碳、文明健康的生活方式，增强公众固体废物污染环境防治意识。
核对同一事项的多项行动记录
-/
def check_044d9136fc0b_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当", ["加强固体废物污染环境防治宣传教育和科学普及", "倡导绿色低碳、文明健康的生活方式", "增强公众固体废物污染环境防治意识"]⟩
theorem rule_044d9136fc0b_9 (e : Evidence) :
    (review check_044d9136fc0b_9 e = .supported ↔
      check_044d9136fc0b_9.actions ≠ [] ∧ e.scope check_044d9136fc0b_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_044d9136fc0b_9.actions, e.action s = .yes) ∧
    (review check_044d9136fc0b_9 e = .gap ↔
      check_044d9136fc0b_9.actions ≠ [] ∧ e.scope check_044d9136fc0b_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_044d9136fc0b_9.actions, e.action s = .no) :=
  outcomes check_044d9136fc0b_9 e
example : tests check_044d9136fc0b_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三条（节选）　土壤污染防治应当坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用。
核对同一事项的多项行动记录
-/
def check_e299141fd178_3 : Rule :=
  ⟨"土壤污染防治应当", ["坚持风险管控", "保障农产品质量安全、人居环境安全", "推动土壤资源永续利用"]⟩
theorem rule_e299141fd178_3 (e : Evidence) :
    (review check_e299141fd178_3 e = .supported ↔
      check_e299141fd178_3.actions ≠ [] ∧ e.scope check_e299141fd178_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e299141fd178_3.actions, e.action s = .yes) ∧
    (review check_e299141fd178_3 e = .gap ↔
      check_e299141fd178_3.actions ≠ [] ∧ e.scope check_e299141fd178_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e299141fd178_3.actions, e.action s = .no) :=
  outcomes check_e299141fd178_3 e
example : tests check_e299141fd178_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障以中国式现代化全面推进中华民族伟大复兴。
核对同一事项的多项行动记录
-/
def check_8f72b9c1c125_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障以中国式现代化全面推进中华民族伟大复兴"]⟩
theorem rule_8f72b9c1c125_4 (e : Evidence) :
    (review check_8f72b9c1c125_4 e = .supported ↔
      check_8f72b9c1c125_4.actions ≠ [] ∧ e.scope check_8f72b9c1c125_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8f72b9c1c125_4.actions, e.action s = .yes) ∧
    (review check_8f72b9c1c125_4 e = .gap ↔
      check_8f72b9c1c125_4.actions ≠ [] ∧ e.scope check_8f72b9c1c125_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8f72b9c1c125_4.actions, e.action s = .no) :=
  outcomes check_8f72b9c1c125_4 e
example : tests check_8f72b9c1c125_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十七条（节选）　单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃措施，防止大气污染。
核对同一事项的多项行动记录
-/
def check_770015c23e98_27 : Rule :=
  ⟨"单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当", ["采取防燃措施", "防止大气污染"]⟩
theorem rule_770015c23e98_27 (e : Evidence) :
    (review check_770015c23e98_27 e = .supported ↔
      check_770015c23e98_27.actions ≠ [] ∧ e.scope check_770015c23e98_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_770015c23e98_27.actions, e.action s = .yes) ∧
    (review check_770015c23e98_27 e = .gap ↔
      check_770015c23e98_27.actions ≠ [] ∧ e.scope check_770015c23e98_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_770015c23e98_27.actions, e.action s = .no) :=
  outcomes check_770015c23e98_27 e
example : tests check_770015c23e98_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三条（节选）　残疾人必须遵守法律，履行应尽的义务，遵守公共秩序，尊重社会公德。
核对同一事项的多项行动记录
-/
def check_69a281abd2c7_3 : Rule :=
  ⟨"残疾人必须", ["遵守法律", "履行应尽的义务", "遵守公共秩序", "尊重社会公德"]⟩
theorem rule_69a281abd2c7_3 (e : Evidence) :
    (review check_69a281abd2c7_3 e = .supported ↔
      check_69a281abd2c7_3.actions ≠ [] ∧ e.scope check_69a281abd2c7_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_69a281abd2c7_3.actions, e.action s = .yes) ∧
    (review check_69a281abd2c7_3 e = .gap ↔
      check_69a281abd2c7_3.actions ≠ [] ∧ e.scope check_69a281abd2c7_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_69a281abd2c7_3.actions, e.action s = .no) :=
  outcomes check_69a281abd2c7_3 e
example : tests check_69a281abd2c7_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第九条（节选）　县级以上人民政府及有关部门、新闻媒体应当加强数字经济领域相关法律、法规、政策和知识的宣传普及，营造促进数字经济发展的良好氛围。
核对同一事项的多项行动记录
-/
def check_377cd21f679c_9 : Rule :=
  ⟨"县级以上人民政府及有关部门、新闻媒体应当", ["加强数字经济领域相关法律、法规、政策和知识的宣传普及", "营造促进数字经济发展的良好氛围"]⟩
theorem rule_377cd21f679c_9 (e : Evidence) :
    (review check_377cd21f679c_9 e = .supported ↔
      check_377cd21f679c_9.actions ≠ [] ∧ e.scope check_377cd21f679c_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_377cd21f679c_9.actions, e.action s = .yes) ∧
    (review check_377cd21f679c_9 e = .gap ↔
      check_377cd21f679c_9.actions ≠ [] ∧ e.scope check_377cd21f679c_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_377cd21f679c_9.actions, e.action s = .no) :=
  outcomes check_377cd21f679c_9 e
example : tests check_377cd21f679c_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第七条（节选）　机关运行保障工作应当坚持集中统一管理，建立精简高效的协同运行机制，提高服务保障质效。
核对同一事项的多项行动记录
-/
def check_adac27b83a11_7 : Rule :=
  ⟨"机关运行保障工作应当", ["坚持集中统一管理", "建立精简高效的协同运行机制", "提高服务保障质效"]⟩
theorem rule_adac27b83a11_7 (e : Evidence) :
    (review check_adac27b83a11_7 e = .supported ↔
      check_adac27b83a11_7.actions ≠ [] ∧ e.scope check_adac27b83a11_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_adac27b83a11_7.actions, e.action s = .yes) ∧
    (review check_adac27b83a11_7 e = .gap ↔
      check_adac27b83a11_7.actions ≠ [] ∧ e.scope check_adac27b83a11_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_adac27b83a11_7.actions, e.action s = .no) :=
  outcomes check_adac27b83a11_7 e
example : tests check_adac27b83a11_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三条（节选）　水利工程建设和管理应当坚持节水优先、空间均衡、系统治理、两手发力的治水思路，遵循统筹规划、科学建设，依法管理、规范运行，保障安全、综合利用的原则。
核对同一事项的多项行动记录
-/
def check_f39e607db339_3 : Rule :=
  ⟨"水利工程建设和管理应当", ["坚持节水优先、空间均衡、系统治理、两手发力的治水思路", "遵循统筹规划、科学建设", "依法管理、规范运行", "保障安全、综合利用的原则"]⟩
theorem rule_f39e607db339_3 (e : Evidence) :
    (review check_f39e607db339_3 e = .supported ↔
      check_f39e607db339_3.actions ≠ [] ∧ e.scope check_f39e607db339_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f39e607db339_3.actions, e.action s = .yes) ∧
    (review check_f39e607db339_3 e = .gap ↔
      check_f39e607db339_3.actions ≠ [] ∧ e.scope check_f39e607db339_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f39e607db339_3.actions, e.action s = .no) :=
  outcomes check_f39e607db339_3 e
example : tests check_f39e607db339_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第三条（节选）　物业管理应当坚持以人为本、诚实信用，坚持依法依规、公开公正，坚持业主自我管理、企业市场竞争与政府监督管理相结合。
核对同一事项的多项行动记录
-/
def check_f97e84ca3def_3 : Rule :=
  ⟨"物业管理应当", ["坚持以人为本、诚实信用", "坚持依法依规、公开公正", "坚持业主自我管理、企业市场竞争与政府监督管理相结合"]⟩
theorem rule_f97e84ca3def_3 (e : Evidence) :
    (review check_f97e84ca3def_3 e = .supported ↔
      check_f97e84ca3def_3.actions ≠ [] ∧ e.scope check_f97e84ca3def_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f97e84ca3def_3.actions, e.action s = .yes) ∧
    (review check_f97e84ca3def_3 e = .gap ↔
      check_f97e84ca3def_3.actions ≠ [] ∧ e.scope check_f97e84ca3def_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f97e84ca3def_3.actions, e.action s = .no) :=
  outcomes check_f97e84ca3def_3 e
example : tests check_f97e84ca3def_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第八条（节选）　社会治理工作应当践行社会主义核心价值观，推进社会公德、职业道德、家庭美德、个人品德建设，推进移风易俗，培育形成良好的社会秩序和社会风尚。
核对同一事项的多项行动记录
-/
def check_414b8e932f98_8 : Rule :=
  ⟨"社会治理工作应当", ["践行社会主义核心价值观", "推进社会公德、职业道德、家庭美德、个人品德建设", "推进移风易俗", "培育形成良好的社会秩序和社会风尚"]⟩
theorem rule_414b8e932f98_8 (e : Evidence) :
    (review check_414b8e932f98_8 e = .supported ↔
      check_414b8e932f98_8.actions ≠ [] ∧ e.scope check_414b8e932f98_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_414b8e932f98_8.actions, e.action s = .yes) ∧
    (review check_414b8e932f98_8 e = .gap ↔
      check_414b8e932f98_8.actions ≠ [] ∧ e.scope check_414b8e932f98_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_414b8e932f98_8.actions, e.action s = .no) :=
  outcomes check_414b8e932f98_8 e
example : tests check_414b8e932f98_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十九条（节选）　发挥家庭家教家风在基层治理中的作用，家庭成员应当注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，共同构建良好、和睦、文明的家庭环境。
核对同一事项的多项行动记录
-/
def check_414b8e932f98_29 : Rule :=
  ⟨"发挥家庭家教家风在基层治理中的作用，家庭成员应当", ["注重家庭建设", "培育积极健康的家庭文化", "树立和传承优良家风", "弘扬中华民族家庭美德", "共同构建良好、和睦、文明的家庭环境"]⟩
theorem rule_414b8e932f98_29 (e : Evidence) :
    (review check_414b8e932f98_29 e = .supported ↔
      check_414b8e932f98_29.actions ≠ [] ∧ e.scope check_414b8e932f98_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_414b8e932f98_29.actions, e.action s = .yes) ∧
    (review check_414b8e932f98_29 e = .gap ↔
      check_414b8e932f98_29.actions ≠ [] ∧ e.scope check_414b8e932f98_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_414b8e932f98_29.actions, e.action s = .no) :=
  outcomes check_414b8e932f98_29 e
example : tests check_414b8e932f98_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第五条（节选）　社会科学普及工作应当坚持中国共产党领导，坚持社会主义核心价值观，坚持政府主导、社会支持、公众参与、资源共享、服务大众的原则。
核对同一事项的多项行动记录
-/
def check_6dc7fcfb8e83_5 : Rule :=
  ⟨"社会科学普及工作应当", ["坚持中国共产党领导", "坚持社会主义核心价值观", "坚持政府主导、社会支持、公众参与、资源共享、服务大众的原则"]⟩
theorem rule_6dc7fcfb8e83_5 (e : Evidence) :
    (review check_6dc7fcfb8e83_5 e = .supported ↔
      check_6dc7fcfb8e83_5.actions ≠ [] ∧ e.scope check_6dc7fcfb8e83_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6dc7fcfb8e83_5.actions, e.action s = .yes) ∧
    (review check_6dc7fcfb8e83_5 e = .gap ↔
      check_6dc7fcfb8e83_5.actions ≠ [] ∧ e.scope check_6dc7fcfb8e83_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6dc7fcfb8e83_5.actions, e.action s = .no) :=
  outcomes check_6dc7fcfb8e83_5 e
example : tests check_6dc7fcfb8e83_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_c0c90a627d25_4 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_c0c90a627d25_4 (e : Evidence) :
    (review check_c0c90a627d25_4 e = .supported ↔
      check_c0c90a627d25_4.actions ≠ [] ∧ e.scope check_c0c90a627d25_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0c90a627d25_4.actions, e.action s = .yes) ∧
    (review check_c0c90a627d25_4 e = .gap ↔
      check_c0c90a627d25_4.actions ≠ [] ∧ e.scope check_c0c90a627d25_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0c90a627d25_4.actions, e.action s = .no) :=
  outcomes check_c0c90a627d25_4 e
example : tests check_c0c90a627d25_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十四条（节选）　实验区应当培育市场化、法治化、国际化、便利化的营商环境，建立与国际规则相衔接的商事登记制度，推进注册登记便利化。
核对同一事项的多项行动记录
-/
def check_06a9b1e47c9b_24 : Rule :=
  ⟨"实验区应当", ["培育市场化、法治化、国际化、便利化的营商环境", "建立与国际规则相衔接的商事登记制度", "推进注册登记便利化"]⟩
theorem rule_06a9b1e47c9b_24 (e : Evidence) :
    (review check_06a9b1e47c9b_24 e = .supported ↔
      check_06a9b1e47c9b_24.actions ≠ [] ∧ e.scope check_06a9b1e47c9b_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_06a9b1e47c9b_24.actions, e.action s = .yes) ∧
    (review check_06a9b1e47c9b_24 e = .gap ↔
      check_06a9b1e47c9b_24.actions ≠ [] ∧ e.scope check_06a9b1e47c9b_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_06a9b1e47c9b_24.actions, e.action s = .no) :=
  outcomes check_06a9b1e47c9b_24 e
example : tests check_06a9b1e47c9b_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十条（节选）　实验区应当建立健全与境内外高等院校、科研院所、企业等人才双向交流机制，建设专家服务基地。
核对同一事项的多项行动记录
-/
def check_06a9b1e47c9b_50 : Rule :=
  ⟨"实验区应当", ["建立健全与境内外高等院校、科研院所、企业等人才双向交流机制", "建设专家服务基地"]⟩
theorem rule_06a9b1e47c9b_50 (e : Evidence) :
    (review check_06a9b1e47c9b_50 e = .supported ↔
      check_06a9b1e47c9b_50.actions ≠ [] ∧ e.scope check_06a9b1e47c9b_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_06a9b1e47c9b_50.actions, e.action s = .yes) ∧
    (review check_06a9b1e47c9b_50 e = .gap ↔
      check_06a9b1e47c9b_50.actions ≠ [] ∧ e.scope check_06a9b1e47c9b_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_06a9b1e47c9b_50.actions, e.action s = .no) :=
  outcomes check_06a9b1e47c9b_50 e
example : tests check_06a9b1e47c9b_50 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十三条（节选）　自主创新示范区应当加快推进简政放权、放管结合、优化服务改革，建立健全一门集中、一窗受理、联审联批、多证联办和高效运转的综合服务平台，提供一站式政务服务。
核对同一事项的多项行动记录
-/
def check_031ee4911312_53 : Rule :=
  ⟨"自主创新示范区应当", ["加快推进简政放权、放管结合、优化服务改革", "建立健全一门集中、一窗受理、联审联批、多证联办和高效运转的综合服务平台", "提供一站式政务服务"]⟩
theorem rule_031ee4911312_53 (e : Evidence) :
    (review check_031ee4911312_53 e = .supported ↔
      check_031ee4911312_53.actions ≠ [] ∧ e.scope check_031ee4911312_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_031ee4911312_53.actions, e.action s = .yes) ∧
    (review check_031ee4911312_53 e = .gap ↔
      check_031ee4911312_53.actions ≠ [] ∧ e.scope check_031ee4911312_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_031ee4911312_53.actions, e.action s = .no) :=
  outcomes check_031ee4911312_53 e
example : tests check_031ee4911312_53 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
