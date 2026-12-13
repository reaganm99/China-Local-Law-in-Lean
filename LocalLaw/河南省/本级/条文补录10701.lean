import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十七条（节选）　自贸试验区应当建立与国际多式联运规则衔接的多式联运标准规范,积极推广标准化运载单元,探索运载模式创新，发展空陆联运、公铁联运、铁海联运，加强多式联运配套基础设施建设，提升物流枢纽功能。
主语或事项与履行记录
-/
def check_47349151b751_37 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立与国际多式联运规则衔接的多式联运标准规范,积极推广标准化运载单元,探索运载模式创新，发展空陆联运、公铁联运、铁海联运，加强多式联运配套基础设施建设，提升物流枢纽功能"⟩
theorem rule_47349151b751_37 (e : Evidence) :
    review check_47349151b751_37 e = .supports ↔ e.scope check_47349151b751_37.lead = .yes ∧
      e.subject check_47349151b751_37.lead = .yes ∧ frameMatches check_47349151b751_37 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_37 e true = true ∧ found check_47349151b751_37 e false = false :=
  support_iff check_47349151b751_37 e
example : tests check_47349151b751_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十六条（节选）　各片区应当深化行政审批制度改革，强化公共服务职能，推进政务服务事项规范化、便利化，完善一体化政务服务平台，依法明确综合政务服务机构，统一负责政务服务事项的受理、送达等工作，实现一号申请、一窗受理、一网通办。
主语或事项与履行记录
-/
def check_47349151b751_46 : Rule :=
  ⟨"各片区", .subject, "应当深化行政审批制度改革，强化公共服务职能，推进政务服务事项规范化、便利化，完善一体化政务服务平台，依法明确综合政务服务机构，统一负责政务服务事项的受理、送达等工作，实现一号申请、一窗受理、一网通办"⟩
theorem rule_47349151b751_46 (e : Evidence) :
    review check_47349151b751_46 e = .supports ↔ e.scope check_47349151b751_46.lead = .yes ∧
      e.subject check_47349151b751_46.lead = .yes ∧ frameMatches check_47349151b751_46 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_46 e true = true ∧ found check_47349151b751_46 e false = false :=
  support_iff check_47349151b751_46 e
example : tests check_47349151b751_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十二条（节选）　自贸试验区应当参考国际通行的营商环境评价指标，推动由商品和要素流动型开放向规则等制度型开放转变，建立与国际投资和贸易通行规则相衔接的制度体系。
主语或事项与履行记录
-/
def check_47349151b751_52 : Rule :=
  ⟨"自贸试验区", .subject, "应当参考国际通行的营商环境评价指标，推动由商品和要素流动型开放向规则等制度型开放转变，建立与国际投资和贸易通行规则相衔接的制度体系"⟩
theorem rule_47349151b751_52 (e : Evidence) :
    review check_47349151b751_52 e = .supports ↔ e.scope check_47349151b751_52.lead = .yes ∧
      e.subject check_47349151b751_52.lead = .yes ∧ frameMatches check_47349151b751_52 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_52 e true = true ∧ found check_47349151b751_52 e false = false :=
  support_iff check_47349151b751_52 e
example : tests check_47349151b751_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三条（节选）　中原农谷应当聚焦种业、聚集资源、聚力创新、聚合带动，建设国家种业科技创新中心、现代粮食产业科技创新中心、农业科技成果转移转化中心、农业对外合作交流中心、农业高新技术产业示范区和智慧（数字）农业示范区。
主语或事项与履行记录
-/
def check_1fe9cc259ca2_3 : Rule :=
  ⟨"中原农谷", .subject, "应当聚焦种业、聚集资源、聚力创新、聚合带动，建设国家种业科技创新中心、现代粮食产业科技创新中心、农业科技成果转移转化中心、农业对外合作交流中心、农业高新技术产业示范区和智慧（数字）农业示范区"⟩
theorem rule_1fe9cc259ca2_3 (e : Evidence) :
    review check_1fe9cc259ca2_3 e = .supports ↔ e.scope check_1fe9cc259ca2_3.lead = .yes ∧
      e.subject check_1fe9cc259ca2_3.lead = .yes ∧ frameMatches check_1fe9cc259ca2_3 e = .yes ∧ e.excepted = .no ∧
      found check_1fe9cc259ca2_3 e true = true ∧ found check_1fe9cc259ca2_3 e false = false :=
  support_iff check_1fe9cc259ca2_3 e
example : tests check_1fe9cc259ca2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十二条（节选）　中原农谷应当聚焦发展农业新质生产力，统筹整合平台、基地、人才、项目、资金等创新资源一体化配置，构建以需求为牵引、市场为导向、多方参与、产学研用深度融合的全要素创新体系。
主语或事项与履行记录
-/
def check_1fe9cc259ca2_12 : Rule :=
  ⟨"中原农谷", .subject, "应当聚焦发展农业新质生产力，统筹整合平台、基地、人才、项目、资金等创新资源一体化配置，构建以需求为牵引、市场为导向、多方参与、产学研用深度融合的全要素创新体系"⟩
theorem rule_1fe9cc259ca2_12 (e : Evidence) :
    review check_1fe9cc259ca2_12 e = .supports ↔ e.scope check_1fe9cc259ca2_12.lead = .yes ∧
      e.subject check_1fe9cc259ca2_12.lead = .yes ∧ frameMatches check_1fe9cc259ca2_12 e = .yes ∧ e.excepted = .no ∧
      found check_1fe9cc259ca2_12 e true = true ∧ found check_1fe9cc259ca2_12 e false = false :=
  support_iff check_1fe9cc259ca2_12 e
example : tests check_1fe9cc259ca2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十六条（节选）　中原农谷应当立足区位优势和政策优势，坚持开放发展，加强与国内外一流科研机构、高等院校和企业的合作，实施农业科技引进来、走出去战略，拓展对外开放领域，持续开展农业全方位国际合作交流。
主语或事项与履行记录
-/
def check_1fe9cc259ca2_46 : Rule :=
  ⟨"中原农谷", .subject, "应当立足区位优势和政策优势，坚持开放发展，加强与国内外一流科研机构、高等院校和企业的合作，实施农业科技引进来、走出去战略，拓展对外开放领域，持续开展农业全方位国际合作交流"⟩
theorem rule_1fe9cc259ca2_46 (e : Evidence) :
    review check_1fe9cc259ca2_46 e = .supports ↔ e.scope check_1fe9cc259ca2_46.lead = .yes ∧
      e.subject check_1fe9cc259ca2_46.lead = .yes ∧ frameMatches check_1fe9cc259ca2_46 e = .yes ∧ e.excepted = .no ∧
      found check_1fe9cc259ca2_46 e true = true ∧ found check_1fe9cc259ca2_46 e false = false :=
  support_iff check_1fe9cc259ca2_46 e
example : tests check_1fe9cc259ca2_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十一条（节选）　产品质量监督部门及其工作人员，对消费者、有关组织举报、投诉中反映的产品质量问题，应当依法及时调查处理。
主语或事项与履行记录
-/
def check_b58a1ca4ad30_21 : Rule :=
  ⟨"产品质量监督部门及其工作人员，对消费者、有关组织举报、投诉中反映的产品质量问题，", .subject, "应当依法及时调查处理"⟩
theorem rule_b58a1ca4ad30_21 (e : Evidence) :
    review check_b58a1ca4ad30_21 e = .supports ↔ e.scope check_b58a1ca4ad30_21.lead = .yes ∧
      e.subject check_b58a1ca4ad30_21.lead = .yes ∧ frameMatches check_b58a1ca4ad30_21 e = .yes ∧ e.excepted = .no ∧
      found check_b58a1ca4ad30_21 e true = true ∧ found check_b58a1ca4ad30_21 e false = false :=
  support_iff check_b58a1ca4ad30_21 e
