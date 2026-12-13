import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十二条（节选）　城市蓝线、城市河湖污染防治规划、水资源综合利用规划、海绵城市建设专项规划、城市排水和污水处理规划之间应当协调一致。
主语或事项与履行记录
-/
def check_9be2a5f6bec0_12 : Rule :=
  ⟨"城市蓝线、城市河湖污染防治规划、水资源综合利用规划、海绵城市建设专项规划、城市排水和污水处理规划之间", .subject, "应当协调一致"⟩
theorem rule_9be2a5f6bec0_12 (e : Evidence) :
    review check_9be2a5f6bec0_12 e = .supports ↔ e.scope check_9be2a5f6bec0_12.lead = .yes ∧
      e.subject check_9be2a5f6bec0_12.lead = .yes ∧ frameMatches check_9be2a5f6bec0_12 e = .yes ∧ e.excepted = .no ∧
      found check_9be2a5f6bec0_12 e true = true ∧ found check_9be2a5f6bec0_12 e false = false :=
  support_iff check_9be2a5f6bec0_12 e
example : tests check_9be2a5f6bec0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
