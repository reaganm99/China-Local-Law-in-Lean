import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四十八条（节选）　学校教育教学工作应当坚持面向全体学生，遵循教育规律和学生身心发展特点，符合素质教育基本要求，为学生全面发展和终身发展奠定基础。
应为事项正反记录核对
-/
def check_98ff8c4e68c3_48 : Rule :=
  ⟨"学校教育教学工作", .duty, "坚持面向全体学生，遵循教育规律和学生身心发展特点，符合素质教育基本要求，为学生全面发展和终身发展奠定基础"⟩
theorem rule_98ff8c4e68c3_48 (e : Evidence) :
    (review check_98ff8c4e68c3_48 e = present check_98ff8c4e68c3_48.mode ↔ eligible check_98ff8c4e68c3_48 e ∧
      e.confirms check_98ff8c4e68c3_48.conduct = .yes ∧ e.refutes check_98ff8c4e68c3_48.conduct = .no) ∧
    (review check_98ff8c4e68c3_48 e = absent check_98ff8c4e68c3_48.mode ↔ eligible check_98ff8c4e68c3_48 e ∧
      e.confirms check_98ff8c4e68c3_48.conduct = .no ∧ e.refutes check_98ff8c4e68c3_48.conduct = .yes) ∧
    (review check_98ff8c4e68c3_48 e = .conflict ↔ eligible check_98ff8c4e68c3_48 e ∧
      e.confirms check_98ff8c4e68c3_48.conduct = .yes ∧ e.refutes check_98ff8c4e68c3_48.conduct = .yes) :=
  outcomes check_98ff8c4e68c3_48 e
example : tests check_98ff8c4e68c3_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第五十二条（节选）　学校和教师应当改进和创新教学手段和教学方法，提高课堂教学质量，规范作息时间，减轻学生过重的课业负担。
应为事项正反记录核对
-/
def check_98ff8c4e68c3_52 : Rule :=
  ⟨"学校和教师", .duty, "改进和创新教学手段和教学方法，提高课堂教学质量，规范作息时间，减轻学生过重的课业负担"⟩
theorem rule_98ff8c4e68c3_52 (e : Evidence) :
    (review check_98ff8c4e68c3_52 e = present check_98ff8c4e68c3_52.mode ↔ eligible check_98ff8c4e68c3_52 e ∧
      e.confirms check_98ff8c4e68c3_52.conduct = .yes ∧ e.refutes check_98ff8c4e68c3_52.conduct = .no) ∧
    (review check_98ff8c4e68c3_52 e = absent check_98ff8c4e68c3_52.mode ↔ eligible check_98ff8c4e68c3_52 e ∧
      e.confirms check_98ff8c4e68c3_52.conduct = .no ∧ e.refutes check_98ff8c4e68c3_52.conduct = .yes) ∧
    (review check_98ff8c4e68c3_52 e = .conflict ↔ eligible check_98ff8c4e68c3_52 e ∧
      e.confirms check_98ff8c4e68c3_52.conduct = .yes ∧ e.refutes check_98ff8c4e68c3_52.conduct = .yes) :=
  outcomes check_98ff8c4e68c3_52 e
example : tests check_98ff8c4e68c3_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第三条（节选）　乡镇人民代表大会应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持民主集中制原则，依法行使职权。
应为事项正反记录核对
-/
def check_f76d631a3164_3 : Rule :=
  ⟨"乡镇人民代表大会", .duty, "坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持民主集中制原则，依法行使职权"⟩
theorem rule_f76d631a3164_3 (e : Evidence) :
    (review check_f76d631a3164_3 e = present check_f76d631a3164_3.mode ↔ eligible check_f76d631a3164_3 e ∧
      e.confirms check_f76d631a3164_3.conduct = .yes ∧ e.refutes check_f76d631a3164_3.conduct = .no) ∧
    (review check_f76d631a3164_3 e = absent check_f76d631a3164_3.mode ↔ eligible check_f76d631a3164_3 e ∧
      e.confirms check_f76d631a3164_3.conduct = .no ∧ e.refutes check_f76d631a3164_3.conduct = .yes) ∧
    (review check_f76d631a3164_3 e = .conflict ↔ eligible check_f76d631a3164_3 e ∧
      e.confirms check_f76d631a3164_3.conduct = .yes ∧ e.refutes check_f76d631a3164_3.conduct = .yes) :=
  outcomes check_f76d631a3164_3 e
example : tests check_f76d631a3164_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十五条（节选）　用人单位招聘从事涉及公共安全、人身健康、生命财产安全等特殊工种的劳动者，应当录用依法取得相应职业资格证书的人员。
应为事项正反记录核对
-/
def check_f5bceec54f28_35 : Rule :=
  ⟨"用人单位招聘从事涉及公共安全、人身健康、生命财产安全等特殊工种的劳动者，", .duty, "录用依法取得相应职业资格证书的人员"⟩
theorem rule_f5bceec54f28_35 (e : Evidence) :
    (review check_f5bceec54f28_35 e = present check_f5bceec54f28_35.mode ↔ eligible check_f5bceec54f28_35 e ∧
      e.confirms check_f5bceec54f28_35.conduct = .yes ∧ e.refutes check_f5bceec54f28_35.conduct = .no) ∧
    (review check_f5bceec54f28_35 e = absent check_f5bceec54f28_35.mode ↔ eligible check_f5bceec54f28_35 e ∧
      e.confirms check_f5bceec54f28_35.conduct = .no ∧ e.refutes check_f5bceec54f28_35.conduct = .yes) ∧
    (review check_f5bceec54f28_35 e = .conflict ↔ eligible check_f5bceec54f28_35 e ∧
      e.confirms check_f5bceec54f28_35.conduct = .yes ∧ e.refutes check_f5bceec54f28_35.conduct = .yes) :=
  outcomes check_f5bceec54f28_35 e
example : tests check_f5bceec54f28_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四十六条（节选）　高等学校、科研机构转化职务科技成果以股份或者出资比例等股权形式给予科研人员个人的奖励，符合规定条件的，可以待分红或者转让时缴纳个人所得税。
可选事项正反记录核对
-/
def check_1322f8e03c76_46 : Rule :=
  ⟨"高等学校、科研机构转化职务科技成果以股份或者出资比例等股权形式给予科研人员个人的奖励，符合规定条件的，", .choice, "待分红或者转让时缴纳个人所得税"⟩
theorem rule_1322f8e03c76_46 (e : Evidence) :
    (review check_1322f8e03c76_46 e = present check_1322f8e03c76_46.mode ↔ eligible check_1322f8e03c76_46 e ∧
      e.confirms check_1322f8e03c76_46.conduct = .yes ∧ e.refutes check_1322f8e03c76_46.conduct = .no) ∧
    (review check_1322f8e03c76_46 e = absent check_1322f8e03c76_46.mode ↔ eligible check_1322f8e03c76_46 e ∧
      e.confirms check_1322f8e03c76_46.conduct = .no ∧ e.refutes check_1322f8e03c76_46.conduct = .yes) ∧
    (review check_1322f8e03c76_46 e = .conflict ↔ eligible check_1322f8e03c76_46 e ∧
      e.confirms check_1322f8e03c76_46.conduct = .yes ∧ e.refutes check_1322f8e03c76_46.conduct = .yes) :=
  outcomes check_1322f8e03c76_46 e
example : tests check_1322f8e03c76_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十五条（节选）　陈述人参加立法听证会，其所在单位、组织应当给予支持，提供便利。
应为事项正反记录核对
-/
def check_a853768c455c_15 : Rule :=
  ⟨"陈述人参加立法听证会，其所在单位、组织", .duty, "给予支持，提供便利"⟩
theorem rule_a853768c455c_15 (e : Evidence) :
    (review check_a853768c455c_15 e = present check_a853768c455c_15.mode ↔ eligible check_a853768c455c_15 e ∧
      e.confirms check_a853768c455c_15.conduct = .yes ∧ e.refutes check_a853768c455c_15.conduct = .no) ∧
    (review check_a853768c455c_15 e = absent check_a853768c455c_15.mode ↔ eligible check_a853768c455c_15 e ∧
      e.confirms check_a853768c455c_15.conduct = .no ∧ e.refutes check_a853768c455c_15.conduct = .yes) ∧
    (review check_a853768c455c_15 e = .conflict ↔ eligible check_a853768c455c_15 e ∧
      e.confirms check_a853768c455c_15.conduct = .yes ∧ e.refutes check_a853768c455c_15.conduct = .yes) :=
  outcomes check_a853768c455c_15 e
example : tests check_a853768c455c_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十四条（节选）　旁听人员可以在立法听证会结束后就听证事项向听证机构提交书面意见。
可选事项正反记录核对
-/
def check_a853768c455c_24 : Rule :=
  ⟨"旁听人员", .choice, "在立法听证会结束后就听证事项向听证机构提交书面意见"⟩
theorem rule_a853768c455c_24 (e : Evidence) :
    (review check_a853768c455c_24 e = present check_a853768c455c_24.mode ↔ eligible check_a853768c455c_24 e ∧
      e.confirms check_a853768c455c_24.conduct = .yes ∧ e.refutes check_a853768c455c_24.conduct = .no) ∧
    (review check_a853768c455c_24 e = absent check_a853768c455c_24.mode ↔ eligible check_a853768c455c_24 e ∧
      e.confirms check_a853768c455c_24.conduct = .no ∧ e.refutes check_a853768c455c_24.conduct = .yes) ∧
    (review check_a853768c455c_24 e = .conflict ↔ eligible check_a853768c455c_24 e ∧
      e.confirms check_a853768c455c_24.conduct = .yes ∧ e.refutes check_a853768c455c_24.conduct = .yes) :=
  outcomes check_a853768c455c_24 e
example : tests check_a853768c455c_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第六条（节选）　法律、法规规定须由省人民代表大会常务委员会讨论、决定的重大事项，有关单位应当依法及时提出。
应为事项正反记录核对
-/
def check_015d39ae1895_6 : Rule :=
  ⟨"法律、法规规定须由省人民代表大会常务委员会讨论、决定的重大事项，有关单位", .duty, "依法及时提出"⟩
theorem rule_015d39ae1895_6 (e : Evidence) :
    (review check_015d39ae1895_6 e = present check_015d39ae1895_6.mode ↔ eligible check_015d39ae1895_6 e ∧
      e.confirms check_015d39ae1895_6.conduct = .yes ∧ e.refutes check_015d39ae1895_6.conduct = .no) ∧
    (review check_015d39ae1895_6 e = absent check_015d39ae1895_6.mode ↔ eligible check_015d39ae1895_6 e ∧
      e.confirms check_015d39ae1895_6.conduct = .no ∧ e.refutes check_015d39ae1895_6.conduct = .yes) ∧
    (review check_015d39ae1895_6 e = .conflict ↔ eligible check_015d39ae1895_6 e ∧
      e.confirms check_015d39ae1895_6.conduct = .yes ∧ e.refutes check_015d39ae1895_6.conduct = .yes) :=
  outcomes check_015d39ae1895_6 e
example : tests check_015d39ae1895_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十一条（节选）　负责承办的省人民代表大会专门委员会、省人民代表大会常务委员会工作机构应当提前介入，对相关情况组织专题调研。
应为事项正反记录核对
-/
def check_015d39ae1895_11 : Rule :=
  ⟨"负责承办的省人民代表大会专门委员会、省人民代表大会常务委员会工作机构", .duty, "提前介入，对相关情况组织专题调研"⟩
theorem rule_015d39ae1895_11 (e : Evidence) :
    (review check_015d39ae1895_11 e = present check_015d39ae1895_11.mode ↔ eligible check_015d39ae1895_11 e ∧
      e.confirms check_015d39ae1895_11.conduct = .yes ∧ e.refutes check_015d39ae1895_11.conduct = .no) ∧
    (review check_015d39ae1895_11 e = absent check_015d39ae1895_11.mode ↔ eligible check_015d39ae1895_11 e ∧
      e.confirms check_015d39ae1895_11.conduct = .no ∧ e.refutes check_015d39ae1895_11.conduct = .yes) ∧
    (review check_015d39ae1895_11 e = .conflict ↔ eligible check_015d39ae1895_11 e ∧
      e.confirms check_015d39ae1895_11.conduct = .yes ∧ e.refutes check_015d39ae1895_11.conduct = .yes) :=
  outcomes check_015d39ae1895_11 e
example : tests check_015d39ae1895_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十条（节选）　行政机关应当保守在实施行政行为过程中获知的企业商业秘密。
应为事项正反记录核对
-/
def check_369c706ad985_10 : Rule :=
  ⟨"行政机关", .duty, "保守在实施行政行为过程中获知的企业商业秘密"⟩
theorem rule_369c706ad985_10 (e : Evidence) :
    (review check_369c706ad985_10 e = present check_369c706ad985_10.mode ↔ eligible check_369c706ad985_10 e ∧
      e.confirms check_369c706ad985_10.conduct = .yes ∧ e.refutes check_369c706ad985_10.conduct = .no) ∧
    (review check_369c706ad985_10 e = absent check_369c706ad985_10.mode ↔ eligible check_369c706ad985_10 e ∧
      e.confirms check_369c706ad985_10.conduct = .no ∧ e.refutes check_369c706ad985_10.conduct = .yes) ∧
    (review check_369c706ad985_10 e = .conflict ↔ eligible check_369c706ad985_10 e ∧
      e.confirms check_369c706ad985_10.conduct = .yes ∧ e.refutes check_369c706ad985_10.conduct = .yes) :=
  outcomes check_369c706ad985_10 e
example : tests check_369c706ad985_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第七条（节选）　依法享有政治权利并与企业建立劳动关系的职工，可以当选为职工代表。
可选事项正反记录核对
-/
def check_fcd91a0acfee_7 : Rule :=
  ⟨"依法享有政治权利并与企业建立劳动关系的职工，", .choice, "当选为职工代表"⟩
theorem rule_fcd91a0acfee_7 (e : Evidence) :
    (review check_fcd91a0acfee_7 e = present check_fcd91a0acfee_7.mode ↔ eligible check_fcd91a0acfee_7 e ∧
      e.confirms check_fcd91a0acfee_7.conduct = .yes ∧ e.refutes check_fcd91a0acfee_7.conduct = .no) ∧
    (review check_fcd91a0acfee_7 e = absent check_fcd91a0acfee_7.mode ↔ eligible check_fcd91a0acfee_7 e ∧
      e.confirms check_fcd91a0acfee_7.conduct = .no ∧ e.refutes check_fcd91a0acfee_7.conduct = .yes) ∧
    (review check_fcd91a0acfee_7 e = .conflict ↔ eligible check_fcd91a0acfee_7 e ∧
      e.confirms check_fcd91a0acfee_7.conduct = .yes ∧ e.refutes check_fcd91a0acfee_7.conduct = .yes) :=
  outcomes check_fcd91a0acfee_7 e
example : tests check_fcd91a0acfee_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十四条（节选）　职工代表大会依法作出的决议、决定对企业以及全体职工具有约束力，企业以及全体职工应当严格执行。
应为事项正反记录核对
-/
def check_fcd91a0acfee_24 : Rule :=
  ⟨"职工代表大会依法作出的决议、决定对企业以及全体职工具有约束力，企业以及全体职工", .duty, "严格执行"⟩
theorem rule_fcd91a0acfee_24 (e : Evidence) :
    (review check_fcd91a0acfee_24 e = present check_fcd91a0acfee_24.mode ↔ eligible check_fcd91a0acfee_24 e ∧
      e.confirms check_fcd91a0acfee_24.conduct = .yes ∧ e.refutes check_fcd91a0acfee_24.conduct = .no) ∧
    (review check_fcd91a0acfee_24 e = absent check_fcd91a0acfee_24.mode ↔ eligible check_fcd91a0acfee_24 e ∧
      e.confirms check_fcd91a0acfee_24.conduct = .no ∧ e.refutes check_fcd91a0acfee_24.conduct = .yes) ∧
    (review check_fcd91a0acfee_24 e = .conflict ↔ eligible check_fcd91a0acfee_24 e ∧
      e.confirms check_fcd91a0acfee_24.conduct = .yes ∧ e.refutes check_fcd91a0acfee_24.conduct = .yes) :=
  outcomes check_fcd91a0acfee_24 e
example : tests check_fcd91a0acfee_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三十七条（节选）　公共体育场地设施应当向社会开放，提倡机关、企业事业组织的体育设施为全民健身活动服务。
应为事项正反记录核对
-/
def check_3c17d88d1e05_37 : Rule :=
  ⟨"公共体育场地设施", .duty, "向社会开放，提倡机关、企业事业组织的体育设施为全民健身活动服务"⟩
theorem rule_3c17d88d1e05_37 (e : Evidence) :
    (review check_3c17d88d1e05_37 e = present check_3c17d88d1e05_37.mode ↔ eligible check_3c17d88d1e05_37 e ∧
      e.confirms check_3c17d88d1e05_37.conduct = .yes ∧ e.refutes check_3c17d88d1e05_37.conduct = .no) ∧
    (review check_3c17d88d1e05_37 e = absent check_3c17d88d1e05_37.mode ↔ eligible check_3c17d88d1e05_37 e ∧
      e.confirms check_3c17d88d1e05_37.conduct = .no ∧ e.refutes check_3c17d88d1e05_37.conduct = .yes) ∧
    (review check_3c17d88d1e05_37 e = .conflict ↔ eligible check_3c17d88d1e05_37 e ∧
      e.confirms check_3c17d88d1e05_37.conduct = .yes ∧ e.refutes check_3c17d88d1e05_37.conduct = .yes) :=
  outcomes check_3c17d88d1e05_37 e
example : tests check_3c17d88d1e05_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十一条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_a01acc47c94e_21 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_a01acc47c94e_21 (e : Evidence) :
    (review check_a01acc47c94e_21 e = present check_a01acc47c94e_21.mode ↔ eligible check_a01acc47c94e_21 e ∧
      e.confirms check_a01acc47c94e_21.conduct = .yes ∧ e.refutes check_a01acc47c94e_21.conduct = .no) ∧
    (review check_a01acc47c94e_21 e = absent check_a01acc47c94e_21.mode ↔ eligible check_a01acc47c94e_21 e ∧
      e.confirms check_a01acc47c94e_21.conduct = .no ∧ e.refutes check_a01acc47c94e_21.conduct = .yes) ∧
    (review check_a01acc47c94e_21 e = .conflict ↔ eligible check_a01acc47c94e_21 e ∧
      e.confirms check_a01acc47c94e_21.conduct = .yes ∧ e.refutes check_a01acc47c94e_21.conduct = .yes) :=
  outcomes check_a01acc47c94e_21 e
example : tests check_a01acc47c94e_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第二十八条（节选）　对农业机械作业用油补贴资金，县级以上人民政府应当根据国家有关农业机械燃油补贴办法，按照公开、公正、及时、便民的原则，向直接从事农业机械作业的农民和农业生产经营组织发放。
应为事项正反记录核对
-/
def check_5717aae8232a_28 : Rule :=
  ⟨"对农业机械作业用油补贴资金，县级以上人民政府", .duty, "根据国家有关农业机械燃油补贴办法，按照公开、公正、及时、便民的原则，向直接从事农业机械作业的农民和农业生产经营组织发放"⟩
theorem rule_5717aae8232a_28 (e : Evidence) :
    (review check_5717aae8232a_28 e = present check_5717aae8232a_28.mode ↔ eligible check_5717aae8232a_28 e ∧
      e.confirms check_5717aae8232a_28.conduct = .yes ∧ e.refutes check_5717aae8232a_28.conduct = .no) ∧
    (review check_5717aae8232a_28 e = absent check_5717aae8232a_28.mode ↔ eligible check_5717aae8232a_28 e ∧
      e.confirms check_5717aae8232a_28.conduct = .no ∧ e.refutes check_5717aae8232a_28.conduct = .yes) ∧
    (review check_5717aae8232a_28 e = .conflict ↔ eligible check_5717aae8232a_28 e ∧
      e.confirms check_5717aae8232a_28.conduct = .yes ∧ e.refutes check_5717aae8232a_28.conduct = .yes) :=
  outcomes check_5717aae8232a_28 e
