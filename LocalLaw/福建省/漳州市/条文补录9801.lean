import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十一条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会审议意见的报告或者常务委员会有关工作机构初步审查的报告，由分组会议进行审议。
办理事项与权限核对
-/
def check_a97c2fdcdf8b_31 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会审议意见的报告或者常务委员会有关工作机构初步审查的报告，", "分组会议", none, "进行审议", false⟩
theorem rule_a97c2fdcdf8b_31 (e : Evidence) :
    review check_a97c2fdcdf8b_31 e = seen check_a97c2fdcdf8b_31 ↔
    e.scope check_a97c2fdcdf8b_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a97c2fdcdf8b_31.principal = .yes ∧ e.competent check_a97c2fdcdf8b_31.principal check_a97c2fdcdf8b_31.act = .yes ∧
    partnerStatus check_a97c2fdcdf8b_31 e = .yes ∧ e.recorded check_a97c2fdcdf8b_31.act = .yes :=
  seen_iff check_a97c2fdcdf8b_31 e
example : tests check_a97c2fdcdf8b_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十二条（节选）　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况和主要问题的汇报，由分组会议进行审议。
办理事项与权限核对
-/
def check_a97c2fdcdf8b_32 : Rule :=
  ⟨"常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况和主要问题的汇报，", "分组会议", none, "进行审议", false⟩
theorem rule_a97c2fdcdf8b_32 (e : Evidence) :
    review check_a97c2fdcdf8b_32 e = seen check_a97c2fdcdf8b_32 ↔
    e.scope check_a97c2fdcdf8b_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a97c2fdcdf8b_32.principal = .yes ∧ e.competent check_a97c2fdcdf8b_32.principal check_a97c2fdcdf8b_32.act = .yes ∧
    partnerStatus check_a97c2fdcdf8b_32 e = .yes ∧ e.recorded check_a97c2fdcdf8b_32.act = .yes :=
  seen_iff check_a97c2fdcdf8b_32 e
example : tests check_a97c2fdcdf8b_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
