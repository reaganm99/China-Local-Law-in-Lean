import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四条（节选）　制定地方性法规，应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作。
主语或事项与履行记录
-/
def check_c7b1e84ae1de_4 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作"⟩
theorem rule_c7b1e84ae1de_4 (e : Evidence) :
    review check_c7b1e84ae1de_4 e = .supports ↔ e.scope check_c7b1e84ae1de_4.lead = .yes ∧
      e.subject check_c7b1e84ae1de_4.lead = .yes ∧ frameMatches check_c7b1e84ae1de_4 e = .yes ∧ e.excepted = .no ∧
      found check_c7b1e84ae1de_4 e true = true ∧ found check_c7b1e84ae1de_4 e false = false :=
  support_iff check_c7b1e84ae1de_4 e
example : tests check_c7b1e84ae1de_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第三十二条（节选）　进入湄江风景名胜区的车辆应当严格按规定行驶和停放。
主语或事项与履行记录
-/
def check_b65071f4cc50_32 : Rule :=
  ⟨"进入湄江风景名胜区的车辆", .subject, "应当严格按规定行驶和停放"⟩
theorem rule_b65071f4cc50_32 (e : Evidence) :
    review check_b65071f4cc50_32 e = .supports ↔ e.scope check_b65071f4cc50_32.lead = .yes ∧
      e.subject check_b65071f4cc50_32.lead = .yes ∧ frameMatches check_b65071f4cc50_32 e = .yes ∧ e.excepted = .no ∧
      found check_b65071f4cc50_32 e true = true ∧ found check_b65071f4cc50_32 e false = false :=
  support_iff check_b65071f4cc50_32 e
example : tests check_b65071f4cc50_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