example : tests check_5717aae8232a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十三条（节选）　县级以上人民政府应当建立健全与经济社会发展水平以及农村供水事业发展要求相适应的资金投入机制，拓宽融资渠道，鼓励金融机构加大对农村供水的支持力度。
应为事项正反记录核对
-/
def check_dc4831d2befc_13 : Rule :=
  ⟨"县级以上人民政府", .duty, "建立健全与经济社会发展水平以及农村供水事业发展要求相适应的资金投入机制，拓宽融资渠道，鼓励金融机构加大对农村供水的支持力度"⟩
theorem rule_dc4831d2befc_13 (e : Evidence) :
    (review check_dc4831d2befc_13 e = present check_dc4831d2befc_13.mode ↔ eligible check_dc4831d2befc_13 e ∧
      e.confirms check_dc4831d2befc_13.conduct = .yes ∧ e.refutes check_dc4831d2befc_13.conduct = .no) ∧
    (review check_dc4831d2befc_13 e = absent check_dc4831d2befc_13.mode ↔ eligible check_dc4831d2befc_13 e ∧
      e.confirms check_dc4831d2befc_13.conduct = .no ∧ e.refutes check_dc4831d2befc_13.conduct = .yes) ∧
    (review check_dc4831d2befc_13 e = .conflict ↔ eligible check_dc4831d2befc_13 e ∧
      e.confirms check_dc4831d2befc_13.conduct = .yes ∧ e.refutes check_dc4831d2befc_13.conduct = .yes) :=
  outcomes check_dc4831d2befc_13 e
example : tests check_dc4831d2befc_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十八条（节选）　限高、限宽设施应当有明显标志和夜间反光标志。
应为事项正反记录核对
-/
def check_c8ff79c0c7bf_48 : Rule :=
  ⟨"限高、限宽设施", .duty, "有明显标志和夜间反光标志"⟩
theorem rule_c8ff79c0c7bf_48 (e : Evidence) :
    (review check_c8ff79c0c7bf_48 e = present check_c8ff79c0c7bf_48.mode ↔ eligible check_c8ff79c0c7bf_48 e ∧
      e.confirms check_c8ff79c0c7bf_48.conduct = .yes ∧ e.refutes check_c8ff79c0c7bf_48.conduct = .no) ∧
    (review check_c8ff79c0c7bf_48 e = absent check_c8ff79c0c7bf_48.mode ↔ eligible check_c8ff79c0c7bf_48 e ∧
      e.confirms check_c8ff79c0c7bf_48.conduct = .no ∧ e.refutes check_c8ff79c0c7bf_48.conduct = .yes) ∧
    (review check_c8ff79c0c7bf_48 e = .conflict ↔ eligible check_c8ff79c0c7bf_48 e ∧
      e.confirms check_c8ff79c0c7bf_48.conduct = .yes ∧ e.refutes check_c8ff79c0c7bf_48.conduct = .yes) :=
  outcomes check_c8ff79c0c7bf_48 e
example : tests check_c8ff79c0c7bf_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十一条（节选）　经营管理部门应当根据同级人民政府和上级主管部门的要求，结合本地实际，确定审计工作重点，编制审计项目计划和工作方案。
应为事项正反记录核对
-/
def check_7333a7e5c99c_11 : Rule :=
  ⟨"经营管理部门", .duty, "根据同级人民政府和上级主管部门的要求，结合本地实际，确定审计工作重点，编制审计项目计划和工作方案"⟩
theorem rule_7333a7e5c99c_11 (e : Evidence) :
    (review check_7333a7e5c99c_11 e = present check_7333a7e5c99c_11.mode ↔ eligible check_7333a7e5c99c_11 e ∧
      e.confirms check_7333a7e5c99c_11.conduct = .yes ∧ e.refutes check_7333a7e5c99c_11.conduct = .no) ∧
    (review check_7333a7e5c99c_11 e = absent check_7333a7e5c99c_11.mode ↔ eligible check_7333a7e5c99c_11 e ∧
      e.confirms check_7333a7e5c99c_11.conduct = .no ∧ e.refutes check_7333a7e5c99c_11.conduct = .yes) ∧
    (review check_7333a7e5c99c_11 e = .conflict ↔ eligible check_7333a7e5c99c_11 e ∧
      e.confirms check_7333a7e5c99c_11.conduct = .yes ∧ e.refutes check_7333a7e5c99c_11.conduct = .yes) :=
  outcomes check_7333a7e5c99c_11 e
example : tests check_7333a7e5c99c_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十四条（节选）　当事人应当对自己提出的主张提供证据。
应为事项正反记录核对
-/
def check_ad20becafe1b_24 : Rule :=
  ⟨"当事人", .duty, "对自己提出的主张提供证据"⟩
theorem rule_ad20becafe1b_24 (e : Evidence) :
    (review check_ad20becafe1b_24 e = present check_ad20becafe1b_24.mode ↔ eligible check_ad20becafe1b_24 e ∧
      e.confirms check_ad20becafe1b_24.conduct = .yes ∧ e.refutes check_ad20becafe1b_24.conduct = .no) ∧
    (review check_ad20becafe1b_24 e = absent check_ad20becafe1b_24.mode ↔ eligible check_ad20becafe1b_24 e ∧
      e.confirms check_ad20becafe1b_24.conduct = .no ∧ e.refutes check_ad20becafe1b_24.conduct = .yes) ∧
    (review check_ad20becafe1b_24 e = .conflict ↔ eligible check_ad20becafe1b_24 e ∧
      e.confirms check_ad20becafe1b_24.conduct = .yes ∧ e.refutes check_ad20becafe1b_24.conduct = .yes) :=
  outcomes check_ad20becafe1b_24 e
example : tests check_ad20becafe1b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十五条（节选）　仲裁庭根据当事人主张和案件情况，确定当事人应当提供的证据和举证期限。
应为事项正反记录核对
-/
def check_ad20becafe1b_25 : Rule :=
  ⟨"仲裁庭根据当事人主张和案件情况，确定当事人", .duty, "提供的证据和举证期限"⟩
theorem rule_ad20becafe1b_25 (e : Evidence) :
    (review check_ad20becafe1b_25 e = present check_ad20becafe1b_25.mode ↔ eligible check_ad20becafe1b_25 e ∧
      e.confirms check_ad20becafe1b_25.conduct = .yes ∧ e.refutes check_ad20becafe1b_25.conduct = .no) ∧
    (review check_ad20becafe1b_25 e = absent check_ad20becafe1b_25.mode ↔ eligible check_ad20becafe1b_25 e ∧
      e.confirms check_ad20becafe1b_25.conduct = .no ∧ e.refutes check_ad20becafe1b_25.conduct = .yes) ∧
    (review check_ad20becafe1b_25 e = .conflict ↔ eligible check_ad20becafe1b_25 e ∧
      e.confirms check_ad20becafe1b_25.conduct = .yes ∧ e.refutes check_ad20becafe1b_25.conduct = .yes) :=
  outcomes check_ad20becafe1b_25 e
example : tests check_ad20becafe1b_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三十七条（节选）　县级以上人民政府司法行政部门确定的法律援助机构，应当依法为符合法律援助条件的当事人及时提供法律援助。
应为事项正反记录核对
-/
def check_ad20becafe1b_37 : Rule :=
  ⟨"县级以上人民政府司法行政部门确定的法律援助机构，", .duty, "依法为符合法律援助条件的当事人及时提供法律援助"⟩
theorem rule_ad20becafe1b_37 (e : Evidence) :
    (review check_ad20becafe1b_37 e = present check_ad20becafe1b_37.mode ↔ eligible check_ad20becafe1b_37 e ∧
      e.confirms check_ad20becafe1b_37.conduct = .yes ∧ e.refutes check_ad20becafe1b_37.conduct = .no) ∧
    (review check_ad20becafe1b_37 e = absent check_ad20becafe1b_37.mode ↔ eligible check_ad20becafe1b_37 e ∧
      e.confirms check_ad20becafe1b_37.conduct = .no ∧ e.refutes check_ad20becafe1b_37.conduct = .yes) ∧
    (review check_ad20becafe1b_37 e = .conflict ↔ eligible check_ad20becafe1b_37 e ∧
      e.confirms check_ad20becafe1b_37.conduct = .yes ∧ e.refutes check_ad20becafe1b_37.conduct = .yes) :=
  outcomes check_ad20becafe1b_37 e
example : tests check_ad20becafe1b_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第四十三条（节选）　变更后的集体合同应当报县级以上人民政府劳动行政部门审查。
应为事项正反记录核对
-/
def check_7912c8cb29ce_43 : Rule :=
  ⟨"变更后的集体合同", .duty, "报县级以上人民政府劳动行政部门审查"⟩
theorem rule_7912c8cb29ce_43 (e : Evidence) :
    (review check_7912c8cb29ce_43 e = present check_7912c8cb29ce_43.mode ↔ eligible check_7912c8cb29ce_43 e ∧
      e.confirms check_7912c8cb29ce_43.conduct = .yes ∧ e.refutes check_7912c8cb29ce_43.conduct = .no) ∧
    (review check_7912c8cb29ce_43 e = absent check_7912c8cb29ce_43.mode ↔ eligible check_7912c8cb29ce_43 e ∧
      e.confirms check_7912c8cb29ce_43.conduct = .no ∧ e.refutes check_7912c8cb29ce_43.conduct = .yes) ∧
    (review check_7912c8cb29ce_43 e = .conflict ↔ eligible check_7912c8cb29ce_43 e ∧
      e.confirms check_7912c8cb29ce_43.conduct = .yes ∧ e.refutes check_7912c8cb29ce_43.conduct = .yes) :=
  outcomes check_7912c8cb29ce_43 e
example : tests check_7912c8cb29ce_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第六条（节选）　华侨在本省依法成立的社会团体，依照法律、法规及其章程开展活动，任何组织和个人不得非法干涉。
禁止事项正反记录核对
-/
def check_bd37acf5fbc1_6 : Rule :=
  ⟨"华侨在本省依法成立的社会团体，依照法律、法规及其章程开展活动，任何组织和个人", .ban, "非法干涉"⟩
theorem rule_bd37acf5fbc1_6 (e : Evidence) :
    (review check_bd37acf5fbc1_6 e = present check_bd37acf5fbc1_6.mode ↔ eligible check_bd37acf5fbc1_6 e ∧
      e.confirms check_bd37acf5fbc1_6.conduct = .yes ∧ e.refutes check_bd37acf5fbc1_6.conduct = .no) ∧
    (review check_bd37acf5fbc1_6 e = absent check_bd37acf5fbc1_6.mode ↔ eligible check_bd37acf5fbc1_6 e ∧
      e.confirms check_bd37acf5fbc1_6.conduct = .no ∧ e.refutes check_bd37acf5fbc1_6.conduct = .yes) ∧
    (review check_bd37acf5fbc1_6 e = .conflict ↔ eligible check_bd37acf5fbc1_6 e ∧
      e.confirms check_bd37acf5fbc1_6.conduct = .yes ∧ e.refutes check_bd37acf5fbc1_6.conduct = .yes) :=
  outcomes check_bd37acf5fbc1_6 e
example : tests check_bd37acf5fbc1_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第八条（节选）　有关部门和单位应当将华侨的护照纳入办理相关事务的身份证件选项，依法为华侨提供便利。
应为事项正反记录核对
-/
def check_bd37acf5fbc1_8 : Rule :=
  ⟨"有关部门和单位", .duty, "将华侨的护照纳入办理相关事务的身份证件选项，依法为华侨提供便利"⟩
theorem rule_bd37acf5fbc1_8 (e : Evidence) :
    (review check_bd37acf5fbc1_8 e = present check_bd37acf5fbc1_8.mode ↔ eligible check_bd37acf5fbc1_8 e ∧
      e.confirms check_bd37acf5fbc1_8.conduct = .yes ∧ e.refutes check_bd37acf5fbc1_8.conduct = .no) ∧
    (review check_bd37acf5fbc1_8 e = absent check_bd37acf5fbc1_8.mode ↔ eligible check_bd37acf5fbc1_8 e ∧
      e.confirms check_bd37acf5fbc1_8.conduct = .no ∧ e.refutes check_bd37acf5fbc1_8.conduct = .yes) ∧
    (review check_bd37acf5fbc1_8 e = .conflict ↔ eligible check_bd37acf5fbc1_8 e ∧
      e.confirms check_bd37acf5fbc1_8.conduct = .yes ∧ e.refutes check_bd37acf5fbc1_8.conduct = .yes) :=
  outcomes check_bd37acf5fbc1_8 e
example : tests check_bd37acf5fbc1_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十九条（节选）　在汛期和工程运行期，南水北调工程运行单位应当加强巡查，发现险情立即采取抢修等措施，并及时向南水北调工程建设管理机构和防汛抗旱指挥机构报告。
应为事项正反记录核对
-/
def check_fc34e37477a7_19 : Rule :=
  ⟨"在汛期和工程运行期，南水北调工程运行单位", .duty, "加强巡查，发现险情立即采取抢修等措施，并及时向南水北调工程建设管理机构和防汛抗旱指挥机构报告"⟩
theorem rule_fc34e37477a7_19 (e : Evidence) :
    (review check_fc34e37477a7_19 e = present check_fc34e37477a7_19.mode ↔ eligible check_fc34e37477a7_19 e ∧
      e.confirms check_fc34e37477a7_19.conduct = .yes ∧ e.refutes check_fc34e37477a7_19.conduct = .no) ∧
    (review check_fc34e37477a7_19 e = absent check_fc34e37477a7_19.mode ↔ eligible check_fc34e37477a7_19 e ∧
      e.confirms check_fc34e37477a7_19.conduct = .no ∧ e.refutes check_fc34e37477a7_19.conduct = .yes) ∧
    (review check_fc34e37477a7_19 e = .conflict ↔ eligible check_fc34e37477a7_19 e ∧
      e.confirms check_fc34e37477a7_19.conduct = .yes ∧ e.refutes check_fc34e37477a7_19.conduct = .yes) :=
  outcomes check_fc34e37477a7_19 e
example : tests check_fc34e37477a7_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十一条（节选）　厂务公开工作应当按照制定方案、征求意见、审查审批、实施公开、监督检查、限期整改、通报情况和归档管理的程序组织实施。
应为事项正反记录核对
-/
def check_fedf9fe73e64_11 : Rule :=
  ⟨"厂务公开工作", .duty, "按照制定方案、征求意见、审查审批、实施公开、监督检查、限期整改、通报情况和归档管理的程序组织实施"⟩
theorem rule_fedf9fe73e64_11 (e : Evidence) :
    (review check_fedf9fe73e64_11 e = present check_fedf9fe73e64_11.mode ↔ eligible check_fedf9fe73e64_11 e ∧
      e.confirms check_fedf9fe73e64_11.conduct = .yes ∧ e.refutes check_fedf9fe73e64_11.conduct = .no) ∧
    (review check_fedf9fe73e64_11 e = absent check_fedf9fe73e64_11.mode ↔ eligible check_fedf9fe73e64_11 e ∧
      e.confirms check_fedf9fe73e64_11.conduct = .no ∧ e.refutes check_fedf9fe73e64_11.conduct = .yes) ∧
    (review check_fedf9fe73e64_11 e = .conflict ↔ eligible check_fedf9fe73e64_11 e ∧
      e.confirms check_fedf9fe73e64_11.conduct = .yes ∧ e.refutes check_fedf9fe73e64_11.conduct = .yes) :=
  outcomes check_fedf9fe73e64_11 e
example : tests check_fedf9fe73e64_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十九条（节选）　在历史文化名镇、名村和历史文化街区核心保护范围内，不得进行新建、扩建活动。
禁止事项正反记录核对
-/
def check_0e7762a63ea7_29 : Rule :=
  ⟨"在历史文化名镇、名村和历史文化街区核心保护范围内，", .ban, "进行新建、扩建活动"⟩
theorem rule_0e7762a63ea7_29 (e : Evidence) :
    (review check_0e7762a63ea7_29 e = present check_0e7762a63ea7_29.mode ↔ eligible check_0e7762a63ea7_29 e ∧
      e.confirms check_0e7762a63ea7_29.conduct = .yes ∧ e.refutes check_0e7762a63ea7_29.conduct = .no) ∧
    (review check_0e7762a63ea7_29 e = absent check_0e7762a63ea7_29.mode ↔ eligible check_0e7762a63ea7_29 e ∧
      e.confirms check_0e7762a63ea7_29.conduct = .no ∧ e.refutes check_0e7762a63ea7_29.conduct = .yes) ∧
    (review check_0e7762a63ea7_29 e = .conflict ↔ eligible check_0e7762a63ea7_29 e ∧
      e.confirms check_0e7762a63ea7_29.conduct = .yes ∧ e.refutes check_0e7762a63ea7_29.conduct = .yes) :=
  outcomes check_0e7762a63ea7_29 e
example : tests check_0e7762a63ea7_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十九条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_1e09e07284c3_49 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_1e09e07284c3_49 (e : Evidence) :
    (review check_1e09e07284c3_49 e = present check_1e09e07284c3_49.mode ↔ eligible check_1e09e07284c3_49 e ∧
      e.confirms check_1e09e07284c3_49.conduct = .yes ∧ e.refutes check_1e09e07284c3_49.conduct = .no) ∧
    (review check_1e09e07284c3_49 e = absent check_1e09e07284c3_49.mode ↔ eligible check_1e09e07284c3_49 e ∧
      e.confirms check_1e09e07284c3_49.conduct = .no ∧ e.refutes check_1e09e07284c3_49.conduct = .yes) ∧
    (review check_1e09e07284c3_49 e = .conflict ↔ eligible check_1e09e07284c3_49 e ∧
      e.confirms check_1e09e07284c3_49.conduct = .yes ∧ e.refutes check_1e09e07284c3_49.conduct = .yes) :=
  outcomes check_1e09e07284c3_49 e
example : tests check_1e09e07284c3_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十三条（节选）　对符合法律援助条件的委托人申请司法鉴定的，司法鉴定机构应当按照有关规定减收或者免收司法鉴定费用。
应为事项正反记录核对
-/
def check_056e36bc6b07_33 : Rule :=
  ⟨"对符合法律援助条件的委托人申请司法鉴定的，司法鉴定机构", .duty, "按照有关规定减收或者免收司法鉴定费用"⟩
theorem rule_056e36bc6b07_33 (e : Evidence) :
    (review check_056e36bc6b07_33 e = present check_056e36bc6b07_33.mode ↔ eligible check_056e36bc6b07_33 e ∧
      e.confirms check_056e36bc6b07_33.conduct = .yes ∧ e.refutes check_056e36bc6b07_33.conduct = .no) ∧
    (review check_056e36bc6b07_33 e = absent check_056e36bc6b07_33.mode ↔ eligible check_056e36bc6b07_33 e ∧
      e.confirms check_056e36bc6b07_33.conduct = .no ∧ e.refutes check_056e36bc6b07_33.conduct = .yes) ∧
    (review check_056e36bc6b07_33 e = .conflict ↔ eligible check_056e36bc6b07_33 e ∧
      e.confirms check_056e36bc6b07_33.conduct = .yes ∧ e.refutes check_056e36bc6b07_33.conduct = .yes) :=
  outcomes check_056e36bc6b07_33 e
example : tests check_056e36bc6b07_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十四条（节选）　口岸发生堵塞，由当地人民政府下达疏港命令，交通部门及有关单位必须执行，口岸综合管理机构督促检查命令的执行情况。
应为事项正反记录核对
-/
def check_f9bad2dc8c42_24 : Rule :=
  ⟨"口岸发生堵塞，由当地人民政府下达疏港命令，交通部门及有关单位", .duty, "执行，口岸综合管理机构督促检查命令的执行情况"⟩
