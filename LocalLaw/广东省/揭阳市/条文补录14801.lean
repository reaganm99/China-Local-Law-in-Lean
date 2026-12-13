import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十四条（节选）　运输建筑垃圾、渣土、砂石、土方、灰浆等易产生扬尘的物料，应当采用密闭化车辆运输，并加强对车辆机械密闭装置的维护，确保设备正常使用。
主语或事项与履行记录
-/
def check_0657ce3964f6_14 : Rule :=
  ⟨"运输建筑垃圾、渣土、砂石、土方、灰浆等易产生扬尘的物料，", .subject, "应当采用密闭化车辆运输，并加强对车辆机械密闭装置的维护，确保设备正常使用"⟩
theorem rule_0657ce3964f6_14 (e : Evidence) :
    review check_0657ce3964f6_14 e = .supports ↔ e.scope check_0657ce3964f6_14.lead = .yes ∧
      e.subject check_0657ce3964f6_14.lead = .yes ∧ frameMatches check_0657ce3964f6_14 e = .yes ∧ e.excepted = .no ∧
      found check_0657ce3964f6_14 e true = true ∧ found check_0657ce3964f6_14 e false = false :=
  support_iff check_0657ce3964f6_14 e
example : tests check_0657ce3964f6_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
