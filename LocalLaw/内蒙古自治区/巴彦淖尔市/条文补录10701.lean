import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十七条（节选）　拟列入常务委员会会议议程的地方性法规案，应当在常务委员会会议举行的一个月前提出。
主语或事项与履行记录
-/
def check_d40e41838301_27 : Rule :=
  ⟨"拟列入常务委员会会议议程的地方性法规案，", .subject, "应当在常务委员会会议举行的一个月前提出"⟩
theorem rule_d40e41838301_27 (e : Evidence) :
    review check_d40e41838301_27 e = .supports ↔ e.scope check_d40e41838301_27.lead = .yes ∧
      e.subject check_d40e41838301_27.lead = .yes ∧ frameMatches check_d40e41838301_27 e = .yes ∧ e.excepted = .no ∧
      found check_d40e41838301_27 e true = true ∧ found check_d40e41838301_27 e false = false :=
  support_iff check_d40e41838301_27 e
example : tests check_d40e41838301_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
