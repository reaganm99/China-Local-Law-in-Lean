import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十七条（节选）　时段性道路停车泊位，应当设置交通标志、标线，明确停车时段、范围等内容。
主语或事项与履行记录
-/
def check_b1f0c753829c_17 : Rule :=
  ⟨"时段性道路停车泊位，", .subject, "应当设置交通标志、标线，明确停车时段、范围等内容"⟩
theorem rule_b1f0c753829c_17 (e : Evidence) :
    review check_b1f0c753829c_17 e = .supports ↔ e.scope check_b1f0c753829c_17.lead = .yes ∧
      e.subject check_b1f0c753829c_17.lead = .yes ∧ frameMatches check_b1f0c753829c_17 e = .yes ∧ e.excepted = .no ∧
      found check_b1f0c753829c_17 e true = true ∧ found check_b1f0c753829c_17 e false = false :=
  support_iff check_b1f0c753829c_17 e
example : tests check_b1f0c753829c_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十一条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会制定通过。
主语或事项与履行记录
-/
def check_8dabf71afec6_11 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，", .subject, "应当由市人民代表大会制定通过"⟩
theorem rule_8dabf71afec6_11 (e : Evidence) :
    review check_8dabf71afec6_11 e = .supports ↔ e.scope check_8dabf71afec6_11.lead = .yes ∧
      e.subject check_8dabf71afec6_11.lead = .yes ∧ frameMatches check_8dabf71afec6_11 e = .yes ∧ e.excepted = .no ∧
      found check_8dabf71afec6_11 e true = true ∧ found check_8dabf71afec6_11 e false = false :=
  support_iff check_8dabf71afec6_11 e
example : tests check_8dabf71afec6_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
