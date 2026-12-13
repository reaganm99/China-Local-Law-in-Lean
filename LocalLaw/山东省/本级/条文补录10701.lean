import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十条（节选）　自贸试验区青岛片区、烟台片区应当重点发展海洋特色产业，提升航运服务能力，提高海洋国际合作水平，推动海洋经济高质量发展。
主语或事项与履行记录
-/
def check_4568229a5cfb_40 : Rule :=
  ⟨"自贸试验区青岛片区、烟台片区", .subject, "应当重点发展海洋特色产业，提升航运服务能力，提高海洋国际合作水平，推动海洋经济高质量发展"⟩
theorem rule_4568229a5cfb_40 (e : Evidence) :
    review check_4568229a5cfb_40 e = .supports ↔ e.scope check_4568229a5cfb_40.lead = .yes ∧
      e.subject check_4568229a5cfb_40.lead = .yes ∧ frameMatches check_4568229a5cfb_40 e = .yes ∧ e.excepted = .no ∧
      found check_4568229a5cfb_40 e true = true ∧ found check_4568229a5cfb_40 e false = false :=
  support_iff check_4568229a5cfb_40 e
example : tests check_4568229a5cfb_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十条（节选）　自贸试验区应当创新监管方式，完善监管规则，实行差异化监管模式，以信用为基础加强事中事后监管。
主语或事项与履行记录
-/
def check_4568229a5cfb_50 : Rule :=
  ⟨"自贸试验区", .subject, "应当创新监管方式，完善监管规则，实行差异化监管模式，以信用为基础加强事中事后监管"⟩
theorem rule_4568229a5cfb_50 (e : Evidence) :
    review check_4568229a5cfb_50 e = .supports ↔ e.scope check_4568229a5cfb_50.lead = .yes ∧
      e.subject check_4568229a5cfb_50.lead = .yes ∧ frameMatches check_4568229a5cfb_50 e = .yes ∧ e.excepted = .no ∧
      found check_4568229a5cfb_50 e true = true ∧ found check_4568229a5cfb_50 e false = false :=
  support_iff check_4568229a5cfb_50 e
example : tests check_4568229a5cfb_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十一条（节选）　代表团（组）会议对议案或者有关报告进行审议的时候，乡镇人民政府应当派人到会，听取意见，回答询问。
主语或事项与履行记录
-/
def check_f76d631a3164_11 : Rule :=
  ⟨"代表团（组）会议对议案或者有关报告进行审议的时候，乡镇人民政府", .subject, "应当派人到会，听取意见，回答询问"⟩
theorem rule_f76d631a3164_11 (e : Evidence) :
    review check_f76d631a3164_11 e = .supports ↔ e.scope check_f76d631a3164_11.lead = .yes ∧
      e.subject check_f76d631a3164_11.lead = .yes ∧ frameMatches check_f76d631a3164_11 e = .yes ∧ e.excepted = .no ∧
      found check_f76d631a3164_11 e true = true ∧ found check_f76d631a3164_11 e false = false :=
  support_iff check_f76d631a3164_11 e
example : tests check_f76d631a3164_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第二十二条（节选）　职业学校（含技工学校）应当围绕产教融合、校企合作，探索多元办学模式，健全德技并修、工学结合的育人机制，坚持以立德树人为根本，以服务发展为宗旨，以促进就业为导向，培养学生的工匠精神、职业道德、职业技能和就业创业能力。
主语或事项与履行记录
-/
def check_1322f8e03c76_22 : Rule :=
  ⟨"职业学校（含技工学校）", .subject, "应当围绕产教融合、校企合作，探索多元办学模式，健全德技并修、工学结合的育人机制，坚持以立德树人为根本，以服务发展为宗旨，以促进就业为导向，培养学生的工匠精神、职业道德、职业技能和就业创业能力"⟩
theorem rule_1322f8e03c76_22 (e : Evidence) :
    review check_1322f8e03c76_22 e = .supports ↔ e.scope check_1322f8e03c76_22.lead = .yes ∧
      e.subject check_1322f8e03c76_22.lead = .yes ∧ frameMatches check_1322f8e03c76_22 e = .yes ∧ e.excepted = .no ∧
      found check_1322f8e03c76_22 e true = true ∧ found check_1322f8e03c76_22 e false = false :=
  support_iff check_1322f8e03c76_22 e
example : tests check_1322f8e03c76_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第三条（节选）　省人民代表大会常务委员会讨论、决定重大事项，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心服务大局，从实际出发，正确有效行使宪法和法律赋予的职权。
主语或事项与履行记录
-/
def check_015d39ae1895_3 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项，", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心服务大局，从实际出发，正确有效行使宪法和法律赋予的职权"⟩
theorem rule_015d39ae1895_3 (e : Evidence) :
    review check_015d39ae1895_3 e = .supports ↔ e.scope check_015d39ae1895_3.lead = .yes ∧
      e.subject check_015d39ae1895_3.lead = .yes ∧ frameMatches check_015d39ae1895_3 e = .yes ∧ e.excepted = .no ∧
      found check_015d39ae1895_3 e true = true ∧ found check_015d39ae1895_3 e false = false :=
  support_iff check_015d39ae1895_3 e
example : tests check_015d39ae1895_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十九条（节选）　代表在代表团全体会议或者代表小组会议上的发言，应当围绕议题发表意见。
主语或事项与履行记录
-/
def check_54d1c01650ec_69 : Rule :=
  ⟨"代表在代表团全体会议或者代表小组会议上的发言，", .subject, "应当围绕议题发表意见"⟩
theorem rule_54d1c01650ec_69 (e : Evidence) :
    review check_54d1c01650ec_69 e = .supports ↔ e.scope check_54d1c01650ec_69.lead = .yes ∧
      e.subject check_54d1c01650ec_69.lead = .yes ∧ frameMatches check_54d1c01650ec_69 e = .yes ∧ e.excepted = .no ∧
      found check_54d1c01650ec_69 e true = true ∧ found check_54d1c01650ec_69 e false = false :=
  support_iff check_54d1c01650ec_69 e
example : tests check_54d1c01650ec_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三条（节选）　企业技术改造应当以企业为主体，坚持创新、协调、绿色、开放、共享的发展理念，实行市场主导和政府引导相结合、优化存量资源配置与扩大优质增量供给相结合、改造提升传统动能与发展壮大新动能相结合，全面提升产业发展质量和效益。
主语或事项与履行记录
-/
def check_c5d6378a7c8d_3 : Rule :=
  ⟨"企业技术改造", .subject, "应当以企业为主体，坚持创新、协调、绿色、开放、共享的发展理念，实行市场主导和政府引导相结合、优化存量资源配置与扩大优质增量供给相结合、改造提升传统动能与发展壮大新动能相结合，全面提升产业发展质量和效益"⟩
theorem rule_c5d6378a7c8d_3 (e : Evidence) :
    review check_c5d6378a7c8d_3 e = .supports ↔ e.scope check_c5d6378a7c8d_3.lead = .yes ∧
      e.subject check_c5d6378a7c8d_3.lead = .yes ∧ frameMatches check_c5d6378a7c8d_3 e = .yes ∧ e.excepted = .no ∧
      found check_c5d6378a7c8d_3 e true = true ∧ found check_c5d6378a7c8d_3 e false = false :=
  support_iff check_c5d6378a7c8d_3 e
