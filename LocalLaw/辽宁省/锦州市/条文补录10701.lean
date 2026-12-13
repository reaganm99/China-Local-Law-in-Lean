import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十二条（节选）　旅游项目开发应当坚持生态优先的原则，因地制宜，突出特色，严格保护海岸带自然环境和景观资源，保持生态多样性，建设生态保护与旅游开发融合发展的绿色海岸带。
主语或事项与履行记录
-/
def check_305e53522c2a_12 : Rule :=
  ⟨"旅游项目开发", .subject, "应当坚持生态优先的原则，因地制宜，突出特色，严格保护海岸带自然环境和景观资源，保持生态多样性，建设生态保护与旅游开发融合发展的绿色海岸带"⟩
theorem rule_305e53522c2a_12 (e : Evidence) :
    review check_305e53522c2a_12 e = .supports ↔ e.scope check_305e53522c2a_12.lead = .yes ∧
      e.subject check_305e53522c2a_12.lead = .yes ∧ frameMatches check_305e53522c2a_12 e = .yes ∧ e.excepted = .no ∧
      found check_305e53522c2a_12 e true = true ∧ found check_305e53522c2a_12 e false = false :=
  support_iff check_305e53522c2a_12 e
example : tests check_305e53522c2a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
