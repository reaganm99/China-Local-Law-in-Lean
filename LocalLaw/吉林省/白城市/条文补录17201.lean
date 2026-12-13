import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十条（节选）　具有应急避难功能的城市公园，应当根据灾害类型以及相应承担的主要功能，建设应急避难场所，并按照有关规定设置应急设施、设备。
明确要求的主语或事项与履行记录
-/
def check_44e3bef40776_10 : Rule :=
  ⟨"具有应急避难功能的城市公园，", .subject, "应当根据灾害类型以及相应承担的主要功能，建设应急避难场所，并按照有关规定设置应急设施、设备"⟩
theorem rule_44e3bef40776_10 (e : Evidence) :
    review check_44e3bef40776_10 e = .supports ↔ e.scope check_44e3bef40776_10.lead = .yes ∧
      e.subject check_44e3bef40776_10.lead = .yes ∧ frameMatches check_44e3bef40776_10 e = .yes ∧ e.excepted = .no ∧
      found check_44e3bef40776_10 e true = true ∧ found check_44e3bef40776_10 e false = false :=
  support_iff check_44e3bef40776_10 e
example : tests check_44e3bef40776_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