theorem rule_f9bad2dc8c42_24 (e : Evidence) :
    (review check_f9bad2dc8c42_24 e = present check_f9bad2dc8c42_24.mode ↔ eligible check_f9bad2dc8c42_24 e ∧
      e.confirms check_f9bad2dc8c42_24.conduct = .yes ∧ e.refutes check_f9bad2dc8c42_24.conduct = .no) ∧
    (review check_f9bad2dc8c42_24 e = absent check_f9bad2dc8c42_24.mode ↔ eligible check_f9bad2dc8c42_24 e ∧
      e.confirms check_f9bad2dc8c42_24.conduct = .no ∧ e.refutes check_f9bad2dc8c42_24.conduct = .yes) ∧
    (review check_f9bad2dc8c42_24 e = .conflict ↔ eligible check_f9bad2dc8c42_24 e ∧
      e.confirms check_f9bad2dc8c42_24.conduct = .yes ∧ e.refutes check_f9bad2dc8c42_24.conduct = .yes) :=
  outcomes check_f9bad2dc8c42_24 e
example : tests check_f9bad2dc8c42_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十五条（节选）　台儿庄古城的非物质文化遗产和民间手工艺产业属于台儿庄古城历史文化遗产的组成部分，枣庄市人民政府和台儿庄区人民政府应当对其加强保护。
应为事项正反记录核对
-/
def check_8da92f8a6530_15 : Rule :=
  ⟨"台儿庄古城的非物质文化遗产和民间手工艺产业属于台儿庄古城历史文化遗产的组成部分，枣庄市人民政府和台儿庄区人民政府", .duty, "对其加强保护"⟩
theorem rule_8da92f8a6530_15 (e : Evidence) :
    (review check_8da92f8a6530_15 e = present check_8da92f8a6530_15.mode ↔ eligible check_8da92f8a6530_15 e ∧
      e.confirms check_8da92f8a6530_15.conduct = .yes ∧ e.refutes check_8da92f8a6530_15.conduct = .no) ∧
    (review check_8da92f8a6530_15 e = absent check_8da92f8a6530_15.mode ↔ eligible check_8da92f8a6530_15 e ∧
      e.confirms check_8da92f8a6530_15.conduct = .no ∧ e.refutes check_8da92f8a6530_15.conduct = .yes) ∧
    (review check_8da92f8a6530_15 e = .conflict ↔ eligible check_8da92f8a6530_15 e ∧
      e.confirms check_8da92f8a6530_15.conduct = .yes ∧ e.refutes check_8da92f8a6530_15.conduct = .yes) :=
  outcomes check_8da92f8a6530_15 e
example : tests check_8da92f8a6530_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第七条（节选）　台湾同胞投资企业可以以特许经营方式参与能源、交通、水利、环境保护、市政公用工程等基础设施建设。
可选事项正反记录核对
-/
def check_78a160f67446_7 : Rule :=
  ⟨"台湾同胞投资企业", .choice, "以特许经营方式参与能源、交通、水利、环境保护、市政公用工程等基础设施建设"⟩
theorem rule_78a160f67446_7 (e : Evidence) :
    (review check_78a160f67446_7 e = present check_78a160f67446_7.mode ↔ eligible check_78a160f67446_7 e ∧
      e.confirms check_78a160f67446_7.conduct = .yes ∧ e.refutes check_78a160f67446_7.conduct = .no) ∧
    (review check_78a160f67446_7 e = absent check_78a160f67446_7.mode ↔ eligible check_78a160f67446_7 e ∧
      e.confirms check_78a160f67446_7.conduct = .no ∧ e.refutes check_78a160f67446_7.conduct = .yes) ∧
    (review check_78a160f67446_7 e = .conflict ↔ eligible check_78a160f67446_7 e ∧
      e.confirms check_78a160f67446_7.conduct = .yes ∧ e.refutes check_78a160f67446_7.conduct = .yes) :=
  outcomes check_78a160f67446_7 e
example : tests check_78a160f67446_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第十六条（节选）　司法鉴定机构终止的，省人民政府司法行政部门应当依法办理《司法鉴定许可证》注销手续，并予以公告。
应为事项正反记录核对
-/
def check_980f8451f170_16 : Rule :=
  ⟨"司法鉴定机构终止的，省人民政府司法行政部门", .duty, "依法办理《司法鉴定许可证》注销手续，并予以公告"⟩
theorem rule_980f8451f170_16 (e : Evidence) :
    (review check_980f8451f170_16 e = present check_980f8451f170_16.mode ↔ eligible check_980f8451f170_16 e ∧
      e.confirms check_980f8451f170_16.conduct = .yes ∧ e.refutes check_980f8451f170_16.conduct = .no) ∧
    (review check_980f8451f170_16 e = absent check_980f8451f170_16.mode ↔ eligible check_980f8451f170_16 e ∧
      e.confirms check_980f8451f170_16.conduct = .no ∧ e.refutes check_980f8451f170_16.conduct = .yes) ∧
    (review check_980f8451f170_16 e = .conflict ↔ eligible check_980f8451f170_16 e ∧
      e.confirms check_980f8451f170_16.conduct = .yes ∧ e.refutes check_980f8451f170_16.conduct = .yes) :=
  outcomes check_980f8451f170_16 e
example : tests check_980f8451f170_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十八条（节选）　人民代表大会有关专门委员会、常务委员会有关工作机构应当自收到审查要求或者审查建议之日起三个月内审查完毕。
应为事项正反记录核对
-/
def check_3e603cd6703c_28 : Rule :=
  ⟨"人民代表大会有关专门委员会、常务委员会有关工作机构", .duty, "自收到审查要求或者审查建议之日起三个月内审查完毕"⟩
theorem rule_3e603cd6703c_28 (e : Evidence) :
    (review check_3e603cd6703c_28 e = present check_3e603cd6703c_28.mode ↔ eligible check_3e603cd6703c_28 e ∧
      e.confirms check_3e603cd6703c_28.conduct = .yes ∧ e.refutes check_3e603cd6703c_28.conduct = .no) ∧
    (review check_3e603cd6703c_28 e = absent check_3e603cd6703c_28.mode ↔ eligible check_3e603cd6703c_28 e ∧
      e.confirms check_3e603cd6703c_28.conduct = .no ∧ e.refutes check_3e603cd6703c_28.conduct = .yes) ∧
    (review check_3e603cd6703c_28 e = .conflict ↔ eligible check_3e603cd6703c_28 e ∧
      e.confirms check_3e603cd6703c_28.conduct = .yes ∧ e.refutes check_3e603cd6703c_28.conduct = .yes) :=
  outcomes check_3e603cd6703c_28 e
example : tests check_3e603cd6703c_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第十条（节选）　房屋征收部门经审查，对房屋征收事项符合法定条件的，应当提出审查意见，报市、县级人民政府。
应为事项正反记录核对
-/
def check_344b89e5164a_10 : Rule :=
  ⟨"房屋征收部门经审查，对房屋征收事项符合法定条件的，", .duty, "提出审查意见，报市、县级人民政府"⟩
theorem rule_344b89e5164a_10 (e : Evidence) :
    (review check_344b89e5164a_10 e = present check_344b89e5164a_10.mode ↔ eligible check_344b89e5164a_10 e ∧
      e.confirms check_344b89e5164a_10.conduct = .yes ∧ e.refutes check_344b89e5164a_10.conduct = .no) ∧
    (review check_344b89e5164a_10 e = absent check_344b89e5164a_10.mode ↔ eligible check_344b89e5164a_10 e ∧
      e.confirms check_344b89e5164a_10.conduct = .no ∧ e.refutes check_344b89e5164a_10.conduct = .yes) ∧
    (review check_344b89e5164a_10 e = .conflict ↔ eligible check_344b89e5164a_10 e ∧
      e.confirms check_344b89e5164a_10.conduct = .yes ∧ e.refutes check_344b89e5164a_10.conduct = .yes) :=
  outcomes check_344b89e5164a_10 e
example : tests check_344b89e5164a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十八条（节选）　征收住宅房屋，房屋征收部门应当向被征收人支付临时安置费。
应为事项正反记录核对
-/
def check_344b89e5164a_28 : Rule :=
  ⟨"征收住宅房屋，房屋征收部门", .duty, "向被征收人支付临时安置费"⟩
theorem rule_344b89e5164a_28 (e : Evidence) :
    (review check_344b89e5164a_28 e = present check_344b89e5164a_28.mode ↔ eligible check_344b89e5164a_28 e ∧
      e.confirms check_344b89e5164a_28.conduct = .yes ∧ e.refutes check_344b89e5164a_28.conduct = .no) ∧
    (review check_344b89e5164a_28 e = absent check_344b89e5164a_28.mode ↔ eligible check_344b89e5164a_28 e ∧
      e.confirms check_344b89e5164a_28.conduct = .no ∧ e.refutes check_344b89e5164a_28.conduct = .yes) ∧
    (review check_344b89e5164a_28 e = .conflict ↔ eligible check_344b89e5164a_28 e ∧
      e.confirms check_344b89e5164a_28.conduct = .yes ∧ e.refutes check_344b89e5164a_28.conduct = .yes) :=
  outcomes check_344b89e5164a_28 e
example : tests check_344b89e5164a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十条（节选）　普及教育应当结合各项工作，进行一般知识性教育。
应为事项正反记录核对
-/
def check_259f87002f4f_10 : Rule :=
  ⟨"普及教育", .duty, "结合各项工作，进行一般知识性教育"⟩
theorem rule_259f87002f4f_10 (e : Evidence) :
    (review check_259f87002f4f_10 e = present check_259f87002f4f_10.mode ↔ eligible check_259f87002f4f_10 e ∧
      e.confirms check_259f87002f4f_10.conduct = .yes ∧ e.refutes check_259f87002f4f_10.conduct = .no) ∧
    (review check_259f87002f4f_10 e = absent check_259f87002f4f_10.mode ↔ eligible check_259f87002f4f_10 e ∧
      e.confirms check_259f87002f4f_10.conduct = .no ∧ e.refutes check_259f87002f4f_10.conduct = .yes) ∧
    (review check_259f87002f4f_10 e = .conflict ↔ eligible check_259f87002f4f_10 e ∧
      e.confirms check_259f87002f4f_10.conduct = .yes ∧ e.refutes check_259f87002f4f_10.conduct = .yes) :=
  outcomes check_259f87002f4f_10 e
example : tests check_259f87002f4f_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十八条（节选）　风险管控、修复活动完成后，需要实施后期管理的，土壤污染责任人应当按照要求实施后期管理。
应为事项正反记录核对
-/
def check_3bab600ae07f_38 : Rule :=
  ⟨"风险管控、修复活动完成后，需要实施后期管理的，土壤污染责任人", .duty, "按照要求实施后期管理"⟩
theorem rule_3bab600ae07f_38 (e : Evidence) :
    (review check_3bab600ae07f_38 e = present check_3bab600ae07f_38.mode ↔ eligible check_3bab600ae07f_38 e ∧
      e.confirms check_3bab600ae07f_38.conduct = .yes ∧ e.refutes check_3bab600ae07f_38.conduct = .no) ∧
    (review check_3bab600ae07f_38 e = absent check_3bab600ae07f_38.mode ↔ eligible check_3bab600ae07f_38 e ∧
      e.confirms check_3bab600ae07f_38.conduct = .no ∧ e.refutes check_3bab600ae07f_38.conduct = .yes) ∧
    (review check_3bab600ae07f_38 e = .conflict ↔ eligible check_3bab600ae07f_38 e ∧
      e.confirms check_3bab600ae07f_38.conduct = .yes ∧ e.refutes check_3bab600ae07f_38.conduct = .yes) :=
  outcomes check_3bab600ae07f_38 e
example : tests check_3bab600ae07f_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十八条（节选）　建设用地风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，编制效果评估报告，报设区的市人民政府生态环境主管部门备案。
应为事项正反记录核对
-/
def check_3bab600ae07f_58 : Rule :=
  ⟨"建设用地风险管控、修复活动完成后，土壤污染责任人", .duty, "另行委托有关单位对风险管控效果、修复效果进行评估，编制效果评估报告，报设区的市人民政府生态环境主管部门备案"⟩
theorem rule_3bab600ae07f_58 (e : Evidence) :
    (review check_3bab600ae07f_58 e = present check_3bab600ae07f_58.mode ↔ eligible check_3bab600ae07f_58 e ∧
      e.confirms check_3bab600ae07f_58.conduct = .yes ∧ e.refutes check_3bab600ae07f_58.conduct = .no) ∧
    (review check_3bab600ae07f_58 e = absent check_3bab600ae07f_58.mode ↔ eligible check_3bab600ae07f_58 e ∧
      e.confirms check_3bab600ae07f_58.conduct = .no ∧ e.refutes check_3bab600ae07f_58.conduct = .yes) ∧
    (review check_3bab600ae07f_58 e = .conflict ↔ eligible check_3bab600ae07f_58 e ∧
      e.confirms check_3bab600ae07f_58.conduct = .yes ∧ e.refutes check_3bab600ae07f_58.conduct = .yes) :=
  outcomes check_3bab600ae07f_58 e
example : tests check_3bab600ae07f_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第七条（节选）　以县级以上行政区划冠名的地方志、地方综合年鉴、综合地情文献，由同级人民政府史志工作机构按照规划组织编纂，其他组织和个人不得编纂出版。
禁止事项正反记录核对
-/
def check_c0ce3d3cc229_7 : Rule :=
  ⟨"以县级以上行政区划冠名的地方志、地方综合年鉴、综合地情文献，由同级人民政府史志工作机构按照规划组织编纂，其他组织和个人", .ban, "编纂出版"⟩
theorem rule_c0ce3d3cc229_7 (e : Evidence) :
    (review check_c0ce3d3cc229_7 e = present check_c0ce3d3cc229_7.mode ↔ eligible check_c0ce3d3cc229_7 e ∧
      e.confirms check_c0ce3d3cc229_7.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_7.conduct = .no) ∧
    (review check_c0ce3d3cc229_7 e = absent check_c0ce3d3cc229_7.mode ↔ eligible check_c0ce3d3cc229_7 e ∧
      e.confirms check_c0ce3d3cc229_7.conduct = .no ∧ e.refutes check_c0ce3d3cc229_7.conduct = .yes) ∧
    (review check_c0ce3d3cc229_7 e = .conflict ↔ eligible check_c0ce3d3cc229_7 e ∧
      e.confirms check_c0ce3d3cc229_7.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_7.conduct = .yes) :=
  outcomes check_c0ce3d3cc229_7 e
example : tests check_c0ce3d3cc229_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十六条（节选）　承担地方史志编纂任务的部门和行业组织，可以根据地方史志工作规划对其管理单位的地方史志编写工作进行督导。
可选事项正反记录核对
-/
def check_c0ce3d3cc229_16 : Rule :=
  ⟨"承担地方史志编纂任务的部门和行业组织，", .choice, "根据地方史志工作规划对其管理单位的地方史志编写工作进行督导"⟩
theorem rule_c0ce3d3cc229_16 (e : Evidence) :
    (review check_c0ce3d3cc229_16 e = present check_c0ce3d3cc229_16.mode ↔ eligible check_c0ce3d3cc229_16 e ∧
      e.confirms check_c0ce3d3cc229_16.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_16.conduct = .no) ∧
    (review check_c0ce3d3cc229_16 e = absent check_c0ce3d3cc229_16.mode ↔ eligible check_c0ce3d3cc229_16 e ∧
      e.confirms check_c0ce3d3cc229_16.conduct = .no ∧ e.refutes check_c0ce3d3cc229_16.conduct = .yes) ∧
    (review check_c0ce3d3cc229_16 e = .conflict ↔ eligible check_c0ce3d3cc229_16 e ∧
      e.confirms check_c0ce3d3cc229_16.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_16.conduct = .yes) :=
  outcomes check_c0ce3d3cc229_16 e
example : tests check_c0ce3d3cc229_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十八条（节选）　单位和个人可以免费利用地情文献库和地情文献网站查阅、摘抄地方史志文献。
可选事项正反记录核对
-/
def check_c0ce3d3cc229_18 : Rule :=
  ⟨"单位和个人", .choice, "免费利用地情文献库和地情文献网站查阅、摘抄地方史志文献"⟩
theorem rule_c0ce3d3cc229_18 (e : Evidence) :
    (review check_c0ce3d3cc229_18 e = present check_c0ce3d3cc229_18.mode ↔ eligible check_c0ce3d3cc229_18 e ∧
      e.confirms check_c0ce3d3cc229_18.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_18.conduct = .no) ∧
    (review check_c0ce3d3cc229_18 e = absent check_c0ce3d3cc229_18.mode ↔ eligible check_c0ce3d3cc229_18 e ∧
      e.confirms check_c0ce3d3cc229_18.conduct = .no ∧ e.refutes check_c0ce3d3cc229_18.conduct = .yes) ∧
    (review check_c0ce3d3cc229_18 e = .conflict ↔ eligible check_c0ce3d3cc229_18 e ∧
      e.confirms check_c0ce3d3cc229_18.conduct = .yes ∧ e.refutes check_c0ce3d3cc229_18.conduct = .yes) :=
  outcomes check_c0ce3d3cc229_18 e
example : tests check_c0ce3d3cc229_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本省经济发展和社会建设提供法治保障。
应为事项正反记录核对
-/
def check_0a3ad8d73c99_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本省经济发展和社会建设提供法治保障"⟩
theorem rule_0a3ad8d73c99_4 (e : Evidence) :
    (review check_0a3ad8d73c99_4 e = present check_0a3ad8d73c99_4.mode ↔ eligible check_0a3ad8d73c99_4 e ∧
      e.confirms check_0a3ad8d73c99_4.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_4.conduct = .no) ∧
    (review check_0a3ad8d73c99_4 e = absent check_0a3ad8d73c99_4.mode ↔ eligible check_0a3ad8d73c99_4 e ∧
      e.confirms check_0a3ad8d73c99_4.conduct = .no ∧ e.refutes check_0a3ad8d73c99_4.conduct = .yes) ∧
    (review check_0a3ad8d73c99_4 e = .conflict ↔ eligible check_0a3ad8d73c99_4 e ∧
      e.confirms check_0a3ad8d73c99_4.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_4.conduct = .yes) :=
  outcomes check_0a3ad8d73c99_4 e
example : tests check_0a3ad8d73c99_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第九条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_0a3ad8d73c99_9 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_0a3ad8d73c99_9 (e : Evidence) :
    (review check_0a3ad8d73c99_9 e = present check_0a3ad8d73c99_9.mode ↔ eligible check_0a3ad8d73c99_9 e ∧
      e.confirms check_0a3ad8d73c99_9.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_9.conduct = .no) ∧
    (review check_0a3ad8d73c99_9 e = absent check_0a3ad8d73c99_9.mode ↔ eligible check_0a3ad8d73c99_9 e ∧
      e.confirms check_0a3ad8d73c99_9.conduct = .no ∧ e.refutes check_0a3ad8d73c99_9.conduct = .yes) ∧
    (review check_0a3ad8d73c99_9 e = .conflict ↔ eligible check_0a3ad8d73c99_9 e ∧
      e.confirms check_0a3ad8d73c99_9.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_9.conduct = .yes) :=
  outcomes check_0a3ad8d73c99_9 e
example : tests check_0a3ad8d73c99_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_0a3ad8d73c99_86 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_0a3ad8d73c99_86 (e : Evidence) :
    (review check_0a3ad8d73c99_86 e = present check_0a3ad8d73c99_86.mode ↔ eligible check_0a3ad8d73c99_86 e ∧
      e.confirms check_0a3ad8d73c99_86.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_86.conduct = .no) ∧
    (review check_0a3ad8d73c99_86 e = absent check_0a3ad8d73c99_86.mode ↔ eligible check_0a3ad8d73c99_86 e ∧
      e.confirms check_0a3ad8d73c99_86.conduct = .no ∧ e.refutes check_0a3ad8d73c99_86.conduct = .yes) ∧
    (review check_0a3ad8d73c99_86 e = .conflict ↔ eligible check_0a3ad8d73c99_86 e ∧
      e.confirms check_0a3ad8d73c99_86.conduct = .yes ∧ e.refutes check_0a3ad8d73c99_86.conduct = .yes) :=
  outcomes check_0a3ad8d73c99_86 e
