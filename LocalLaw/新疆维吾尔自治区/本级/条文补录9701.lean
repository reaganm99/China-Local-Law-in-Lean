import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六条（节选）　自治区级立法应当以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_a43a4efdddf9_6 : Rule :=
  ⟨"自治区级立法", .duty, "以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设"⟩
theorem rule_a43a4efdddf9_6 (e : Evidence) :
    (review check_a43a4efdddf9_6 e = present check_a43a4efdddf9_6.mode ↔ eligible check_a43a4efdddf9_6 e ∧
      e.confirms check_a43a4efdddf9_6.conduct = .yes ∧ e.refutes check_a43a4efdddf9_6.conduct = .no) ∧
    (review check_a43a4efdddf9_6 e = absent check_a43a4efdddf9_6.mode ↔ eligible check_a43a4efdddf9_6 e ∧
      e.confirms check_a43a4efdddf9_6.conduct = .no ∧ e.refutes check_a43a4efdddf9_6.conduct = .yes) ∧
    (review check_a43a4efdddf9_6 e = .conflict ↔ eligible check_a43a4efdddf9_6 e ∧
      e.confirms check_a43a4efdddf9_6.conduct = .yes ∧ e.refutes check_a43a4efdddf9_6.conduct = .yes) :=
  outcomes check_a43a4efdddf9_6 e
example : tests check_a43a4efdddf9_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十二条（节选）　常务委员会会议审议法规案时，经主任会议决定，公民可以到会旁听。
可选事项正反记录核对
-/
def check_a43a4efdddf9_42 : Rule :=
  ⟨"常务委员会会议审议法规案时，经主任会议决定，公民", .choice, "到会旁听"⟩
theorem rule_a43a4efdddf9_42 (e : Evidence) :
    (review check_a43a4efdddf9_42 e = present check_a43a4efdddf9_42.mode ↔ eligible check_a43a4efdddf9_42 e ∧
      e.confirms check_a43a4efdddf9_42.conduct = .yes ∧ e.refutes check_a43a4efdddf9_42.conduct = .no) ∧
    (review check_a43a4efdddf9_42 e = absent check_a43a4efdddf9_42.mode ↔ eligible check_a43a4efdddf9_42 e ∧
      e.confirms check_a43a4efdddf9_42.conduct = .no ∧ e.refutes check_a43a4efdddf9_42.conduct = .yes) ∧
    (review check_a43a4efdddf9_42 e = .conflict ↔ eligible check_a43a4efdddf9_42 e ∧
      e.confirms check_a43a4efdddf9_42.conduct = .yes ∧ e.refutes check_a43a4efdddf9_42.conduct = .yes) :=
  outcomes check_a43a4efdddf9_42 e
example : tests check_a43a4efdddf9_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第八条（节选）　自治区人民代表大会常务委员会在自治区人民代表大会会议举行的一个月前，应当将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表。
应为事项正反记录核对
-/
def check_f8fbae7d799a_8 : Rule :=
  ⟨"自治区人民代表大会常务委员会在自治区人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表"⟩
theorem rule_f8fbae7d799a_8 (e : Evidence) :
    (review check_f8fbae7d799a_8 e = present check_f8fbae7d799a_8.mode ↔ eligible check_f8fbae7d799a_8 e ∧
      e.confirms check_f8fbae7d799a_8.conduct = .yes ∧ e.refutes check_f8fbae7d799a_8.conduct = .no) ∧
    (review check_f8fbae7d799a_8 e = absent check_f8fbae7d799a_8.mode ↔ eligible check_f8fbae7d799a_8 e ∧
      e.confirms check_f8fbae7d799a_8.conduct = .no ∧ e.refutes check_f8fbae7d799a_8.conduct = .yes) ∧
    (review check_f8fbae7d799a_8 e = .conflict ↔ eligible check_f8fbae7d799a_8 e ∧
      e.confirms check_f8fbae7d799a_8.conduct = .yes ∧ e.refutes check_f8fbae7d799a_8.conduct = .yes) :=
  outcomes check_f8fbae7d799a_8 e