example : tests check_b58a1ca4ad30_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第十七条（节选）　常委会组成人员出席常委会会议，会议审议发言，参加执法检查、视察和专题调查研究，以及与代表和人民群众联系等履职情况应当纳入履职档案。
主语或事项与履行记录
-/
def check_f5dfc67c0671_17 : Rule :=
  ⟨"常委会组成人员出席常委会会议，会议审议发言，参加执法检查、视察和专题调查研究，以及与代表和人民群众联系等履职情况", .subject, "应当纳入履职档案"⟩
theorem rule_f5dfc67c0671_17 (e : Evidence) :
    review check_f5dfc67c0671_17 e = .supports ↔ e.scope check_f5dfc67c0671_17.lead = .yes ∧
      e.subject check_f5dfc67c0671_17.lead = .yes ∧ frameMatches check_f5dfc67c0671_17 e = .yes ∧ e.excepted = .no ∧
      found check_f5dfc67c0671_17 e true = true ∧ found check_f5dfc67c0671_17 e false = false :=
  support_iff check_f5dfc67c0671_17 e
example : tests check_f5dfc67c0671_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四条（节选）　省人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_f58f26040028_4 : Rule :=
  ⟨"省人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_f58f26040028_4 (e : Evidence) :
    review check_f58f26040028_4 e = .supports ↔ e.scope check_f58f26040028_4.lead = .yes ∧
      e.subject check_f58f26040028_4.lead = .yes ∧ frameMatches check_f58f26040028_4 e = .yes ∧ e.excepted = .no ∧
      found check_f58f26040028_4 e true = true ∧ found check_f58f26040028_4 e false = false :=
  support_iff check_f58f26040028_4 e
example : tests check_f58f26040028_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十八条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_f58f26040028_68 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_f58f26040028_68 (e : Evidence) :
    review check_f58f26040028_68 e = .supports ↔ e.scope check_f58f26040028_68.lead = .yes ∧
      e.subject check_f58f26040028_68.lead = .yes ∧ frameMatches check_f58f26040028_68 e = .yes ∧ e.excepted = .no ∧
      found check_f58f26040028_68 e true = true ∧ found check_f58f26040028_68 e false = false :=
  support_iff check_f58f26040028_68 e
example : tests check_f58f26040028_68 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十二条（节选）　职工方和企业方协商代表人数应当对等，每方人数为三人以上。
主语或事项与履行记录
-/
def check_1cd99d1303c2_12 : Rule :=
  ⟨"职工方和企业方协商代表人数", .subject, "应当对等，每方人数为三人以上"⟩
theorem rule_1cd99d1303c2_12 (e : Evidence) :
    review check_1cd99d1303c2_12 e = .supports ↔ e.scope check_1cd99d1303c2_12.lead = .yes ∧
      e.subject check_1cd99d1303c2_12.lead = .yes ∧ frameMatches check_1cd99d1303c2_12 e = .yes ∧ e.excepted = .no ∧
      found check_1cd99d1303c2_12 e true = true ∧ found check_1cd99d1303c2_12 e false = false :=
  support_iff check_1cd99d1303c2_12 e
example : tests check_1cd99d1303c2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十四条（节选）　行业性、区域性工资集体协商内容应当包括本行业或者本区域的企业最低工资标准、工资调整幅度、劳动定额、工资支付办法、工资支付时间等相关事项。
主语或事项与履行记录
-/
def check_1cd99d1303c2_34 : Rule :=
  ⟨"行业性、区域性工资集体协商内容", .subject, "应当包括本行业或者本区域的企业最低工资标准、工资调整幅度、劳动定额、工资支付办法、工资支付时间等相关事项"⟩
theorem rule_1cd99d1303c2_34 (e : Evidence) :
    review check_1cd99d1303c2_34 e = .supports ↔ e.scope check_1cd99d1303c2_34.lead = .yes ∧
      e.subject check_1cd99d1303c2_34.lead = .yes ∧ frameMatches check_1cd99d1303c2_34 e = .yes ∧ e.excepted = .no ∧
      found check_1cd99d1303c2_34 e true = true ∧ found check_1cd99d1303c2_34 e false = false :=
  support_iff check_1cd99d1303c2_34 e
example : tests check_1cd99d1303c2_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十三条（节选）　职工（代表）大会依法决定的事项对企业及企业全体职工具有约束力，企业及企业全体职工应当严格执行。
主语或事项与履行记录
-/
def check_f0fc8ef0cdff_13 : Rule :=
  ⟨"职工（代表）大会依法决定的事项对企业及企业全体职工具有约束力，企业及企业全体职工", .subject, "应当严格执行"⟩
theorem rule_f0fc8ef0cdff_13 (e : Evidence) :
    review check_f0fc8ef0cdff_13 e = .supports ↔ e.scope check_f0fc8ef0cdff_13.lead = .yes ∧
      e.subject check_f0fc8ef0cdff_13.lead = .yes ∧ frameMatches check_f0fc8ef0cdff_13 e = .yes ∧ e.excepted = .no ∧
      found check_f0fc8ef0cdff_13 e true = true ∧ found check_f0fc8ef0cdff_13 e false = false :=
  support_iff check_f0fc8ef0cdff_13 e
example : tests check_f0fc8ef0cdff_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第八条（节选）　工会、职工、单位或专家代表中，应当有人大代表、政协委员。
主语或事项与履行记录
-/
def check_df76a975640b_8 : Rule :=
  ⟨"工会、职工、单位或专家代表中，", .subject, "应当有人大代表、政协委员"⟩
theorem rule_df76a975640b_8 (e : Evidence) :
    review check_df76a975640b_8 e = .supports ↔ e.scope check_df76a975640b_8.lead = .yes ∧
      e.subject check_df76a975640b_8.lead = .yes ∧ frameMatches check_df76a975640b_8 e = .yes ∧ e.excepted = .no ∧
      found check_df76a975640b_8 e true = true ∧ found check_df76a975640b_8 e false = false :=
  support_iff check_df76a975640b_8 e
example : tests check_df76a975640b_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十五条（节选）　住房公积金的增值收益应当存入住房公积金管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、住房公积金管理中心的管理费用和建设城市廉租住房补充资金。
主语或事项与履行记录
-/
def check_df76a975640b_35 : Rule :=
  ⟨"住房公积金的增值收益", .subject, "应当存入住房公积金管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、住房公积金管理中心的管理费用和建设城市廉租住房补充资金"⟩
theorem rule_df76a975640b_35 (e : Evidence) :
    review check_df76a975640b_35 e = .supports ↔ e.scope check_df76a975640b_35.lead = .yes ∧
      e.subject check_df76a975640b_35.lead = .yes ∧ frameMatches check_df76a975640b_35 e = .yes ∧ e.excepted = .no ∧
      found check_df76a975640b_35 e true = true ∧ found check_df76a975640b_35 e false = false :=
  support_iff check_df76a975640b_35 e
example : tests check_df76a975640b_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十六条（节选）　架空电力线路走廊（包括杆、塔基础）和地下电缆通道建设不实行征地，电力设施建设单位应当对杆、塔基础用地的土地承包经营权人或者建设用地使用权人给予一次性补偿。
主语或事项与履行记录
-/
def check_257d9f1ff3e6_26 : Rule :=
  ⟨"架空电力线路走廊（包括杆、塔基础）和地下电缆通道建设不实行征地，电力设施建设单位", .subject, "应当对杆、塔基础用地的土地承包经营权人或者建设用地使用权人给予一次性补偿"⟩
theorem rule_257d9f1ff3e6_26 (e : Evidence) :
    review check_257d9f1ff3e6_26 e = .supports ↔ e.scope check_257d9f1ff3e6_26.lead = .yes ∧
      e.subject check_257d9f1ff3e6_26.lead = .yes ∧ frameMatches check_257d9f1ff3e6_26 e = .yes ∧ e.excepted = .no ∧
      found check_257d9f1ff3e6_26 e true = true ∧ found check_257d9f1ff3e6_26 e false = false :=
  support_iff check_257d9f1ff3e6_26 e
example : tests check_257d9f1ff3e6_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第七条（节选）　供销合作社联合社应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制。
主语或事项与履行记录
-/
def check_c61d383ebe2d_7 : Rule :=
  ⟨"供销合作社联合社", .subject, "应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制"⟩
