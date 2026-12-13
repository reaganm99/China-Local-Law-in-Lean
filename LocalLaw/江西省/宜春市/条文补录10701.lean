import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第四条（节选）　生活垃圾应当分类投放、分类收集、分类运输、分类处置。
主语或事项与履行记录
-/
def check_7f6cc3eec192_4 : Rule :=
  ⟨"生活垃圾", .subject, "应当分类投放、分类收集、分类运输、分类处置"⟩
theorem rule_7f6cc3eec192_4 (e : Evidence) :
    review check_7f6cc3eec192_4 e = .supports ↔ e.scope check_7f6cc3eec192_4.lead = .yes ∧
      e.subject check_7f6cc3eec192_4.lead = .yes ∧ frameMatches check_7f6cc3eec192_4 e = .yes ∧ e.excepted = .no ∧
      found check_7f6cc3eec192_4 e true = true ∧ found check_7f6cc3eec192_4 e false = false :=
  support_iff check_7f6cc3eec192_4 e
example : tests check_7f6cc3eec192_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第七条（节选）　经批准的武功山风景名胜区总体规划和详细规划是宜春明月山景区管理、保护和利用的依据，应当严格执行。
主语或事项与履行记录
-/
def check_18a097ee3813_7 : Rule :=
  ⟨"经批准的武功山风景名胜区总体规划和详细规划是宜春明月山景区管理、保护和利用的依据，", .subject, "应当严格执行"⟩
theorem rule_18a097ee3813_7 (e : Evidence) :
    review check_18a097ee3813_7 e = .supports ↔ e.scope check_18a097ee3813_7.lead = .yes ∧
      e.subject check_18a097ee3813_7.lead = .yes ∧ frameMatches check_18a097ee3813_7 e = .yes ∧ e.excepted = .no ∧
      found check_18a097ee3813_7 e true = true ∧ found check_18a097ee3813_7 e false = false :=
  support_iff check_18a097ee3813_7 e
example : tests check_18a097ee3813_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