example : tests check_0a3ad8d73c99_86 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十四条（节选）　建设单位和个人应当在竣工验收后六个月内，向城市、县城乡规划主管部门报送有关竣工验收资料。
应为事项正反记录核对
-/
def check_7633544400d9_54 : Rule :=
  ⟨"建设单位和个人", .duty, "在竣工验收后六个月内，向城市、县城乡规划主管部门报送有关竣工验收资料"⟩
theorem rule_7633544400d9_54 (e : Evidence) :
    (review check_7633544400d9_54 e = present check_7633544400d9_54.mode ↔ eligible check_7633544400d9_54 e ∧
      e.confirms check_7633544400d9_54.conduct = .yes ∧ e.refutes check_7633544400d9_54.conduct = .no) ∧
    (review check_7633544400d9_54 e = absent check_7633544400d9_54.mode ↔ eligible check_7633544400d9_54 e ∧
      e.confirms check_7633544400d9_54.conduct = .no ∧ e.refutes check_7633544400d9_54.conduct = .yes) ∧
    (review check_7633544400d9_54 e = .conflict ↔ eligible check_7633544400d9_54 e ∧
      e.confirms check_7633544400d9_54.conduct = .yes ∧ e.refutes check_7633544400d9_54.conduct = .yes) :=
  outcomes check_7633544400d9_54 e
example : tests check_7633544400d9_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十五条（节选）　城市建设管理执法人员，应当熟知有关城市建设法律、法规和规章，严格、规范、公正、文明执法。
应为事项正反记录核对
-/
def check_64e2ab4459f9_35 : Rule :=
  ⟨"城市建设管理执法人员，", .duty, "熟知有关城市建设法律、法规和规章，严格、规范、公正、文明执法"⟩
theorem rule_64e2ab4459f9_35 (e : Evidence) :
    (review check_64e2ab4459f9_35 e = present check_64e2ab4459f9_35.mode ↔ eligible check_64e2ab4459f9_35 e ∧
      e.confirms check_64e2ab4459f9_35.conduct = .yes ∧ e.refutes check_64e2ab4459f9_35.conduct = .no) ∧
    (review check_64e2ab4459f9_35 e = absent check_64e2ab4459f9_35.mode ↔ eligible check_64e2ab4459f9_35 e ∧
      e.confirms check_64e2ab4459f9_35.conduct = .no ∧ e.refutes check_64e2ab4459f9_35.conduct = .yes) ∧
    (review check_64e2ab4459f9_35 e = .conflict ↔ eligible check_64e2ab4459f9_35 e ∧
      e.confirms check_64e2ab4459f9_35.conduct = .yes ∧ e.refutes check_64e2ab4459f9_35.conduct = .yes) :=
  outcomes check_64e2ab4459f9_35 e
example : tests check_64e2ab4459f9_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十一条（节选）　接受申请的人民法院应当依法执行。
应为事项正反记录核对
-/
def check_9c7edd3960be_41 : Rule :=
  ⟨"接受申请的人民法院", .duty, "依法执行"⟩
theorem rule_9c7edd3960be_41 (e : Evidence) :
    (review check_9c7edd3960be_41 e = present check_9c7edd3960be_41.mode ↔ eligible check_9c7edd3960be_41 e ∧
      e.confirms check_9c7edd3960be_41.conduct = .yes ∧ e.refutes check_9c7edd3960be_41.conduct = .no) ∧
    (review check_9c7edd3960be_41 e = absent check_9c7edd3960be_41.mode ↔ eligible check_9c7edd3960be_41 e ∧
      e.confirms check_9c7edd3960be_41.conduct = .no ∧ e.refutes check_9c7edd3960be_41.conduct = .yes) ∧
    (review check_9c7edd3960be_41 e = .conflict ↔ eligible check_9c7edd3960be_41 e ∧
      e.confirms check_9c7edd3960be_41.conduct = .yes ∧ e.refutes check_9c7edd3960be_41.conduct = .yes) :=
  outcomes check_9c7edd3960be_41 e
example : tests check_9c7edd3960be_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十二条（节选）　对符合法律规定的调解协议，当事人可以依法共同向人民法院申请确认其法律效力。
可选事项正反记录核对
-/
def check_9c7edd3960be_42 : Rule :=
  ⟨"对符合法律规定的调解协议，当事人", .choice, "依法共同向人民法院申请确认其法律效力"⟩
theorem rule_9c7edd3960be_42 (e : Evidence) :
    (review check_9c7edd3960be_42 e = present check_9c7edd3960be_42.mode ↔ eligible check_9c7edd3960be_42 e ∧
      e.confirms check_9c7edd3960be_42.conduct = .yes ∧ e.refutes check_9c7edd3960be_42.conduct = .no) ∧
    (review check_9c7edd3960be_42 e = absent check_9c7edd3960be_42.mode ↔ eligible check_9c7edd3960be_42 e ∧
      e.confirms check_9c7edd3960be_42.conduct = .no ∧ e.refutes check_9c7edd3960be_42.conduct = .yes) ∧
    (review check_9c7edd3960be_42 e = .conflict ↔ eligible check_9c7edd3960be_42 e ∧
      e.confirms check_9c7edd3960be_42.conduct = .yes ∧ e.refutes check_9c7edd3960be_42.conduct = .yes) :=
  outcomes check_9c7edd3960be_42 e
example : tests check_9c7edd3960be_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第十五条（节选）　县级以上人民政府大数据工作主管部门应当按照国家和省有关数据管理、使用、收益等规定，依法统筹管理本行政区域内数据资源。
应为事项正反记录核对
-/
def check_039a7bf182e0_15 : Rule :=
  ⟨"县级以上人民政府大数据工作主管部门", .duty, "按照国家和省有关数据管理、使用、收益等规定，依法统筹管理本行政区域内数据资源"⟩
theorem rule_039a7bf182e0_15 (e : Evidence) :
    (review check_039a7bf182e0_15 e = present check_039a7bf182e0_15.mode ↔ eligible check_039a7bf182e0_15 e ∧
      e.confirms check_039a7bf182e0_15.conduct = .yes ∧ e.refutes check_039a7bf182e0_15.conduct = .no) ∧
    (review check_039a7bf182e0_15 e = absent check_039a7bf182e0_15.mode ↔ eligible check_039a7bf182e0_15 e ∧
      e.confirms check_039a7bf182e0_15.conduct = .no ∧ e.refutes check_039a7bf182e0_15.conduct = .yes) ∧
    (review check_039a7bf182e0_15 e = .conflict ↔ eligible check_039a7bf182e0_15 e ∧
      e.confirms check_039a7bf182e0_15.conduct = .yes ∧ e.refutes check_039a7bf182e0_15.conduct = .yes) :=
  outcomes check_039a7bf182e0_15 e
example : tests check_039a7bf182e0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第二十一条（节选）　公共数据提供单位应当注明数据共享的条件和方式，并通过省一体化大数据平台共享。
应为事项正反记录核对
-/
def check_039a7bf182e0_21 : Rule :=
  ⟨"公共数据提供单位", .duty, "注明数据共享的条件和方式，并通过省一体化大数据平台共享"⟩
theorem rule_039a7bf182e0_21 (e : Evidence) :
    (review check_039a7bf182e0_21 e = present check_039a7bf182e0_21.mode ↔ eligible check_039a7bf182e0_21 e ∧
      e.confirms check_039a7bf182e0_21.conduct = .yes ∧ e.refutes check_039a7bf182e0_21.conduct = .no) ∧
    (review check_039a7bf182e0_21 e = absent check_039a7bf182e0_21.mode ↔ eligible check_039a7bf182e0_21 e ∧
      e.confirms check_039a7bf182e0_21.conduct = .no ∧ e.refutes check_039a7bf182e0_21.conduct = .yes) ∧
    (review check_039a7bf182e0_21 e = .conflict ↔ eligible check_039a7bf182e0_21 e ∧
      e.confirms check_039a7bf182e0_21.conduct = .yes ∧ e.refutes check_039a7bf182e0_21.conduct = .yes) :=
  outcomes check_039a7bf182e0_21 e
example : tests check_039a7bf182e0_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第十二条（节选）　省人民政府工业和信息化部门应当会同有关部门，定期制定、调整严重污染大气环境的生产工艺、设备和产品淘汰名录，报省人民政府批准后公布实施。
应为事项正反记录核对
-/
def check_3a96df763123_12 : Rule :=
  ⟨"省人民政府工业和信息化部门", .duty, "会同有关部门，定期制定、调整严重污染大气环境的生产工艺、设备和产品淘汰名录，报省人民政府批准后公布实施"⟩
theorem rule_3a96df763123_12 (e : Evidence) :
    (review check_3a96df763123_12 e = present check_3a96df763123_12.mode ↔ eligible check_3a96df763123_12 e ∧
      e.confirms check_3a96df763123_12.conduct = .yes ∧ e.refutes check_3a96df763123_12.conduct = .no) ∧
    (review check_3a96df763123_12 e = absent check_3a96df763123_12.mode ↔ eligible check_3a96df763123_12 e ∧
      e.confirms check_3a96df763123_12.conduct = .no ∧ e.refutes check_3a96df763123_12.conduct = .yes) ∧
    (review check_3a96df763123_12 e = .conflict ↔ eligible check_3a96df763123_12 e ∧
      e.confirms check_3a96df763123_12.conduct = .yes ∧ e.refutes check_3a96df763123_12.conduct = .yes) :=
  outcomes check_3a96df763123_12 e
example : tests check_3a96df763123_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十五条（节选）　儿童父母、其他监护人应当树立正确教育观念，学习科学教育方法，创造有利于儿童身心健康成长的家庭教育环境，合理控制儿童使用电子产品时间，配合、支持幼儿园开展家园共育活动。
应为事项正反记录核对
-/
def check_1aa457435d95_45 : Rule :=
  ⟨"儿童父母、其他监护人", .duty, "树立正确教育观念，学习科学教育方法，创造有利于儿童身心健康成长的家庭教育环境，合理控制儿童使用电子产品时间，配合、支持幼儿园开展家园共育活动"⟩
theorem rule_1aa457435d95_45 (e : Evidence) :
    (review check_1aa457435d95_45 e = present check_1aa457435d95_45.mode ↔ eligible check_1aa457435d95_45 e ∧
      e.confirms check_1aa457435d95_45.conduct = .yes ∧ e.refutes check_1aa457435d95_45.conduct = .no) ∧
    (review check_1aa457435d95_45 e = absent check_1aa457435d95_45.mode ↔ eligible check_1aa457435d95_45 e ∧
      e.confirms check_1aa457435d95_45.conduct = .no ∧ e.refutes check_1aa457435d95_45.conduct = .yes) ∧
    (review check_1aa457435d95_45 e = .conflict ↔ eligible check_1aa457435d95_45 e ∧
      e.confirms check_1aa457435d95_45.conduct = .yes ∧ e.refutes check_1aa457435d95_45.conduct = .yes) :=
  outcomes check_1aa457435d95_45 e
example : tests check_1aa457435d95_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十五条（节选）　为未成年学生提供互联网上网服务的学校应当在上网设施上安装未成年人上网保护软件，防范其接触违法或者不良信息。
应为事项正反记录核对
-/
def check_a9a199b748f7_35 : Rule :=
  ⟨"为未成年学生提供互联网上网服务的学校", .duty, "在上网设施上安装未成年人上网保护软件，防范其接触违法或者不良信息"⟩
theorem rule_a9a199b748f7_35 (e : Evidence) :
    (review check_a9a199b748f7_35 e = present check_a9a199b748f7_35.mode ↔ eligible check_a9a199b748f7_35 e ∧
      e.confirms check_a9a199b748f7_35.conduct = .yes ∧ e.refutes check_a9a199b748f7_35.conduct = .no) ∧
    (review check_a9a199b748f7_35 e = absent check_a9a199b748f7_35.mode ↔ eligible check_a9a199b748f7_35 e ∧
      e.confirms check_a9a199b748f7_35.conduct = .no ∧ e.refutes check_a9a199b748f7_35.conduct = .yes) ∧
    (review check_a9a199b748f7_35 e = .conflict ↔ eligible check_a9a199b748f7_35 e ∧
      e.confirms check_a9a199b748f7_35.conduct = .yes ∧ e.refutes check_a9a199b748f7_35.conduct = .yes) :=
  outcomes check_a9a199b748f7_35 e
example : tests check_a9a199b748f7_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第三条（节选）　学生体质健康促进工作应当坚持以学生为本，以学校为依托，遵循政府主导、部门协作、家庭支持、社会参与的原则。
应为事项正反记录核对
-/
def check_a63d5fe1ef8c_3 : Rule :=
  ⟨"学生体质健康促进工作", .duty, "坚持以学生为本，以学校为依托，遵循政府主导、部门协作、家庭支持、社会参与的原则"⟩
theorem rule_a63d5fe1ef8c_3 (e : Evidence) :
    (review check_a63d5fe1ef8c_3 e = present check_a63d5fe1ef8c_3.mode ↔ eligible check_a63d5fe1ef8c_3 e ∧
      e.confirms check_a63d5fe1ef8c_3.conduct = .yes ∧ e.refutes check_a63d5fe1ef8c_3.conduct = .no) ∧
    (review check_a63d5fe1ef8c_3 e = absent check_a63d5fe1ef8c_3.mode ↔ eligible check_a63d5fe1ef8c_3 e ∧
      e.confirms check_a63d5fe1ef8c_3.conduct = .no ∧ e.refutes check_a63d5fe1ef8c_3.conduct = .yes) ∧
    (review check_a63d5fe1ef8c_3 e = .conflict ↔ eligible check_a63d5fe1ef8c_3 e ∧
      e.confirms check_a63d5fe1ef8c_3.conduct = .yes ∧ e.refutes check_a63d5fe1ef8c_3.conduct = .yes) :=
  outcomes check_a63d5fe1ef8c_3 e
example : tests check_a63d5fe1ef8c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二条（节选）　凡在本省行政区域内从事产品生产、销售活动的单位和个人，必须遵守本办法。
应为事项正反记录核对
-/
def check_cc2341f87d88_2 : Rule :=
  ⟨"凡在本省行政区域内从事产品生产、销售活动的单位和个人，", .duty, "遵守本办法"⟩
theorem rule_cc2341f87d88_2 (e : Evidence) :
    (review check_cc2341f87d88_2 e = present check_cc2341f87d88_2.mode ↔ eligible check_cc2341f87d88_2 e ∧
      e.confirms check_cc2341f87d88_2.conduct = .yes ∧ e.refutes check_cc2341f87d88_2.conduct = .no) ∧
    (review check_cc2341f87d88_2 e = absent check_cc2341f87d88_2.mode ↔ eligible check_cc2341f87d88_2 e ∧
      e.confirms check_cc2341f87d88_2.conduct = .no ∧ e.refutes check_cc2341f87d88_2.conduct = .yes) ∧
    (review check_cc2341f87d88_2 e = .conflict ↔ eligible check_cc2341f87d88_2 e ∧
      e.confirms check_cc2341f87d88_2.conduct = .yes ∧ e.refutes check_cc2341f87d88_2.conduct = .yes) :=
  outcomes check_cc2341f87d88_2 e
example : tests check_cc2341f87d88_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十三条（节选）　销售者应当建立并严格执行进货检查验收制度，对进货质量、标识、包装进行检查。
应为事项正反记录核对
-/
def check_cc2341f87d88_23 : Rule :=
  ⟨"销售者", .duty, "建立并严格执行进货检查验收制度，对进货质量、标识、包装进行检查"⟩
theorem rule_cc2341f87d88_23 (e : Evidence) :
    (review check_cc2341f87d88_23 e = present check_cc2341f87d88_23.mode ↔ eligible check_cc2341f87d88_23 e ∧
      e.confirms check_cc2341f87d88_23.conduct = .yes ∧ e.refutes check_cc2341f87d88_23.conduct = .no) ∧
    (review check_cc2341f87d88_23 e = absent check_cc2341f87d88_23.mode ↔ eligible check_cc2341f87d88_23 e ∧
      e.confirms check_cc2341f87d88_23.conduct = .no ∧ e.refutes check_cc2341f87d88_23.conduct = .yes) ∧
    (review check_cc2341f87d88_23 e = .conflict ↔ eligible check_cc2341f87d88_23 e ∧
      e.confirms check_cc2341f87d88_23.conduct = .yes ∧ e.refutes check_cc2341f87d88_23.conduct = .yes) :=
  outcomes check_cc2341f87d88_23 e
example : tests check_cc2341f87d88_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十四条（节选）　进口产品的销售者，应当对销售的进口产品承担质量责任。
应为事项正反记录核对
-/
def check_cc2341f87d88_24 : Rule :=
  ⟨"进口产品的销售者，", .duty, "对销售的进口产品承担质量责任"⟩
theorem rule_cc2341f87d88_24 (e : Evidence) :
    (review check_cc2341f87d88_24 e = present check_cc2341f87d88_24.mode ↔ eligible check_cc2341f87d88_24 e ∧
      e.confirms check_cc2341f87d88_24.conduct = .yes ∧ e.refutes check_cc2341f87d88_24.conduct = .no) ∧
    (review check_cc2341f87d88_24 e = absent check_cc2341f87d88_24.mode ↔ eligible check_cc2341f87d88_24 e ∧
      e.confirms check_cc2341f87d88_24.conduct = .no ∧ e.refutes check_cc2341f87d88_24.conduct = .yes) ∧
    (review check_cc2341f87d88_24 e = .conflict ↔ eligible check_cc2341f87d88_24 e ∧
      e.confirms check_cc2341f87d88_24.conduct = .yes ∧ e.refutes check_cc2341f87d88_24.conduct = .yes) :=
  outcomes check_cc2341f87d88_24 e
example : tests check_cc2341f87d88_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十六条（节选）　国家、省对产品的质量保证期限未作统一规定的，生产者、销售者应当根据产品特性明示质量保证期限。
应为事项正反记录核对
-/
def check_cc2341f87d88_26 : Rule :=
  ⟨"国家、省对产品的质量保证期限未作统一规定的，生产者、销售者", .duty, "根据产品特性明示质量保证期限"⟩
theorem rule_cc2341f87d88_26 (e : Evidence) :
    (review check_cc2341f87d88_26 e = present check_cc2341f87d88_26.mode ↔ eligible check_cc2341f87d88_26 e ∧
      e.confirms check_cc2341f87d88_26.conduct = .yes ∧ e.refutes check_cc2341f87d88_26.conduct = .no) ∧
    (review check_cc2341f87d88_26 e = absent check_cc2341f87d88_26.mode ↔ eligible check_cc2341f87d88_26 e ∧
      e.confirms check_cc2341f87d88_26.conduct = .no ∧ e.refutes check_cc2341f87d88_26.conduct = .yes) ∧
    (review check_cc2341f87d88_26 e = .conflict ↔ eligible check_cc2341f87d88_26 e ∧
      e.confirms check_cc2341f87d88_26.conduct = .yes ∧ e.refutes check_cc2341f87d88_26.conduct = .yes) :=
  outcomes check_cc2341f87d88_26 e