example : tests check_c5d6378a7c8d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十四条（节选）　新闻媒体应当经常开展全民健身宣传，推广科学、文明、健康的健身项目和方法，增强公民健身意识。
主语或事项与履行记录
-/
def check_e295a5e49ce0_24 : Rule :=
  ⟨"新闻媒体", .subject, "应当经常开展全民健身宣传，推广科学、文明、健康的健身项目和方法，增强公民健身意识"⟩
theorem rule_e295a5e49ce0_24 (e : Evidence) :
    review check_e295a5e49ce0_24 e = .supports ↔ e.scope check_e295a5e49ce0_24.lead = .yes ∧
      e.subject check_e295a5e49ce0_24.lead = .yes ∧ frameMatches check_e295a5e49ce0_24 e = .yes ∧ e.excepted = .no ∧
      found check_e295a5e49ce0_24 e true = true ∧ found check_e295a5e49ce0_24 e false = false :=
  support_iff check_e295a5e49ce0_24 e
example : tests check_e295a5e49ce0_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十五条（节选）　各级人民政府建立的农业发展基金，应当划出百分之十以上用于农业新技术的推广应用。
主语或事项与履行记录
-/
def check_207bebde888f_25 : Rule :=
  ⟨"各级人民政府建立的农业发展基金，", .subject, "应当划出百分之十以上用于农业新技术的推广应用"⟩
theorem rule_207bebde888f_25 (e : Evidence) :
    review check_207bebde888f_25 e = .supports ↔ e.scope check_207bebde888f_25.lead = .yes ∧
      e.subject check_207bebde888f_25.lead = .yes ∧ frameMatches check_207bebde888f_25 e = .yes ∧ e.excepted = .no ∧
      found check_207bebde888f_25 e true = true ∧ found check_207bebde888f_25 e false = false :=
  support_iff check_207bebde888f_25 e
example : tests check_207bebde888f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第十条（节选）　农业机械新产品的推广应用，应当通过试验、示范、培训、指导以及咨询服务等方式进行。
主语或事项与履行记录
-/
def check_5717aae8232a_10 : Rule :=
  ⟨"农业机械新产品的推广应用，", .subject, "应当通过试验、示范、培训、指导以及咨询服务等方式进行"⟩
theorem rule_5717aae8232a_10 (e : Evidence) :
    review check_5717aae8232a_10 e = .supports ↔ e.scope check_5717aae8232a_10.lead = .yes ∧
      e.subject check_5717aae8232a_10.lead = .yes ∧ frameMatches check_5717aae8232a_10 e = .yes ∧ e.excepted = .no ∧
      found check_5717aae8232a_10 e true = true ∧ found check_5717aae8232a_10 e false = false :=
  support_iff check_5717aae8232a_10 e
example : tests check_5717aae8232a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第六条（节选）　县（市、区）以上厂务公开民主管理领导机构的工作经费应当列入同级财政预算，专款专用。
主语或事项与履行记录
-/
def check_fedf9fe73e64_6 : Rule :=
  ⟨"县（市、区）以上厂务公开民主管理领导机构的工作经费", .subject, "应当列入同级财政预算，专款专用"⟩
theorem rule_fedf9fe73e64_6 (e : Evidence) :
    review check_fedf9fe73e64_6 e = .supports ↔ e.scope check_fedf9fe73e64_6.lead = .yes ∧
      e.subject check_fedf9fe73e64_6.lead = .yes ∧ frameMatches check_fedf9fe73e64_6 e = .yes ∧ e.excepted = .no ∧
      found check_fedf9fe73e64_6 e true = true ∧ found check_fedf9fe73e64_6 e false = false :=
  support_iff check_fedf9fe73e64_6 e
example : tests check_fedf9fe73e64_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十五条（节选）　司法鉴定人应当在司法行政部门登记的业务范围内从事司法鉴定业务，接受所在司法鉴定机构的管理和监督，并且只能在一个司法鉴定机构执业。
主语或事项与履行记录
-/
def check_980f8451f170_25 : Rule :=
  ⟨"司法鉴定人", .subject, "应当在司法行政部门登记的业务范围内从事司法鉴定业务，接受所在司法鉴定机构的管理和监督，并且只能在一个司法鉴定机构执业"⟩
theorem rule_980f8451f170_25 (e : Evidence) :
    review check_980f8451f170_25 e = .supports ↔ e.scope check_980f8451f170_25.lead = .yes ∧
      e.subject check_980f8451f170_25.lead = .yes ∧ frameMatches check_980f8451f170_25 e = .yes ∧ e.excepted = .no ∧
      found check_980f8451f170_25 e true = true ∧ found check_980f8451f170_25 e false = false :=
  support_iff check_980f8451f170_25 e
example : tests check_980f8451f170_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四十九条（节选）　司法鉴定机构和司法鉴定人应当加入司法鉴定协会，按照协会章程享受权利、履行义务。
主语或事项与履行记录
-/
def check_980f8451f170_49 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人", .subject, "应当加入司法鉴定协会，按照协会章程享受权利、履行义务"⟩
theorem rule_980f8451f170_49 (e : Evidence) :
    review check_980f8451f170_49 e = .supports ↔ e.scope check_980f8451f170_49.lead = .yes ∧
      e.subject check_980f8451f170_49.lead = .yes ∧ frameMatches check_980f8451f170_49 e = .yes ∧ e.excepted = .no ∧
      found check_980f8451f170_49 e true = true ∧ found check_980f8451f170_49 e false = false :=
  support_iff check_980f8451f170_49 e
example : tests check_980f8451f170_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第七条（节选）　规范性文件备案审查工作应当践行全过程人民民主，畅通人民群众诉求表达渠道，坚持与代表工作相结合，发挥基层立法联系点民意直通车作用，引导社会各方面有序参与备案审查工作，保障人民群众的知情权、参与权、表达权、监督权。
主语或事项与履行记录
-/
def check_3e603cd6703c_7 : Rule :=
  ⟨"规范性文件备案审查工作", .subject, "应当践行全过程人民民主，畅通人民群众诉求表达渠道，坚持与代表工作相结合，发挥基层立法联系点民意直通车作用，引导社会各方面有序参与备案审查工作，保障人民群众的知情权、参与权、表达权、监督权"⟩
theorem rule_3e603cd6703c_7 (e : Evidence) :
    review check_3e603cd6703c_7 e = .supports ↔ e.scope check_3e603cd6703c_7.lead = .yes ∧
      e.subject check_3e603cd6703c_7.lead = .yes ∧ frameMatches check_3e603cd6703c_7 e = .yes ∧ e.excepted = .no ∧
      found check_3e603cd6703c_7 e true = true ∧ found check_3e603cd6703c_7 e false = false :=
  support_iff check_3e603cd6703c_7 e
