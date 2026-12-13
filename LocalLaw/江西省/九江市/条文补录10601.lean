import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第九条（节选）　市管水利工程名录，由市人民政府水行政主管部门拟订或者提出调整方案，报市人民政府确定。
明列事项的承办核对
-/
def check_100dfc0d8cc8_9 : Rule :=
  ⟨"市管水利工程名录", .matter, "市人民政府水行政主管部门拟订或者提出调整方案，报市人民政府确定"⟩
theorem rule_100dfc0d8cc8_9 (e : Evidence) :
    review check_100dfc0d8cc8_9 e = .recorded ↔ e.scope check_100dfc0d8cc8_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_100dfc0d8cc8_9 e = .yes ∧ e.office check_100dfc0d8cc8_9.handling = .yes ∧
      e.action check_100dfc0d8cc8_9.handling = .yes :=
  recorded_iff check_100dfc0d8cc8_9 e
example : tests check_100dfc0d8cc8_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十一条（节选）　市人民代表大会常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告或者市人民代表大会常务委员会有关工作机构审查意见报告后，由分组会议对地方性法规草案进行审议。
所列节点之后的承办核对
-/
def check_ea03e2b1a720_31 : Rule :=
  ⟨"市人民代表大会常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告或者市人民代表大会常务委员会有关工作机构审查意见报告后", .later, "分组会议对地方性法规草案进行审议"⟩
theorem rule_ea03e2b1a720_31 (e : Evidence) :
    review check_ea03e2b1a720_31 e = .recorded ↔ e.scope check_ea03e2b1a720_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ea03e2b1a720_31 e = .yes ∧ e.office check_ea03e2b1a720_31.handling = .yes ∧
      e.action check_ea03e2b1a720_31.handling = .yes :=
  recorded_iff check_ea03e2b1a720_31 e
example : tests check_ea03e2b1a720_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
