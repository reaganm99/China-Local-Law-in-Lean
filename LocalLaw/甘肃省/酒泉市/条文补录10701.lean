import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十二条（节选）　编制城市绿化规划应当结合城市的性质、规模、功能、人文、自然条件等，充分体现城市规划区林地、草地、水域、湿地等自然生态敏感区域的建设和保护，利用原有地形、地貌、水体、植被和历史文化遗址等条件，合理配置各类城市绿地，充分发挥其生态保护、休闲游憩、文化传承、避险防灾、雨水吸纳、空气净化、噪音消减等功能。
主语或事项与履行记录
-/
def check_bd3a2edd12a5_12 : Rule :=
  ⟨"编制城市绿化规划", .subject, "应当结合城市的性质、规模、功能、人文、自然条件等，充分体现城市规划区林地、草地、水域、湿地等自然生态敏感区域的建设和保护，利用原有地形、地貌、水体、植被和历史文化遗址等条件，合理配置各类城市绿地，充分发挥其生态保护、休闲游憩、文化传承、避险防灾、雨水吸纳、空气净化、噪音消减等功能"⟩
theorem rule_bd3a2edd12a5_12 (e : Evidence) :
    review check_bd3a2edd12a5_12 e = .supports ↔ e.scope check_bd3a2edd12a5_12.lead = .yes ∧
      e.subject check_bd3a2edd12a5_12.lead = .yes ∧ frameMatches check_bd3a2edd12a5_12 e = .yes ∧ e.excepted = .no ∧
      found check_bd3a2edd12a5_12 e true = true ∧ found check_bd3a2edd12a5_12 e false = false :=
  support_iff check_bd3a2edd12a5_12 e
set_option maxRecDepth 4096 in
example : tests check_bd3a2edd12a5_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十四条（节选）　驾驶或者乘坐电动车上道路行驶，应当规范佩戴安全头盔或者按规定使用安全带。
主语或事项与履行记录
-/
def check_dd769864939c_24 : Rule :=
  ⟨"驾驶或者乘坐电动车上道路行驶，", .subject, "应当规范佩戴安全头盔或者按规定使用安全带"⟩
theorem rule_dd769864939c_24 (e : Evidence) :
    review check_dd769864939c_24 e = .supports ↔ e.scope check_dd769864939c_24.lead = .yes ∧
      e.subject check_dd769864939c_24.lead = .yes ∧ frameMatches check_dd769864939c_24 e = .yes ∧ e.excepted = .no ∧
      found check_dd769864939c_24 e true = true ∧ found check_dd769864939c_24 e false = false :=
  support_iff check_dd769864939c_24 e
example : tests check_dd769864939c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十一条（节选）　供水规模在1000人以上的集中式饮用水水源应当合理划定水源保护区。
主语或事项与履行记录
-/
def check_0d34ae0a35ec_11 : Rule :=
  ⟨"供水规模在1000人以上的集中式饮用水水源", .subject, "应当合理划定水源保护区"⟩
theorem rule_0d34ae0a35ec_11 (e : Evidence) :
    review check_0d34ae0a35ec_11 e = .supports ↔ e.scope check_0d34ae0a35ec_11.lead = .yes ∧
      e.subject check_0d34ae0a35ec_11.lead = .yes ∧ frameMatches check_0d34ae0a35ec_11 e = .yes ∧ e.excepted = .no ∧
      found check_0d34ae0a35ec_11 e true = true ∧ found check_0d34ae0a35ec_11 e false = false :=
  support_iff check_0d34ae0a35ec_11 e
example : tests check_0d34ae0a35ec_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