example : tests check_3e603cd6703c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门对生态公益型及其他较为贫困的国有林场，应当给予优惠，扶持其发展。
主语或事项与履行记录
-/
def check_da28f18c756f_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门对生态公益型及其他较为贫困的国有林场，", .subject, "应当给予优惠，扶持其发展"⟩
theorem rule_da28f18c756f_25 (e : Evidence) :
    review check_da28f18c756f_25 e = .supports ↔ e.scope check_da28f18c756f_25.lead = .yes ∧
      e.subject check_da28f18c756f_25.lead = .yes ∧ frameMatches check_da28f18c756f_25 e = .yes ∧ e.excepted = .no ∧
      found check_da28f18c756f_25 e true = true ∧ found check_da28f18c756f_25 e false = false :=
  support_iff check_da28f18c756f_25 e
example : tests check_da28f18c756f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十八条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_0a3ad8d73c99_18 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量"⟩
theorem rule_0a3ad8d73c99_18 (e : Evidence) :
    review check_0a3ad8d73c99_18 e = .supports ↔ e.scope check_0a3ad8d73c99_18.lead = .yes ∧
      e.subject check_0a3ad8d73c99_18.lead = .yes ∧ frameMatches check_0a3ad8d73c99_18 e = .yes ∧ e.excepted = .no ∧
      found check_0a3ad8d73c99_18 e true = true ∧ found check_0a3ad8d73c99_18 e false = false :=
  support_iff check_0a3ad8d73c99_18 e
example : tests check_0a3ad8d73c99_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十七条（节选）　燃煤机组应当实现超低排放，使大气污染物排放浓度符合规定限值。
主语或事项与履行记录
-/
def check_3a96df763123_27 : Rule :=
  ⟨"燃煤机组", .subject, "应当实现超低排放，使大气污染物排放浓度符合规定限值"⟩
theorem rule_3a96df763123_27 (e : Evidence) :
    review check_3a96df763123_27 e = .supports ↔ e.scope check_3a96df763123_27.lead = .yes ∧
      e.subject check_3a96df763123_27.lead = .yes ∧ frameMatches check_3a96df763123_27 e = .yes ∧ e.excepted = .no ∧
      found check_3a96df763123_27 e true = true ∧ found check_3a96df763123_27 e false = false :=
  support_iff check_3a96df763123_27 e
example : tests check_3a96df763123_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十八条（节选）　夫妻双方应当共同负担家庭义务，共同照顾家庭生活。
主语或事项与履行记录
-/
def check_4a21d4f72ac0_48 : Rule :=
  ⟨"夫妻双方", .subject, "应当共同负担家庭义务，共同照顾家庭生活"⟩
theorem rule_4a21d4f72ac0_48 (e : Evidence) :
    review check_4a21d4f72ac0_48 e = .supports ↔ e.scope check_4a21d4f72ac0_48.lead = .yes ∧
      e.subject check_4a21d4f72ac0_48.lead = .yes ∧ frameMatches check_4a21d4f72ac0_48 e = .yes ∧ e.excepted = .no ∧
      found check_4a21d4f72ac0_48 e true = true ∧ found check_4a21d4f72ac0_48 e false = false :=
  support_iff check_4a21d4f72ac0_48 e
example : tests check_4a21d4f72ac0_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第五十四条（节选）　幼儿园应当创造条件，在寒暑假期间安排工作人员轮流休假。
主语或事项与履行记录
-/
def check_1aa457435d95_54 : Rule :=
  ⟨"幼儿园", .subject, "应当创造条件，在寒暑假期间安排工作人员轮流休假"⟩
theorem rule_1aa457435d95_54 (e : Evidence) :
    review check_1aa457435d95_54 e = .supports ↔ e.scope check_1aa457435d95_54.lead = .yes ∧
      e.subject check_1aa457435d95_54.lead = .yes ∧ frameMatches check_1aa457435d95_54 e = .yes ∧ e.excepted = .no ∧
      found check_1aa457435d95_54 e true = true ∧ found check_1aa457435d95_54 e false = false :=
  support_iff check_1aa457435d95_54 e
example : tests check_1aa457435d95_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第二十七条（节选）　学校、学生家长应当针对不同年龄段学生的身心特点、知识水平与接受能力，对学生进行性健康、性侵害防范教育，增强其性健康意识，提高其性侵害防范能力。
主语或事项与履行记录
-/
def check_a63d5fe1ef8c_27 : Rule :=
  ⟨"学校、学生家长", .subject, "应当针对不同年龄段学生的身心特点、知识水平与接受能力，对学生进行性健康、性侵害防范教育，增强其性健康意识，提高其性侵害防范能力"⟩
theorem rule_a63d5fe1ef8c_27 (e : Evidence) :
    review check_a63d5fe1ef8c_27 e = .supports ↔ e.scope check_a63d5fe1ef8c_27.lead = .yes ∧
      e.subject check_a63d5fe1ef8c_27.lead = .yes ∧ frameMatches check_a63d5fe1ef8c_27 e = .yes ∧ e.excepted = .no ∧
      found check_a63d5fe1ef8c_27 e true = true ∧ found check_a63d5fe1ef8c_27 e false = false :=
  support_iff check_a63d5fe1ef8c_27 e
example : tests check_a63d5fe1ef8c_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十二条（节选）　境内外国人在本省集体进行宗教活动，应当在县级以上宗教事务部门认可并依法登记的寺观教堂或者省宗教事务部门指定的临时活动地点举行。
主语或事项与履行记录
-/
def check_7c497a7af6eb_42 : Rule :=
  ⟨"境内外国人在本省集体进行宗教活动，", .subject, "应当在县级以上宗教事务部门认可并依法登记的寺观教堂或者省宗教事务部门指定的临时活动地点举行"⟩
theorem rule_7c497a7af6eb_42 (e : Evidence) :
    review check_7c497a7af6eb_42 e = .supports ↔ e.scope check_7c497a7af6eb_42.lead = .yes ∧
      e.subject check_7c497a7af6eb_42.lead = .yes ∧ frameMatches check_7c497a7af6eb_42 e = .yes ∧ e.excepted = .no ∧
      found check_7c497a7af6eb_42 e true = true ∧ found check_7c497a7af6eb_42 e false = false :=
  support_iff check_7c497a7af6eb_42 e
example : tests check_7c497a7af6eb_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十二条（节选）　生产者、销售者对性能、结构或者使用方法复杂不易安装使用的产品，应当附有详细的中文安装、维护及使用说明。
主语或事项与履行记录
-/
def check_cc2341f87d88_22 : Rule :=
  ⟨"生产者、销售者对性能、结构或者使用方法复杂不易安装使用的产品，", .subject, "应当附有详细的中文安装、维护及使用说明"⟩
theorem rule_cc2341f87d88_22 (e : Evidence) :
    review check_cc2341f87d88_22 e = .supports ↔ e.scope check_cc2341f87d88_22.lead = .yes ∧
      e.subject check_cc2341f87d88_22.lead = .yes ∧ frameMatches check_cc2341f87d88_22 e = .yes ∧ e.excepted = .no ∧
      found check_cc2341f87d88_22 e true = true ∧ found check_cc2341f87d88_22 e false = false :=
  support_iff check_cc2341f87d88_22 e