theorem rule_c61d383ebe2d_7 (e : Evidence) :
    review check_c61d383ebe2d_7 e = .supports ↔ e.scope check_c61d383ebe2d_7.lead = .yes ∧
      e.subject check_c61d383ebe2d_7.lead = .yes ∧ frameMatches check_c61d383ebe2d_7 e = .yes ∧ e.excepted = .no ∧
      found check_c61d383ebe2d_7 e true = true ∧ found check_c61d383ebe2d_7 e false = false :=
  support_iff check_c61d383ebe2d_7 e
example : tests check_c61d383ebe2d_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十九条（节选）　经营者举办抽奖式有奖销售，应当提前十日到举办地工商行政管理部门备案。
主语或事项与履行记录
-/
def check_3f887d66067d_19 : Rule :=
  ⟨"经营者举办抽奖式有奖销售，", .subject, "应当提前十日到举办地工商行政管理部门备案"⟩
theorem rule_3f887d66067d_19 (e : Evidence) :
    review check_3f887d66067d_19 e = .supports ↔ e.scope check_3f887d66067d_19.lead = .yes ∧
      e.subject check_3f887d66067d_19.lead = .yes ∧ frameMatches check_3f887d66067d_19 e = .yes ∧ e.excepted = .no ∧
      found check_3f887d66067d_19 e true = true ∧ found check_3f887d66067d_19 e false = false :=
  support_iff check_3f887d66067d_19 e
example : tests check_3f887d66067d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十七条（节选）　发展规划草案经本级党委、人民政府审议后，由县级以上人民政府按照法定程序提请本级人民代表大会审查和批准，提请时应当附送草案编制说明、上一个规划期发展规划实施情况总结评估报告等材料。
办理场合与履行记录
-/
def check_d8803f276de1_17 : Rule :=
  ⟨"发展规划草案经本级党委、人民政府审议后，由县级以上人民政府按照法定程序提请本级人民代表大会审查和批准，提请时", .event, "应当附送草案编制说明、上一个规划期发展规划实施情况总结评估报告等材料"⟩
theorem rule_d8803f276de1_17 (e : Evidence) :
    review check_d8803f276de1_17 e = .supports ↔ e.scope check_d8803f276de1_17.lead = .yes ∧
      e.subject check_d8803f276de1_17.lead = .yes ∧ frameMatches check_d8803f276de1_17 e = .yes ∧ e.excepted = .no ∧
      found check_d8803f276de1_17 e true = true ∧ found check_d8803f276de1_17 e false = false :=
  support_iff check_d8803f276de1_17 e
example : tests check_d8803f276de1_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十六条（节选）　省人民代表大会常务委员会在对报请批准的设区的市的地方性法规进行审查时，发现其同省人民政府制定的规章不一致，应当根据情况作出处理决定。
办理场合与履行记录
-/
def check_8f72b9c1c125_76 : Rule :=
  ⟨"省人民代表大会常务委员会在对报请批准的设区的市的地方性法规进行审查时，发现其同省人民政府制定的规章不一致，", .event, "应当根据情况作出处理决定"⟩
theorem rule_8f72b9c1c125_76 (e : Evidence) :
    review check_8f72b9c1c125_76 e = .supports ↔ e.scope check_8f72b9c1c125_76.lead = .yes ∧
      e.subject check_8f72b9c1c125_76.lead = .yes ∧ frameMatches check_8f72b9c1c125_76 e = .yes ∧ e.excepted = .no ∧
      found check_8f72b9c1c125_76 e true = true ∧ found check_8f72b9c1c125_76 e false = false :=
  support_iff check_8f72b9c1c125_76 e
example : tests check_8f72b9c1c125_76 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十二条（节选）　新建、改建、扩建市政基础设施工程应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，削减雨水径流。
主语或事项与履行记录
-/
def check_3cca5c803ff5_12 : Rule :=
  ⟨"新建、改建、扩建市政基础设施工程", .subject, "应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，削减雨水径流"⟩
theorem rule_3cca5c803ff5_12 (e : Evidence) :
    review check_3cca5c803ff5_12 e = .supports ↔ e.scope check_3cca5c803ff5_12.lead = .yes ∧
      e.subject check_3cca5c803ff5_12.lead = .yes ∧ frameMatches check_3cca5c803ff5_12 e = .yes ∧ e.excepted = .no ∧
      found check_3cca5c803ff5_12 e true = true ∧ found check_3cca5c803ff5_12 e false = false :=
  support_iff check_3cca5c803ff5_12 e
example : tests check_3cca5c803ff5_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十四条（节选）　新建、改建、扩建的污水处理厂应当同步确定污泥处理处置方案，明确污泥处置路径。
主语或事项与履行记录
-/
def check_3cca5c803ff5_44 : Rule :=
  ⟨"新建、改建、扩建的污水处理厂", .subject, "应当同步确定污泥处理处置方案，明确污泥处置路径"⟩
theorem rule_3cca5c803ff5_44 (e : Evidence) :
    review check_3cca5c803ff5_44 e = .supports ↔ e.scope check_3cca5c803ff5_44.lead = .yes ∧
      e.subject check_3cca5c803ff5_44.lead = .yes ∧ frameMatches check_3cca5c803ff5_44 e = .yes ∧ e.excepted = .no ∧
      found check_3cca5c803ff5_44 e true = true ∧ found check_3cca5c803ff5_44 e false = false :=
  support_iff check_3cca5c803ff5_44 e
example : tests check_3cca5c803ff5_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十二条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团根据本级人民代表大会的授权，应当为本级人民代表大会代表制发代表证，便于代表执行代表职务。
主语或事项与履行记录
-/
def check_f1c7849e8b92_42 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团根据本级人民代表大会的授权，", .subject, "应当为本级人民代表大会代表制发代表证，便于代表执行代表职务"⟩
theorem rule_f1c7849e8b92_42 (e : Evidence) :
    review check_f1c7849e8b92_42 e = .supports ↔ e.scope check_f1c7849e8b92_42.lead = .yes ∧
      e.subject check_f1c7849e8b92_42.lead = .yes ∧ frameMatches check_f1c7849e8b92_42 e = .yes ∧ e.excepted = .no ∧
      found check_f1c7849e8b92_42 e true = true ∧ found check_f1c7849e8b92_42 e false = false :=
  support_iff check_f1c7849e8b92_42 e
example : tests check_f1c7849e8b92_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_f1c7849e8b92_43 : Rule :=
  ⟨"县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_f1c7849e8b92_43 (e : Evidence) :
    review check_f1c7849e8b92_43 e = .supports ↔ e.scope check_f1c7849e8b92_43.lead = .yes ∧
      e.subject check_f1c7849e8b92_43.lead = .yes ∧ frameMatches check_f1c7849e8b92_43 e = .yes ∧ e.excepted = .no ∧
      found check_f1c7849e8b92_43 e true = true ∧ found check_f1c7849e8b92_43 e false = false :=
  support_iff check_f1c7849e8b92_43 e
example : tests check_f1c7849e8b92_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十条（节选）　选区的划分，应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民和接受选民监督。
主语或事项与履行记录
-/
def check_e172c3ca7463_20 : Rule :=
  ⟨"选区的划分，", .subject, "应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民和接受选民监督"⟩
theorem rule_e172c3ca7463_20 (e : Evidence) :
    review check_e172c3ca7463_20 e = .supports ↔ e.scope check_e172c3ca7463_20.lead = .yes ∧
      e.subject check_e172c3ca7463_20.lead = .yes ∧ frameMatches check_e172c3ca7463_20 e = .yes ∧ e.excepted = .no ∧
      found check_e172c3ca7463_20 e true = true ∧ found check_e172c3ca7463_20 e false = false :=
  support_iff check_e172c3ca7463_20 e
example : tests check_e172c3ca7463_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十四条（节选）　向农业劳动者推广的农业技术，必须经试验、示范证明在推广地区具有先进性和适用性。
主语或事项与履行记录
-/
def check_961dcc051eac_14 : Rule :=
  ⟨"向农业劳动者推广的农业技术，", .subject, "必须经试验、示范证明在推广地区具有先进性和适用性"⟩
