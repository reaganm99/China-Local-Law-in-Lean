import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十八条（节选）　发生森林草原火灾后，自治州、县（市）、乡（镇）人民政府以及森林草原经营管理单位应当按照规定启动森林草原火灾应急预案或者应急处置办法。
明确要求的办理场合与履行记录
-/
def check_16a9b8ecc40f_28 : Rule :=
  ⟨"发生森林草原火灾后，自治州、县（市）、乡（镇）人民政府以及森林草原经营管理单位", .event, "应当按照规定启动森林草原火灾应急预案或者应急处置办法"⟩
theorem rule_16a9b8ecc40f_28 (e : Evidence) :
    review check_16a9b8ecc40f_28 e = .supports ↔ e.scope check_16a9b8ecc40f_28.lead = .yes ∧
      e.subject check_16a9b8ecc40f_28.lead = .yes ∧ frameMatches check_16a9b8ecc40f_28 e = .yes ∧ e.excepted = .no ∧
      found check_16a9b8ecc40f_28 e true = true ∧ found check_16a9b8ecc40f_28 e false = false :=
  support_iff check_16a9b8ecc40f_28 e
example : tests check_16a9b8ecc40f_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十条（节选）　自治州、县（市）人民政府应当根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定必要的保护范围，经批准后予以公布。
明确要求的主语或事项与履行记录
-/
def check_2f393b72f51d_20 : Rule :=
  ⟨"自治州、县（市）人民政府", .subject, "应当根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定必要的保护范围，经批准后予以公布"⟩
theorem rule_2f393b72f51d_20 (e : Evidence) :
    review check_2f393b72f51d_20 e = .supports ↔ e.scope check_2f393b72f51d_20.lead = .yes ∧
      e.subject check_2f393b72f51d_20.lead = .yes ∧ frameMatches check_2f393b72f51d_20 e = .yes ∧ e.excepted = .no ∧
      found check_2f393b72f51d_20 e true = true ∧ found check_2f393b72f51d_20 e false = false :=
  support_iff check_2f393b72f51d_20 e
example : tests check_2f393b72f51d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
