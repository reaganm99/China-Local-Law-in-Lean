import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第十九条（节选）　平山县人民政府和西柏坡纪念馆应当分别对一般控制区和核心区建立健全安全保障制度，设置符合要求的安全设施和警示标志，加强安全管理，保障旅游活动安全有序。
明确要求的主语或事项与履行记录
-/
def check_529e4f948d9e_19 : Rule :=
  ⟨"平山县人民政府和西柏坡纪念馆", .subject, "应当分别对一般控制区和核心区建立健全安全保障制度，设置符合要求的安全设施和警示标志，加强安全管理，保障旅游活动安全有序"⟩
theorem rule_529e4f948d9e_19 (e : Evidence) :
    review check_529e4f948d9e_19 e = .supports ↔ e.scope check_529e4f948d9e_19.lead = .yes ∧
      e.subject check_529e4f948d9e_19.lead = .yes ∧ frameMatches check_529e4f948d9e_19 e = .yes ∧ e.excepted = .no ∧
      found check_529e4f948d9e_19 e true = true ∧ found check_529e4f948d9e_19 e false = false :=
  support_iff check_529e4f948d9e_19 e
example : tests check_529e4f948d9e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
