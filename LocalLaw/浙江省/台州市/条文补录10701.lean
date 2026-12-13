import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十七条（节选）　各级国家机关组织的涉及企业的表彰奖励活动，应当在同等条件下优先表彰奖励或者推荐信用较好的企业，限制表彰奖励或者推荐被列入严重失信名单的企业。
主语或事项与履行记录
-/
def check_e1917e0f8ae2_27 : Rule :=
  ⟨"各级国家机关组织的涉及企业的表彰奖励活动，", .subject, "应当在同等条件下优先表彰奖励或者推荐信用较好的企业，限制表彰奖励或者推荐被列入严重失信名单的企业"⟩
theorem rule_e1917e0f8ae2_27 (e : Evidence) :
    review check_e1917e0f8ae2_27 e = .supports ↔ e.scope check_e1917e0f8ae2_27.lead = .yes ∧
      e.subject check_e1917e0f8ae2_27.lead = .yes ∧ frameMatches check_e1917e0f8ae2_27 e = .yes ∧ e.excepted = .no ∧
      found check_e1917e0f8ae2_27 e true = true ∧ found check_e1917e0f8ae2_27 e false = false :=
  support_iff check_e1917e0f8ae2_27 e
example : tests check_e1917e0f8ae2_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第九条（节选）　传统村落保护和利用应当调动村民参与的积极性，保障村民的合法权益。
主语或事项与履行记录
-/
def check_eb7ff3bd2059_9 : Rule :=
  ⟨"传统村落保护和利用", .subject, "应当调动村民参与的积极性，保障村民的合法权益"⟩
theorem rule_eb7ff3bd2059_9 (e : Evidence) :
    review check_eb7ff3bd2059_9 e = .supports ↔ e.scope check_eb7ff3bd2059_9.lead = .yes ∧
      e.subject check_eb7ff3bd2059_9.lead = .yes ∧ frameMatches check_eb7ff3bd2059_9 e = .yes ∧ e.excepted = .no ∧
      found check_eb7ff3bd2059_9 e true = true ∧ found check_eb7ff3bd2059_9 e false = false :=
  support_iff check_eb7ff3bd2059_9 e
example : tests check_eb7ff3bd2059_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第九条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高法规草案质量。
主语或事项与履行记录
-/
def check_53d701852949_9 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高法规草案质量"⟩
theorem rule_53d701852949_9 (e : Evidence) :
    review check_53d701852949_9 e = .supports ↔ e.scope check_53d701852949_9.lead = .yes ∧
      e.subject check_53d701852949_9.lead = .yes ∧ frameMatches check_53d701852949_9 e = .yes ∧ e.excepted = .no ∧
      found check_53d701852949_9 e true = true ∧ found check_53d701852949_9 e false = false :=
  support_iff check_53d701852949_9 e
example : tests check_53d701852949_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十六条（节选）　常务委员会公告及颁布的地方性法规，应当在台州市人民代表大会常务委员会公报和台州人大网以及《台州日报》上全文刊载。
主语或事项与履行记录
-/
def check_53d701852949_46 : Rule :=
  ⟨"常务委员会公告及颁布的地方性法规，", .subject, "应当在台州市人民代表大会常务委员会公报和台州人大网以及《台州日报》上全文刊载"⟩
theorem rule_53d701852949_46 (e : Evidence) :
    review check_53d701852949_46 e = .supports ↔ e.scope check_53d701852949_46.lead = .yes ∧
      e.subject check_53d701852949_46.lead = .yes ∧ frameMatches check_53d701852949_46 e = .yes ∧ e.excepted = .no ∧
      found check_53d701852949_46 e true = true ∧ found check_53d701852949_46 e false = false :=
  support_iff check_53d701852949_46 e
example : tests check_53d701852949_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
