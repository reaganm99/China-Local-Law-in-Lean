import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十三条（节选）　犬只留检场所对接收的弃养犬只和无主犬只，应当建立接收犬只档案。
主语或事项与履行记录
-/
def check_f5c7de060190_33 : Rule :=
  ⟨"犬只留检场所对接收的弃养犬只和无主犬只，", .subject, "应当建立接收犬只档案"⟩
theorem rule_f5c7de060190_33 (e : Evidence) :
    review check_f5c7de060190_33 e = .supports ↔ e.scope check_f5c7de060190_33.lead = .yes ∧
      e.subject check_f5c7de060190_33.lead = .yes ∧ frameMatches check_f5c7de060190_33 e = .yes ∧ e.excepted = .no ∧
      found check_f5c7de060190_33 e true = true ∧ found check_f5c7de060190_33 e false = false :=
  support_iff check_f5c7de060190_33 e
example : tests check_f5c7de060190_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
