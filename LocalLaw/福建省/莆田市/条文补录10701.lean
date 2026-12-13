import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十条（节选）　公园绿地和附属绿地的规划建设，应当以植物种植为主。
主语或事项与履行记录
-/
def check_11ff289ebeb2_10 : Rule :=
  ⟨"公园绿地和附属绿地的规划建设，", .subject, "应当以植物种植为主"⟩
theorem rule_11ff289ebeb2_10 (e : Evidence) :
    review check_11ff289ebeb2_10 e = .supports ↔ e.scope check_11ff289ebeb2_10.lead = .yes ∧
      e.subject check_11ff289ebeb2_10.lead = .yes ∧ frameMatches check_11ff289ebeb2_10 e = .yes ∧ e.excepted = .no ∧
      found check_11ff289ebeb2_10 e true = true ∧ found check_11ff289ebeb2_10 e false = false :=
  support_iff check_11ff289ebeb2_10 e
example : tests check_11ff289ebeb2_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
