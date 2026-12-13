import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十二条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_9b09218cc756_12 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_9b09218cc756_12 (e : Evidence) :
    review check_9b09218cc756_12 e = .supports ↔ e.scope check_9b09218cc756_12.lead = .yes ∧
      e.subject check_9b09218cc756_12.lead = .yes ∧ frameMatches check_9b09218cc756_12 e = .yes ∧ e.excepted = .no ∧
      found check_9b09218cc756_12 e true = true ∧ found check_9b09218cc756_12 e false = false :=
  support_iff check_9b09218cc756_12 e
example : tests check_9b09218cc756_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二条（节选）　大气污染防治，应当以改善大气环境质量为目标，遵循源头治理、规划先行，公众参与、标本兼治的原则，实行污染物总量控制、多污染物协同控制和区域联防联控机制。
主语或事项与履行记录
-/
def check_ff0cf2901f4f_2 : Rule :=
  ⟨"大气污染防治，", .subject, "应当以改善大气环境质量为目标，遵循源头治理、规划先行，公众参与、标本兼治的原则，实行污染物总量控制、多污染物协同控制和区域联防联控机制"⟩
theorem rule_ff0cf2901f4f_2 (e : Evidence) :
    review check_ff0cf2901f4f_2 e = .supports ↔ e.scope check_ff0cf2901f4f_2.lead = .yes ∧
      e.subject check_ff0cf2901f4f_2.lead = .yes ∧ frameMatches check_ff0cf2901f4f_2 e = .yes ∧ e.excepted = .no ∧
      found check_ff0cf2901f4f_2 e true = true ∧ found check_ff0cf2901f4f_2 e false = false :=
  support_iff check_ff0cf2901f4f_2 e
example : tests check_ff0cf2901f4f_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十二条（节选）　婺剧院团应当创作、编排、演出适合各类群体观演需求的优秀剧目，拓展婺剧演出市场。
主语或事项与履行记录
-/
def check_cf9ac6fcf076_22 : Rule :=
  ⟨"婺剧院团", .subject, "应当创作、编排、演出适合各类群体观演需求的优秀剧目，拓展婺剧演出市场"⟩
theorem rule_cf9ac6fcf076_22 (e : Evidence) :
    review check_cf9ac6fcf076_22 e = .supports ↔ e.scope check_cf9ac6fcf076_22.lead = .yes ∧
      e.subject check_cf9ac6fcf076_22.lead = .yes ∧ frameMatches check_cf9ac6fcf076_22 e = .yes ∧ e.excepted = .no ∧
      found check_cf9ac6fcf076_22 e true = true ∧ found check_cf9ac6fcf076_22 e false = false :=
  support_iff check_cf9ac6fcf076_22 e
example : tests check_cf9ac6fcf076_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十八条（节选）　乡镇（街道）居家养老服务中心应当兼具日间照料和全托服务功能，为老年人提供生活照料、康复护理、短期托养、家庭指导、心理疏导、康复辅助器具租赁等服务。
主语或事项与履行记录
-/
def check_1c4d12b4644d_18 : Rule :=
  ⟨"乡镇（街道）居家养老服务中心", .subject, "应当兼具日间照料和全托服务功能，为老年人提供生活照料、康复护理、短期托养、家庭指导、心理疏导、康复辅助器具租赁等服务"⟩
theorem rule_1c4d12b4644d_18 (e : Evidence) :
    review check_1c4d12b4644d_18 e = .supports ↔ e.scope check_1c4d12b4644d_18.lead = .yes ∧
      e.subject check_1c4d12b4644d_18.lead = .yes ∧ frameMatches check_1c4d12b4644d_18 e = .yes ∧ e.excepted = .no ∧
      found check_1c4d12b4644d_18 e true = true ∧ found check_1c4d12b4644d_18 e false = false :=
  support_iff check_1c4d12b4644d_18 e
example : tests check_1c4d12b4644d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