example : tests check_cc2341f87d88_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十八条（节选）　被约见的有关国家机关负责人或者由他委托的负责人员应当听取代表的建议、批评和意见。
应为事项正反记录核对
-/
def check_23bea56af515_28 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由他委托的负责人员", .duty, "听取代表的建议、批评和意见"⟩
theorem rule_23bea56af515_28 (e : Evidence) :
    (review check_23bea56af515_28 e = present check_23bea56af515_28.mode ↔ eligible check_23bea56af515_28 e ∧
      e.confirms check_23bea56af515_28.conduct = .yes ∧ e.refutes check_23bea56af515_28.conduct = .no) ∧
    (review check_23bea56af515_28 e = absent check_23bea56af515_28.mode ↔ eligible check_23bea56af515_28 e ∧
      e.confirms check_23bea56af515_28.conduct = .no ∧ e.refutes check_23bea56af515_28.conduct = .yes) ∧
    (review check_23bea56af515_28 e = .conflict ↔ eligible check_23bea56af515_28 e ∧
      e.confirms check_23bea56af515_28.conduct = .yes ∧ e.refutes check_23bea56af515_28.conduct = .yes) :=
  outcomes check_23bea56af515_28 e
example : tests check_23bea56af515_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十条（节选）　为了便于代表执行代表职务，地方各级人民代表大会应当为本级人民代表大会代表制发代表证。
应为事项正反记录核对
-/
def check_23bea56af515_50 : Rule :=
  ⟨"为了便于代表执行代表职务，地方各级人民代表大会", .duty, "为本级人民代表大会代表制发代表证"⟩
theorem rule_23bea56af515_50 (e : Evidence) :
    (review check_23bea56af515_50 e = present check_23bea56af515_50.mode ↔ eligible check_23bea56af515_50 e ∧
      e.confirms check_23bea56af515_50.conduct = .yes ∧ e.refutes check_23bea56af515_50.conduct = .no) ∧
    (review check_23bea56af515_50 e = absent check_23bea56af515_50.mode ↔ eligible check_23bea56af515_50 e ∧
      e.confirms check_23bea56af515_50.conduct = .no ∧ e.refutes check_23bea56af515_50.conduct = .yes) ∧
    (review check_23bea56af515_50 e = .conflict ↔ eligible check_23bea56af515_50 e ∧
      e.confirms check_23bea56af515_50.conduct = .yes ∧ e.refutes check_23bea56af515_50.conduct = .yes) :=
  outcomes check_23bea56af515_50 e
example : tests check_23bea56af515_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第十一条（节选）　承包期内，进城落户的土地承包方的土地承包经营权受法律保护，任何组织或者个人不得以退出土地承包经营权作为农户进城落户的条件。
禁止事项正反记录核对
-/
def check_8d42223c7d3d_11 : Rule :=
  ⟨"承包期内，进城落户的土地承包方的土地承包经营权受法律保护，任何组织或者个人", .ban, "以退出土地承包经营权作为农户进城落户的条件"⟩
theorem rule_8d42223c7d3d_11 (e : Evidence) :
    (review check_8d42223c7d3d_11 e = present check_8d42223c7d3d_11.mode ↔ eligible check_8d42223c7d3d_11 e ∧
      e.confirms check_8d42223c7d3d_11.conduct = .yes ∧ e.refutes check_8d42223c7d3d_11.conduct = .no) ∧
    (review check_8d42223c7d3d_11 e = absent check_8d42223c7d3d_11.mode ↔ eligible check_8d42223c7d3d_11 e ∧
      e.confirms check_8d42223c7d3d_11.conduct = .no ∧ e.refutes check_8d42223c7d3d_11.conduct = .yes) ∧
    (review check_8d42223c7d3d_11 e = .conflict ↔ eligible check_8d42223c7d3d_11 e ∧
      e.confirms check_8d42223c7d3d_11.conduct = .yes ∧ e.refutes check_8d42223c7d3d_11.conduct = .yes) :=
  outcomes check_8d42223c7d3d_11 e
example : tests check_8d42223c7d3d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十条（节选）　土地开发必须在土地利用总体规划确定的土地开垦区内，按照批准的开发方案和期限进行。
应为事项正反记录核对
-/
def check_feb9c044a4c4_20 : Rule :=
  ⟨"土地开发", .duty, "在土地利用总体规划确定的土地开垦区内，按照批准的开发方案和期限进行"⟩
theorem rule_feb9c044a4c4_20 (e : Evidence) :
    (review check_feb9c044a4c4_20 e = present check_feb9c044a4c4_20.mode ↔ eligible check_feb9c044a4c4_20 e ∧
      e.confirms check_feb9c044a4c4_20.conduct = .yes ∧ e.refutes check_feb9c044a4c4_20.conduct = .no) ∧
    (review check_feb9c044a4c4_20 e = absent check_feb9c044a4c4_20.mode ↔ eligible check_feb9c044a4c4_20 e ∧
      e.confirms check_feb9c044a4c4_20.conduct = .no ∧ e.refutes check_feb9c044a4c4_20.conduct = .yes) ∧
    (review check_feb9c044a4c4_20 e = .conflict ↔ eligible check_feb9c044a4c4_20 e ∧
      e.confirms check_feb9c044a4c4_20.conduct = .yes ∧ e.refutes check_feb9c044a4c4_20.conduct = .yes) :=
  outcomes check_feb9c044a4c4_20 e
example : tests check_feb9c044a4c4_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十九条（节选）　临时使用农用地的建设单位，应当自临时用地期满之日起一年内恢复原貌。
应为事项正反记录核对
-/
def check_feb9c044a4c4_39 : Rule :=
  ⟨"临时使用农用地的建设单位，", .duty, "自临时用地期满之日起一年内恢复原貌"⟩
theorem rule_feb9c044a4c4_39 (e : Evidence) :
    (review check_feb9c044a4c4_39 e = present check_feb9c044a4c4_39.mode ↔ eligible check_feb9c044a4c4_39 e ∧
      e.confirms check_feb9c044a4c4_39.conduct = .yes ∧ e.refutes check_feb9c044a4c4_39.conduct = .no) ∧
    (review check_feb9c044a4c4_39 e = absent check_feb9c044a4c4_39.mode ↔ eligible check_feb9c044a4c4_39 e ∧
      e.confirms check_feb9c044a4c4_39.conduct = .no ∧ e.refutes check_feb9c044a4c4_39.conduct = .yes) ∧
    (review check_feb9c044a4c4_39 e = .conflict ↔ eligible check_feb9c044a4c4_39 e ∧
      e.confirms check_feb9c044a4c4_39.conduct = .yes ∧ e.refutes check_feb9c044a4c4_39.conduct = .yes) :=
  outcomes check_feb9c044a4c4_39 e
example : tests check_feb9c044a4c4_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十七条（节选）　职工二百人以上的企业、事业单位、社会组织的工会，可以设专职的工会主席、副主席或者委员。
可选事项正反记录核对
-/
def check_b99f33e7e036_17 : Rule :=
  ⟨"职工二百人以上的企业、事业单位、社会组织的工会，", .choice, "设专职的工会主席、副主席或者委员"⟩
theorem rule_b99f33e7e036_17 (e : Evidence) :
    (review check_b99f33e7e036_17 e = present check_b99f33e7e036_17.mode ↔ eligible check_b99f33e7e036_17 e ∧
      e.confirms check_b99f33e7e036_17.conduct = .yes ∧ e.refutes check_b99f33e7e036_17.conduct = .no) ∧
    (review check_b99f33e7e036_17 e = absent check_b99f33e7e036_17.mode ↔ eligible check_b99f33e7e036_17 e ∧
      e.confirms check_b99f33e7e036_17.conduct = .no ∧ e.refutes check_b99f33e7e036_17.conduct = .yes) ∧
    (review check_b99f33e7e036_17 e = .conflict ↔ eligible check_b99f33e7e036_17 e ∧
      e.confirms check_b99f33e7e036_17.conduct = .yes ∧ e.refutes check_b99f33e7e036_17.conduct = .yes) :=
  outcomes check_b99f33e7e036_17 e
example : tests check_b99f33e7e036_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十一条（节选）　教育行政部门应当为参加考试的残疾考生提供合理便利，对符合条件的考生适当延长考试时间。
应为事项正反记录核对
-/
def check_e6aa27b1e2a6_31 : Rule :=
  ⟨"教育行政部门", .duty, "为参加考试的残疾考生提供合理便利，对符合条件的考生适当延长考试时间"⟩
theorem rule_e6aa27b1e2a6_31 (e : Evidence) :
    (review check_e6aa27b1e2a6_31 e = present check_e6aa27b1e2a6_31.mode ↔ eligible check_e6aa27b1e2a6_31 e ∧
      e.confirms check_e6aa27b1e2a6_31.conduct = .yes ∧ e.refutes check_e6aa27b1e2a6_31.conduct = .no) ∧
    (review check_e6aa27b1e2a6_31 e = absent check_e6aa27b1e2a6_31.mode ↔ eligible check_e6aa27b1e2a6_31 e ∧
      e.confirms check_e6aa27b1e2a6_31.conduct = .no ∧ e.refutes check_e6aa27b1e2a6_31.conduct = .yes) ∧
    (review check_e6aa27b1e2a6_31 e = .conflict ↔ eligible check_e6aa27b1e2a6_31 e ∧
      e.confirms check_e6aa27b1e2a6_31.conduct = .yes ∧ e.refutes check_e6aa27b1e2a6_31.conduct = .yes) :=
  outcomes check_e6aa27b1e2a6_31 e
example : tests check_e6aa27b1e2a6_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十九条（节选）　县级以上人民政府有关部门设立的公共就业服务机构，应当开辟残疾人就业专门窗口，积极向用人单位推荐残疾人就业，免收相关费用。
应为事项正反记录核对
-/
def check_e6aa27b1e2a6_39 : Rule :=
  ⟨"县级以上人民政府有关部门设立的公共就业服务机构，", .duty, "开辟残疾人就业专门窗口，积极向用人单位推荐残疾人就业，免收相关费用"⟩
theorem rule_e6aa27b1e2a6_39 (e : Evidence) :
    (review check_e6aa27b1e2a6_39 e = present check_e6aa27b1e2a6_39.mode ↔ eligible check_e6aa27b1e2a6_39 e ∧
      e.confirms check_e6aa27b1e2a6_39.conduct = .yes ∧ e.refutes check_e6aa27b1e2a6_39.conduct = .no) ∧
    (review check_e6aa27b1e2a6_39 e = absent check_e6aa27b1e2a6_39.mode ↔ eligible check_e6aa27b1e2a6_39 e ∧
      e.confirms check_e6aa27b1e2a6_39.conduct = .no ∧ e.refutes check_e6aa27b1e2a6_39.conduct = .yes) ∧
    (review check_e6aa27b1e2a6_39 e = .conflict ↔ eligible check_e6aa27b1e2a6_39 e ∧
      e.confirms check_e6aa27b1e2a6_39.conduct = .yes ∧ e.refutes check_e6aa27b1e2a6_39.conduct = .yes) :=
  outcomes check_e6aa27b1e2a6_39 e
example : tests check_e6aa27b1e2a6_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十七条（节选）　从事捕捞生产的单位和个人，应当交纳渔业资源增殖保护费，渔业资源增殖保护费专门用于渔业资源的增殖和保护。
应为事项正反记录核对
-/
def check_18009cbf8e22_27 : Rule :=
  ⟨"从事捕捞生产的单位和个人，", .duty, "交纳渔业资源增殖保护费，渔业资源增殖保护费专门用于渔业资源的增殖和保护"⟩
theorem rule_18009cbf8e22_27 (e : Evidence) :
    (review check_18009cbf8e22_27 e = present check_18009cbf8e22_27.mode ↔ eligible check_18009cbf8e22_27 e ∧
      e.confirms check_18009cbf8e22_27.conduct = .yes ∧ e.refutes check_18009cbf8e22_27.conduct = .no) ∧
    (review check_18009cbf8e22_27 e = absent check_18009cbf8e22_27.mode ↔ eligible check_18009cbf8e22_27 e ∧
      e.confirms check_18009cbf8e22_27.conduct = .no ∧ e.refutes check_18009cbf8e22_27.conduct = .yes) ∧
    (review check_18009cbf8e22_27 e = .conflict ↔ eligible check_18009cbf8e22_27 e ∧
      e.confirms check_18009cbf8e22_27.conduct = .yes ∧ e.refutes check_18009cbf8e22_27.conduct = .yes) :=
  outcomes check_18009cbf8e22_27 e
example : tests check_18009cbf8e22_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第七条（节选）　外省在本省的施工单位，必须持资格认可证明到施工的当地劳动行政主管部门登记。
应为事项正反记录核对
-/
def check_79f283f17670_7 : Rule :=
  ⟨"外省在本省的施工单位，", .duty, "持资格认可证明到施工的当地劳动行政主管部门登记"⟩
theorem rule_79f283f17670_7 (e : Evidence) :
    (review check_79f283f17670_7 e = present check_79f283f17670_7.mode ↔ eligible check_79f283f17670_7 e ∧
      e.confirms check_79f283f17670_7.conduct = .yes ∧ e.refutes check_79f283f17670_7.conduct = .no) ∧
    (review check_79f283f17670_7 e = absent check_79f283f17670_7.mode ↔ eligible check_79f283f17670_7 e ∧
      e.confirms check_79f283f17670_7.conduct = .no ∧ e.refutes check_79f283f17670_7.conduct = .yes) ∧
    (review check_79f283f17670_7 e = .conflict ↔ eligible check_79f283f17670_7 e ∧
      e.confirms check_79f283f17670_7.conduct = .yes ∧ e.refutes check_79f283f17670_7.conduct = .yes) :=
  outcomes check_79f283f17670_7 e
example : tests check_79f283f17670_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第七条（节选）　规划保留区范围内的土地涉及其他项目用地的，有关水行政、自然资源主管部门核定时，应当征求有关部门的意见。
应为事项正反记录核对
-/
def check_765f52c60101_7 : Rule :=
  ⟨"规划保留区范围内的土地涉及其他项目用地的，有关水行政、自然资源主管部门核定时，", .duty, "征求有关部门的意见"⟩
theorem rule_765f52c60101_7 (e : Evidence) :
    (review check_765f52c60101_7 e = present check_765f52c60101_7.mode ↔ eligible check_765f52c60101_7 e ∧
      e.confirms check_765f52c60101_7.conduct = .yes ∧ e.refutes check_765f52c60101_7.conduct = .no) ∧
    (review check_765f52c60101_7 e = absent check_765f52c60101_7.mode ↔ eligible check_765f52c60101_7 e ∧
      e.confirms check_765f52c60101_7.conduct = .no ∧ e.refutes check_765f52c60101_7.conduct = .yes) ∧
    (review check_765f52c60101_7 e = .conflict ↔ eligible check_765f52c60101_7 e ∧
      e.confirms check_765f52c60101_7.conduct = .yes ∧ e.refutes check_765f52c60101_7.conduct = .yes) :=
  outcomes check_765f52c60101_7 e
example : tests check_765f52c60101_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十八条（节选）　对居住在行洪河道内的居民，当地人民政府应当有计划地组织搬迁。
应为事项正反记录核对
-/
def check_765f52c60101_18 : Rule :=
  ⟨"对居住在行洪河道内的居民，当地人民政府", .duty, "有计划地组织搬迁"⟩
theorem rule_765f52c60101_18 (e : Evidence) :
    (review check_765f52c60101_18 e = present check_765f52c60101_18.mode ↔ eligible check_765f52c60101_18 e ∧
      e.confirms check_765f52c60101_18.conduct = .yes ∧ e.refutes check_765f52c60101_18.conduct = .no) ∧
    (review check_765f52c60101_18 e = absent check_765f52c60101_18.mode ↔ eligible check_765f52c60101_18 e ∧
      e.confirms check_765f52c60101_18.conduct = .no ∧ e.refutes check_765f52c60101_18.conduct = .yes) ∧
    (review check_765f52c60101_18 e = .conflict ↔ eligible check_765f52c60101_18 e ∧
      e.confirms check_765f52c60101_18.conduct = .yes ∧ e.refutes check_765f52c60101_18.conduct = .yes) :=
  outcomes check_765f52c60101_18 e
example : tests check_765f52c60101_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十八条（节选）　在汛期，气象、水行政、海洋等有关部门应当按照各自的职责，及时向有关防汛指挥机构提供天气、水文等实时信息和风暴潮预报。
应为事项正反记录核对
-/
def check_765f52c60101_28 : Rule :=
  ⟨"在汛期，气象、水行政、海洋等有关部门", .duty, "按照各自的职责，及时向有关防汛指挥机构提供天气、水文等实时信息和风暴潮预报"⟩
theorem rule_765f52c60101_28 (e : Evidence) :
    (review check_765f52c60101_28 e = present check_765f52c60101_28.mode ↔ eligible check_765f52c60101_28 e ∧
      e.confirms check_765f52c60101_28.conduct = .yes ∧ e.refutes check_765f52c60101_28.conduct = .no) ∧
    (review check_765f52c60101_28 e = absent check_765f52c60101_28.mode ↔ eligible check_765f52c60101_28 e ∧
      e.confirms check_765f52c60101_28.conduct = .no ∧ e.refutes check_765f52c60101_28.conduct = .yes) ∧
    (review check_765f52c60101_28 e = .conflict ↔ eligible check_765f52c60101_28 e ∧
      e.confirms check_765f52c60101_28.conduct = .yes ∧ e.refutes check_765f52c60101_28.conduct = .yes) :=
  outcomes check_765f52c60101_28 e
example : tests check_765f52c60101_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十五条（节选）　遇有特殊情况，经本级人民政府批准，审计机关可以直接持审计通知书实施审计。
可选事项正反记录核对
-/
def check_a35c85e95ada_25 : Rule :=
  ⟨"遇有特殊情况，经本级人民政府批准，审计机关", .choice, "直接持审计通知书实施审计"⟩
theorem rule_a35c85e95ada_25 (e : Evidence) :
    (review check_a35c85e95ada_25 e = present check_a35c85e95ada_25.mode ↔ eligible check_a35c85e95ada_25 e ∧
      e.confirms check_a35c85e95ada_25.conduct = .yes ∧ e.refutes check_a35c85e95ada_25.conduct = .no) ∧
    (review check_a35c85e95ada_25 e = absent check_a35c85e95ada_25.mode ↔ eligible check_a35c85e95ada_25 e ∧
      e.confirms check_a35c85e95ada_25.conduct = .no ∧ e.refutes check_a35c85e95ada_25.conduct = .yes) ∧
    (review check_a35c85e95ada_25 e = .conflict ↔ eligible check_a35c85e95ada_25 e ∧
      e.confirms check_a35c85e95ada_25.conduct = .yes ∧ e.refutes check_a35c85e95ada_25.conduct = .yes) :=
  outcomes check_a35c85e95ada_25 e
example : tests check_a35c85e95ada_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三十四条（节选）　审计机关应当在审计决定中告知被审计单位申请行政复议或者提起行政诉讼的途径和期限。
应为事项正反记录核对
-/
def check_a35c85e95ada_34 : Rule :=
  ⟨"审计机关", .duty, "在审计决定中告知被审计单位申请行政复议或者提起行政诉讼的途径和期限"⟩
theorem rule_a35c85e95ada_34 (e : Evidence) :
    (review check_a35c85e95ada_34 e = present check_a35c85e95ada_34.mode ↔ eligible check_a35c85e95ada_34 e ∧
      e.confirms check_a35c85e95ada_34.conduct = .yes ∧ e.refutes check_a35c85e95ada_34.conduct = .no) ∧
    (review check_a35c85e95ada_34 e = absent check_a35c85e95ada_34.mode ↔ eligible check_a35c85e95ada_34 e ∧
      e.confirms check_a35c85e95ada_34.conduct = .no ∧ e.refutes check_a35c85e95ada_34.conduct = .yes) ∧
    (review check_a35c85e95ada_34 e = .conflict ↔ eligible check_a35c85e95ada_34 e ∧
      e.confirms check_a35c85e95ada_34.conduct = .yes ∧ e.refutes check_a35c85e95ada_34.conduct = .yes) :=
  outcomes check_a35c85e95ada_34 e
