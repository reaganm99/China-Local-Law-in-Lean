import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第四条（节选）　本市行政区域内水库的水质应当达到或者优于国家地表水环境质量标准Ⅲ类水质标准。
主语或事项与履行记录
-/
def check_63b72d68c5c6_4 : Rule :=
  ⟨"本市行政区域内水库的水质", .subject, "应当达到或者优于国家地表水环境质量标准Ⅲ类水质标准"⟩
theorem rule_63b72d68c5c6_4 (e : Evidence) :
    review check_63b72d68c5c6_4 e = .supports ↔ e.scope check_63b72d68c5c6_4.lead = .yes ∧
      e.subject check_63b72d68c5c6_4.lead = .yes ∧ frameMatches check_63b72d68c5c6_4 e = .yes ∧ e.excepted = .no ∧
      found check_63b72d68c5c6_4 e true = true ∧ found check_63b72d68c5c6_4 e false = false :=
  support_iff check_63b72d68c5c6_4 e
example : tests check_63b72d68c5c6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第九条（节选）　经批准的武功山风景名胜区总体规划和详细规划是吉安武功山景区管理、保护和利用的依据，应当严格执行。
主语或事项与履行记录
-/
def check_1c5f80e3536d_9 : Rule :=
  ⟨"经批准的武功山风景名胜区总体规划和详细规划是吉安武功山景区管理、保护和利用的依据，", .subject, "应当严格执行"⟩
theorem rule_1c5f80e3536d_9 (e : Evidence) :
    review check_1c5f80e3536d_9 e = .supports ↔ e.scope check_1c5f80e3536d_9.lead = .yes ∧
      e.subject check_1c5f80e3536d_9.lead = .yes ∧ frameMatches check_1c5f80e3536d_9 e = .yes ∧ e.excepted = .no ∧
      found check_1c5f80e3536d_9 e true = true ∧ found check_1c5f80e3536d_9 e false = false :=
  support_iff check_1c5f80e3536d_9 e
example : tests check_1c5f80e3536d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