example : tests check_cc2341f87d88_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十一条（节选）　县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_23bea56af515_51 : Rule :=
  ⟨"县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_23bea56af515_51 (e : Evidence) :
    review check_23bea56af515_51 e = .supports ↔ e.scope check_23bea56af515_51.lead = .yes ∧
      e.subject check_23bea56af515_51.lead = .yes ∧ frameMatches check_23bea56af515_51 e = .yes ∧ e.excepted = .no ∧
      found check_23bea56af515_51 e true = true ∧ found check_23bea56af515_51 e false = false :=
  support_iff check_23bea56af515_51 e
example : tests check_23bea56af515_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三十条（节选）　居民自治章程、居民公约应当报街道办事处、乡镇人民政府备案。
主语或事项与履行记录
-/
def check_4af06e34dada_30 : Rule :=
  ⟨"居民自治章程、居民公约", .subject, "应当报街道办事处、乡镇人民政府备案"⟩
theorem rule_4af06e34dada_30 (e : Evidence) :
    review check_4af06e34dada_30 e = .supports ↔ e.scope check_4af06e34dada_30.lead = .yes ∧
      e.subject check_4af06e34dada_30.lead = .yes ∧ frameMatches check_4af06e34dada_30 e = .yes ∧ e.excepted = .no ∧
      found check_4af06e34dada_30 e true = true ∧ found check_4af06e34dada_30 e false = false :=
  support_iff check_4af06e34dada_30 e
example : tests check_4af06e34dada_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三十六条（节选）　需由村民会议或者村民代表会议决定的重要事项，应当先经村党组织研究讨论。
主语或事项与履行记录
-/
def check_6b19ac689f38_36 : Rule :=
  ⟨"需由村民会议或者村民代表会议决定的重要事项，", .subject, "应当先经村党组织研究讨论"⟩
theorem rule_6b19ac689f38_36 (e : Evidence) :
    review check_6b19ac689f38_36 e = .supports ↔ e.scope check_6b19ac689f38_36.lead = .yes ∧
      e.subject check_6b19ac689f38_36.lead = .yes ∧ frameMatches check_6b19ac689f38_36 e = .yes ∧ e.excepted = .no ∧
      found check_6b19ac689f38_36 e true = true ∧ found check_6b19ac689f38_36 e false = false :=
  support_iff check_6b19ac689f38_36 e
example : tests check_6b19ac689f38_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第九条（节选）　省人民代表大会和归侨、侨眷较多的设区的市、县（市、区）、乡镇人民代表大会，应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_91da483a32ec_9 : Rule :=
  ⟨"省人民代表大会和归侨、侨眷较多的设区的市、县（市、区）、乡镇人民代表大会，", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_91da483a32ec_9 (e : Evidence) :
    review check_91da483a32ec_9 e = .supports ↔ e.scope check_91da483a32ec_9.lead = .yes ∧
      e.subject check_91da483a32ec_9.lead = .yes ∧ frameMatches check_91da483a32ec_9 e = .yes ∧ e.excepted = .no ∧
      found check_91da483a32ec_9 e true = true ∧ found check_91da483a32ec_9 e false = false :=
  support_iff check_91da483a32ec_9 e
example : tests check_91da483a32ec_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十条（节选）　设立慈善信托，应当有确定的、合法所有的信托财产，采取信托合同、书面遗嘱或者法律、行政法规规定的其他书面形式。
主语或事项与履行记录
-/
def check_5f75e283cdf8_40 : Rule :=
  ⟨"设立慈善信托，", .subject, "应当有确定的、合法所有的信托财产，采取信托合同、书面遗嘱或者法律、行政法规规定的其他书面形式"⟩
theorem rule_5f75e283cdf8_40 (e : Evidence) :
    review check_5f75e283cdf8_40 e = .supports ↔ e.scope check_5f75e283cdf8_40.lead = .yes ∧
      e.subject check_5f75e283cdf8_40.lead = .yes ∧ frameMatches check_5f75e283cdf8_40 e = .yes ∧ e.excepted = .no ∧
      found check_5f75e283cdf8_40 e true = true ∧ found check_5f75e283cdf8_40 e false = false :=
  support_iff check_5f75e283cdf8_40 e
example : tests check_5f75e283cdf8_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第九条（节选）　企业档案馆的设置由企业自主决定，事业单位档案馆的设置，应当经过其主管部门批准。
主语或事项与履行记录
-/
def check_053f8eff7652_9 : Rule :=
  ⟨"企业档案馆的设置由企业自主决定，事业单位档案馆的设置，", .subject, "应当经过其主管部门批准"⟩
theorem rule_053f8eff7652_9 (e : Evidence) :
    review check_053f8eff7652_9 e = .supports ↔ e.scope check_053f8eff7652_9.lead = .yes ∧
      e.subject check_053f8eff7652_9.lead = .yes ∧ frameMatches check_053f8eff7652_9 e = .yes ∧ e.excepted = .no ∧
      found check_053f8eff7652_9 e true = true ∧ found check_053f8eff7652_9 e false = false :=
  support_iff check_053f8eff7652_9 e
example : tests check_053f8eff7652_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十二条（节选）　档案馆提供利用寄存的档案，应当经寄存者同意。
主语或事项与履行记录
-/
def check_053f8eff7652_32 : Rule :=
  ⟨"档案馆提供利用寄存的档案，", .subject, "应当经寄存者同意"⟩
theorem rule_053f8eff7652_32 (e : Evidence) :
    review check_053f8eff7652_32 e = .supports ↔ e.scope check_053f8eff7652_32.lead = .yes ∧
      e.subject check_053f8eff7652_32.lead = .yes ∧ frameMatches check_053f8eff7652_32 e = .yes ∧ e.excepted = .no ∧
      found check_053f8eff7652_32 e true = true ∧ found check_053f8eff7652_32 e false = false :=
  support_iff check_053f8eff7652_32 e
example : tests check_053f8eff7652_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第十五条（节选）　金融机构在授信、信贷管理、风控管理、服务收费等方面应当平等对待民营经济组织。
主语或事项与履行记录
-/
def check_84990a8038d7_15 : Rule :=
  ⟨"金融机构在授信、信贷管理、风控管理、服务收费等方面", .subject, "应当平等对待民营经济组织"⟩
theorem rule_84990a8038d7_15 (e : Evidence) :
    review check_84990a8038d7_15 e = .supports ↔ e.scope check_84990a8038d7_15.lead = .yes ∧
      e.subject check_84990a8038d7_15.lead = .yes ∧ frameMatches check_84990a8038d7_15 e = .yes ∧ e.excepted = .no ∧
      found check_84990a8038d7_15 e true = true ∧ found check_84990a8038d7_15 e false = false :=
  support_iff check_84990a8038d7_15 e
