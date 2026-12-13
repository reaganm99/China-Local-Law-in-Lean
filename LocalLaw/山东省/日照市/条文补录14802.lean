import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第八条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
主语或事项与履行记录
-/
def check_7c2358d84109_8 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", .subject, "应当由市人民代表大会通过"⟩
theorem rule_7c2358d84109_8 (e : Evidence) :
    review check_7c2358d84109_8 e = .supports ↔ e.scope check_7c2358d84109_8.lead = .yes ∧
      e.subject check_7c2358d84109_8.lead = .yes ∧ frameMatches check_7c2358d84109_8 e = .yes ∧ e.excepted = .no ∧
      found check_7c2358d84109_8 e true = true ∧ found check_7c2358d84109_8 e false = false :=
  support_iff check_7c2358d84109_8 e
example : tests check_7c2358d84109_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十二条（节选）　道路限时停车泊位，应当设置交通标志、标线，明确停车时段、范围等内容。
主语或事项与履行记录
-/
def check_59751a7ced43_22 : Rule :=
  ⟨"道路限时停车泊位，", .subject, "应当设置交通标志、标线，明确停车时段、范围等内容"⟩
theorem rule_59751a7ced43_22 (e : Evidence) :
    review check_59751a7ced43_22 e = .supports ↔ e.scope check_59751a7ced43_22.lead = .yes ∧
      e.subject check_59751a7ced43_22.lead = .yes ∧ frameMatches check_59751a7ced43_22 e = .yes ∧ e.excepted = .no ∧
      found check_59751a7ced43_22 e true = true ∧ found check_59751a7ced43_22 e false = false :=
  support_iff check_59751a7ced43_22 e
example : tests check_59751a7ced43_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
