import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第六十一条（节选）　违反本条例第四十三条规定，未经批准在严格保护区内进行其他与城市轨道交通工程无关的建设活动的，城市轨道交通建设运营单位有权予以制止，并由城市管理部门责令改正，依法予以处罚。
同版引条前件
-/
def check_e1d4b77b5a38_61 : Rule :=
  ⟨⟨"e1d4b77b5a38", 43, 0, 0⟩, "未经批准在严格保护区内进行其他与城市轨道交通工程无关的建设活动的，城市轨道交通建设运营单位有权予以制止，并由城市管理部门责令改正，依法予以处罚"⟩
theorem rule_e1d4b77b5a38_61 (e : Evidence) :
    review check_e1d4b77b5a38_61 e = .triggerMatched ↔
      e.basis = check_e1d4b77b5a38_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e1d4b77b5a38_61.remainder = .yes :=
  trigger_iff check_e1d4b77b5a38_61 e
example : tests check_e1d4b77b5a38_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第二十一条（节选）　违反本办法第十七条规定，不按照规定研究决定转任人选和职位，借转任突击提拔、超职数配备干部，或者借转任对公务员进行排挤或者打击报复的，按照规定追究单位主要负责人的责任。
同版引条前件
-/
def check_0f53aeecd945_21 : Rule :=
  ⟨⟨"0f53aeecd945", 17, 0, 0⟩, "不按照规定研究决定转任人选和职位，借转任突击提拔、超职数配备干部，或者借转任对公务员进行排挤或者打击报复的，按照规定追究单位主要负责人的责任"⟩
theorem rule_0f53aeecd945_21 (e : Evidence) :
    review check_0f53aeecd945_21 e = .triggerMatched ↔
      e.basis = check_0f53aeecd945_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0f53aeecd945_21.remainder = .yes :=
  trigger_iff check_0f53aeecd945_21 e
example : tests check_0f53aeecd945_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