theorem rule_961dcc051eac_14 (e : Evidence) :
    review check_961dcc051eac_14 e = .supports ↔ e.scope check_961dcc051eac_14.lead = .yes ∧
      e.subject check_961dcc051eac_14.lead = .yes ∧ frameMatches check_961dcc051eac_14 e = .yes ∧ e.excepted = .no ∧
      found check_961dcc051eac_14 e true = true ∧ found check_961dcc051eac_14 e false = false :=
  support_iff check_961dcc051eac_14 e
example : tests check_961dcc051eac_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四条（节选）　本省各级人民代表大会常务委员会行使监督职权，应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴。
主语或事项与履行记录
-/
def check_139da42093eb_4 : Rule :=
  ⟨"本省各级人民代表大会常务委员会行使监督职权，", .subject, "应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴"⟩
theorem rule_139da42093eb_4 (e : Evidence) :
    review check_139da42093eb_4 e = .supports ↔ e.scope check_139da42093eb_4.lead = .yes ∧
      e.subject check_139da42093eb_4.lead = .yes ∧ frameMatches check_139da42093eb_4 e = .yes ∧ e.excepted = .no ∧
      found check_139da42093eb_4 e true = true ∧ found check_139da42093eb_4 e false = false :=
  support_iff check_139da42093eb_4 e
example : tests check_139da42093eb_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第八条（节选）　省、设区的市人民代表大会和归侨、侨眷人数较多的县（市、区）人民代表大会，应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_89606e9ec8ea_8 : Rule :=
  ⟨"省、设区的市人民代表大会和归侨、侨眷人数较多的县（市、区）人民代表大会，", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_89606e9ec8ea_8 (e : Evidence) :
    review check_89606e9ec8ea_8 e = .supports ↔ e.scope check_89606e9ec8ea_8.lead = .yes ∧
      e.subject check_89606e9ec8ea_8.lead = .yes ∧ frameMatches check_89606e9ec8ea_8 e = .yes ∧ e.excepted = .no ∧
      found check_89606e9ec8ea_8 e true = true ∧ found check_89606e9ec8ea_8 e false = false :=
  support_iff check_89606e9ec8ea_8 e
example : tests check_89606e9ec8ea_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第二十一条（节选）　提名推荐候选人，应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。
主语或事项与履行记录
-/
def check_d0c5150030bb_21 : Rule :=
  ⟨"提名推荐候选人，", .subject, "应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人"⟩
theorem rule_d0c5150030bb_21 (e : Evidence) :
    review check_d0c5150030bb_21 e = .supports ↔ e.scope check_d0c5150030bb_21.lead = .yes ∧
      e.subject check_d0c5150030bb_21.lead = .yes ∧ frameMatches check_d0c5150030bb_21 e = .yes ∧ e.excepted = .no ∧
      found check_d0c5150030bb_21 e true = true ∧ found check_d0c5150030bb_21 e false = false :=
  support_iff check_d0c5150030bb_21 e
example : tests check_d0c5150030bb_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五十一条（节选）　村集体经济收入应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴。
主语或事项与履行记录
-/
def check_d0c5150030bb_51 : Rule :=
  ⟨"村集体经济收入", .subject, "应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴"⟩
theorem rule_d0c5150030bb_51 (e : Evidence) :
    review check_d0c5150030bb_51 e = .supports ↔ e.scope check_d0c5150030bb_51.lead = .yes ∧
      e.subject check_d0c5150030bb_51.lead = .yes ∧ frameMatches check_d0c5150030bb_51 e = .yes ∧ e.excepted = .no ∧
      found check_d0c5150030bb_51 e true = true ∧ found check_d0c5150030bb_51 e false = false :=
  support_iff check_d0c5150030bb_51 e
example : tests check_d0c5150030bb_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十三条（节选）　文化、体育、民政等有关部门和残疾人联合会，应当鼓励、帮助残疾人参加各种文化、体育、娱乐活动，有计划地兴办残疾人活动场所，创造条件，满足残疾人精神文化生活的需要。
主语或事项与履行记录
-/
def check_69a281abd2c7_33 : Rule :=
  ⟨"文化、体育、民政等有关部门和残疾人联合会，", .subject, "应当鼓励、帮助残疾人参加各种文化、体育、娱乐活动，有计划地兴办残疾人活动场所，创造条件，满足残疾人精神文化生活的需要"⟩
theorem rule_69a281abd2c7_33 (e : Evidence) :
    review check_69a281abd2c7_33 e = .supports ↔ e.scope check_69a281abd2c7_33.lead = .yes ∧
      e.subject check_69a281abd2c7_33.lead = .yes ∧ frameMatches check_69a281abd2c7_33 e = .yes ∧ e.excepted = .no ∧
      found check_69a281abd2c7_33 e true = true ∧ found check_69a281abd2c7_33 e false = false :=
  support_iff check_69a281abd2c7_33 e
example : tests check_69a281abd2c7_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十三条（节选）　开发利用水资源，应当首先满足城乡居民生活用水，统筹兼顾农业、工业、生态环境用水和航运需要。
主语或事项与履行记录
-/
def check_3241d34b8d9a_13 : Rule :=
  ⟨"开发利用水资源，", .subject, "应当首先满足城乡居民生活用水，统筹兼顾农业、工业、生态环境用水和航运需要"⟩
theorem rule_3241d34b8d9a_13 (e : Evidence) :
    review check_3241d34b8d9a_13 e = .supports ↔ e.scope check_3241d34b8d9a_13.lead = .yes ∧
      e.subject check_3241d34b8d9a_13.lead = .yes ∧ frameMatches check_3241d34b8d9a_13 e = .yes ∧ e.excepted = .no ∧
      found check_3241d34b8d9a_13 e true = true ∧ found check_3241d34b8d9a_13 e false = false :=
  support_iff check_3241d34b8d9a_13 e
example : tests check_3241d34b8d9a_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第三条（节选）　县级以上人民政府对种子管理工作所需经费应当予以保障。
主语或事项与履行记录
-/
def check_58f859f8a158_3 : Rule :=
  ⟨"县级以上人民政府对种子管理工作所需经费", .subject, "应当予以保障"⟩
theorem rule_58f859f8a158_3 (e : Evidence) :
    review check_58f859f8a158_3 e = .supports ↔ e.scope check_58f859f8a158_3.lead = .yes ∧
      e.subject check_58f859f8a158_3.lead = .yes ∧ frameMatches check_58f859f8a158_3 e = .yes ∧ e.excepted = .no ∧
      found check_58f859f8a158_3 e true = true ∧ found check_58f859f8a158_3 e false = false :=
  support_iff check_58f859f8a158_3 e
example : tests check_58f859f8a158_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六条（节选）　黄河流域各级河湖长应当分级分段负责黄河流域河道、湖泊管理和保护相关工作。
主语或事项与履行记录
-/
def check_4cc19201a494_6 : Rule :=
  ⟨"黄河流域各级河湖长", .subject, "应当分级分段负责黄河流域河道、湖泊管理和保护相关工作"⟩
theorem rule_4cc19201a494_6 (e : Evidence) :
    review check_4cc19201a494_6 e = .supports ↔ e.scope check_4cc19201a494_6.lead = .yes ∧
      e.subject check_4cc19201a494_6.lead = .yes ∧ frameMatches check_4cc19201a494_6 e = .yes ∧ e.excepted = .no ∧
      found check_4cc19201a494_6 e true = true ∧ found check_4cc19201a494_6 e false = false :=
  support_iff check_4cc19201a494_6 e
example : tests check_4cc19201a494_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十三条（节选）　黄河干支流工程管理范围内经批准的建设项目或者特定活动，应当保障防洪工程建设和管理活动的开展。
主语或事项与履行记录
-/
def check_4cc19201a494_33 : Rule :=
  ⟨"黄河干支流工程管理范围内经批准的建设项目或者特定活动，", .subject, "应当保障防洪工程建设和管理活动的开展"⟩
