import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_f406f8e72cc4_10 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_f406f8e72cc4_10 (e : Evidence) :
    review check_f406f8e72cc4_10 e = .supports ↔ e.scope check_f406f8e72cc4_10.lead = .yes ∧
      e.subject check_f406f8e72cc4_10.lead = .yes ∧ frameMatches check_f406f8e72cc4_10 e = .yes ∧ e.excepted = .no ∧
      found check_f406f8e72cc4_10 e true = true ∧ found check_f406f8e72cc4_10 e false = false :=
  support_iff check_f406f8e72cc4_10 e
example : tests check_f406f8e72cc4_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十八条（节选）　社会福利事业彩票公益金的百分之五十五以上应当主要用于发展养老服务,重点支持居家养老和医养康养相结合服务。
主语或事项与履行记录
-/
def check_85b183fcd6e9_28 : Rule :=
  ⟨"社会福利事业彩票公益金的百分之五十五以上", .subject, "应当主要用于发展养老服务,重点支持居家养老和医养康养相结合服务"⟩
theorem rule_85b183fcd6e9_28 (e : Evidence) :
    review check_85b183fcd6e9_28 e = .supports ↔ e.scope check_85b183fcd6e9_28.lead = .yes ∧
      e.subject check_85b183fcd6e9_28.lead = .yes ∧ frameMatches check_85b183fcd6e9_28 e = .yes ∧ e.excepted = .no ∧
      found check_85b183fcd6e9_28 e true = true ∧ found check_85b183fcd6e9_28 e false = false :=
  support_iff check_85b183fcd6e9_28 e
example : tests check_85b183fcd6e9_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三条（节选）　科技创新促进应当坚持以政府为主导、企业为主体、市场为导向和产学研联动、全社会参与的原则，重点围绕发展海洋经济，完善创新体系，培育创新主体，培养创新人才，优化创新环境。
主语或事项与履行记录
-/
def check_f721f1f9ba54_3 : Rule :=
  ⟨"科技创新促进", .subject, "应当坚持以政府为主导、企业为主体、市场为导向和产学研联动、全社会参与的原则，重点围绕发展海洋经济，完善创新体系，培育创新主体，培养创新人才，优化创新环境"⟩
theorem rule_f721f1f9ba54_3 (e : Evidence) :
    review check_f721f1f9ba54_3 e = .supports ↔ e.scope check_f721f1f9ba54_3.lead = .yes ∧
      e.subject check_f721f1f9ba54_3.lead = .yes ∧ frameMatches check_f721f1f9ba54_3 e = .yes ∧ e.excepted = .no ∧
      found check_f721f1f9ba54_3 e true = true ∧ found check_f721f1f9ba54_3 e false = false :=
  support_iff check_f721f1f9ba54_3 e
example : tests check_f721f1f9ba54_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十四条（节选）　专职网格员应当拥护中国共产党领导,遵守法律、法规,具备履行职责的身体条件。
主语或事项与履行记录
-/
def check_17ccaf099dbb_14 : Rule :=
  ⟨"专职网格员", .subject, "应当拥护中国共产党领导,遵守法律、法规,具备履行职责的身体条件"⟩
theorem rule_17ccaf099dbb_14 (e : Evidence) :
    review check_17ccaf099dbb_14 e = .supports ↔ e.scope check_17ccaf099dbb_14.lead = .yes ∧
      e.subject check_17ccaf099dbb_14.lead = .yes ∧ frameMatches check_17ccaf099dbb_14 e = .yes ∧ e.excepted = .no ∧
      found check_17ccaf099dbb_14 e true = true ∧ found check_17ccaf099dbb_14 e false = false :=
  support_iff check_17ccaf099dbb_14 e
example : tests check_17ccaf099dbb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