example : tests check_84990a8038d7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第十八条（节选）　国土空间规划和城市建设应当综合考虑城市气候影响，科学优化空间布局，合理设置通风廊道，保障城市空间的空气流通，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等，提高城市人居环境气候舒适度。
主语或事项与履行记录
-/
def check_a4432ed75afa_18 : Rule :=
  ⟨"国土空间规划和城市建设", .subject, "应当综合考虑城市气候影响，科学优化空间布局，合理设置通风廊道，保障城市空间的空气流通，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等，提高城市人居环境气候舒适度"⟩
theorem rule_a4432ed75afa_18 (e : Evidence) :
    review check_a4432ed75afa_18 e = .supports ↔ e.scope check_a4432ed75afa_18.lead = .yes ∧
      e.subject check_a4432ed75afa_18.lead = .yes ∧ frameMatches check_a4432ed75afa_18 e = .yes ∧ e.excepted = .no ∧
      found check_a4432ed75afa_18 e true = true ∧ found check_a4432ed75afa_18 e false = false :=
  support_iff check_a4432ed75afa_18 e
example : tests check_a4432ed75afa_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十条（节选）　南水北调汇水区域、集中式饮用水水源涵养区等敏感区域和大中型灌区，应当利用现有沟、塘、窖等，配置水生植物群落、格栅和透水坝，建设生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田排水及地表径流。
主语或事项与履行记录
-/
def check_8979e7549857_50 : Rule :=
  ⟨"南水北调汇水区域、集中式饮用水水源涵养区等敏感区域和大中型灌区，", .subject, "应当利用现有沟、塘、窖等，配置水生植物群落、格栅和透水坝，建设生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田排水及地表径流"⟩
theorem rule_8979e7549857_50 (e : Evidence) :
    review check_8979e7549857_50 e = .supports ↔ e.scope check_8979e7549857_50.lead = .yes ∧
      e.subject check_8979e7549857_50.lead = .yes ∧ frameMatches check_8979e7549857_50 e = .yes ∧ e.excepted = .no ∧
      found check_8979e7549857_50 e true = true ∧ found check_8979e7549857_50 e false = false :=
  support_iff check_8979e7549857_50 e
example : tests check_8979e7549857_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十三条（节选）　省级预算支出应当严格按照预算科目执行。
主语或事项与履行记录
-/
def check_effea198ecce_23 : Rule :=
  ⟨"省级预算支出", .subject, "应当严格按照预算科目执行"⟩
theorem rule_effea198ecce_23 (e : Evidence) :
    review check_effea198ecce_23 e = .supports ↔ e.scope check_effea198ecce_23.lead = .yes ∧
      e.subject check_effea198ecce_23.lead = .yes ∧ frameMatches check_effea198ecce_23 e = .yes ∧ e.excepted = .no ∧
      found check_effea198ecce_23 e true = true ∧ found check_effea198ecce_23 e false = false :=
  support_iff check_effea198ecce_23 e
example : tests check_effea198ecce_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第六条（节选）　中国（山东）自由贸易试验区、中国-上海合作组织地方经贸合作示范区、济南新旧动能转换起步区、高新技术产业开发区以及其他功能区应当根据国家授权，先行先试创新知识产权保护体制机制，完善相关政策措施，形成可复制可推广的改革创新经验和成果。
主语或事项与履行记录
-/
def check_b7e696fad17c_6 : Rule :=
  ⟨"中国（山东）自由贸易试验区、中国-上海合作组织地方经贸合作示范区、济南新旧动能转换起步区、高新技术产业开发区以及其他功能区", .subject, "应当根据国家授权，先行先试创新知识产权保护体制机制，完善相关政策措施，形成可复制可推广的改革创新经验和成果"⟩
theorem rule_b7e696fad17c_6 (e : Evidence) :
    review check_b7e696fad17c_6 e = .supports ↔ e.scope check_b7e696fad17c_6.lead = .yes ∧
      e.subject check_b7e696fad17c_6.lead = .yes ∧ frameMatches check_b7e696fad17c_6 e = .yes ∧ e.excepted = .no ∧
      found check_b7e696fad17c_6 e true = true ∧ found check_b7e696fad17c_6 e false = false :=
  support_iff check_b7e696fad17c_6 e
example : tests check_b7e696fad17c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十二条（节选）　公共管理和服务中反映信用主体基本情况的登记或者注册事项、行政许可等信息，应当作为基础信息纳入信用主体的信用记录。
主语或事项与履行记录
-/
def check_f9a29fdd18d4_12 : Rule :=
  ⟨"公共管理和服务中反映信用主体基本情况的登记或者注册事项、行政许可等信息，", .subject, "应当作为基础信息纳入信用主体的信用记录"⟩
theorem rule_f9a29fdd18d4_12 (e : Evidence) :
    review check_f9a29fdd18d4_12 e = .supports ↔ e.scope check_f9a29fdd18d4_12.lead = .yes ∧
      e.subject check_f9a29fdd18d4_12.lead = .yes ∧ frameMatches check_f9a29fdd18d4_12 e = .yes ∧ e.excepted = .no ∧
      found check_f9a29fdd18d4_12 e true = true ∧ found check_f9a29fdd18d4_12 e false = false :=
  support_iff check_f9a29fdd18d4_12 e
example : tests check_f9a29fdd18d4_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十九条（节选）　认定严重失信行为，应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行。
主语或事项与履行记录
-/
def check_f9a29fdd18d4_29 : Rule :=
  ⟨"认定严重失信行为，", .subject, "应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行"⟩
theorem rule_f9a29fdd18d4_29 (e : Evidence) :
    review check_f9a29fdd18d4_29 e = .supports ↔ e.scope check_f9a29fdd18d4_29.lead = .yes ∧
      e.subject check_f9a29fdd18d4_29.lead = .yes ∧ frameMatches check_f9a29fdd18d4_29 e = .yes ∧ e.excepted = .no ∧
      found check_f9a29fdd18d4_29 e true = true ∧ found check_f9a29fdd18d4_29 e false = false :=
  support_iff check_f9a29fdd18d4_29 e
example : tests check_f9a29fdd18d4_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十一条（节选）　社会科学类学会、协会、研究会应当发挥自身优势，创作社会科学普及作品，开展社会科学普及公益活动。
主语或事项与履行记录
-/
def check_43925676c8d7_21 : Rule :=
  ⟨"社会科学类学会、协会、研究会", .subject, "应当发挥自身优势，创作社会科学普及作品，开展社会科学普及公益活动"⟩
theorem rule_43925676c8d7_21 (e : Evidence) :
    review check_43925676c8d7_21 e = .supports ↔ e.scope check_43925676c8d7_21.lead = .yes ∧
      e.subject check_43925676c8d7_21.lead = .yes ∧ frameMatches check_43925676c8d7_21 e = .yes ∧ e.excepted = .no ∧
      found check_43925676c8d7_21 e true = true ∧ found check_43925676c8d7_21 e false = false :=
  support_iff check_43925676c8d7_21 e
example : tests check_43925676c8d7_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第九条（节选）　经济开发区、高新技术产业开发区等功能区所在的设区的市、县（市、区）人民政府，应当综合考虑功能区管理体制等因素，明确负责该功能区社区矫正工作的社区矫正机构，加强人员和经费保障，依法组织开展社区矫正工作。
主语或事项与履行记录
-/
def check_510e976a94a3_9 : Rule :=
  ⟨"经济开发区、高新技术产业开发区等功能区所在的设区的市、县（市、区）人民政府，", .subject, "应当综合考虑功能区管理体制等因素，明确负责该功能区社区矫正工作的社区矫正机构，加强人员和经费保障，依法组织开展社区矫正工作"⟩