example : tests check_a35c85e95ada_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第十条（节选）　工会劳动法律监督委员会履行本条第一款第二项、第三项规定的职责确有困难的，可以由同级工会提请上一级工会代为履行。
可选事项正反记录核对
-/
def check_6d6846166020_10 : Rule :=
  ⟨"工会劳动法律监督委员会履行本条第一款第二项、第三项规定的职责确有困难的，", .choice, "由同级工会提请上一级工会代为履行"⟩
theorem rule_6d6846166020_10 (e : Evidence) :
    (review check_6d6846166020_10 e = present check_6d6846166020_10.mode ↔ eligible check_6d6846166020_10 e ∧
      e.confirms check_6d6846166020_10.conduct = .yes ∧ e.refutes check_6d6846166020_10.conduct = .no) ∧
    (review check_6d6846166020_10 e = absent check_6d6846166020_10.mode ↔ eligible check_6d6846166020_10 e ∧
      e.confirms check_6d6846166020_10.conduct = .no ∧ e.refutes check_6d6846166020_10.conduct = .yes) ∧
    (review check_6d6846166020_10 e = .conflict ↔ eligible check_6d6846166020_10 e ∧
      e.confirms check_6d6846166020_10.conduct = .yes ∧ e.refutes check_6d6846166020_10.conduct = .yes) :=
  outcomes check_6d6846166020_10 e
example : tests check_6d6846166020_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四条（节选）　建设工程抗震设防工作应当坚持以人为本、预防为主、城乡并重、分类监督的原则。
应为事项正反记录核对
-/
def check_6d8e39b17234_4 : Rule :=
  ⟨"建设工程抗震设防工作", .duty, "坚持以人为本、预防为主、城乡并重、分类监督的原则"⟩
theorem rule_6d8e39b17234_4 (e : Evidence) :
    (review check_6d8e39b17234_4 e = present check_6d8e39b17234_4.mode ↔ eligible check_6d8e39b17234_4 e ∧
      e.confirms check_6d8e39b17234_4.conduct = .yes ∧ e.refutes check_6d8e39b17234_4.conduct = .no) ∧
    (review check_6d8e39b17234_4 e = absent check_6d8e39b17234_4.mode ↔ eligible check_6d8e39b17234_4 e ∧
      e.confirms check_6d8e39b17234_4.conduct = .no ∧ e.refutes check_6d8e39b17234_4.conduct = .yes) ∧
    (review check_6d8e39b17234_4 e = .conflict ↔ eligible check_6d8e39b17234_4 e ∧
      e.confirms check_6d8e39b17234_4.conduct = .yes ∧ e.refutes check_6d8e39b17234_4.conduct = .yes) :=
  outcomes check_6d8e39b17234_4 e
example : tests check_6d8e39b17234_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十二条（节选）　国家机关、企事业单位的办公场所，以及商业区、住宅区、工业区等场所的物业服务人，应当根据实际情况为快递从业人员收寄、投递快件提供通行便利。
应为事项正反记录核对
-/
def check_95a1acd2776b_12 : Rule :=
  ⟨"国家机关、企事业单位的办公场所，以及商业区、住宅区、工业区等场所的物业服务人，", .duty, "根据实际情况为快递从业人员收寄、投递快件提供通行便利"⟩
theorem rule_95a1acd2776b_12 (e : Evidence) :
    (review check_95a1acd2776b_12 e = present check_95a1acd2776b_12.mode ↔ eligible check_95a1acd2776b_12 e ∧
      e.confirms check_95a1acd2776b_12.conduct = .yes ∧ e.refutes check_95a1acd2776b_12.conduct = .no) ∧
    (review check_95a1acd2776b_12 e = absent check_95a1acd2776b_12.mode ↔ eligible check_95a1acd2776b_12 e ∧
      e.confirms check_95a1acd2776b_12.conduct = .no ∧ e.refutes check_95a1acd2776b_12.conduct = .yes) ∧
    (review check_95a1acd2776b_12 e = .conflict ↔ eligible check_95a1acd2776b_12 e ∧
      e.confirms check_95a1acd2776b_12.conduct = .yes ∧ e.refutes check_95a1acd2776b_12.conduct = .yes) :=
  outcomes check_95a1acd2776b_12 e
example : tests check_95a1acd2776b_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十八条（节选）　从事技术合同认定登记的人员应当经省科学技术行政部门考核，取得技术合同认定登记资格。
应为事项正反记录核对
-/
def check_65ecae6791f3_18 : Rule :=
  ⟨"从事技术合同认定登记的人员", .duty, "经省科学技术行政部门考核，取得技术合同认定登记资格"⟩
theorem rule_65ecae6791f3_18 (e : Evidence) :
    (review check_65ecae6791f3_18 e = present check_65ecae6791f3_18.mode ↔ eligible check_65ecae6791f3_18 e ∧
      e.confirms check_65ecae6791f3_18.conduct = .yes ∧ e.refutes check_65ecae6791f3_18.conduct = .no) ∧
    (review check_65ecae6791f3_18 e = absent check_65ecae6791f3_18.mode ↔ eligible check_65ecae6791f3_18 e ∧
      e.confirms check_65ecae6791f3_18.conduct = .no ∧ e.refutes check_65ecae6791f3_18.conduct = .yes) ∧
    (review check_65ecae6791f3_18 e = .conflict ↔ eligible check_65ecae6791f3_18 e ∧
      e.confirms check_65ecae6791f3_18.conduct = .yes ∧ e.refutes check_65ecae6791f3_18.conduct = .yes) :=
  outcomes check_65ecae6791f3_18 e
example : tests check_65ecae6791f3_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十一条（节选）　省人民政府发展改革、工业和信息化、自然资源等部门和省通信管理部门应当根据国家统一规划，按照陆海统筹、空天一体要求推进空天信息通信基础设施建设，建设低空智联网，打造高速泛在、集成互联、安全高效的智能化、综合性数字信息基础设施体系。
应为事项正反记录核对
-/
def check_81e5af9cff7a_11 : Rule :=
  ⟨"省人民政府发展改革、工业和信息化、自然资源等部门和省通信管理部门", .duty, "根据国家统一规划，按照陆海统筹、空天一体要求推进空天信息通信基础设施建设，建设低空智联网，打造高速泛在、集成互联、安全高效的智能化、综合性数字信息基础设施体系"⟩
theorem rule_81e5af9cff7a_11 (e : Evidence) :
    (review check_81e5af9cff7a_11 e = present check_81e5af9cff7a_11.mode ↔ eligible check_81e5af9cff7a_11 e ∧
      e.confirms check_81e5af9cff7a_11.conduct = .yes ∧ e.refutes check_81e5af9cff7a_11.conduct = .no) ∧
    (review check_81e5af9cff7a_11 e = absent check_81e5af9cff7a_11.mode ↔ eligible check_81e5af9cff7a_11 e ∧
      e.confirms check_81e5af9cff7a_11.conduct = .no ∧ e.refutes check_81e5af9cff7a_11.conduct = .yes) ∧
    (review check_81e5af9cff7a_11 e = .conflict ↔ eligible check_81e5af9cff7a_11 e ∧
      e.confirms check_81e5af9cff7a_11.conduct = .yes ∧ e.refutes check_81e5af9cff7a_11.conduct = .yes) :=
  outcomes check_81e5af9cff7a_11 e
example : tests check_81e5af9cff7a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十八条（节选）　县级以上人民政府科学技术、财政、人力资源社会保障等部门，应当按照国家和省有关规定推动科研项目立项和组织管理方式改革，赋予数字经济创新团队和人才更大技术路线决定权和经费使用权，支持对承担数字经济重大科技攻关任务的科研人员采取灵活的薪酬制度和奖励措施。
应为事项正反记录核对
-/
def check_81e5af9cff7a_18 : Rule :=
  ⟨"县级以上人民政府科学技术、财政、人力资源社会保障等部门，", .duty, "按照国家和省有关规定推动科研项目立项和组织管理方式改革，赋予数字经济创新团队和人才更大技术路线决定权和经费使用权，支持对承担数字经济重大科技攻关任务的科研人员采取灵活的薪酬制度和奖励措施"⟩
theorem rule_81e5af9cff7a_18 (e : Evidence) :
    (review check_81e5af9cff7a_18 e = present check_81e5af9cff7a_18.mode ↔ eligible check_81e5af9cff7a_18 e ∧
      e.confirms check_81e5af9cff7a_18.conduct = .yes ∧ e.refutes check_81e5af9cff7a_18.conduct = .no) ∧
    (review check_81e5af9cff7a_18 e = absent check_81e5af9cff7a_18.mode ↔ eligible check_81e5af9cff7a_18 e ∧
      e.confirms check_81e5af9cff7a_18.conduct = .no ∧ e.refutes check_81e5af9cff7a_18.conduct = .yes) ∧
    (review check_81e5af9cff7a_18 e = .conflict ↔ eligible check_81e5af9cff7a_18 e ∧
      e.confirms check_81e5af9cff7a_18.conduct = .yes ∧ e.refutes check_81e5af9cff7a_18.conduct = .yes) :=
  outcomes check_81e5af9cff7a_18 e
example : tests check_81e5af9cff7a_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第二十六条（节选）　县级以上人民政府发展改革、工业和信息化、商务、市场监督管理、数据管理等部门和通信管理部门应当培育互联网平台企业，支持利用互联网平台推进资源集成共享和优化配置，督促平台企业建立健全平台管理制度规则，促进平台经济、共享经济等规范健康持续发展。
应为事项正反记录核对
-/
def check_81e5af9cff7a_26 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、商务、市场监督管理、数据管理等部门和通信管理部门", .duty, "培育互联网平台企业，支持利用互联网平台推进资源集成共享和优化配置，督促平台企业建立健全平台管理制度规则，促进平台经济、共享经济等规范健康持续发展"⟩
theorem rule_81e5af9cff7a_26 (e : Evidence) :
    (review check_81e5af9cff7a_26 e = present check_81e5af9cff7a_26.mode ↔ eligible check_81e5af9cff7a_26 e ∧
      e.confirms check_81e5af9cff7a_26.conduct = .yes ∧ e.refutes check_81e5af9cff7a_26.conduct = .no) ∧
    (review check_81e5af9cff7a_26 e = absent check_81e5af9cff7a_26.mode ↔ eligible check_81e5af9cff7a_26 e ∧
      e.confirms check_81e5af9cff7a_26.conduct = .no ∧ e.refutes check_81e5af9cff7a_26.conduct = .yes) ∧
    (review check_81e5af9cff7a_26 e = .conflict ↔ eligible check_81e5af9cff7a_26 e ∧
      e.confirms check_81e5af9cff7a_26.conduct = .yes ∧ e.refutes check_81e5af9cff7a_26.conduct = .yes) :=
  outcomes check_81e5af9cff7a_26 e
example : tests check_81e5af9cff7a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十九条（节选）　为旅游者提供游览、休闲、度假等旅游服务的经营者，应当在显著位置设置符合国家规定的公共信息图形符号。
应为事项正反记录核对
-/
def check_09bd5585ebde_49 : Rule :=
  ⟨"为旅游者提供游览、休闲、度假等旅游服务的经营者，", .duty, "在显著位置设置符合国家规定的公共信息图形符号"⟩
theorem rule_09bd5585ebde_49 (e : Evidence) :
    (review check_09bd5585ebde_49 e = present check_09bd5585ebde_49.mode ↔ eligible check_09bd5585ebde_49 e ∧
      e.confirms check_09bd5585ebde_49.conduct = .yes ∧ e.refutes check_09bd5585ebde_49.conduct = .no) ∧
    (review check_09bd5585ebde_49 e = absent check_09bd5585ebde_49.mode ↔ eligible check_09bd5585ebde_49 e ∧
      e.confirms check_09bd5585ebde_49.conduct = .no ∧ e.refutes check_09bd5585ebde_49.conduct = .yes) ∧
    (review check_09bd5585ebde_49 e = .conflict ↔ eligible check_09bd5585ebde_49 e ∧
      e.confirms check_09bd5585ebde_49.conduct = .yes ∧ e.refutes check_09bd5585ebde_49.conduct = .yes) :=
  outcomes check_09bd5585ebde_49 e
example : tests check_09bd5585ebde_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十一条（节选）　民政部门、居民委员会、村民委员会应当对监护人的监护情况、未成年人的学习、生活等情况进行随访。
应为事项正反记录核对
-/
def check_bb709dcc5de3_71 : Rule :=
  ⟨"民政部门、居民委员会、村民委员会", .duty, "对监护人的监护情况、未成年人的学习、生活等情况进行随访"⟩
theorem rule_bb709dcc5de3_71 (e : Evidence) :
    (review check_bb709dcc5de3_71 e = present check_bb709dcc5de3_71.mode ↔ eligible check_bb709dcc5de3_71 e ∧
      e.confirms check_bb709dcc5de3_71.conduct = .yes ∧ e.refutes check_bb709dcc5de3_71.conduct = .no) ∧
    (review check_bb709dcc5de3_71 e = absent check_bb709dcc5de3_71.mode ↔ eligible check_bb709dcc5de3_71 e ∧
      e.confirms check_bb709dcc5de3_71.conduct = .no ∧ e.refutes check_bb709dcc5de3_71.conduct = .yes) ∧
    (review check_bb709dcc5de3_71 e = .conflict ↔ eligible check_bb709dcc5de3_71 e ∧
      e.confirms check_bb709dcc5de3_71.conduct = .yes ∧ e.refutes check_bb709dcc5de3_71.conduct = .yes) :=
  outcomes check_bb709dcc5de3_71 e
example : tests check_bb709dcc5de3_71 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第三条（节选）　残疾预防和残疾人康复工作应当坚持人民至上、生命至上，预防为主、预防和康复相结合，平等普惠和特别扶助相结合的原则。
应为事项正反记录核对
-/
def check_3fb46c567450_3 : Rule :=
  ⟨"残疾预防和残疾人康复工作", .duty, "坚持人民至上、生命至上，预防为主、预防和康复相结合，平等普惠和特别扶助相结合的原则"⟩
theorem rule_3fb46c567450_3 (e : Evidence) :
    (review check_3fb46c567450_3 e = present check_3fb46c567450_3.mode ↔ eligible check_3fb46c567450_3 e ∧
      e.confirms check_3fb46c567450_3.conduct = .yes ∧ e.refutes check_3fb46c567450_3.conduct = .no) ∧
    (review check_3fb46c567450_3 e = absent check_3fb46c567450_3.mode ↔ eligible check_3fb46c567450_3 e ∧
      e.confirms check_3fb46c567450_3.conduct = .no ∧ e.refutes check_3fb46c567450_3.conduct = .yes) ∧
    (review check_3fb46c567450_3 e = .conflict ↔ eligible check_3fb46c567450_3 e ∧
      e.confirms check_3fb46c567450_3.conduct = .yes ∧ e.refutes check_3fb46c567450_3.conduct = .yes) :=
  outcomes check_3fb46c567450_3 e
example : tests check_3fb46c567450_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五十条（节选）　从事残疾预防的机构和残疾人康复机构依法享受税收优惠，县级以上人民政府有关部门应当给予资金、设施设备、土地使用等方面的支持。
应为事项正反记录核对
-/
def check_3fb46c567450_50 : Rule :=
  ⟨"从事残疾预防的机构和残疾人康复机构依法享受税收优惠，县级以上人民政府有关部门", .duty, "给予资金、设施设备、土地使用等方面的支持"⟩
theorem rule_3fb46c567450_50 (e : Evidence) :
    (review check_3fb46c567450_50 e = present check_3fb46c567450_50.mode ↔ eligible check_3fb46c567450_50 e ∧
      e.confirms check_3fb46c567450_50.conduct = .yes ∧ e.refutes check_3fb46c567450_50.conduct = .no) ∧
    (review check_3fb46c567450_50 e = absent check_3fb46c567450_50.mode ↔ eligible check_3fb46c567450_50 e ∧
      e.confirms check_3fb46c567450_50.conduct = .no ∧ e.refutes check_3fb46c567450_50.conduct = .yes) ∧
    (review check_3fb46c567450_50 e = .conflict ↔ eligible check_3fb46c567450_50 e ∧
      e.confirms check_3fb46c567450_50.conduct = .yes ∧ e.refutes check_3fb46c567450_50.conduct = .yes) :=
  outcomes check_3fb46c567450_50 e
example : tests check_3fb46c567450_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三条（节选）　民族工作应当坚持中国共产党的领导，坚持维护祖国统一和民族团结，坚持各民族一律平等,坚持依法治理民族事务，坚持加快少数民族经济社会发展。
应为事项正反记录核对
-/
def check_a9a5c0a9a0a5_3 : Rule :=
  ⟨"民族工作", .duty, "坚持中国共产党的领导，坚持维护祖国统一和民族团结，坚持各民族一律平等,坚持依法治理民族事务，坚持加快少数民族经济社会发展"⟩
theorem rule_a9a5c0a9a0a5_3 (e : Evidence) :
    (review check_a9a5c0a9a0a5_3 e = present check_a9a5c0a9a0a5_3.mode ↔ eligible check_a9a5c0a9a0a5_3 e ∧
      e.confirms check_a9a5c0a9a0a5_3.conduct = .yes ∧ e.refutes check_a9a5c0a9a0a5_3.conduct = .no) ∧
    (review check_a9a5c0a9a0a5_3 e = absent check_a9a5c0a9a0a5_3.mode ↔ eligible check_a9a5c0a9a0a5_3 e ∧
      e.confirms check_a9a5c0a9a0a5_3.conduct = .no ∧ e.refutes check_a9a5c0a9a0a5_3.conduct = .yes) ∧
    (review check_a9a5c0a9a0a5_3 e = .conflict ↔ eligible check_a9a5c0a9a0a5_3 e ∧
      e.confirms check_a9a5c0a9a0a5_3.conduct = .yes ∧ e.refutes check_a9a5c0a9a0a5_3.conduct = .yes) :=
  outcomes check_a9a5c0a9a0a5_3 e
example : tests check_a9a5c0a9a0a5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十五条（节选）　多民族村民居住村的村民委员会、多民族居住地区的居民委员会应当教育和引导各民族村民、居民互相尊重、互相帮助，增进民族团结。
应为事项正反记录核对
-/
def check_a9a5c0a9a0a5_15 : Rule :=
  ⟨"多民族村民居住村的村民委员会、多民族居住地区的居民委员会", .duty, "教育和引导各民族村民、居民互相尊重、互相帮助，增进民族团结"⟩
theorem rule_a9a5c0a9a0a5_15 (e : Evidence) :
    (review check_a9a5c0a9a0a5_15 e = present check_a9a5c0a9a0a5_15.mode ↔ eligible check_a9a5c0a9a0a5_15 e ∧
      e.confirms check_a9a5c0a9a0a5_15.conduct = .yes ∧ e.refutes check_a9a5c0a9a0a5_15.conduct = .no) ∧
    (review check_a9a5c0a9a0a5_15 e = absent check_a9a5c0a9a0a5_15.mode ↔ eligible check_a9a5c0a9a0a5_15 e ∧
      e.confirms check_a9a5c0a9a0a5_15.conduct = .no ∧ e.refutes check_a9a5c0a9a0a5_15.conduct = .yes) ∧
    (review check_a9a5c0a9a0a5_15 e = .conflict ↔ eligible check_a9a5c0a9a0a5_15 e ∧
      e.confirms check_a9a5c0a9a0a5_15.conduct = .yes ∧ e.refutes check_a9a5c0a9a0a5_15.conduct = .yes) :=
  outcomes check_a9a5c0a9a0a5_15 e
example : tests check_a9a5c0a9a0a5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第十四条（节选）　公共资源交易活动应当公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织。
应为事项正反记录核对
-/
def check_84990a8038d7_14 : Rule :=
  ⟨"公共资源交易活动", .duty, "公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织"⟩
