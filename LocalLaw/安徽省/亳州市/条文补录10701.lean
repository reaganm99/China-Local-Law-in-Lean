import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十五条（节选）　编制或者修改城乡规划、土地利用总体规划以及其他专业规划，应当与历史文化名城保护规划相衔接。
主语或事项与履行记录
-/
def check_58af7047817d_15 : Rule :=
  ⟨"编制或者修改城乡规划、土地利用总体规划以及其他专业规划，", .subject, "应当与历史文化名城保护规划相衔接"⟩
theorem rule_58af7047817d_15 (e : Evidence) :
    review check_58af7047817d_15 e = .supports ↔ e.scope check_58af7047817d_15.lead = .yes ∧
      e.subject check_58af7047817d_15.lead = .yes ∧ frameMatches check_58af7047817d_15 e = .yes ∧ e.excepted = .no ∧
      found check_58af7047817d_15 e true = true ∧ found check_58af7047817d_15 e false = false :=
  support_iff check_58af7047817d_15 e
example : tests check_58af7047817d_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十二条（节选）　保护对象的合理利用，应当充分挖掘文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动。
主语或事项与履行记录
-/
def check_58af7047817d_32 : Rule :=
  ⟨"保护对象的合理利用，", .subject, "应当充分挖掘文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动"⟩
theorem rule_58af7047817d_32 (e : Evidence) :
    review check_58af7047817d_32 e = .supports ↔ e.scope check_58af7047817d_32.lead = .yes ∧
      e.subject check_58af7047817d_32.lead = .yes ∧ frameMatches check_58af7047817d_32 e = .yes ∧ e.excepted = .no ∧
      found check_58af7047817d_32 e true = true ∧ found check_58af7047817d_32 e false = false :=
  support_iff check_58af7047817d_32 e
example : tests check_58af7047817d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
