import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第四十二条（节选）　经过修改的自治条例、单行条例、地方性法规，应当依次载明修改机关、修改日期、批准机关、批准日期。
主语或事项与履行记录
-/
def check_0e5a96aecc88_42 : Rule :=
  ⟨"经过修改的自治条例、单行条例、地方性法规，", .subject, "应当依次载明修改机关、修改日期、批准机关、批准日期"⟩
theorem rule_0e5a96aecc88_42 (e : Evidence) :
    review check_0e5a96aecc88_42 e = .supports ↔ e.scope check_0e5a96aecc88_42.lead = .yes ∧
      e.subject check_0e5a96aecc88_42.lead = .yes ∧ frameMatches check_0e5a96aecc88_42 e = .yes ∧ e.excepted = .no ∧
      found check_0e5a96aecc88_42 e true = true ∧ found check_0e5a96aecc88_42 e false = false :=
  support_iff check_0e5a96aecc88_42 e
example : tests check_0e5a96aecc88_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