theorem rule_510e976a94a3_9 (e : Evidence) :
    review check_510e976a94a3_9 e = .supports ↔ e.scope check_510e976a94a3_9.lead = .yes ∧
      e.subject check_510e976a94a3_9.lead = .yes ∧ frameMatches check_510e976a94a3_9 e = .yes ∧ e.excepted = .no ∧
      found check_510e976a94a3_9 e true = true ∧ found check_510e976a94a3_9 e false = false :=
  support_iff check_510e976a94a3_9 e
example : tests check_510e976a94a3_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十条（节选）　生产经营农作物种苗、种薯等非籽粒种子的企业，应当符合设施、设备、品种和人员的有关标准和规范，具体办法由省人民政府农业农村主管部门制定。
主语或事项与履行记录
-/
def check_d9e5e12fe0d8_30 : Rule :=
  ⟨"生产经营农作物种苗、种薯等非籽粒种子的企业，", .subject, "应当符合设施、设备、品种和人员的有关标准和规范，具体办法由省人民政府农业农村主管部门制定"⟩
theorem rule_d9e5e12fe0d8_30 (e : Evidence) :
    review check_d9e5e12fe0d8_30 e = .supports ↔ e.scope check_d9e5e12fe0d8_30.lead = .yes ∧
      e.subject check_d9e5e12fe0d8_30.lead = .yes ∧ frameMatches check_d9e5e12fe0d8_30 e = .yes ∧ e.excepted = .no ∧
      found check_d9e5e12fe0d8_30 e true = true ∧ found check_d9e5e12fe0d8_30 e false = false :=
  support_iff check_d9e5e12fe0d8_30 e
example : tests check_d9e5e12fe0d8_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第七条（节选）　全体公民、社会各界都应当参与和支持科普工作，自觉抵制反科学、伪科学和封建迷信活动。
主语或事项与履行记录
-/
def check_26cb8dfb4534_7 : Rule :=
  ⟨"全体公民、社会各界都", .subject, "应当参与和支持科普工作，自觉抵制反科学、伪科学和封建迷信活动"⟩
theorem rule_26cb8dfb4534_7 (e : Evidence) :
    review check_26cb8dfb4534_7 e = .supports ↔ e.scope check_26cb8dfb4534_7.lead = .yes ∧
      e.subject check_26cb8dfb4534_7.lead = .yes ∧ frameMatches check_26cb8dfb4534_7 e = .yes ∧ e.excepted = .no ∧
      found check_26cb8dfb4534_7 e true = true ∧ found check_26cb8dfb4534_7 e false = false :=
  support_iff check_26cb8dfb4534_7 e
example : tests check_26cb8dfb4534_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三条（节选）　科学技术进步工作应当坚持科技创新在现代化建设全局中的核心地位，坚持科技自立自强，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，实施科教强鲁、人才兴鲁和创新驱动发展战略，建设新时代科技强省，打造区域创新高地和科技创新策源地。
主语或事项与履行记录
-/
def check_4b91f803c4ce_3 : Rule :=
  ⟨"科学技术进步工作", .subject, "应当坚持科技创新在现代化建设全局中的核心地位，坚持科技自立自强，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，实施科教强鲁、人才兴鲁和创新驱动发展战略，建设新时代科技强省，打造区域创新高地和科技创新策源地"⟩
theorem rule_4b91f803c4ce_3 (e : Evidence) :
    review check_4b91f803c4ce_3 e = .supports ↔ e.scope check_4b91f803c4ce_3.lead = .yes ∧
      e.subject check_4b91f803c4ce_3.lead = .yes ∧ frameMatches check_4b91f803c4ce_3 e = .yes ∧ e.excepted = .no ∧
      found check_4b91f803c4ce_3 e true = true ∧ found check_4b91f803c4ce_3 e false = false :=
  support_iff check_4b91f803c4ce_3 e
set_option maxRecDepth 4096 in
example : tests check_4b91f803c4ce_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第三条（节选）　保障粮食安全应当宣传、树立和践行大食物观，充分发挥本省资源优势，因地制宜发展特色农业，统筹用好耕地、海洋、河湖、林地、滩涂等，全方位、多领域、多途径开发食物资源，构建多元化食物供给体系。
主语或事项与履行记录
-/
def check_3d89f5a2f877_3 : Rule :=
  ⟨"保障粮食安全", .subject, "应当宣传、树立和践行大食物观，充分发挥本省资源优势，因地制宜发展特色农业，统筹用好耕地、海洋、河湖、林地、滩涂等，全方位、多领域、多途径开发食物资源，构建多元化食物供给体系"⟩
theorem rule_3d89f5a2f877_3 (e : Evidence) :
    review check_3d89f5a2f877_3 e = .supports ↔ e.scope check_3d89f5a2f877_3.lead = .yes ∧
      e.subject check_3d89f5a2f877_3.lead = .yes ∧ frameMatches check_3d89f5a2f877_3 e = .yes ∧ e.excepted = .no ∧
      found check_3d89f5a2f877_3 e true = true ∧ found check_3d89f5a2f877_3 e false = false :=
  support_iff check_3d89f5a2f877_3 e
example : tests check_3d89f5a2f877_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十条（节选）　各级红十字会应当聘请依法设立的独立第三方机构，每年对捐赠款物的收入和使用情况进行审计，将审计结果向本级红十字会理事会和监事会报告，并及时向社会公布。
主语或事项与履行记录
-/
def check_4a2b9f1a077d_40 : Rule :=
  ⟨"各级红十字会", .subject, "应当聘请依法设立的独立第三方机构，每年对捐赠款物的收入和使用情况进行审计，将审计结果向本级红十字会理事会和监事会报告，并及时向社会公布"⟩
theorem rule_4a2b9f1a077d_40 (e : Evidence) :
    review check_4a2b9f1a077d_40 e = .supports ↔ e.scope check_4a2b9f1a077d_40.lead = .yes ∧
      e.subject check_4a2b9f1a077d_40.lead = .yes ∧ frameMatches check_4a2b9f1a077d_40 e = .yes ∧ e.excepted = .no ∧
      found check_4a2b9f1a077d_40 e true = true ∧ found check_4a2b9f1a077d_40 e false = false :=
  support_iff check_4a2b9f1a077d_40 e
example : tests check_4a2b9f1a077d_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十二条（节选）　老年人应当遵纪守法，遵守社会公德，履行法定义务。
主语或事项与履行记录
-/
def check_e3e16226b9ab_12 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，遵守社会公德，履行法定义务"⟩
theorem rule_e3e16226b9ab_12 (e : Evidence) :
    review check_e3e16226b9ab_12 e = .supports ↔ e.scope check_e3e16226b9ab_12.lead = .yes ∧
      e.subject check_e3e16226b9ab_12.lead = .yes ∧ frameMatches check_e3e16226b9ab_12 e = .yes ∧ e.excepted = .no ∧
      found check_e3e16226b9ab_12 e true = true ∧ found check_e3e16226b9ab_12 e false = false :=
  support_iff check_e3e16226b9ab_12 e