theorem rule_4cc19201a494_33 (e : Evidence) :
    review check_4cc19201a494_33 e = .supports ↔ e.scope check_4cc19201a494_33.lead = .yes ∧
      e.subject check_4cc19201a494_33.lead = .yes ∧ frameMatches check_4cc19201a494_33 e = .yes ∧ e.excepted = .no ∧
      found check_4cc19201a494_33 e true = true ∧ found check_4cc19201a494_33 e false = false :=
  support_iff check_4cc19201a494_33 e
example : tests check_4cc19201a494_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十条（节选）　黄河流域设区的市、县（市、区）人民政府应当综合考虑黄河流域水资源条件、经济社会发展需要和生态环境保护要求，科学论证、规划和建设跨区域调水和重要水源工程，加快建设现代水网，优化水资源配置。
主语或事项与履行记录
-/
def check_4cc19201a494_60 : Rule :=
  ⟨"黄河流域设区的市、县（市、区）人民政府", .subject, "应当综合考虑黄河流域水资源条件、经济社会发展需要和生态环境保护要求，科学论证、规划和建设跨区域调水和重要水源工程，加快建设现代水网，优化水资源配置"⟩
theorem rule_4cc19201a494_60 (e : Evidence) :
    review check_4cc19201a494_60 e = .supports ↔ e.scope check_4cc19201a494_60.lead = .yes ∧
      e.subject check_4cc19201a494_60.lead = .yes ∧ frameMatches check_4cc19201a494_60 e = .yes ∧ e.excepted = .no ∧
      found check_4cc19201a494_60 e true = true ∧ found check_4cc19201a494_60 e false = false :=
  support_iff check_4cc19201a494_60 e
example : tests check_4cc19201a494_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七十一条（节选）　黄河流域高质量发展应当完整、准确、全面贯彻新发展理念，构建新发展格局，因地制宜发展新质生产力，加快发展方式绿色低碳转型和产业结构优化升级。
主语或事项与履行记录
-/
def check_4cc19201a494_71 : Rule :=
  ⟨"黄河流域高质量发展", .subject, "应当完整、准确、全面贯彻新发展理念，构建新发展格局，因地制宜发展新质生产力，加快发展方式绿色低碳转型和产业结构优化升级"⟩
theorem rule_4cc19201a494_71 (e : Evidence) :
    review check_4cc19201a494_71 e = .supports ↔ e.scope check_4cc19201a494_71.lead = .yes ∧
      e.subject check_4cc19201a494_71.lead = .yes ∧ frameMatches check_4cc19201a494_71 e = .yes ∧ e.excepted = .no ∧
      found check_4cc19201a494_71 e true = true ∧ found check_4cc19201a494_71 e false = false :=
  support_iff check_4cc19201a494_71 e
example : tests check_4cc19201a494_71 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十九条（节选）　属于国务院和省人民政府规定由指定单位统一收购的矿产品，必须交售给指定单位。
主语或事项与履行记录
-/
def check_82a48a07c49f_49 : Rule :=
  ⟨"属于国务院和省人民政府规定由指定单位统一收购的矿产品，", .subject, "必须交售给指定单位"⟩
theorem rule_82a48a07c49f_49 (e : Evidence) :
    review check_82a48a07c49f_49 e = .supports ↔ e.scope check_82a48a07c49f_49.lead = .yes ∧
      e.subject check_82a48a07c49f_49.lead = .yes ∧ frameMatches check_82a48a07c49f_49 e = .yes ∧ e.excepted = .no ∧
      found check_82a48a07c49f_49 e true = true ∧ found check_82a48a07c49f_49 e false = false :=
  support_iff check_82a48a07c49f_49 e
example : tests check_82a48a07c49f_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十七条（节选）　各级人民政府和有关部门在安排经济建设项目和专项资金、贷款、物资，提供产供销服务，开展对口支援和经济技术协作等方面，应当根据少数民族的特点和需要优先给予扶持，帮助少数民族发展经济。
主语或事项与履行记录
-/
def check_07f843d22685_17 : Rule :=
  ⟨"各级人民政府和有关部门在安排经济建设项目和专项资金、贷款、物资，提供产供销服务，开展对口支援和经济技术协作等方面，", .subject, "应当根据少数民族的特点和需要优先给予扶持，帮助少数民族发展经济"⟩
theorem rule_07f843d22685_17 (e : Evidence) :
    review check_07f843d22685_17 e = .supports ↔ e.scope check_07f843d22685_17.lead = .yes ∧
      e.subject check_07f843d22685_17.lead = .yes ∧ frameMatches check_07f843d22685_17 e = .yes ∧ e.excepted = .no ∧
      found check_07f843d22685_17 e true = true ∧ found check_07f843d22685_17 e false = false :=
  support_iff check_07f843d22685_17 e
example : tests check_07f843d22685_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十九条（节选）　在少数民族人口较多的地方依法开发资源、兴办企业、建筑工程，应当照顾少数民族群众的利益，优先招收当地少数民族人员，作出有利于当地经济发展和群众生产生活的安排。
主语或事项与履行记录
-/
def check_07f843d22685_19 : Rule :=
  ⟨"在少数民族人口较多的地方依法开发资源、兴办企业、建筑工程，", .subject, "应当照顾少数民族群众的利益，优先招收当地少数民族人员，作出有利于当地经济发展和群众生产生活的安排"⟩
theorem rule_07f843d22685_19 (e : Evidence) :
    review check_07f843d22685_19 e = .supports ↔ e.scope check_07f843d22685_19.lead = .yes ∧
      e.subject check_07f843d22685_19.lead = .yes ∧ frameMatches check_07f843d22685_19 e = .yes ∧ e.excepted = .no ∧
      found check_07f843d22685_19 e true = true ∧ found check_07f843d22685_19 e false = false :=
  support_iff check_07f843d22685_19 e
example : tests check_07f843d22685_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十八条（节选）　县级以上各级人民政府对乡（镇）、村民族学校的教师和在民族乡（镇）、村工作的教师、医生、科技人员，应当给予适当的优惠待遇。
主语或事项与履行记录
-/
def check_07f843d22685_38 : Rule :=
  ⟨"县级以上各级人民政府对乡（镇）、村民族学校的教师和在民族乡（镇）、村工作的教师、医生、科技人员，", .subject, "应当给予适当的优惠待遇"⟩
theorem rule_07f843d22685_38 (e : Evidence) :
    review check_07f843d22685_38 e = .supports ↔ e.scope check_07f843d22685_38.lead = .yes ∧
      e.subject check_07f843d22685_38.lead = .yes ∧ frameMatches check_07f843d22685_38 e = .yes ∧ e.excepted = .no ∧
      found check_07f843d22685_38 e true = true ∧ found check_07f843d22685_38 e false = false :=
  support_iff check_07f843d22685_38 e
example : tests check_07f843d22685_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第四十三条（节选）　各级人民政府投资开发的公益性岗位，应当按照比例优先安排符合岗位要求的就业困难人员。
主语或事项与履行记录
-/
def check_c4e74e50d9c5_43 : Rule :=
  ⟨"各级人民政府投资开发的公益性岗位，", .subject, "应当按照比例优先安排符合岗位要求的就业困难人员"⟩
theorem rule_c4e74e50d9c5_43 (e : Evidence) :
    review check_c4e74e50d9c5_43 e = .supports ↔ e.scope check_c4e74e50d9c5_43.lead = .yes ∧
      e.subject check_c4e74e50d9c5_43.lead = .yes ∧ frameMatches check_c4e74e50d9c5_43 e = .yes ∧ e.excepted = .no ∧
      found check_c4e74e50d9c5_43 e true = true ∧ found check_c4e74e50d9c5_43 e false = false :=
  support_iff check_c4e74e50d9c5_43 e