example : tests check_f8fbae7d799a_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十二条（节选）　各类宗教团体、宗教院校、宗教活动场所应当坚持我国宗教中国化方向，开展国旗、宪法和法律法规、社会主义核心价值观、中华优秀传统文化进宗教活动场所活动，自觉抵制非法宗教活动，抵御宗教极端思想渗透。
应为事项正反记录核对
-/
def check_4959a571f2ad_32 : Rule :=
  ⟨"各类宗教团体、宗教院校、宗教活动场所", .duty, "坚持我国宗教中国化方向，开展国旗、宪法和法律法规、社会主义核心价值观、中华优秀传统文化进宗教活动场所活动，自觉抵制非法宗教活动，抵御宗教极端思想渗透"⟩
theorem rule_4959a571f2ad_32 (e : Evidence) :
    (review check_4959a571f2ad_32 e = present check_4959a571f2ad_32.mode ↔ eligible check_4959a571f2ad_32 e ∧
      e.confirms check_4959a571f2ad_32.conduct = .yes ∧ e.refutes check_4959a571f2ad_32.conduct = .no) ∧
    (review check_4959a571f2ad_32 e = absent check_4959a571f2ad_32.mode ↔ eligible check_4959a571f2ad_32 e ∧
      e.confirms check_4959a571f2ad_32.conduct = .no ∧ e.refutes check_4959a571f2ad_32.conduct = .yes) ∧
    (review check_4959a571f2ad_32 e = .conflict ↔ eligible check_4959a571f2ad_32 e ∧
      e.confirms check_4959a571f2ad_32.conduct = .yes ∧ e.refutes check_4959a571f2ad_32.conduct = .yes) :=
  outcomes check_4959a571f2ad_32 e
example : tests check_4959a571f2ad_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十三条（节选）　各类企事业单位、新经济组织、社会组织应当将民族团结进步创建融入企事业管理和文化建设，推进民族团结进步模范企事业单位、模范班组建设，发挥吸纳各族群众就业的主渠道作用，履行加强民族团结、维护社会稳定的社会责任。
应为事项正反记录核对
-/
def check_4959a571f2ad_33 : Rule :=
  ⟨"各类企事业单位、新经济组织、社会组织", .duty, "将民族团结进步创建融入企事业管理和文化建设，推进民族团结进步模范企事业单位、模范班组建设，发挥吸纳各族群众就业的主渠道作用，履行加强民族团结、维护社会稳定的社会责任"⟩
theorem rule_4959a571f2ad_33 (e : Evidence) :
    (review check_4959a571f2ad_33 e = present check_4959a571f2ad_33.mode ↔ eligible check_4959a571f2ad_33 e ∧
      e.confirms check_4959a571f2ad_33.conduct = .yes ∧ e.refutes check_4959a571f2ad_33.conduct = .no) ∧
    (review check_4959a571f2ad_33 e = absent check_4959a571f2ad_33.mode ↔ eligible check_4959a571f2ad_33 e ∧
      e.confirms check_4959a571f2ad_33.conduct = .no ∧ e.refutes check_4959a571f2ad_33.conduct = .yes) ∧
    (review check_4959a571f2ad_33 e = .conflict ↔ eligible check_4959a571f2ad_33 e ∧
      e.confirms check_4959a571f2ad_33.conduct = .yes ∧ e.refutes check_4959a571f2ad_33.conduct = .yes) :=
  outcomes check_4959a571f2ad_33 e
example : tests check_4959a571f2ad_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十九条（节选）　调解组织应当在办公场所醒目位置公布调解规范、流程等内容，为当事人提供清晰、便捷的途径引导。
应为事项正反记录核对
-/
def check_ddd6bba47abd_29 : Rule :=
  ⟨"调解组织", .duty, "在办公场所醒目位置公布调解规范、流程等内容，为当事人提供清晰、便捷的途径引导"⟩
