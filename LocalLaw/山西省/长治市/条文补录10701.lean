import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十条（节选）　农村自建房建筑应当选用符合国家规定标准和质量要求的建筑材料,鼓励使用新型节能环保材料、本土材料，鼓励应用建筑墙体保温和太阳能光热、光伏等绿色建筑技术。
主语或事项与履行记录
-/
def check_c6a002628e8d_20 : Rule :=
  ⟨"农村自建房建筑", .subject, "应当选用符合国家规定标准和质量要求的建筑材料,鼓励使用新型节能环保材料、本土材料，鼓励应用建筑墙体保温和太阳能光热、光伏等绿色建筑技术"⟩
theorem rule_c6a002628e8d_20 (e : Evidence) :
    review check_c6a002628e8d_20 e = .supports ↔ e.scope check_c6a002628e8d_20.lead = .yes ∧
      e.subject check_c6a002628e8d_20.lead = .yes ∧ frameMatches check_c6a002628e8d_20 e = .yes ∧ e.excepted = .no ∧
      found check_c6a002628e8d_20 e true = true ∧ found check_c6a002628e8d_20 e false = false :=
  support_iff check_c6a002628e8d_20 e
example : tests check_c6a002628e8d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十四条（节选）　市、县（区）见义勇专项资金应当依法筹集，专户储存，专款专用，依法接受主管部门、民政、财政、审计等部门和捐赠捐助人的监督，每年向社会公布收入、支出情况。
主语或事项与履行记录
-/
def check_510a1c28f8af_24 : Rule :=
  ⟨"市、县（区）见义勇专项资金", .subject, "应当依法筹集，专户储存，专款专用，依法接受主管部门、民政、财政、审计等部门和捐赠捐助人的监督，每年向社会公布收入、支出情况"⟩
theorem rule_510a1c28f8af_24 (e : Evidence) :
    review check_510a1c28f8af_24 e = .supports ↔ e.scope check_510a1c28f8af_24.lead = .yes ∧
      e.subject check_510a1c28f8af_24.lead = .yes ∧ frameMatches check_510a1c28f8af_24 e = .yes ∧ e.excepted = .no ∧
      found check_510a1c28f8af_24 e true = true ∧ found check_510a1c28f8af_24 e false = false :=
  support_iff check_510a1c28f8af_24 e
example : tests check_510a1c28f8af_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