example : tests check_c4e74e50d9c5_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三条（节选）　广播电视事业必须坚持以马克思列宁主义、毛泽东思想和邓小平建设有中国特色社会主义理论为指导，坚持为人民服务、为社会主义服务的方向，宣传爱国主义、集体主义、社会主义思想，传播一切有益于提高民族素质、有益于经济发展和社会全面进步的知识，弘扬优秀文化，丰富和提高人民的精神生活。
主语或事项与履行记录
-/
def check_ea0cb3dc4372_3 : Rule :=
  ⟨"广播电视事业", .subject, "必须坚持以马克思列宁主义、毛泽东思想和邓小平建设有中国特色社会主义理论为指导，坚持为人民服务、为社会主义服务的方向，宣传爱国主义、集体主义、社会主义思想，传播一切有益于提高民族素质、有益于经济发展和社会全面进步的知识，弘扬优秀文化，丰富和提高人民的精神生活"⟩
theorem rule_ea0cb3dc4372_3 (e : Evidence) :
    review check_ea0cb3dc4372_3 e = .supports ↔ e.scope check_ea0cb3dc4372_3.lead = .yes ∧
      e.subject check_ea0cb3dc4372_3.lead = .yes ∧ frameMatches check_ea0cb3dc4372_3 e = .yes ∧ e.excepted = .no ∧
      found check_ea0cb3dc4372_3 e true = true ∧ found check_ea0cb3dc4372_3 e false = false :=
  support_iff check_ea0cb3dc4372_3 e
set_option maxRecDepth 4096 in
example : tests check_ea0cb3dc4372_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十七条（节选）　开发区应当深化科技体制机制创新，构建以企业为主体、市场为导向、产学研用深度融合的技术创新体系，创新人才引进和激励机制，激发科技创新动力活力。
主语或事项与履行记录
-/
def check_1674a4dea68b_37 : Rule :=
  ⟨"开发区", .subject, "应当深化科技体制机制创新，构建以企业为主体、市场为导向、产学研用深度融合的技术创新体系，创新人才引进和激励机制，激发科技创新动力活力"⟩
theorem rule_1674a4dea68b_37 (e : Evidence) :
    review check_1674a4dea68b_37 e = .supports ↔ e.scope check_1674a4dea68b_37.lead = .yes ∧
      e.subject check_1674a4dea68b_37.lead = .yes ∧ frameMatches check_1674a4dea68b_37 e = .yes ∧ e.excepted = .no ∧
      found check_1674a4dea68b_37 e true = true ∧ found check_1674a4dea68b_37 e false = false :=
  support_iff check_1674a4dea68b_37 e
example : tests check_1674a4dea68b_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第十三条（节选）　贫困户应当发挥主体作用，自力更生，艰苦奋斗，实现勤劳致富。
主语或事项与履行记录
-/
def check_67d22869f36d_13 : Rule :=
  ⟨"贫困户", .subject, "应当发挥主体作用，自力更生，艰苦奋斗，实现勤劳致富"⟩
theorem rule_67d22869f36d_13 (e : Evidence) :
    review check_67d22869f36d_13 e = .supports ↔ e.scope check_67d22869f36d_13.lead = .yes ∧
      e.subject check_67d22869f36d_13.lead = .yes ∧ frameMatches check_67d22869f36d_13 e = .yes ∧ e.excepted = .no ∧
      found check_67d22869f36d_13 e true = true ∧ found check_67d22869f36d_13 e false = false :=
  support_iff check_67d22869f36d_13 e
example : tests check_67d22869f36d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三条（节选）　教育督导应当以立德树人为根本任务，以办好人民满意的教育为目标，以提高教育教学质量为中心，坚持遵循教育规律，坚持实事求是、客观公正，坚持依法、科学开展，坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重、监督与指导并重。
主语或事项与履行记录
-/
def check_7fe741706a5f_3 : Rule :=
  ⟨"教育督导", .subject, "应当以立德树人为根本任务，以办好人民满意的教育为目标，以提高教育教学质量为中心，坚持遵循教育规律，坚持实事求是、客观公正，坚持依法、科学开展，坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重、监督与指导并重"⟩
theorem rule_7fe741706a5f_3 (e : Evidence) :
    review check_7fe741706a5f_3 e = .supports ↔ e.scope check_7fe741706a5f_3.lead = .yes ∧
      e.subject check_7fe741706a5f_3.lead = .yes ∧ frameMatches check_7fe741706a5f_3 e = .yes ∧ e.excepted = .no ∧
      found check_7fe741706a5f_3 e true = true ∧ found check_7fe741706a5f_3 e false = false :=
  support_iff check_7fe741706a5f_3 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十七条（节选）　教育部门对在暂住地居住一年以上，有职业、住所、经济来源的暂住人口，应当保证学龄儿童接受九年制义务教育。
主语或事项与履行记录
-/
def check_97a24fc89460_17 : Rule :=
  ⟨"教育部门对在暂住地居住一年以上，有职业、住所、经济来源的暂住人口，", .subject, "应当保证学龄儿童接受九年制义务教育"⟩
theorem rule_97a24fc89460_17 (e : Evidence) :
    review check_97a24fc89460_17 e = .supports ↔ e.scope check_97a24fc89460_17.lead = .yes ∧
      e.subject check_97a24fc89460_17.lead = .yes ∧ frameMatches check_97a24fc89460_17 e = .yes ∧ e.excepted = .no ∧
      found check_97a24fc89460_17 e true = true ∧ found check_97a24fc89460_17 e false = false :=
  support_iff check_97a24fc89460_17 e
example : tests check_97a24fc89460_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十条（节选）　制定标准应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，提升社会治理和公共服务水平，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理。
主语或事项与履行记录
-/
def check_e1751eec006a_10 : Rule :=
  ⟨"制定标准", .subject, "应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，提升社会治理和公共服务水平，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理"⟩
theorem rule_e1751eec006a_10 (e : Evidence) :
    review check_e1751eec006a_10 e = .supports ↔ e.scope check_e1751eec006a_10.lead = .yes ∧
      e.subject check_e1751eec006a_10.lead = .yes ∧ frameMatches check_e1751eec006a_10 e = .yes ∧ e.excepted = .no ∧
      found check_e1751eec006a_10 e true = true ∧ found check_e1751eec006a_10 e false = false :=
  support_iff check_e1751eec006a_10 e
example : tests check_e1751eec006a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十九条（节选）　县级以上人民政府标准化行政主管部门和有关行政主管部门在制定政策措施时应当积极引用标准，应用标准开展宏观调控、产业推进、行业管理和质量监管。
办理场合与履行记录
-/
def check_e1751eec006a_29 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门和有关行政主管部门在制定政策措施时", .event, "应当积极引用标准，应用标准开展宏观调控、产业推进、行业管理和质量监管"⟩
theorem rule_e1751eec006a_29 (e : Evidence) :
    review check_e1751eec006a_29 e = .supports ↔ e.scope check_e1751eec006a_29.lead = .yes ∧
      e.subject check_e1751eec006a_29.lead = .yes ∧ frameMatches check_e1751eec006a_29 e = .yes ∧ e.excepted = .no ∧
      found check_e1751eec006a_29 e true = true ∧ found check_e1751eec006a_29 e false = false :=
  support_iff check_e1751eec006a_29 e
example : tests check_e1751eec006a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十五条（节选）　跨市、县（市、区）运输烟草专卖品，应当持有省烟草专卖行政主管部门或者其授权的市级烟草专卖行政主管部门签发的准运证。
主语或事项与履行记录
-/
def check_c80d7d012819_25 : Rule :=
  ⟨"跨市、县（市、区）运输烟草专卖品，", .subject, "应当持有省烟草专卖行政主管部门或者其授权的市级烟草专卖行政主管部门签发的准运证"⟩
theorem rule_c80d7d012819_25 (e : Evidence) :
    review check_c80d7d012819_25 e = .supports ↔ e.scope check_c80d7d012819_25.lead = .yes ∧
      e.subject check_c80d7d012819_25.lead = .yes ∧ frameMatches check_c80d7d012819_25 e = .yes ∧ e.excepted = .no ∧
      found check_c80d7d012819_25 e true = true ∧ found check_c80d7d012819_25 e false = false :=
  support_iff check_c80d7d012819_25 e
