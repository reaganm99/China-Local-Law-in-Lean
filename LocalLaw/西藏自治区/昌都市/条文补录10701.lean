import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十四条（节选）　城市绿化工程的设计，应当借鉴区内外先进经验，体现民族风格和地方特色。
主语或事项与履行记录
-/
def check_31bf17b1427c_14 : Rule :=
  ⟨"城市绿化工程的设计，", .subject, "应当借鉴区内外先进经验，体现民族风格和地方特色"⟩
theorem rule_31bf17b1427c_14 (e : Evidence) :
    review check_31bf17b1427c_14 e = .supports ↔ e.scope check_31bf17b1427c_14.lead = .yes ∧
      e.subject check_31bf17b1427c_14.lead = .yes ∧ frameMatches check_31bf17b1427c_14 e = .yes ∧ e.excepted = .no ∧
      found check_31bf17b1427c_14 e true = true ∧ found check_31bf17b1427c_14 e false = false :=
  support_iff check_31bf17b1427c_14 e
example : tests check_31bf17b1427c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
