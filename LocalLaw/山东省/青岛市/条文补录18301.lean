import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十八条（节选）　承租人须按月缴租，对拖欠租金者，房产出租单位按月加收月租额百分之十的违约金。
单字义务词与主语或事项与履行记录
-/
def check_4b8f453a6c21_18 : Rule :=
  ⟨"承租人", .subject, "须按月缴租，对拖欠租金者，房产出租单位按月加收月租额百分之十的违约金"⟩
theorem rule_4b8f453a6c21_18 (e : Evidence) :
    review check_4b8f453a6c21_18 e = .supports ↔ e.scope check_4b8f453a6c21_18.lead = .yes ∧
      e.subject check_4b8f453a6c21_18.lead = .yes ∧ frameMatches check_4b8f453a6c21_18 e = .yes ∧ e.excepted = .no ∧
      found check_4b8f453a6c21_18 e true = true ∧ found check_4b8f453a6c21_18 e false = false :=
  support_iff check_4b8f453a6c21_18 e
example : tests check_4b8f453a6c21_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