example : tests check_e3e16226b9ab_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十四条（节选）　老年人养老以居家为基础，赡养人以及其他家庭成员应当尊重、关心和照料老年人。
主语或事项与履行记录
-/
def check_e3e16226b9ab_14 : Rule :=
  ⟨"老年人养老以居家为基础，赡养人以及其他家庭成员", .subject, "应当尊重、关心和照料老年人"⟩
theorem rule_e3e16226b9ab_14 (e : Evidence) :
    review check_e3e16226b9ab_14 e = .supports ↔ e.scope check_e3e16226b9ab_14.lead = .yes ∧
      e.subject check_e3e16226b9ab_14.lead = .yes ∧ frameMatches check_e3e16226b9ab_14 e = .yes ∧ e.excepted = .no ∧
      found check_e3e16226b9ab_14 e true = true ∧ found check_e3e16226b9ab_14 e false = false :=
  support_iff check_e3e16226b9ab_14 e
example : tests check_e3e16226b9ab_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十六条（节选）　开放大学应当发挥在线教育平台、数字化教学资源和师资力量优势，举办老年开放大学或者网上老年大学，并向基层延伸，建立老年学习网点。
主语或事项与履行记录
-/
def check_eee2441a15a0_16 : Rule :=
  ⟨"开放大学", .subject, "应当发挥在线教育平台、数字化教学资源和师资力量优势，举办老年开放大学或者网上老年大学，并向基层延伸，建立老年学习网点"⟩
theorem rule_eee2441a15a0_16 (e : Evidence) :
    review check_eee2441a15a0_16 e = .supports ↔ e.scope check_eee2441a15a0_16.lead = .yes ∧
      e.subject check_eee2441a15a0_16.lead = .yes ∧ frameMatches check_eee2441a15a0_16 e = .yes ∧ e.excepted = .no ∧
      found check_eee2441a15a0_16 e true = true ∧ found check_eee2441a15a0_16 e false = false :=
  support_iff check_eee2441a15a0_16 e
example : tests check_eee2441a15a0_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第三十八条（节选）　职业培训机构、职业学校应当创新职业技能培训模式，强化就业导向，合理设置专业课程和培训内容，突出实际操作技能，开展订单式培训、定向培训、定岗培训等，增强职业培训的针对性和有效性。
主语或事项与履行记录
-/
def check_e10d17b81038_38 : Rule :=
  ⟨"职业培训机构、职业学校", .subject, "应当创新职业技能培训模式，强化就业导向，合理设置专业课程和培训内容，突出实际操作技能，开展订单式培训、定向培训、定岗培训等，增强职业培训的针对性和有效性"⟩
theorem rule_e10d17b81038_38 (e : Evidence) :
    review check_e10d17b81038_38 e = .supports ↔ e.scope check_e10d17b81038_38.lead = .yes ∧
      e.subject check_e10d17b81038_38.lead = .yes ∧ frameMatches check_e10d17b81038_38 e = .yes ∧ e.excepted = .no ∧
      found check_e10d17b81038_38 e true = true ∧ found check_e10d17b81038_38 e false = false :=
  support_iff check_e10d17b81038_38 e
example : tests check_e10d17b81038_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十八条（节选）　实行资源综合利用工程与主体工程同时设计、同时施工、同时投产的项目，资源综合利用工程方案应当经资源综合利用行政主管部门审查批准。
主语或事项与履行记录
-/
def check_6f95209abc2d_18 : Rule :=
  ⟨"实行资源综合利用工程与主体工程同时设计、同时施工、同时投产的项目，资源综合利用工程方案", .subject, "应当经资源综合利用行政主管部门审查批准"⟩
theorem rule_6f95209abc2d_18 (e : Evidence) :
    review check_6f95209abc2d_18 e = .supports ↔ e.scope check_6f95209abc2d_18.lead = .yes ∧
      e.subject check_6f95209abc2d_18.lead = .yes ∧ frameMatches check_6f95209abc2d_18 e = .yes ∧ e.excepted = .no ∧
      found check_6f95209abc2d_18 e true = true ∧ found check_6f95209abc2d_18 e false = false :=
  support_iff check_6f95209abc2d_18 e
example : tests check_6f95209abc2d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十条（节选）　资源综合利用单位从优惠政策中获得的减免税（费）款，应当专项用于资源综合利用项目。
主语或事项与履行记录
-/
def check_6f95209abc2d_30 : Rule :=
  ⟨"资源综合利用单位从优惠政策中获得的减免税（费）款，", .subject, "应当专项用于资源综合利用项目"⟩
theorem rule_6f95209abc2d_30 (e : Evidence) :
    review check_6f95209abc2d_30 e = .supports ↔ e.scope check_6f95209abc2d_30.lead = .yes ∧
      e.subject check_6f95209abc2d_30.lead = .yes ∧ frameMatches check_6f95209abc2d_30 e = .yes ∧ e.excepted = .no ∧
      found check_6f95209abc2d_30 e true = true ∧ found check_6f95209abc2d_30 e false = false :=
  support_iff check_6f95209abc2d_30 e
example : tests check_6f95209abc2d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第七条（节选）　从事道路运输经营和道路运输相关业务，应当依法经营，诚实守信，公平竞争，为服务对象提供安全、便捷、优质的服务。
主语或事项与履行记录
-/
def check_9086c9792e3b_7 : Rule :=
  ⟨"从事道路运输经营和道路运输相关业务，", .subject, "应当依法经营，诚实守信，公平竞争，为服务对象提供安全、便捷、优质的服务"⟩
theorem rule_9086c9792e3b_7 (e : Evidence) :
    review check_9086c9792e3b_7 e = .supports ↔ e.scope check_9086c9792e3b_7.lead = .yes ∧
      e.subject check_9086c9792e3b_7.lead = .yes ∧ frameMatches check_9086c9792e3b_7 e = .yes ∧ e.excepted = .no ∧
      found check_9086c9792e3b_7 e true = true ∧ found check_9086c9792e3b_7 e false = false :=
  support_iff check_9086c9792e3b_7 e
example : tests check_9086c9792e3b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十六条（节选）　旅游客运线路的一端应当在旅游景区（点）。
主语或事项与履行记录
-/
def check_9086c9792e3b_16 : Rule :=
  ⟨"旅游客运线路的一端", .subject, "应当在旅游景区（点）"⟩
theorem rule_9086c9792e3b_16 (e : Evidence) :
    review check_9086c9792e3b_16 e = .supports ↔ e.scope check_9086c9792e3b_16.lead = .yes ∧
      e.subject check_9086c9792e3b_16.lead = .yes ∧ frameMatches check_9086c9792e3b_16 e = .yes ∧ e.excepted = .no ∧
      found check_9086c9792e3b_16 e true = true ∧ found check_9086c9792e3b_16 e false = false :=
  support_iff check_9086c9792e3b_16 e
