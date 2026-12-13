import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二十条（节选）　大佛寺石窟的利用，应当以保证大佛寺石窟及其附属文物安全为前提，促进文化旅游事业发展，让人民群众共享文物保护成果。
主语或事项与履行记录
-/
def check_09534db470f8_20 : Rule :=
  ⟨"大佛寺石窟的利用，", .subject, "应当以保证大佛寺石窟及其附属文物安全为前提，促进文化旅游事业发展，让人民群众共享文物保护成果"⟩
theorem rule_09534db470f8_20 (e : Evidence) :
    review check_09534db470f8_20 e = .supports ↔ e.scope check_09534db470f8_20.lead = .yes ∧
      e.subject check_09534db470f8_20.lead = .yes ∧ frameMatches check_09534db470f8_20 e = .yes ∧ e.excepted = .no ∧
      found check_09534db470f8_20 e true = true ∧ found check_09534db470f8_20 e false = false :=
  support_iff check_09534db470f8_20 e
example : tests check_09534db470f8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第三十八条（节选）　物业服务合同（含前期物业服务合同）应当在物业管理服务事项中约定生活垃圾分类投放的内容。
主语或事项与履行记录
-/
def check_ae5fe15a34b6_38 : Rule :=
  ⟨"物业服务合同（含前期物业服务合同）", .subject, "应当在物业管理服务事项中约定生活垃圾分类投放的内容"⟩
theorem rule_ae5fe15a34b6_38 (e : Evidence) :
    review check_ae5fe15a34b6_38 e = .supports ↔ e.scope check_ae5fe15a34b6_38.lead = .yes ∧
      e.subject check_ae5fe15a34b6_38.lead = .yes ∧ frameMatches check_ae5fe15a34b6_38 e = .yes ∧ e.excepted = .no ∧
      found check_ae5fe15a34b6_38 e true = true ∧ found check_ae5fe15a34b6_38 e false = false :=
  support_iff check_ae5fe15a34b6_38 e
example : tests check_ae5fe15a34b6_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