example : tests check_c80d7d012819_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十一条（节选）　电信业务经营者在提供服务时应当明示许可证编号或者备案编号。
办理场合与履行记录
-/
def check_c2668f00ea28_21 : Rule :=
  ⟨"电信业务经营者在提供服务时", .event, "应当明示许可证编号或者备案编号"⟩
theorem rule_c2668f00ea28_21 (e : Evidence) :
    review check_c2668f00ea28_21 e = .supports ↔ e.scope check_c2668f00ea28_21.lead = .yes ∧
      e.subject check_c2668f00ea28_21.lead = .yes ∧ frameMatches check_c2668f00ea28_21 e = .yes ∧ e.excepted = .no ∧
      found check_c2668f00ea28_21 e true = true ∧ found check_c2668f00ea28_21 e false = false :=
  support_iff check_c2668f00ea28_21 e
example : tests check_c2668f00ea28_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第五条（节选）　为消除碘缺乏危害，保护公民身体健康，提高民族素质，食盐必须严格按照规定加碘。
主语或事项与履行记录
-/
def check_8dffd0848354_5 : Rule :=
  ⟨"为消除碘缺乏危害，保护公民身体健康，提高民族素质，食盐", .subject, "必须严格按照规定加碘"⟩
theorem rule_8dffd0848354_5 (e : Evidence) :
    review check_8dffd0848354_5 e = .supports ↔ e.scope check_8dffd0848354_5.lead = .yes ∧
      e.subject check_8dffd0848354_5.lead = .yes ∧ frameMatches check_8dffd0848354_5 e = .yes ∧ e.excepted = .no ∧
      found check_8dffd0848354_5 e true = true ∧ found check_8dffd0848354_5 e false = false :=
  support_iff check_8dffd0848354_5 e
example : tests check_8dffd0848354_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十八条（节选）　基层治理应当践行全过程人民民主，支持人大代表、政协委员依托代表之家、代表联络站（点）、全过程人民民主基层示范点、基层立法联系点和委员工作室（站）、委员之家等平台载体，做好畅通社情民意、议事协商、矛盾纠纷化解等工作，充分发挥人大代表、政协委员在基层治理中的作用。
主语或事项与履行记录
-/
def check_414b8e932f98_28 : Rule :=
  ⟨"基层治理", .subject, "应当践行全过程人民民主，支持人大代表、政协委员依托代表之家、代表联络站（点）、全过程人民民主基层示范点、基层立法联系点和委员工作室（站）、委员之家等平台载体，做好畅通社情民意、议事协商、矛盾纠纷化解等工作，充分发挥人大代表、政协委员在基层治理中的作用"⟩
theorem rule_414b8e932f98_28 (e : Evidence) :
    review check_414b8e932f98_28 e = .supports ↔ e.scope check_414b8e932f98_28.lead = .yes ∧
      e.subject check_414b8e932f98_28.lead = .yes ∧ frameMatches check_414b8e932f98_28 e = .yes ∧ e.excepted = .no ∧
      found check_414b8e932f98_28 e true = true ∧ found check_414b8e932f98_28 e false = false :=
  support_iff check_414b8e932f98_28 e
set_option maxRecDepth 4096 in
example : tests check_414b8e932f98_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第八条（节选）　社会各界都应当支持和组织参与科普活动。
主语或事项与履行记录
-/
def check_0f80bf35f19a_8 : Rule :=
  ⟨"社会各界都", .subject, "应当支持和组织参与科普活动"⟩
theorem rule_0f80bf35f19a_8 (e : Evidence) :
    review check_0f80bf35f19a_8 e = .supports ↔ e.scope check_0f80bf35f19a_8.lead = .yes ∧
      e.subject check_0f80bf35f19a_8.lead = .yes ∧ frameMatches check_0f80bf35f19a_8 e = .yes ∧ e.excepted = .no ∧
      found check_0f80bf35f19a_8 e true = true ∧ found check_0f80bf35f19a_8 e false = false :=
  support_iff check_0f80bf35f19a_8 e
example : tests check_0f80bf35f19a_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十二条（节选）　各级财政用于科学技术的经费的增长幅度，应当高于同级财政收入的增长幅度。
主语或事项与履行记录
-/
def check_5f8c0b41b568_42 : Rule :=
  ⟨"各级财政用于科学技术的经费的增长幅度，", .subject, "应当高于同级财政收入的增长幅度"⟩
theorem rule_5f8c0b41b568_42 (e : Evidence) :
    review check_5f8c0b41b568_42 e = .supports ↔ e.scope check_5f8c0b41b568_42.lead = .yes ∧
      e.subject check_5f8c0b41b568_42.lead = .yes ∧ frameMatches check_5f8c0b41b568_42 e = .yes ∧ e.excepted = .no ∧
      found check_5f8c0b41b568_42 e true = true ∧ found check_5f8c0b41b568_42 e false = false :=
  support_iff check_5f8c0b41b568_42 e
example : tests check_5f8c0b41b568_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十一条（节选）　老年人养老以居家为基础，家庭成员应当尊重、关心和照料老年人。
主语或事项与履行记录
-/
def check_74d5716a033c_11 : Rule :=
  ⟨"老年人养老以居家为基础，家庭成员", .subject, "应当尊重、关心和照料老年人"⟩
theorem rule_74d5716a033c_11 (e : Evidence) :
    review check_74d5716a033c_11 e = .supports ↔ e.scope check_74d5716a033c_11.lead = .yes ∧
      e.subject check_74d5716a033c_11.lead = .yes ∧ frameMatches check_74d5716a033c_11 e = .yes ∧ e.excepted = .no ∧
      found check_74d5716a033c_11 e true = true ∧ found check_74d5716a033c_11 e false = false :=
  support_iff check_74d5716a033c_11 e
example : tests check_74d5716a033c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第七条（节选）　制造计量器具新产品，必须经过定型鉴定或样机试验。
主语或事项与履行记录
-/
def check_12406aee531a_7 : Rule :=
  ⟨"制造计量器具新产品，", .subject, "必须经过定型鉴定或样机试验"⟩
theorem rule_12406aee531a_7 (e : Evidence) :
    review check_12406aee531a_7 e = .supports ↔ e.scope check_12406aee531a_7.lead = .yes ∧
      e.subject check_12406aee531a_7.lead = .yes ∧ frameMatches check_12406aee531a_7 e = .yes ∧ e.excepted = .no ∧
      found check_12406aee531a_7 e true = true ∧ found check_12406aee531a_7 e false = false :=
  support_iff check_12406aee531a_7 e
example : tests check_12406aee531a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二十六条（节选）　行政执法部门、司法机关依法查获的野生植物，应当交同级野生植物主管部门处理。
主语或事项与履行记录
-/
def check_172c9066cf00_26 : Rule :=
  ⟨"行政执法部门、司法机关依法查获的野生植物，", .subject, "应当交同级野生植物主管部门处理"⟩
theorem rule_172c9066cf00_26 (e : Evidence) :
    review check_172c9066cf00_26 e = .supports ↔ e.scope check_172c9066cf00_26.lead = .yes ∧
      e.subject check_172c9066cf00_26.lead = .yes ∧ frameMatches check_172c9066cf00_26 e = .yes ∧ e.excepted = .no ∧
      found check_172c9066cf00_26 e true = true ∧ found check_172c9066cf00_26 e false = false :=
  support_iff check_172c9066cf00_26 e
example : tests check_172c9066cf00_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十一条（节选）　重大建设工程的可行性研究报告论证、初步设计审查等，应当有地震工作主管部门参加。
主语或事项与履行记录
-/
def check_8ce0bf711ffe_31 : Rule :=
  ⟨"重大建设工程的可行性研究报告论证、初步设计审查等，", .subject, "应当有地震工作主管部门参加"⟩
