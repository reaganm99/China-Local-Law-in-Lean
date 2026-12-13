import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十三条（节选）　现有排放恶臭气体的化工、石化、制药、饲料、养殖、屠宰、污水处理、垃圾处置等生产经营项目，应当在市人民政府生态环境主管部门规定的期限内进行技术改造和工艺更新，减少恶臭气体排放。
明确要求的主语或事项与履行记录
-/
def check_e9af02c37e22_23 : Rule :=
  ⟨"现有排放恶臭气体的化工、石化、制药、饲料、养殖、屠宰、污水处理、垃圾处置等生产经营项目，", .subject, "应当在市人民政府生态环境主管部门规定的期限内进行技术改造和工艺更新，减少恶臭气体排放"⟩
theorem rule_e9af02c37e22_23 (e : Evidence) :
    review check_e9af02c37e22_23 e = .supports ↔ e.scope check_e9af02c37e22_23.lead = .yes ∧
      e.subject check_e9af02c37e22_23.lead = .yes ∧ frameMatches check_e9af02c37e22_23 e = .yes ∧ e.excepted = .no ∧
      found check_e9af02c37e22_23 e true = true ∧ found check_e9af02c37e22_23 e false = false :=
  support_iff check_e9af02c37e22_23 e
example : tests check_e9af02c37e22_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
