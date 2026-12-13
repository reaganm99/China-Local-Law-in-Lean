import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二条（节选）　樟江流域内的规划、保护、治理、开发、利用等，应当遵守本条例。
主语或事项与履行记录
-/
def check_8afa5423811a_2 : Rule :=
  ⟨"樟江流域内的规划、保护、治理、开发、利用等，", .subject, "应当遵守本条例"⟩
theorem rule_8afa5423811a_2 (e : Evidence) :
    review check_8afa5423811a_2 e = .supports ↔ e.scope check_8afa5423811a_2.lead = .yes ∧
      e.subject check_8afa5423811a_2.lead = .yes ∧ frameMatches check_8afa5423811a_2 e = .yes ∧ e.excepted = .no ∧
      found check_8afa5423811a_2 e true = true ∧ found check_8afa5423811a_2 e false = false :=
  support_iff check_8afa5423811a_2 e
example : tests check_8afa5423811a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第九条（节选）　樟江流域产业布局、产业结构调整和城乡建设，应当符合自然资源条件、生态环境承载能力以及保护流域环境资源的需要。
主语或事项与履行记录
-/
def check_8afa5423811a_9 : Rule :=
  ⟨"樟江流域产业布局、产业结构调整和城乡建设，", .subject, "应当符合自然资源条件、生态环境承载能力以及保护流域环境资源的需要"⟩
theorem rule_8afa5423811a_9 (e : Evidence) :
    review check_8afa5423811a_9 e = .supports ↔ e.scope check_8afa5423811a_9.lead = .yes ∧
      e.subject check_8afa5423811a_9.lead = .yes ∧ frameMatches check_8afa5423811a_9 e = .yes ∧ e.excepted = .no ∧
      found check_8afa5423811a_9 e true = true ∧ found check_8afa5423811a_9 e false = false :=
  support_iff check_8afa5423811a_9 e
example : tests check_8afa5423811a_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十八条（节选）　樟江河道的管理与建设，应当服从流域保护综合规划，符合国家规定的防洪标准、通航标准和其他有关技术要求，维护堤防安全，保持河势稳定和行洪、航运通畅。
主语或事项与履行记录
-/
def check_8afa5423811a_18 : Rule :=
  ⟨"樟江河道的管理与建设，", .subject, "应当服从流域保护综合规划，符合国家规定的防洪标准、通航标准和其他有关技术要求，维护堤防安全，保持河势稳定和行洪、航运通畅"⟩
theorem rule_8afa5423811a_18 (e : Evidence) :
    review check_8afa5423811a_18 e = .supports ↔ e.scope check_8afa5423811a_18.lead = .yes ∧
      e.subject check_8afa5423811a_18.lead = .yes ∧ frameMatches check_8afa5423811a_18 e = .yes ∧ e.excepted = .no ∧
      found check_8afa5423811a_18 e true = true ∧ found check_8afa5423811a_18 e false = false :=
  support_iff check_8afa5423811a_18 e
example : tests check_8afa5423811a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二条（节选）　涟江流域的规划、发展、管理和保护等活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_045539edf29e_2 : Rule :=
  ⟨"涟江流域的规划、发展、管理和保护等活动，", .subject, "应当遵守本条例"⟩
theorem rule_045539edf29e_2 (e : Evidence) :
    review check_045539edf29e_2 e = .supports ↔ e.scope check_045539edf29e_2.lead = .yes ∧
      e.subject check_045539edf29e_2.lead = .yes ∧ frameMatches check_045539edf29e_2 e = .yes ∧ e.excepted = .no ∧
      found check_045539edf29e_2 e true = true ∧ found check_045539edf29e_2 e false = false :=
  support_iff check_045539edf29e_2 e
example : tests check_045539edf29e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十条（节选）　涟江流域的保护和发展，应当按照国土空间规划制定流域保护规划。
主语或事项与履行记录
-/
def check_045539edf29e_10 : Rule :=
  ⟨"涟江流域的保护和发展，", .subject, "应当按照国土空间规划制定流域保护规划"⟩
theorem rule_045539edf29e_10 (e : Evidence) :
    review check_045539edf29e_10 e = .supports ↔ e.scope check_045539edf29e_10.lead = .yes ∧
      e.subject check_045539edf29e_10.lead = .yes ∧ frameMatches check_045539edf29e_10 e = .yes ∧ e.excepted = .no ∧
      found check_045539edf29e_10 e true = true ∧ found check_045539edf29e_10 e false = false :=
  support_iff check_045539edf29e_10 e
example : tests check_045539edf29e_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十二条（节选）　涟江流域产业布局和产业结构调整，应当优先考虑自然资源条件、生态环境承载能力以及保护涟江流域生态环境的需要。
主语或事项与履行记录
-/
def check_045539edf29e_12 : Rule :=
  ⟨"涟江流域产业布局和产业结构调整，", .subject, "应当优先考虑自然资源条件、生态环境承载能力以及保护涟江流域生态环境的需要"⟩
theorem rule_045539edf29e_12 (e : Evidence) :
    review check_045539edf29e_12 e = .supports ↔ e.scope check_045539edf29e_12.lead = .yes ∧
      e.subject check_045539edf29e_12.lead = .yes ∧ frameMatches check_045539edf29e_12 e = .yes ∧ e.excepted = .no ∧
      found check_045539edf29e_12 e true = true ∧ found check_045539edf29e_12 e false = false :=
  support_iff check_045539edf29e_12 e
example : tests check_045539edf29e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
