import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十三条（节选）　室外公共停车场、停车位，具备绿化条件的，应当配植遮荫乔木、绿化隔离带、铺设植草地坪，建成林荫停车场。
明确要求的前件与履行记录
-/
def check_cf94f0279985_13 : Rule :=
  ⟨"室外公共停车场、停车位，具备绿化条件的，", .condition, "应当配植遮荫乔木、绿化隔离带、铺设植草地坪，建成林荫停车场"⟩
theorem rule_cf94f0279985_13 (e : Evidence) :
    review check_cf94f0279985_13 e = .supports ↔ e.scope check_cf94f0279985_13.lead = .yes ∧
      e.subject check_cf94f0279985_13.lead = .yes ∧ frameMatches check_cf94f0279985_13 e = .yes ∧ e.excepted = .no ∧
      found check_cf94f0279985_13 e true = true ∧ found check_cf94f0279985_13 e false = false :=
  support_iff check_cf94f0279985_13 e
example : tests check_cf94f0279985_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十二条（节选）　市、县（区）人民政府应当结合实际，科学规划、合理配置重点行业、重点公共场所自动体外除颤仪等急救设备和药品。
明确要求的主语或事项与履行记录
-/
def check_10f7a59474f3_12 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当结合实际，科学规划、合理配置重点行业、重点公共场所自动体外除颤仪等急救设备和药品"⟩
theorem rule_10f7a59474f3_12 (e : Evidence) :
    review check_10f7a59474f3_12 e = .supports ↔ e.scope check_10f7a59474f3_12.lead = .yes ∧
      e.subject check_10f7a59474f3_12.lead = .yes ∧ frameMatches check_10f7a59474f3_12 e = .yes ∧ e.excepted = .no ∧
      found check_10f7a59474f3_12 e true = true ∧ found check_10f7a59474f3_12 e false = false :=
  support_iff check_10f7a59474f3_12 e
example : tests check_10f7a59474f3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
