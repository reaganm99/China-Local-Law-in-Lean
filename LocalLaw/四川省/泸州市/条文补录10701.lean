import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十九条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目，应当报省人民代表大会常务委员会法制工作机构。
主语或事项与履行记录
-/
def check_27c17fb32b75_19 : Rule :=
  ⟨"涉及需要省人民代表大会常务委员会审查批准的立法项目，", .subject, "应当报省人民代表大会常务委员会法制工作机构"⟩
theorem rule_27c17fb32b75_19 (e : Evidence) :
    review check_27c17fb32b75_19 e = .supports ↔ e.scope check_27c17fb32b75_19.lead = .yes ∧
      e.subject check_27c17fb32b75_19.lead = .yes ∧ frameMatches check_27c17fb32b75_19 e = .yes ∧ e.excepted = .no ∧
      found check_27c17fb32b75_19 e true = true ∧ found check_27c17fb32b75_19 e false = false :=
  support_iff check_27c17fb32b75_19 e
example : tests check_27c17fb32b75_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十四条（节选）　党校（行政学院）应当依托本地红色资源，开发特色培训课程，打造高水平红色教育培训现场教学点、研学基地和党史教育基地。
主语或事项与履行记录
-/
def check_4236045c0ac9_34 : Rule :=
  ⟨"党校（行政学院）", .subject, "应当依托本地红色资源，开发特色培训课程，打造高水平红色教育培训现场教学点、研学基地和党史教育基地"⟩
theorem rule_4236045c0ac9_34 (e : Evidence) :
    review check_4236045c0ac9_34 e = .supports ↔ e.scope check_4236045c0ac9_34.lead = .yes ∧
      e.subject check_4236045c0ac9_34.lead = .yes ∧ frameMatches check_4236045c0ac9_34 e = .yes ∧ e.excepted = .no ∧
      found check_4236045c0ac9_34 e true = true ∧ found check_4236045c0ac9_34 e false = false :=
  support_iff check_4236045c0ac9_34 e
example : tests check_4236045c0ac9_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
