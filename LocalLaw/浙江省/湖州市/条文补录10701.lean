import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第九条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_1a654801c6bd_9 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_1a654801c6bd_9 (e : Evidence) :
    review check_1a654801c6bd_9 e = .supports ↔ e.scope check_1a654801c6bd_9.lead = .yes ∧
      e.subject check_1a654801c6bd_9.lead = .yes ∧ frameMatches check_1a654801c6bd_9 e = .yes ∧ e.excepted = .no ∧
      found check_1a654801c6bd_9 e true = true ∧ found check_1a654801c6bd_9 e false = false :=
  support_iff check_1a654801c6bd_9 e
example : tests check_1a654801c6bd_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十六条（节选）　常务委员会公告及其颁布的地方性法规，应当在湖州市人民代表大会常务委员会公报和湖州人大网以及《湖州日报》上全文刊载。
主语或事项与履行记录
-/
def check_1a654801c6bd_46 : Rule :=
  ⟨"常务委员会公告及其颁布的地方性法规，", .subject, "应当在湖州市人民代表大会常务委员会公报和湖州人大网以及《湖州日报》上全文刊载"⟩
theorem rule_1a654801c6bd_46 (e : Evidence) :
    review check_1a654801c6bd_46 e = .supports ↔ e.scope check_1a654801c6bd_46.lead = .yes ∧
      e.subject check_1a654801c6bd_46.lead = .yes ∧ frameMatches check_1a654801c6bd_46 e = .yes ∧ e.excepted = .no ∧
      found check_1a654801c6bd_46 e true = true ∧ found check_1a654801c6bd_46 e false = false :=
  support_iff check_1a654801c6bd_46 e
example : tests check_1a654801c6bd_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第三条（节选）　大气污染防治应当以习近平生态文明思想为指引，践行绿水青山就是金山银山理念，坚持协同推进降碳、减污、扩绿、增长，坚持精准治污、科学治污、依法治污，坚持细颗粒物、臭氧等污染物协同控制，建设清新空气示范区，以高水平保护支撑高质量发展。
主语或事项与履行记录
-/
def check_7dcdbfa21c99_3 : Rule :=
  ⟨"大气污染防治", .subject, "应当以习近平生态文明思想为指引，践行绿水青山就是金山银山理念，坚持协同推进降碳、减污、扩绿、增长，坚持精准治污、科学治污、依法治污，坚持细颗粒物、臭氧等污染物协同控制，建设清新空气示范区，以高水平保护支撑高质量发展"⟩
theorem rule_7dcdbfa21c99_3 (e : Evidence) :
    review check_7dcdbfa21c99_3 e = .supports ↔ e.scope check_7dcdbfa21c99_3.lead = .yes ∧
      e.subject check_7dcdbfa21c99_3.lead = .yes ∧ frameMatches check_7dcdbfa21c99_3 e = .yes ∧ e.excepted = .no ∧
      found check_7dcdbfa21c99_3 e true = true ∧ found check_7dcdbfa21c99_3 e false = false :=
  support_iff check_7dcdbfa21c99_3 e
set_option maxRecDepth 4096 in
example : tests check_7dcdbfa21c99_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第十四条（节选）　筹备经费应当专户储存，专款专用。
主语或事项与履行记录
-/
def check_4b20664d0edc_14 : Rule :=
  ⟨"筹备经费", .subject, "应当专户储存，专款专用"⟩
theorem rule_4b20664d0edc_14 (e : Evidence) :
    review check_4b20664d0edc_14 e = .supports ↔ e.scope check_4b20664d0edc_14.lead = .yes ∧
      e.subject check_4b20664d0edc_14.lead = .yes ∧ frameMatches check_4b20664d0edc_14 e = .yes ∧ e.excepted = .no ∧
      found check_4b20664d0edc_14 e true = true ∧ found check_4b20664d0edc_14 e false = false :=
  support_iff check_4b20664d0edc_14 e
example : tests check_4b20664d0edc_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第五条（节选）　金融机构、地方金融组织提供金融产品和服务,应当有利于节约资源、保护生态环境、应对气候变化,推进生态资源、资产、资本的高效整合利用。
主语或事项与履行记录
-/
def check_27125dec9468_5 : Rule :=
  ⟨"金融机构、地方金融组织提供金融产品和服务,", .subject, "应当有利于节约资源、保护生态环境、应对气候变化,推进生态资源、资产、资本的高效整合利用"⟩
theorem rule_27125dec9468_5 (e : Evidence) :
    review check_27125dec9468_5 e = .supports ↔ e.scope check_27125dec9468_5.lead = .yes ∧
      e.subject check_27125dec9468_5.lead = .yes ∧ frameMatches check_27125dec9468_5 e = .yes ∧ e.excepted = .no ∧
      found check_27125dec9468_5 e true = true ∧ found check_27125dec9468_5 e false = false :=
  support_iff check_27125dec9468_5 e
example : tests check_27125dec9468_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
