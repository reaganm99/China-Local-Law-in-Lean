import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十六条（节选）　集贸市场、文化娱乐场所、宾馆酒店、医院、学校等的经营者或者管理者应当按照有关规定，负责本区域内市容环境卫生、车辆停放、治安秩序、消防安全、应急处置等管理服务工作。
明确要求的主语或事项与履行记录
-/
def check_925c3ed63582_16 : Rule :=
  ⟨"集贸市场、文化娱乐场所、宾馆酒店、医院、学校等的经营者或者管理者", .subject, "应当按照有关规定，负责本区域内市容环境卫生、车辆停放、治安秩序、消防安全、应急处置等管理服务工作"⟩
theorem rule_925c3ed63582_16 (e : Evidence) :
    review check_925c3ed63582_16 e = .supports ↔ e.scope check_925c3ed63582_16.lead = .yes ∧
      e.subject check_925c3ed63582_16.lead = .yes ∧ frameMatches check_925c3ed63582_16 e = .yes ∧ e.excepted = .no ∧
      found check_925c3ed63582_16 e true = true ∧ found check_925c3ed63582_16 e false = false :=
  support_iff check_925c3ed63582_16 e
example : tests check_925c3ed63582_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
