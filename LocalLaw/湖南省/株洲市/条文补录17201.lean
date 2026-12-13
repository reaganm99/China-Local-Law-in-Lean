import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十条（节选）　劝阻无效的，物业服务单位和社区居民委员会应当及时向城市管理部门或者城市管理相关部门报告，并协助处理。
明确要求的前件与履行记录
-/
def check_28ac0bec9152_40 : Rule :=
  ⟨"劝阻无效的，物业服务单位和社区居民委员会", .condition, "应当及时向城市管理部门或者城市管理相关部门报告，并协助处理"⟩
theorem rule_28ac0bec9152_40 (e : Evidence) :
    review check_28ac0bec9152_40 e = .supports ↔ e.scope check_28ac0bec9152_40.lead = .yes ∧
      e.subject check_28ac0bec9152_40.lead = .yes ∧ frameMatches check_28ac0bec9152_40 e = .yes ∧ e.excepted = .no ∧
      found check_28ac0bec9152_40 e true = true ∧ found check_28ac0bec9152_40 e false = false :=
  support_iff check_28ac0bec9152_40 e
example : tests check_28ac0bec9152_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
