import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十条（节选）　常务委员会、主任会议、市人民政府、市人民代表大会专门委员会提出的法规案，应当分别经常务委员会会议、主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_905f717b5231_20 : Rule :=
  ⟨"常务委员会、主任会议、市人民政府、市人民代表大会专门委员会提出的法规案，", .subject, "应当分别经常务委员会会议、主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_905f717b5231_20 (e : Evidence) :
    review check_905f717b5231_20 e = .supports ↔ e.scope check_905f717b5231_20.lead = .yes ∧
      e.subject check_905f717b5231_20.lead = .yes ∧ frameMatches check_905f717b5231_20 e = .yes ∧ e.excepted = .no ∧
      found check_905f717b5231_20 e true = true ∧ found check_905f717b5231_20 e false = false :=
  support_iff check_905f717b5231_20 e
example : tests check_905f717b5231_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