theorem rule_8ce0bf711ffe_31 (e : Evidence) :
    review check_8ce0bf711ffe_31 e = .supports ↔ e.scope check_8ce0bf711ffe_31.lead = .yes ∧
      e.subject check_8ce0bf711ffe_31.lead = .yes ∧ frameMatches check_8ce0bf711ffe_31 e = .yes ∧ e.excepted = .no ∧
      found check_8ce0bf711ffe_31 e true = true ∧ found check_8ce0bf711ffe_31 e false = false :=
  support_iff check_8ce0bf711ffe_31 e
example : tests check_8ce0bf711ffe_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十八条（节选）　建成的高标准粮田应当集中连片，田块平整，水利、电力、道路、林网、气象等配套设施完善，耕地质量、生产能力、农机化水平、科技服务能力和生态修复能力等达到国家和省规定标准。
主语或事项与履行记录
-/
def check_5a858afb2679_18 : Rule :=
  ⟨"建成的高标准粮田", .subject, "应当集中连片，田块平整，水利、电力、道路、林网、气象等配套设施完善，耕地质量、生产能力、农机化水平、科技服务能力和生态修复能力等达到国家和省规定标准"⟩
theorem rule_5a858afb2679_18 (e : Evidence) :
    review check_5a858afb2679_18 e = .supports ↔ e.scope check_5a858afb2679_18.lead = .yes ∧
      e.subject check_5a858afb2679_18.lead = .yes ∧ frameMatches check_5a858afb2679_18 e = .yes ∧ e.excepted = .no ∧
      found check_5a858afb2679_18 e true = true ∧ found check_5a858afb2679_18 e false = false :=
  support_iff check_5a858afb2679_18 e
example : tests check_5a858afb2679_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十二条（节选）　高速公路建设单位、高速公路经营者应当提升高速公路建设、管理现代化水平，推进精品建造、精细管理，打造品质工程，落实全生命周期养护，延长高速公路使用寿命，提高高速公路服务能力。
主语或事项与履行记录
-/
def check_36a9e4726305_42 : Rule :=
  ⟨"高速公路建设单位、高速公路经营者", .subject, "应当提升高速公路建设、管理现代化水平，推进精品建造、精细管理，打造品质工程，落实全生命周期养护，延长高速公路使用寿命，提高高速公路服务能力"⟩
theorem rule_36a9e4726305_42 (e : Evidence) :
    review check_36a9e4726305_42 e = .supports ↔ e.scope check_36a9e4726305_42.lead = .yes ∧
      e.subject check_36a9e4726305_42.lead = .yes ∧ frameMatches check_36a9e4726305_42 e = .yes ∧ e.excepted = .no ∧
      found check_36a9e4726305_42 e true = true ∧ found check_36a9e4726305_42 e false = false :=
  support_iff check_36a9e4726305_42 e
example : tests check_36a9e4726305_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十一条（节选）　黄河涵闸、虹吸、提灌站工程，必须在确保工程和防洪安全的情况下进行运用。
主语或事项与履行记录
-/
def check_c05832e41427_21 : Rule :=
  ⟨"黄河涵闸、虹吸、提灌站工程，", .subject, "必须在确保工程和防洪安全的情况下进行运用"⟩
theorem rule_c05832e41427_21 (e : Evidence) :
    review check_c05832e41427_21 e = .supports ↔ e.scope check_c05832e41427_21.lead = .yes ∧
      e.subject check_c05832e41427_21.lead = .yes ∧ frameMatches check_c05832e41427_21 e = .yes ∧ e.excepted = .no ∧
      found check_c05832e41427_21 e true = true ∧ found check_c05832e41427_21 e false = false :=
  support_iff check_c05832e41427_21 e
example : tests check_c05832e41427_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十五条（节选）　河道、堤防、涵闸工程管理人员和防汛队伍在汛期必须坚守岗位，按时进行河势、水情、工情观测，密切注视汛情变化，加强巡堤查险工作。
主语或事项与履行记录
-/
def check_c05832e41427_25 : Rule :=
  ⟨"河道、堤防、涵闸工程管理人员和防汛队伍在汛期", .subject, "必须坚守岗位，按时进行河势、水情、工情观测，密切注视汛情变化，加强巡堤查险工作"⟩
theorem rule_c05832e41427_25 (e : Evidence) :
    review check_c05832e41427_25 e = .supports ↔ e.scope check_c05832e41427_25.lead = .yes ∧
      e.subject check_c05832e41427_25.lead = .yes ∧ frameMatches check_c05832e41427_25 e = .yes ∧ e.excepted = .no ∧
      found check_c05832e41427_25 e true = true ∧ found check_c05832e41427_25 e false = false :=
  support_iff check_c05832e41427_25 e
example : tests check_c05832e41427_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第十八条（节选）　自主创新示范区应当以提高自主创新能力为核心，结合引进消化吸收再创新等多元创新形式，强化市场主导作用和企业创新主体地位，营造良好创新环境，培育创新生态，激发创新主体活力，构建和完善以企业为主体、市场为导向、产学研用深度融合的技术创新体系。
主语或事项与履行记录
-/
def check_031ee4911312_18 : Rule :=
  ⟨"自主创新示范区", .subject, "应当以提高自主创新能力为核心，结合引进消化吸收再创新等多元创新形式，强化市场主导作用和企业创新主体地位，营造良好创新环境，培育创新生态，激发创新主体活力，构建和完善以企业为主体、市场为导向、产学研用深度融合的技术创新体系"⟩
theorem rule_031ee4911312_18 (e : Evidence) :
    review check_031ee4911312_18 e = .supports ↔ e.scope check_031ee4911312_18.lead = .yes ∧
      e.subject check_031ee4911312_18.lead = .yes ∧ frameMatches check_031ee4911312_18 e = .yes ∧ e.excepted = .no ∧
      found check_031ee4911312_18 e true = true ∧ found check_031ee4911312_18 e false = false :=
  support_iff check_031ee4911312_18 e
set_option maxRecDepth 4096 in
example : tests check_031ee4911312_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十一条（节选）　自主创新示范区内专业技术人才的职称评价应当注重考察创新能力、成果转化能力、工作业绩，增加技术创新、专利发明、成果转化、技术推广、标准制定等评价指标的权重，将科研成果转化取得的经济效益和社会效益作为职称评审的重要依据。
主语或事项与履行记录
-/
def check_031ee4911312_41 : Rule :=
  ⟨"自主创新示范区内专业技术人才的职称评价", .subject, "应当注重考察创新能力、成果转化能力、工作业绩，增加技术创新、专利发明、成果转化、技术推广、标准制定等评价指标的权重，将科研成果转化取得的经济效益和社会效益作为职称评审的重要依据"⟩
theorem rule_031ee4911312_41 (e : Evidence) :
    review check_031ee4911312_41 e = .supports ↔ e.scope check_031ee4911312_41.lead = .yes ∧
      e.subject check_031ee4911312_41.lead = .yes ∧ frameMatches check_031ee4911312_41 e = .yes ∧ e.excepted = .no ∧
      found check_031ee4911312_41 e true = true ∧ found check_031ee4911312_41 e false = false :=
  support_iff check_031ee4911312_41 e
example : tests check_031ee4911312_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十二条（节选）　自主创新示范区应当搭建科技金融服务平台，通过政府引导、民间资金参与、市场化运作，建立科技金融信息服务体系，促进科技与金融融合，为科技企业提供金融信息服务。
主语或事项与履行记录
-/
def check_031ee4911312_52 : Rule :=
  ⟨"自主创新示范区", .subject, "应当搭建科技金融服务平台，通过政府引导、民间资金参与、市场化运作，建立科技金融信息服务体系，促进科技与金融融合，为科技企业提供金融信息服务"⟩
theorem rule_031ee4911312_52 (e : Evidence) :
    review check_031ee4911312_52 e = .supports ↔ e.scope check_031ee4911312_52.lead = .yes ∧
      e.subject check_031ee4911312_52.lead = .yes ∧ frameMatches check_031ee4911312_52 e = .yes ∧ e.excepted = .no ∧
      found check_031ee4911312_52 e true = true ∧ found check_031ee4911312_52 e false = false :=
  support_iff check_031ee4911312_52 e
example : tests check_031ee4911312_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