theorem rule_ddd6bba47abd_29 (e : Evidence) :
    (review check_ddd6bba47abd_29 e = present check_ddd6bba47abd_29.mode ↔ eligible check_ddd6bba47abd_29 e ∧
      e.confirms check_ddd6bba47abd_29.conduct = .yes ∧ e.refutes check_ddd6bba47abd_29.conduct = .no) ∧
    (review check_ddd6bba47abd_29 e = absent check_ddd6bba47abd_29.mode ↔ eligible check_ddd6bba47abd_29 e ∧
      e.confirms check_ddd6bba47abd_29.conduct = .no ∧ e.refutes check_ddd6bba47abd_29.conduct = .yes) ∧
    (review check_ddd6bba47abd_29 e = .conflict ↔ eligible check_ddd6bba47abd_29 e ∧
      e.confirms check_ddd6bba47abd_29.conduct = .yes ∧ e.refutes check_ddd6bba47abd_29.conduct = .yes) :=
  outcomes check_ddd6bba47abd_29 e
example : tests check_ddd6bba47abd_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十六条（节选）　当事人不同意调解或者调解不成的，应当引导当事人通过其他途径化解纠纷。
应为事项正反记录核对
-/
def check_ddd6bba47abd_36 : Rule :=
  ⟨"当事人不同意调解或者调解不成的，", .duty, "引导当事人通过其他途径化解纠纷"⟩
theorem rule_ddd6bba47abd_36 (e : Evidence) :
    (review check_ddd6bba47abd_36 e = present check_ddd6bba47abd_36.mode ↔ eligible check_ddd6bba47abd_36 e ∧
      e.confirms check_ddd6bba47abd_36.conduct = .yes ∧ e.refutes check_ddd6bba47abd_36.conduct = .no) ∧
    (review check_ddd6bba47abd_36 e = absent check_ddd6bba47abd_36.mode ↔ eligible check_ddd6bba47abd_36 e ∧
      e.confirms check_ddd6bba47abd_36.conduct = .no ∧ e.refutes check_ddd6bba47abd_36.conduct = .yes) ∧
    (review check_ddd6bba47abd_36 e = .conflict ↔ eligible check_ddd6bba47abd_36 e ∧
      e.confirms check_ddd6bba47abd_36.conduct = .yes ∧ e.refutes check_ddd6bba47abd_36.conduct = .yes) :=
  outcomes check_ddd6bba47abd_36 e
example : tests check_ddd6bba47abd_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四十条（节选）　矛盾纠纷多元化解责任主体应当对其调解或者委托调解达成的和解协议、调解协议履行情况进行监督和回访，督促和确认当事人履行约定的义务，促进调解协议履行。
应为事项正反记录核对
-/
def check_ddd6bba47abd_40 : Rule :=
  ⟨"矛盾纠纷多元化解责任主体", .duty, "对其调解或者委托调解达成的和解协议、调解协议履行情况进行监督和回访，督促和确认当事人履行约定的义务，促进调解协议履行"⟩
theorem rule_ddd6bba47abd_40 (e : Evidence) :
    (review check_ddd6bba47abd_40 e = present check_ddd6bba47abd_40.mode ↔ eligible check_ddd6bba47abd_40 e ∧
      e.confirms check_ddd6bba47abd_40.conduct = .yes ∧ e.refutes check_ddd6bba47abd_40.conduct = .no) ∧
    (review check_ddd6bba47abd_40 e = absent check_ddd6bba47abd_40.mode ↔ eligible check_ddd6bba47abd_40 e ∧
      e.confirms check_ddd6bba47abd_40.conduct = .no ∧ e.refutes check_ddd6bba47abd_40.conduct = .yes) ∧
    (review check_ddd6bba47abd_40 e = .conflict ↔ eligible check_ddd6bba47abd_40 e ∧
      e.confirms check_ddd6bba47abd_40.conduct = .yes ∧ e.refutes check_ddd6bba47abd_40.conduct = .yes) :=
  outcomes check_ddd6bba47abd_40 e
example : tests check_ddd6bba47abd_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