example : tests check_9086c9792e3b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十四条（节选）　设区的市或者县（市、区）人民政府应当综合考虑城市人口、经济发展水平、交通流量、出行需求等因素，编制出租汽车客运发展规划，实行总量调控。
主语或事项与履行记录
-/
def check_9086c9792e3b_24 : Rule :=
  ⟨"设区的市或者县（市、区）人民政府", .subject, "应当综合考虑城市人口、经济发展水平、交通流量、出行需求等因素，编制出租汽车客运发展规划，实行总量调控"⟩
theorem rule_9086c9792e3b_24 (e : Evidence) :
    review check_9086c9792e3b_24 e = .supports ↔ e.scope check_9086c9792e3b_24.lead = .yes ∧
      e.subject check_9086c9792e3b_24.lead = .yes ∧ frameMatches check_9086c9792e3b_24 e = .yes ∧ e.excepted = .no ∧
      found check_9086c9792e3b_24 e true = true ∧ found check_9086c9792e3b_24 e false = false :=
  support_iff check_9086c9792e3b_24 e
example : tests check_9086c9792e3b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第六条（节选）　捐献人的捐献行为和人格尊严应当受到社会尊重和法律保护。
主语或事项与履行记录
-/
def check_f5adfa62d31a_6 : Rule :=
  ⟨"捐献人的捐献行为和人格尊严", .subject, "应当受到社会尊重和法律保护"⟩
theorem rule_f5adfa62d31a_6 (e : Evidence) :
    review check_f5adfa62d31a_6 e = .supports ↔ e.scope check_f5adfa62d31a_6.lead = .yes ∧
      e.subject check_f5adfa62d31a_6.lead = .yes ∧ frameMatches check_f5adfa62d31a_6 e = .yes ∧ e.excepted = .no ∧
      found check_f5adfa62d31a_6 e true = true ∧ found check_f5adfa62d31a_6 e false = false :=
  support_iff check_f5adfa62d31a_6 e
example : tests check_f5adfa62d31a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十二条（节选）　长岛试验区应当加强海岸线资源保护，健全自然岸线保有率管控制度，划定管控范围，明确管控目标。
主语或事项与履行记录
-/
def check_14f0b1457cd0_12 : Rule :=
  ⟨"长岛试验区", .subject, "应当加强海岸线资源保护，健全自然岸线保有率管控制度，划定管控范围，明确管控目标"⟩
theorem rule_14f0b1457cd0_12 (e : Evidence) :
    review check_14f0b1457cd0_12 e = .supports ↔ e.scope check_14f0b1457cd0_12.lead = .yes ∧
      e.subject check_14f0b1457cd0_12.lead = .yes ∧ frameMatches check_14f0b1457cd0_12 e = .yes ∧ e.excepted = .no ∧
      found check_14f0b1457cd0_12 e true = true ∧ found check_14f0b1457cd0_12 e false = false :=
  support_iff check_14f0b1457cd0_12 e
example : tests check_14f0b1457cd0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十一条（节选）　从事食品生产经营，应当依法取得许可或者登记、备案，并在生产经营场所的显著位置公示其营业执照、许可证或者登记、备案凭证等信息。
主语或事项与履行记录
-/
def check_715ec9a2c2e1_11 : Rule :=
  ⟨"从事食品生产经营，", .subject, "应当依法取得许可或者登记、备案，并在生产经营场所的显著位置公示其营业执照、许可证或者登记、备案凭证等信息"⟩
theorem rule_715ec9a2c2e1_11 (e : Evidence) :
    review check_715ec9a2c2e1_11 e = .supports ↔ e.scope check_715ec9a2c2e1_11.lead = .yes ∧
      e.subject check_715ec9a2c2e1_11.lead = .yes ∧ frameMatches check_715ec9a2c2e1_11 e = .yes ∧ e.excepted = .no ∧
      found check_715ec9a2c2e1_11 e true = true ∧ found check_715ec9a2c2e1_11 e false = false :=
  support_iff check_715ec9a2c2e1_11 e
example : tests check_715ec9a2c2e1_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十四条（节选）　高新区应当成为引领高新技术企业自主创新和参与国际竞争、带动区域经济结构调整的载体。
主语或事项与履行记录
-/
def check_320154dd1bad_14 : Rule :=
  ⟨"高新区", .subject, "应当成为引领高新技术企业自主创新和参与国际竞争、带动区域经济结构调整的载体"⟩
theorem rule_320154dd1bad_14 (e : Evidence) :
    review check_320154dd1bad_14 e = .supports ↔ e.scope check_320154dd1bad_14.lead = .yes ∧
      e.subject check_320154dd1bad_14.lead = .yes ∧ frameMatches check_320154dd1bad_14 e = .yes ∧ e.excepted = .no ∧
      found check_320154dd1bad_14 e true = true ∧ found check_320154dd1bad_14 e false = false :=
  support_iff check_320154dd1bad_14 e
example : tests check_320154dd1bad_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第六十条（节选）　黄河流域高质量发展应当完整、准确、全面贯彻新发展理念，因地制宜发展新质生产力，加快发展方式绿色转型和产业结构优化升级，完善能耗双控制度，加强碳排放双控基础能力建设，推动绿色低碳高质量发展。
主语或事项与履行记录
-/
def check_74cfe4940d55_60 : Rule :=
  ⟨"黄河流域高质量发展", .subject, "应当完整、准确、全面贯彻新发展理念，因地制宜发展新质生产力，加快发展方式绿色转型和产业结构优化升级，完善能耗双控制度，加强碳排放双控基础能力建设，推动绿色低碳高质量发展"⟩
theorem rule_74cfe4940d55_60 (e : Evidence) :
    review check_74cfe4940d55_60 e = .supports ↔ e.scope check_74cfe4940d55_60.lead = .yes ∧
      e.subject check_74cfe4940d55_60.lead = .yes ∧ frameMatches check_74cfe4940d55_60 e = .yes ∧ e.excepted = .no ∧
      found check_74cfe4940d55_60 e true = true ∧ found check_74cfe4940d55_60 e false = false :=
  support_iff check_74cfe4940d55_60 e
example : tests check_74cfe4940d55_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十八条（节选）　进入泰山风景名胜区的车辆，必须服从管理，按照指定线路行驶，在规定地点停放。
主语或事项与履行记录
-/
def check_d05e811d8f05_28 : Rule :=
  ⟨"进入泰山风景名胜区的车辆，", .subject, "必须服从管理，按照指定线路行驶，在规定地点停放"⟩
theorem rule_d05e811d8f05_28 (e : Evidence) :
    review check_d05e811d8f05_28 e = .supports ↔ e.scope check_d05e811d8f05_28.lead = .yes ∧
      e.subject check_d05e811d8f05_28.lead = .yes ∧ frameMatches check_d05e811d8f05_28 e = .yes ∧ e.excepted = .no ∧
      found check_d05e811d8f05_28 e true = true ∧ found check_d05e811d8f05_28 e false = false :=
  support_iff check_d05e811d8f05_28 e
example : tests check_d05e811d8f05_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