theorem rule_84990a8038d7_14 (e : Evidence) :
    (review check_84990a8038d7_14 e = present check_84990a8038d7_14.mode ↔ eligible check_84990a8038d7_14 e ∧
      e.confirms check_84990a8038d7_14.conduct = .yes ∧ e.refutes check_84990a8038d7_14.conduct = .no) ∧
    (review check_84990a8038d7_14 e = absent check_84990a8038d7_14.mode ↔ eligible check_84990a8038d7_14 e ∧
      e.confirms check_84990a8038d7_14.conduct = .no ∧ e.refutes check_84990a8038d7_14.conduct = .yes) ∧
    (review check_84990a8038d7_14 e = .conflict ↔ eligible check_84990a8038d7_14 e ∧
      e.confirms check_84990a8038d7_14.conduct = .yes ∧ e.refutes check_84990a8038d7_14.conduct = .yes) :=
  outcomes check_84990a8038d7_14 e
example : tests check_84990a8038d7_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五十条（节选）　县级以上人民政府有关部门应当建立涉企政策辅导机制，通过宣传、解读和接受咨询等多种形式，及时为经营主体提供涉企政策服务。
应为事项正反记录核对
-/
def check_84990a8038d7_50 : Rule :=
  ⟨"县级以上人民政府有关部门", .duty, "建立涉企政策辅导机制，通过宣传、解读和接受咨询等多种形式，及时为经营主体提供涉企政策服务"⟩
theorem rule_84990a8038d7_50 (e : Evidence) :
    (review check_84990a8038d7_50 e = present check_84990a8038d7_50.mode ↔ eligible check_84990a8038d7_50 e ∧
      e.confirms check_84990a8038d7_50.conduct = .yes ∧ e.refutes check_84990a8038d7_50.conduct = .no) ∧
    (review check_84990a8038d7_50 e = absent check_84990a8038d7_50.mode ↔ eligible check_84990a8038d7_50 e ∧
      e.confirms check_84990a8038d7_50.conduct = .no ∧ e.refutes check_84990a8038d7_50.conduct = .yes) ∧
    (review check_84990a8038d7_50 e = .conflict ↔ eligible check_84990a8038d7_50 e ∧
      e.confirms check_84990a8038d7_50.conduct = .yes ∧ e.refutes check_84990a8038d7_50.conduct = .yes) :=
  outcomes check_84990a8038d7_50 e
example : tests check_84990a8038d7_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十八条（节选）　台风、暴雨、暴雪、道路结冰等红色预警信号生效期间，用人单位应当为在岗工作人员提供必要的避险措施。
应为事项正反记录核对
-/
def check_be091daf549b_18 : Rule :=
  ⟨"台风、暴雨、暴雪、道路结冰等红色预警信号生效期间，用人单位", .duty, "为在岗工作人员提供必要的避险措施"⟩
theorem rule_be091daf549b_18 (e : Evidence) :
    (review check_be091daf549b_18 e = present check_be091daf549b_18.mode ↔ eligible check_be091daf549b_18 e ∧
      e.confirms check_be091daf549b_18.conduct = .yes ∧ e.refutes check_be091daf549b_18.conduct = .no) ∧
    (review check_be091daf549b_18 e = absent check_be091daf549b_18.mode ↔ eligible check_be091daf549b_18 e ∧
      e.confirms check_be091daf549b_18.conduct = .no ∧ e.refutes check_be091daf549b_18.conduct = .yes) ∧
    (review check_be091daf549b_18 e = .conflict ↔ eligible check_be091daf549b_18 e ∧
      e.confirms check_be091daf549b_18.conduct = .yes ∧ e.refutes check_be091daf549b_18.conduct = .yes) :=
  outcomes check_be091daf549b_18 e
example : tests check_be091daf549b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十一条（节选）　各级气象主管机构应当将本行政区域内气象台站探测环境的保护范围、保护标准和具体要求等，向同级发展改革、经济和信息化、国土资源、住房城乡建设、城乡规划和环境保护等有关部门通报。
应为事项正反记录核对
-/
def check_ccd185ade6df_11 : Rule :=
  ⟨"各级气象主管机构", .duty, "将本行政区域内气象台站探测环境的保护范围、保护标准和具体要求等，向同级发展改革、经济和信息化、国土资源、住房城乡建设、城乡规划和环境保护等有关部门通报"⟩
theorem rule_ccd185ade6df_11 (e : Evidence) :
    (review check_ccd185ade6df_11 e = present check_ccd185ade6df_11.mode ↔ eligible check_ccd185ade6df_11 e ∧
      e.confirms check_ccd185ade6df_11.conduct = .yes ∧ e.refutes check_ccd185ade6df_11.conduct = .no) ∧
    (review check_ccd185ade6df_11 e = absent check_ccd185ade6df_11.mode ↔ eligible check_ccd185ade6df_11 e ∧
      e.confirms check_ccd185ade6df_11.conduct = .no ∧ e.refutes check_ccd185ade6df_11.conduct = .yes) ∧
    (review check_ccd185ade6df_11 e = .conflict ↔ eligible check_ccd185ade6df_11 e ∧
      e.confirms check_ccd185ade6df_11.conduct = .yes ∧ e.refutes check_ccd185ade6df_11.conduct = .yes) :=
  outcomes check_ccd185ade6df_11 e
example : tests check_ccd185ade6df_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十一条（节选）　申请法律援助的案件属于设区的市审理机关管辖的，应当向设区的市法律援助机构提出申请。
应为事项正反记录核对
-/
def check_5df19917c446_11 : Rule :=
  ⟨"申请法律援助的案件属于设区的市审理机关管辖的，", .duty, "向设区的市法律援助机构提出申请"⟩
theorem rule_5df19917c446_11 (e : Evidence) :
    (review check_5df19917c446_11 e = present check_5df19917c446_11.mode ↔ eligible check_5df19917c446_11 e ∧
      e.confirms check_5df19917c446_11.conduct = .yes ∧ e.refutes check_5df19917c446_11.conduct = .no) ∧
    (review check_5df19917c446_11 e = absent check_5df19917c446_11.mode ↔ eligible check_5df19917c446_11 e ∧
      e.confirms check_5df19917c446_11.conduct = .no ∧ e.refutes check_5df19917c446_11.conduct = .yes) ∧
    (review check_5df19917c446_11 e = .conflict ↔ eligible check_5df19917c446_11 e ∧
      e.confirms check_5df19917c446_11.conduct = .yes ∧ e.refutes check_5df19917c446_11.conduct = .yes) :=
  outcomes check_5df19917c446_11 e
example : tests check_5df19917c446_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十二条（节选）　地方性法规和地方政府规章通过后，制定机关应当通过网络公布、新闻发布、媒体报道等方式向社会公开，并由有关工作机构对其主要内容和立法精神进行宣传、解读。
应为事项正反记录核对
-/
def check_4a81bc7ce7e2_12 : Rule :=
  ⟨"地方性法规和地方政府规章通过后，制定机关", .duty, "通过网络公布、新闻发布、媒体报道等方式向社会公开，并由有关工作机构对其主要内容和立法精神进行宣传、解读"⟩
theorem rule_4a81bc7ce7e2_12 (e : Evidence) :
    (review check_4a81bc7ce7e2_12 e = present check_4a81bc7ce7e2_12.mode ↔ eligible check_4a81bc7ce7e2_12 e ∧
      e.confirms check_4a81bc7ce7e2_12.conduct = .yes ∧ e.refutes check_4a81bc7ce7e2_12.conduct = .no) ∧
    (review check_4a81bc7ce7e2_12 e = absent check_4a81bc7ce7e2_12.mode ↔ eligible check_4a81bc7ce7e2_12 e ∧
      e.confirms check_4a81bc7ce7e2_12.conduct = .no ∧ e.refutes check_4a81bc7ce7e2_12.conduct = .yes) ∧
    (review check_4a81bc7ce7e2_12 e = .conflict ↔ eligible check_4a81bc7ce7e2_12 e ∧
      e.confirms check_4a81bc7ce7e2_12.conduct = .yes ∧ e.refutes check_4a81bc7ce7e2_12.conduct = .yes) :=
  outcomes check_4a81bc7ce7e2_12 e
example : tests check_4a81bc7ce7e2_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第五条（节选）　相关县级以上人民政府应当依法对海上牧场及其配套设施用地用海给予支持。
应为事项正反记录核对
-/
def check_76ff1c197754_5 : Rule :=
  ⟨"相关县级以上人民政府", .duty, "依法对海上牧场及其配套设施用地用海给予支持"⟩
theorem rule_76ff1c197754_5 (e : Evidence) :
    (review check_76ff1c197754_5 e = present check_76ff1c197754_5.mode ↔ eligible check_76ff1c197754_5 e ∧
      e.confirms check_76ff1c197754_5.conduct = .yes ∧ e.refutes check_76ff1c197754_5.conduct = .no) ∧
    (review check_76ff1c197754_5 e = absent check_76ff1c197754_5.mode ↔ eligible check_76ff1c197754_5 e ∧
      e.confirms check_76ff1c197754_5.conduct = .no ∧ e.refutes check_76ff1c197754_5.conduct = .yes) ∧
    (review check_76ff1c197754_5 e = .conflict ↔ eligible check_76ff1c197754_5 e ∧
      e.confirms check_76ff1c197754_5.conduct = .yes ∧ e.refutes check_76ff1c197754_5.conduct = .yes) :=
  outcomes check_76ff1c197754_5 e
example : tests check_76ff1c197754_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十八条（节选）　经营者应当标明其真实名称和标记。
应为事项正反记录核对
-/
def check_4ff885f9e29d_18 : Rule :=
  ⟨"经营者", .duty, "标明其真实名称和标记"⟩
theorem rule_4ff885f9e29d_18 (e : Evidence) :
    (review check_4ff885f9e29d_18 e = present check_4ff885f9e29d_18.mode ↔ eligible check_4ff885f9e29d_18 e ∧
      e.confirms check_4ff885f9e29d_18.conduct = .yes ∧ e.refutes check_4ff885f9e29d_18.conduct = .no) ∧
    (review check_4ff885f9e29d_18 e = absent check_4ff885f9e29d_18.mode ↔ eligible check_4ff885f9e29d_18 e ∧
      e.confirms check_4ff885f9e29d_18.conduct = .no ∧ e.refutes check_4ff885f9e29d_18.conduct = .yes) ∧
    (review check_4ff885f9e29d_18 e = .conflict ↔ eligible check_4ff885f9e29d_18 e ∧
      e.confirms check_4ff885f9e29d_18.conduct = .yes ∧ e.refutes check_4ff885f9e29d_18.conduct = .yes) :=
  outcomes check_4ff885f9e29d_18 e
example : tests check_4ff885f9e29d_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十八条（节选）　经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机、手机、照相机、摄像机等耐用商品或者装饰装修等服务，自消费者接受商品或者服务之日起六个月内发现瑕疵并发生争议的，经营者应当证明该瑕疵非因商品或者服务的自身质量问题导致。
应为事项正反记录核对
-/
def check_4ff885f9e29d_28 : Rule :=
  ⟨"经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机、手机、照相机、摄像机等耐用商品或者装饰装修等服务，自消费者接受商品或者服务之日起六个月内发现瑕疵并发生争议的，经营者", .duty, "证明该瑕疵非因商品或者服务的自身质量问题导致"⟩
theorem rule_4ff885f9e29d_28 (e : Evidence) :
    (review check_4ff885f9e29d_28 e = present check_4ff885f9e29d_28.mode ↔ eligible check_4ff885f9e29d_28 e ∧
      e.confirms check_4ff885f9e29d_28.conduct = .yes ∧ e.refutes check_4ff885f9e29d_28.conduct = .no) ∧
    (review check_4ff885f9e29d_28 e = absent check_4ff885f9e29d_28.mode ↔ eligible check_4ff885f9e29d_28 e ∧
      e.confirms check_4ff885f9e29d_28.conduct = .no ∧ e.refutes check_4ff885f9e29d_28.conduct = .yes) ∧
    (review check_4ff885f9e29d_28 e = .conflict ↔ eligible check_4ff885f9e29d_28 e ∧
      e.confirms check_4ff885f9e29d_28.conduct = .yes ∧ e.refutes check_4ff885f9e29d_28.conduct = .yes) :=
  outcomes check_4ff885f9e29d_28 e
example : tests check_4ff885f9e29d_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十一条（节选）　经营者在经营活动中使用格式条款的，应当以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明。
应为事项正反记录核对
-/
def check_4ff885f9e29d_31 : Rule :=
  ⟨"经营者在经营活动中使用格式条款的，", .duty, "以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明"⟩
theorem rule_4ff885f9e29d_31 (e : Evidence) :
    (review check_4ff885f9e29d_31 e = present check_4ff885f9e29d_31.mode ↔ eligible check_4ff885f9e29d_31 e ∧
      e.confirms check_4ff885f9e29d_31.conduct = .yes ∧ e.refutes check_4ff885f9e29d_31.conduct = .no) ∧
    (review check_4ff885f9e29d_31 e = absent check_4ff885f9e29d_31.mode ↔ eligible check_4ff885f9e29d_31 e ∧
      e.confirms check_4ff885f9e29d_31.conduct = .no ∧ e.refutes check_4ff885f9e29d_31.conduct = .yes) ∧
    (review check_4ff885f9e29d_31 e = .conflict ↔ eligible check_4ff885f9e29d_31 e ∧
      e.confirms check_4ff885f9e29d_31.conduct = .yes ∧ e.refutes check_4ff885f9e29d_31.conduct = .yes) :=
  outcomes check_4ff885f9e29d_31 e
example : tests check_4ff885f9e29d_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十条（节选）　特殊需要儿童、青少年所在社区和相关社会组织、企业事业单位，应当关爱、支持和帮助特殊需要儿童、青少年平等接受教育、融入社会。
应为事项正反记录核对
-/
def check_8055cd1bac91_10 : Rule :=
  ⟨"特殊需要儿童、青少年所在社区和相关社会组织、企业事业单位，", .duty, "关爱、支持和帮助特殊需要儿童、青少年平等接受教育、融入社会"⟩
theorem rule_8055cd1bac91_10 (e : Evidence) :
    (review check_8055cd1bac91_10 e = present check_8055cd1bac91_10.mode ↔ eligible check_8055cd1bac91_10 e ∧
      e.confirms check_8055cd1bac91_10.conduct = .yes ∧ e.refutes check_8055cd1bac91_10.conduct = .no) ∧
    (review check_8055cd1bac91_10 e = absent check_8055cd1bac91_10.mode ↔ eligible check_8055cd1bac91_10 e ∧
      e.confirms check_8055cd1bac91_10.conduct = .no ∧ e.refutes check_8055cd1bac91_10.conduct = .yes) ∧
    (review check_8055cd1bac91_10 e = .conflict ↔ eligible check_8055cd1bac91_10 e ∧
      e.confirms check_8055cd1bac91_10.conduct = .yes ∧ e.refutes check_8055cd1bac91_10.conduct = .yes) :=
  outcomes check_8055cd1bac91_10 e
example : tests check_8055cd1bac91_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第五十三条（节选）　特殊教育工作应当作为评价政府履行教育职责的重要内容。
应为事项正反记录核对
-/
def check_8055cd1bac91_53 : Rule :=
  ⟨"特殊教育工作", .duty, "作为评价政府履行教育职责的重要内容"⟩
theorem rule_8055cd1bac91_53 (e : Evidence) :
    (review check_8055cd1bac91_53 e = present check_8055cd1bac91_53.mode ↔ eligible check_8055cd1bac91_53 e ∧
      e.confirms check_8055cd1bac91_53.conduct = .yes ∧ e.refutes check_8055cd1bac91_53.conduct = .no) ∧
    (review check_8055cd1bac91_53 e = absent check_8055cd1bac91_53.mode ↔ eligible check_8055cd1bac91_53 e ∧
      e.confirms check_8055cd1bac91_53.conduct = .no ∧ e.refutes check_8055cd1bac91_53.conduct = .yes) ∧
    (review check_8055cd1bac91_53 e = .conflict ↔ eligible check_8055cd1bac91_53 e ∧
      e.confirms check_8055cd1bac91_53.conduct = .yes ∧ e.refutes check_8055cd1bac91_53.conduct = .yes) :=
  outcomes check_8055cd1bac91_53 e
example : tests check_8055cd1bac91_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十四条（节选）　机关、事业单位、国有企业内部办公场所应当限制使用一次性杯具。
应为事项正反记录核对
-/
def check_199caf521fb5_14 : Rule :=
  ⟨"机关、事业单位、国有企业内部办公场所", .duty, "限制使用一次性杯具"⟩
theorem rule_199caf521fb5_14 (e : Evidence) :
    (review check_199caf521fb5_14 e = present check_199caf521fb5_14.mode ↔ eligible check_199caf521fb5_14 e ∧
      e.confirms check_199caf521fb5_14.conduct = .yes ∧ e.refutes check_199caf521fb5_14.conduct = .no) ∧
    (review check_199caf521fb5_14 e = absent check_199caf521fb5_14.mode ↔ eligible check_199caf521fb5_14 e ∧
      e.confirms check_199caf521fb5_14.conduct = .no ∧ e.refutes check_199caf521fb5_14.conduct = .yes) ∧
    (review check_199caf521fb5_14 e = .conflict ↔ eligible check_199caf521fb5_14 e ∧
      e.confirms check_199caf521fb5_14.conduct = .yes ∧ e.refutes check_199caf521fb5_14.conduct = .yes) :=
  outcomes check_199caf521fb5_14 e
example : tests check_199caf521fb5_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十四条（节选）　从事和参与社区矫正工作的人员依法开展社区矫正工作，其人身安全和人格尊严受法律保护，任何单位和个人不得非法干预、阻碍其依法开展工作。
禁止事项正反记录核对
-/
def check_510e976a94a3_44 : Rule :=
  ⟨"从事和参与社区矫正工作的人员依法开展社区矫正工作，其人身安全和人格尊严受法律保护，任何单位和个人", .ban, "非法干预、阻碍其依法开展工作"⟩
theorem rule_510e976a94a3_44 (e : Evidence) :
    (review check_510e976a94a3_44 e = present check_510e976a94a3_44.mode ↔ eligible check_510e976a94a3_44 e ∧
      e.confirms check_510e976a94a3_44.conduct = .yes ∧ e.refutes check_510e976a94a3_44.conduct = .no) ∧
    (review check_510e976a94a3_44 e = absent check_510e976a94a3_44.mode ↔ eligible check_510e976a94a3_44 e ∧
      e.confirms check_510e976a94a3_44.conduct = .no ∧ e.refutes check_510e976a94a3_44.conduct = .yes) ∧
    (review check_510e976a94a3_44 e = .conflict ↔ eligible check_510e976a94a3_44 e ∧
      e.confirms check_510e976a94a3_44.conduct = .yes ∧ e.refutes check_510e976a94a3_44.conduct = .yes) :=
  outcomes check_510e976a94a3_44 e
example : tests check_510e976a94a3_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十八条（节选）　从事种子生产经营的，应当具备国家和省规定的条件，并依法办理许可和备案手续。
应为事项正反记录核对
-/
def check_d9e5e12fe0d8_28 : Rule :=
  ⟨"从事种子生产经营的，", .duty, "具备国家和省规定的条件，并依法办理许可和备案手续"⟩
theorem rule_d9e5e12fe0d8_28 (e : Evidence) :
    (review check_d9e5e12fe0d8_28 e = present check_d9e5e12fe0d8_28.mode ↔ eligible check_d9e5e12fe0d8_28 e ∧
      e.confirms check_d9e5e12fe0d8_28.conduct = .yes ∧ e.refutes check_d9e5e12fe0d8_28.conduct = .no) ∧
    (review check_d9e5e12fe0d8_28 e = absent check_d9e5e12fe0d8_28.mode ↔ eligible check_d9e5e12fe0d8_28 e ∧
      e.confirms check_d9e5e12fe0d8_28.conduct = .no ∧ e.refutes check_d9e5e12fe0d8_28.conduct = .yes) ∧
    (review check_d9e5e12fe0d8_28 e = .conflict ↔ eligible check_d9e5e12fe0d8_28 e ∧
      e.confirms check_d9e5e12fe0d8_28.conduct = .yes ∧ e.refutes check_d9e5e12fe0d8_28.conduct = .yes) :=
  outcomes check_d9e5e12fe0d8_28 e
