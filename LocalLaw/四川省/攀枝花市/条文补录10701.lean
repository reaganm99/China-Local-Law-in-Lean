import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第三条（节选）　安宁河流域保护和高质量发展，应当坚持生态优先、绿色发展、节约集约，统筹协调、科学规划、系统治理，严守耕地红线，保障粮食安全的原则。
主语或事项与履行记录
-/
def check_bfeb50896226_3 : Rule :=
  ⟨"安宁河流域保护和高质量发展，", .subject, "应当坚持生态优先、绿色发展、节约集约，统筹协调、科学规划、系统治理，严守耕地红线，保障粮食安全的原则"⟩
theorem rule_bfeb50896226_3 (e : Evidence) :
    review check_bfeb50896226_3 e = .supports ↔ e.scope check_bfeb50896226_3.lead = .yes ∧
      e.subject check_bfeb50896226_3.lead = .yes ∧ frameMatches check_bfeb50896226_3 e = .yes ∧ e.excepted = .no ∧
      found check_bfeb50896226_3 e true = true ∧ found check_bfeb50896226_3 e false = false :=
  support_iff check_bfeb50896226_3 e
example : tests check_bfeb50896226_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
