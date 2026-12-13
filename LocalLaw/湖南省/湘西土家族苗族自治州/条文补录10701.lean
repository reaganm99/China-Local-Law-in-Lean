import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第四条（节选）　制定地方性法规，应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作。
主语或事项与履行记录
-/
def check_01bc652ff294_4 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作"⟩
theorem rule_01bc652ff294_4 (e : Evidence) :
    review check_01bc652ff294_4 e = .supports ↔ e.scope check_01bc652ff294_4.lead = .yes ∧
      e.subject check_01bc652ff294_4.lead = .yes ∧ frameMatches check_01bc652ff294_4 e = .yes ∧ e.excepted = .no ∧
      found check_01bc652ff294_4 e true = true ∧ found check_01bc652ff294_4 e false = false :=
  support_iff check_01bc652ff294_4 e
example : tests check_01bc652ff294_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