example : tests check_d9e5e12fe0d8_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十七条（节选）　通过电子商务平台销售种子的，经营者应当在销售网页的明显位置显示种子生产经营许可证或者备案文件等，并提供纸质发票或者电子发票等购货凭证或者服务单据。
应为事项正反记录核对
-/
def check_d9e5e12fe0d8_37 : Rule :=
  ⟨"通过电子商务平台销售种子的，经营者", .duty, "在销售网页的明显位置显示种子生产经营许可证或者备案文件等，并提供纸质发票或者电子发票等购货凭证或者服务单据"⟩
theorem rule_d9e5e12fe0d8_37 (e : Evidence) :
    (review check_d9e5e12fe0d8_37 e = present check_d9e5e12fe0d8_37.mode ↔ eligible check_d9e5e12fe0d8_37 e ∧
      e.confirms check_d9e5e12fe0d8_37.conduct = .yes ∧ e.refutes check_d9e5e12fe0d8_37.conduct = .no) ∧
    (review check_d9e5e12fe0d8_37 e = absent check_d9e5e12fe0d8_37.mode ↔ eligible check_d9e5e12fe0d8_37 e ∧
      e.confirms check_d9e5e12fe0d8_37.conduct = .no ∧ e.refutes check_d9e5e12fe0d8_37.conduct = .yes) ∧
    (review check_d9e5e12fe0d8_37 e = .conflict ↔ eligible check_d9e5e12fe0d8_37 e ∧
      e.confirms check_d9e5e12fe0d8_37.conduct = .yes ∧ e.refutes check_d9e5e12fe0d8_37.conduct = .yes) :=
  outcomes check_d9e5e12fe0d8_37 e
example : tests check_d9e5e12fe0d8_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第六条（节选）　科学技术协会应当依靠科技工作者和科普工作者组织开展群众性、社会性、经常性的科普活动，支持和指导有关社会组织和企业事业单位开展科普活动，协助政府制定科普工作规划，为政府科普工作决策提供建议。
应为事项正反记录核对
-/
def check_26cb8dfb4534_6 : Rule :=
  ⟨"科学技术协会", .duty, "依靠科技工作者和科普工作者组织开展群众性、社会性、经常性的科普活动，支持和指导有关社会组织和企业事业单位开展科普活动，协助政府制定科普工作规划，为政府科普工作决策提供建议"⟩
theorem rule_26cb8dfb4534_6 (e : Evidence) :
    (review check_26cb8dfb4534_6 e = present check_26cb8dfb4534_6.mode ↔ eligible check_26cb8dfb4534_6 e ∧
      e.confirms check_26cb8dfb4534_6.conduct = .yes ∧ e.refutes check_26cb8dfb4534_6.conduct = .no) ∧
    (review check_26cb8dfb4534_6 e = absent check_26cb8dfb4534_6.mode ↔ eligible check_26cb8dfb4534_6 e ∧
      e.confirms check_26cb8dfb4534_6.conduct = .no ∧ e.refutes check_26cb8dfb4534_6.conduct = .yes) ∧
    (review check_26cb8dfb4534_6 e = .conflict ↔ eligible check_26cb8dfb4534_6 e ∧
      e.confirms check_26cb8dfb4534_6.conduct = .yes ∧ e.refutes check_26cb8dfb4534_6.conduct = .yes) :=
  outcomes check_26cb8dfb4534_6 e
example : tests check_26cb8dfb4534_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十一条（节选）　精神障碍患者的监护人应当照料患者日常生活，帮助患者在家开展康复和参加社区康复训练，协助社区康复机构开展康复工作。
应为事项正反记录核对
-/
def check_2ea357cf28ea_31 : Rule :=
  ⟨"精神障碍患者的监护人", .duty, "照料患者日常生活，帮助患者在家开展康复和参加社区康复训练，协助社区康复机构开展康复工作"⟩
theorem rule_2ea357cf28ea_31 (e : Evidence) :
    (review check_2ea357cf28ea_31 e = present check_2ea357cf28ea_31.mode ↔ eligible check_2ea357cf28ea_31 e ∧
      e.confirms check_2ea357cf28ea_31.conduct = .yes ∧ e.refutes check_2ea357cf28ea_31.conduct = .no) ∧
    (review check_2ea357cf28ea_31 e = absent check_2ea357cf28ea_31.mode ↔ eligible check_2ea357cf28ea_31 e ∧
      e.confirms check_2ea357cf28ea_31.conduct = .no ∧ e.refutes check_2ea357cf28ea_31.conduct = .yes) ∧
    (review check_2ea357cf28ea_31 e = .conflict ↔ eligible check_2ea357cf28ea_31 e ∧
      e.confirms check_2ea357cf28ea_31.conduct = .yes ∧ e.refutes check_2ea357cf28ea_31.conduct = .yes) :=
  outcomes check_2ea357cf28ea_31 e
example : tests check_2ea357cf28ea_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第四条（节选）　发展老年教育应当以老有所教、老有所学、老有所为、老有所乐为目标，有益于老年人身心健康，提升老年人生活品质，提高思想道德素质和科学文化素质。
应为事项正反记录核对
-/
def check_eee2441a15a0_4 : Rule :=
  ⟨"发展老年教育", .duty, "以老有所教、老有所学、老有所为、老有所乐为目标，有益于老年人身心健康，提升老年人生活品质，提高思想道德素质和科学文化素质"⟩
theorem rule_eee2441a15a0_4 (e : Evidence) :
    (review check_eee2441a15a0_4 e = present check_eee2441a15a0_4.mode ↔ eligible check_eee2441a15a0_4 e ∧
      e.confirms check_eee2441a15a0_4.conduct = .yes ∧ e.refutes check_eee2441a15a0_4.conduct = .no) ∧
    (review check_eee2441a15a0_4 e = absent check_eee2441a15a0_4.mode ↔ eligible check_eee2441a15a0_4 e ∧
      e.confirms check_eee2441a15a0_4.conduct = .no ∧ e.refutes check_eee2441a15a0_4.conduct = .yes) ∧
    (review check_eee2441a15a0_4 e = .conflict ↔ eligible check_eee2441a15a0_4 e ∧
      e.confirms check_eee2441a15a0_4.conduct = .yes ∧ e.refutes check_eee2441a15a0_4.conduct = .yes) :=
  outcomes check_eee2441a15a0_4 e
example : tests check_eee2441a15a0_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十四条（节选）　职业培训可以由相应的职业培训机构、职业学校实施。
可选事项正反记录核对
-/
def check_e10d17b81038_14 : Rule :=
  ⟨"职业培训", .choice, "由相应的职业培训机构、职业学校实施"⟩
theorem rule_e10d17b81038_14 (e : Evidence) :
    (review check_e10d17b81038_14 e = present check_e10d17b81038_14.mode ↔ eligible check_e10d17b81038_14 e ∧
      e.confirms check_e10d17b81038_14.conduct = .yes ∧ e.refutes check_e10d17b81038_14.conduct = .no) ∧
    (review check_e10d17b81038_14 e = absent check_e10d17b81038_14.mode ↔ eligible check_e10d17b81038_14 e ∧
      e.confirms check_e10d17b81038_14.conduct = .no ∧ e.refutes check_e10d17b81038_14.conduct = .yes) ∧
    (review check_e10d17b81038_14 e = .conflict ↔ eligible check_e10d17b81038_14 e ∧
      e.confirms check_e10d17b81038_14.conduct = .yes ∧ e.refutes check_e10d17b81038_14.conduct = .yes) :=
  outcomes check_e10d17b81038_14 e
example : tests check_e10d17b81038_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十四条（节选）　职业教育工作应当作为评价政府履行教育职责的重要内容。
应为事项正反记录核对
-/
def check_e10d17b81038_54 : Rule :=
  ⟨"职业教育工作", .duty, "作为评价政府履行教育职责的重要内容"⟩
theorem rule_e10d17b81038_54 (e : Evidence) :
    (review check_e10d17b81038_54 e = present check_e10d17b81038_54.mode ↔ eligible check_e10d17b81038_54 e ∧
      e.confirms check_e10d17b81038_54.conduct = .yes ∧ e.refutes check_e10d17b81038_54.conduct = .no) ∧
    (review check_e10d17b81038_54 e = absent check_e10d17b81038_54.mode ↔ eligible check_e10d17b81038_54 e ∧
      e.confirms check_e10d17b81038_54.conduct = .no ∧ e.refutes check_e10d17b81038_54.conduct = .yes) ∧
    (review check_e10d17b81038_54 e = .conflict ↔ eligible check_e10d17b81038_54 e ∧
      e.confirms check_e10d17b81038_54.conduct = .yes ∧ e.refutes check_e10d17b81038_54.conduct = .yes) :=
  outcomes check_e10d17b81038_54 e
example : tests check_e10d17b81038_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十九条（节选）　乡镇人民政府、街道办事处、有关人民团体、基层群众性自治组织以及见义勇为人员所在单位，可以依照本条例对见义勇为人员进行表彰和奖励。
可选事项正反记录核对
-/
def check_0e08a8f891a9_19 : Rule :=
  ⟨"乡镇人民政府、街道办事处、有关人民团体、基层群众性自治组织以及见义勇为人员所在单位，", .choice, "依照本条例对见义勇为人员进行表彰和奖励"⟩
theorem rule_0e08a8f891a9_19 (e : Evidence) :
    (review check_0e08a8f891a9_19 e = present check_0e08a8f891a9_19.mode ↔ eligible check_0e08a8f891a9_19 e ∧
      e.confirms check_0e08a8f891a9_19.conduct = .yes ∧ e.refutes check_0e08a8f891a9_19.conduct = .no) ∧
    (review check_0e08a8f891a9_19 e = absent check_0e08a8f891a9_19.mode ↔ eligible check_0e08a8f891a9_19 e ∧
      e.confirms check_0e08a8f891a9_19.conduct = .no ∧ e.refutes check_0e08a8f891a9_19.conduct = .yes) ∧
    (review check_0e08a8f891a9_19 e = .conflict ↔ eligible check_0e08a8f891a9_19 e ∧
      e.confirms check_0e08a8f891a9_19.conduct = .yes ∧ e.refutes check_0e08a8f891a9_19.conduct = .yes) :=
  outcomes check_0e08a8f891a9_19 e
example : tests check_0e08a8f891a9_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十条（节选）　产业园区管理机构编制产业园区总体规划或者区域开发建设规划时，应当进行生态环境影响评价，编写生态环境影响报告书。
应为事项正反记录核对
-/
def check_93c4d81f64b3_10 : Rule :=
  ⟨"产业园区管理机构编制产业园区总体规划或者区域开发建设规划时，", .duty, "进行生态环境影响评价，编写生态环境影响报告书"⟩
theorem rule_93c4d81f64b3_10 (e : Evidence) :
    (review check_93c4d81f64b3_10 e = present check_93c4d81f64b3_10.mode ↔ eligible check_93c4d81f64b3_10 e ∧
      e.confirms check_93c4d81f64b3_10.conduct = .yes ∧ e.refutes check_93c4d81f64b3_10.conduct = .no) ∧
    (review check_93c4d81f64b3_10 e = absent check_93c4d81f64b3_10.mode ↔ eligible check_93c4d81f64b3_10 e ∧
      e.confirms check_93c4d81f64b3_10.conduct = .no ∧ e.refutes check_93c4d81f64b3_10.conduct = .yes) ∧
    (review check_93c4d81f64b3_10 e = .conflict ↔ eligible check_93c4d81f64b3_10 e ∧
      e.confirms check_93c4d81f64b3_10.conduct = .yes ∧ e.refutes check_93c4d81f64b3_10.conduct = .yes) :=
  outcomes check_93c4d81f64b3_10 e
example : tests check_93c4d81f64b3_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十四条（节选）　有关单位、专家和公众的意见与规划的生态环境影响评价结论有重大分歧的，规划编制机关应当采取论证会、听证会等形式进一步论证。
应为事项正反记录核对
-/
def check_93c4d81f64b3_14 : Rule :=
  ⟨"有关单位、专家和公众的意见与规划的生态环境影响评价结论有重大分歧的，规划编制机关", .duty, "采取论证会、听证会等形式进一步论证"⟩
theorem rule_93c4d81f64b3_14 (e : Evidence) :
    (review check_93c4d81f64b3_14 e = present check_93c4d81f64b3_14.mode ↔ eligible check_93c4d81f64b3_14 e ∧
      e.confirms check_93c4d81f64b3_14.conduct = .yes ∧ e.refutes check_93c4d81f64b3_14.conduct = .no) ∧
    (review check_93c4d81f64b3_14 e = absent check_93c4d81f64b3_14.mode ↔ eligible check_93c4d81f64b3_14 e ∧
      e.confirms check_93c4d81f64b3_14.conduct = .no ∧ e.refutes check_93c4d81f64b3_14.conduct = .yes) ∧
    (review check_93c4d81f64b3_14 e = .conflict ↔ eligible check_93c4d81f64b3_14 e ∧
      e.confirms check_93c4d81f64b3_14.conduct = .yes ∧ e.refutes check_93c4d81f64b3_14.conduct = .yes) :=
  outcomes check_93c4d81f64b3_14 e
example : tests check_93c4d81f64b3_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十六条（节选）　申请遗体捐献接受工作的单位，应当经省卫生行政部门审核许可。
应为事项正反记录核对
-/
def check_f5adfa62d31a_16 : Rule :=
  ⟨"申请遗体捐献接受工作的单位，", .duty, "经省卫生行政部门审核许可"⟩
theorem rule_f5adfa62d31a_16 (e : Evidence) :
    (review check_f5adfa62d31a_16 e = present check_f5adfa62d31a_16.mode ↔ eligible check_f5adfa62d31a_16 e ∧
      e.confirms check_f5adfa62d31a_16.conduct = .yes ∧ e.refutes check_f5adfa62d31a_16.conduct = .no) ∧
    (review check_f5adfa62d31a_16 e = absent check_f5adfa62d31a_16.mode ↔ eligible check_f5adfa62d31a_16 e ∧
      e.confirms check_f5adfa62d31a_16.conduct = .no ∧ e.refutes check_f5adfa62d31a_16.conduct = .yes) ∧
    (review check_f5adfa62d31a_16 e = .conflict ↔ eligible check_f5adfa62d31a_16 e ∧
      e.confirms check_f5adfa62d31a_16.conduct = .yes ∧ e.refutes check_f5adfa62d31a_16.conduct = .yes) :=
  outcomes check_f5adfa62d31a_16 e
example : tests check_f5adfa62d31a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第九条（节选）　西海岸新区重大发展事项需要省人民政府及其有关部门综合平衡或者需要报请国务院有关部门批准的，省人民政府及其有关部门应当提供便利。
应为事项正反记录核对
-/
def check_6408202c07ad_9 : Rule :=
  ⟨"西海岸新区重大发展事项需要省人民政府及其有关部门综合平衡或者需要报请国务院有关部门批准的，省人民政府及其有关部门", .duty, "提供便利"⟩
theorem rule_6408202c07ad_9 (e : Evidence) :
    (review check_6408202c07ad_9 e = present check_6408202c07ad_9.mode ↔ eligible check_6408202c07ad_9 e ∧
      e.confirms check_6408202c07ad_9.conduct = .yes ∧ e.refutes check_6408202c07ad_9.conduct = .no) ∧
    (review check_6408202c07ad_9 e = absent check_6408202c07ad_9.mode ↔ eligible check_6408202c07ad_9 e ∧
      e.confirms check_6408202c07ad_9.conduct = .no ∧ e.refutes check_6408202c07ad_9.conduct = .yes) ∧
    (review check_6408202c07ad_9 e = .conflict ↔ eligible check_6408202c07ad_9 e ∧
      e.confirms check_6408202c07ad_9.conduct = .yes ∧ e.refutes check_6408202c07ad_9.conduct = .yes) :=
  outcomes check_6408202c07ad_9 e
example : tests check_6408202c07ad_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第二十四条（节选）　高新区财政安排的应用技术研究与开发资金应当逐年增长。
应为事项正反记录核对
-/
def check_320154dd1bad_24 : Rule :=
  ⟨"高新区财政安排的应用技术研究与开发资金", .duty, "逐年增长"⟩
theorem rule_320154dd1bad_24 (e : Evidence) :
    (review check_320154dd1bad_24 e = present check_320154dd1bad_24.mode ↔ eligible check_320154dd1bad_24 e ∧
      e.confirms check_320154dd1bad_24.conduct = .yes ∧ e.refutes check_320154dd1bad_24.conduct = .no) ∧
    (review check_320154dd1bad_24 e = absent check_320154dd1bad_24.mode ↔ eligible check_320154dd1bad_24 e ∧
      e.confirms check_320154dd1bad_24.conduct = .no ∧ e.refutes check_320154dd1bad_24.conduct = .yes) ∧
    (review check_320154dd1bad_24 e = .conflict ↔ eligible check_320154dd1bad_24 e ∧
      e.confirms check_320154dd1bad_24.conduct = .yes ∧ e.refutes check_320154dd1bad_24.conduct = .yes) :=
  outcomes check_320154dd1bad_24 e
example : tests check_320154dd1bad_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十五条（节选）　高速公路经营企业可以依照法律、行政法规的规定发行股票、公司债券筹集资金。
可选事项正反记录核对
-/
def check_f7c97ebb36e0_15 : Rule :=
  ⟨"高速公路经营企业", .choice, "依照法律、行政法规的规定发行股票、公司债券筹集资金"⟩
theorem rule_f7c97ebb36e0_15 (e : Evidence) :
    (review check_f7c97ebb36e0_15 e = present check_f7c97ebb36e0_15.mode ↔ eligible check_f7c97ebb36e0_15 e ∧
      e.confirms check_f7c97ebb36e0_15.conduct = .yes ∧ e.refutes check_f7c97ebb36e0_15.conduct = .no) ∧
    (review check_f7c97ebb36e0_15 e = absent check_f7c97ebb36e0_15.mode ↔ eligible check_f7c97ebb36e0_15 e ∧
      e.confirms check_f7c97ebb36e0_15.conduct = .no ∧ e.refutes check_f7c97ebb36e0_15.conduct = .yes) ∧
    (review check_f7c97ebb36e0_15 e = .conflict ↔ eligible check_f7c97ebb36e0_15 e ∧
      e.confirms check_f7c97ebb36e0_15.conduct = .yes ∧ e.refutes check_f7c97ebb36e0_15.conduct = .yes) :=
  outcomes check_f7c97ebb36e0_15 e
example : tests check_f7c97ebb36e0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十四条（节选）　特殊情况下，省防汛指挥机构可以宣布提前或者延长汛期时间。
可选事项正反记录核对
-/
def check_cf0311615987_24 : Rule :=
  ⟨"特殊情况下，省防汛指挥机构", .choice, "宣布提前或者延长汛期时间"⟩
theorem rule_cf0311615987_24 (e : Evidence) :
    (review check_cf0311615987_24 e = present check_cf0311615987_24.mode ↔ eligible check_cf0311615987_24 e ∧
      e.confirms check_cf0311615987_24.conduct = .yes ∧ e.refutes check_cf0311615987_24.conduct = .no) ∧
    (review check_cf0311615987_24 e = absent check_cf0311615987_24.mode ↔ eligible check_cf0311615987_24 e ∧
      e.confirms check_cf0311615987_24.conduct = .no ∧ e.refutes check_cf0311615987_24.conduct = .yes) ∧
    (review check_cf0311615987_24 e = .conflict ↔ eligible check_cf0311615987_24 e ∧
      e.confirms check_cf0311615987_24.conduct = .yes ∧ e.refutes check_cf0311615987_24.conduct = .yes) :=
  outcomes check_cf0311615987_24 e
example : tests check_cf0311615987_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
