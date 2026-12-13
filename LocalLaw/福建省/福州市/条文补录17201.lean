import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十五条（节选）　工业集中区与居住区之间应当建设宽度不小于三十米的绿化隔离带；
明确要求的主语或事项与履行记录
-/
def check_29311054c9b5_15 : Rule :=
  ⟨"工业集中区与居住区之间", .subject, "应当建设宽度不小于三十米的绿化隔离带"⟩
theorem rule_29311054c9b5_15 (e : Evidence) :
    review check_29311054c9b5_15 e = .supports ↔ e.scope check_29311054c9b5_15.lead = .yes ∧
      e.subject check_29311054c9b5_15.lead = .yes ∧ frameMatches check_29311054c9b5_15 e = .yes ∧ e.excepted = .no ∧
      found check_29311054c9b5_15 e true = true ∧ found check_29311054c9b5_15 e false = false :=
  support_iff check_29311054c9b5_15 e
example : tests check_29311054c9b5_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十条（节选）　建筑垃圾和工程渣土应当按规定的运输线路、时间、装卸地点处置；
明确要求的主语或事项与履行记录
-/
def check_37220ab34002_10 : Rule :=
  ⟨"建筑垃圾和工程渣土", .subject, "应当按规定的运输线路、时间、装卸地点处置"⟩
theorem rule_37220ab34002_10 (e : Evidence) :
    review check_37220ab34002_10 e = .supports ↔ e.scope check_37220ab34002_10.lead = .yes ∧
      e.subject check_37220ab34002_10.lead = .yes ∧ frameMatches check_37220ab34002_10 e = .yes ∧ e.excepted = .no ∧
      found check_37220ab34002_10 e true = true ∧ found check_37220ab34002_10 e false = false :=
  support_iff check_37220ab34002_10 e
example : tests check_37220ab34002_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十五条（节选）　载运危险货物的船舶应当持有有效的危险货物适装证书，制定应急预案，配备相应的消防、应急设备和器材。
明确要求的主语或事项与履行记录
-/
def check_229fb5a4feb6_25 : Rule :=
  ⟨"载运危险货物的船舶", .subject, "应当持有有效的危险货物适装证书，制定应急预案，配备相应的消防、应急设备和器材"⟩
theorem rule_229fb5a4feb6_25 (e : Evidence) :
    review check_229fb5a4feb6_25 e = .supports ↔ e.scope check_229fb5a4feb6_25.lead = .yes ∧
      e.subject check_229fb5a4feb6_25.lead = .yes ∧ frameMatches check_229fb5a4feb6_25 e = .yes ∧ e.excepted = .no ∧
      found check_229fb5a4feb6_25 e true = true ∧ found check_229fb5a4feb6_25 e false = false :=
  support_iff check_229fb5a4feb6_25 e
example : tests check_229fb5a4feb6_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
