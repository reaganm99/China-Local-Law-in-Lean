import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第七条（节选）　城市新建、改建、扩建工程的配套绿化，应当与建设项目同步规划、同步建设、同步交付使用。
主语或事项与履行记录
-/
def check_95a3f9332520_7 : Rule :=
  ⟨"城市新建、改建、扩建工程的配套绿化，", .subject, "应当与建设项目同步规划、同步建设、同步交付使用"⟩
theorem rule_95a3f9332520_7 (e : Evidence) :
    review check_95a3f9332520_7 e = .supports ↔ e.scope check_95a3f9332520_7.lead = .yes ∧
      e.subject check_95a3f9332520_7.lead = .yes ∧ frameMatches check_95a3f9332520_7 e = .yes ∧ e.excepted = .no ∧
      found check_95a3f9332520_7 e true = true ∧ found check_95a3f9332520_7 e false = false :=
  support_iff check_95a3f9332520_7 e
example : tests check_95a3f9332520_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十七条（节选）　西溪河场镇岸线的利用，应当结合实施新型城镇化战略，统筹布局基础设施、服务设施，改善人居环境，打造场镇生态休闲走廊。
主语或事项与履行记录
-/
def check_35c5acb87b53_17 : Rule :=
  ⟨"西溪河场镇岸线的利用，", .subject, "应当结合实施新型城镇化战略，统筹布局基础设施、服务设施，改善人居环境，打造场镇生态休闲走廊"⟩
theorem rule_35c5acb87b53_17 (e : Evidence) :
    review check_35c5acb87b53_17 e = .supports ↔ e.scope check_35c5acb87b53_17.lead = .yes ∧
      e.subject check_35c5acb87b53_17.lead = .yes ∧ frameMatches check_35c5acb87b53_17 e = .yes ∧ e.excepted = .no ∧
      found check_35c5acb87b53_17 e true = true ∧ found check_35c5acb87b53_17 e false = false :=
  support_iff check_35c5acb87b53_17 e
example : tests check_35c5acb87b53_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十九条（节选）　西溪河全民水库岸线的利用，应当突出保护优先的原则，加强绿地湿地建设，打造生态涵养区，保障饮用水源安全。
主语或事项与履行记录
-/
def check_35c5acb87b53_19 : Rule :=
  ⟨"西溪河全民水库岸线的利用，", .subject, "应当突出保护优先的原则，加强绿地湿地建设，打造生态涵养区，保障饮用水源安全"⟩
theorem rule_35c5acb87b53_19 (e : Evidence) :
    review check_35c5acb87b53_19 e = .supports ↔ e.scope check_35c5acb87b53_19.lead = .yes ∧
      e.subject check_35c5acb87b53_19.lead = .yes ∧ frameMatches check_35c5acb87b53_19 e = .yes ∧ e.excepted = .no ∧
      found check_35c5acb87b53_19 e true = true ∧ found check_35c5acb87b53_19 e false = false :=
  support_iff check_35c5acb87b53_19 e
example : tests check_35c5acb87b53_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第四十二条（节选）　邓小平故里管理局制定重要保护管理措施，应当事前听取相关乡镇人民政府、街道办事处、村（居）委会、集体经济组织、村（居）民代表和其他公众的意见。
主语或事项与履行记录
-/
def check_23d23624f703_42 : Rule :=
  ⟨"邓小平故里管理局制定重要保护管理措施，", .subject, "应当事前听取相关乡镇人民政府、街道办事处、村（居）委会、集体经济组织、村（居）民代表和其他公众的意见"⟩
theorem rule_23d23624f703_42 (e : Evidence) :
    review check_23d23624f703_42 e = .supports ↔ e.scope check_23d23624f703_42.lead = .yes ∧
      e.subject check_23d23624f703_42.lead = .yes ∧ frameMatches check_23d23624f703_42 e = .yes ∧ e.excepted = .no ∧
      found check_23d23624f703_42 e true = true ∧ found check_23d23624f703_42 e false = false :=
  support_iff check_23d23624f703_42 e
example : tests check_23d23624f703_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
