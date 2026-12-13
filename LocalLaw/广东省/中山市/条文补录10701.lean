import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第八条（节选）　人才培养应当坚持德才兼备，加强政治引领和政治吸纳，以经济社会发展需求为导向，以提升综合素质、技术技能水平和创新能力为核心，注重重点行业、重点领域、战略性新兴产业的人才培养，建立产学研用结合的协同育人模式。
主语或事项与履行记录
-/
def check_cc1e4a14e134_8 : Rule :=
  ⟨"人才培养", .subject, "应当坚持德才兼备，加强政治引领和政治吸纳，以经济社会发展需求为导向，以提升综合素质、技术技能水平和创新能力为核心，注重重点行业、重点领域、战略性新兴产业的人才培养，建立产学研用结合的协同育人模式"⟩
theorem rule_cc1e4a14e134_8 (e : Evidence) :
    review check_cc1e4a14e134_8 e = .supports ↔ e.scope check_cc1e4a14e134_8.lead = .yes ∧
      e.subject check_cc1e4a14e134_8.lead = .yes ∧ frameMatches check_cc1e4a14e134_8 e = .yes ∧ e.excepted = .no ∧
      found check_cc1e4a14e134_8 e true = true ∧ found check_cc1e4a14e134_8 e false = false :=
  support_iff check_cc1e4a14e134_8 e
example : tests check_cc1e4a14e134_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第二十一条（节选）　人才引进应当结合本市产业布局，以市场需求和社会需要为导向，精准施策、靶向引才，促进人才资源合理流动和有效配置。
主语或事项与履行记录
-/
def check_cc1e4a14e134_21 : Rule :=
  ⟨"人才引进", .subject, "应当结合本市产业布局，以市场需求和社会需要为导向，精准施策、靶向引才，促进人才资源合理流动和有效配置"⟩
theorem rule_cc1e4a14e134_21 (e : Evidence) :
    review check_cc1e4a14e134_21 e = .supports ↔ e.scope check_cc1e4a14e134_21.lead = .yes ∧
      e.subject check_cc1e4a14e134_21.lead = .yes ∧ frameMatches check_cc1e4a14e134_21 e = .yes ∧ e.excepted = .no ∧
      found check_cc1e4a14e134_21 e true = true ∧ found check_cc1e4a14e134_21 e false = false :=
  support_iff check_cc1e4a14e134_21 e
example : tests check_cc1e4a14e134_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十二条（节选）　人才评价应当以创新价值、能力、贡献为导向，分类建立人才评价机制。
主语或事项与履行记录
-/
def check_cc1e4a14e134_32 : Rule :=
  ⟨"人才评价", .subject, "应当以创新价值、能力、贡献为导向，分类建立人才评价机制"⟩
theorem rule_cc1e4a14e134_32 (e : Evidence) :
    review check_cc1e4a14e134_32 e = .supports ↔ e.scope check_cc1e4a14e134_32.lead = .yes ∧
      e.subject check_cc1e4a14e134_32.lead = .yes ∧ frameMatches check_cc1e4a14e134_32 e = .yes ∧ e.excepted = .no ∧
      found check_cc1e4a14e134_32 e true = true ∧ found check_cc1e4a14e134_32 e false = false :=
  support_iff check_cc1e4a14e134_32 e
example : tests check_cc1e4a14e134_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三条（节选）　文明行为促进工作应当突出道德要求，涵育公民美德善行，深化群众性创建活动，不断提升市民思想觉悟、道德水准和文明素养，推动全民参与思想道德和社会文明建设，实现共建、共治、共享。
主语或事项与履行记录
-/
def check_26b1e29f03cf_3 : Rule :=
  ⟨"文明行为促进工作", .subject, "应当突出道德要求，涵育公民美德善行，深化群众性创建活动，不断提升市民思想觉悟、道德水准和文明素养，推动全民参与思想道德和社会文明建设，实现共建、共治、共享"⟩
theorem rule_26b1e29f03cf_3 (e : Evidence) :
    review check_26b1e29f03cf_3 e = .supports ↔ e.scope check_26b1e29f03cf_3.lead = .yes ∧
      e.subject check_26b1e29f03cf_3.lead = .yes ∧ frameMatches check_26b1e29f03cf_3 e = .yes ∧ e.excepted = .no ∧
      found check_26b1e29f03cf_3 e true = true ∧ found check_26b1e29f03cf_3 e false = false :=
  support_iff check_26b1e29f03cf_3 e
example : tests check_26b1e29f03cf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
