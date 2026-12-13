import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_de3dc0281809_32 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_de3dc0281809_32 (e : Evidence) :
    review check_de3dc0281809_32 e = .recorded ↔ e.scope check_de3dc0281809_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de3dc0281809_32 e = .yes ∧ e.office check_de3dc0281809_32.handling = .yes ∧
      e.action check_de3dc0281809_32.handling = .yes :=
  recorded_iff check_de3dc0281809_32 e
example : tests check_de3dc0281809_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第五十七条（节选）　报请批准地方性法规的书面报告，由市人民代表大会常务委员会主任签署。
明列事项的承办核对
-/
def check_de3dc0281809_57 : Rule :=
  ⟨"报请批准地方性法规的书面报告", .matter, "市人民代表大会常务委员会主任签署"⟩
theorem rule_de3dc0281809_57 (e : Evidence) :
    review check_de3dc0281809_57 e = .recorded ↔ e.scope check_de3dc0281809_57.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de3dc0281809_57 e = .yes ∧ e.office check_de3dc0281809_57.handling = .yes ∧
      e.action check_de3dc0281809_57.handling = .yes :=
  recorded_iff check_de3dc0281809_57 e
example : tests check_de3dc0281809_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十八条（节选）　（四）管理责任不明确的城市绿地，由所在地镇人民政府或者街道办事处确定养护责任单位。
明列事项的承办核对
-/
def check_2047fc9d98bc_18 : Rule :=
  ⟨"（四）管理责任不明确的城市绿地", .matter, "所在地镇人民政府或者街道办事处确定养护责任单位"⟩
theorem rule_2047fc9d98bc_18 (e : Evidence) :
    review check_2047fc9d98bc_18 e = .recorded ↔ e.scope check_2047fc9d98bc_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2047fc9d98bc_18 e = .yes ∧ e.office check_2047fc9d98bc_18.handling = .yes ∧
      e.action check_2047fc9d98bc_18.handling = .yes :=
  recorded_iff check_2047fc9d98bc_18 e
example : tests check_2047fc9d98bc_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十二条（节选）　责任区或者责任人不明确的，由所在地镇人民政府或者街道办事处确定并书面告知责任人。
明示前提的承办核对
-/
def check_2db1b8a357d7_12 : Rule :=
  ⟨"责任区或者责任人不明确的", .ifCase, "所在地镇人民政府或者街道办事处确定并书面告知责任人"⟩
theorem rule_2db1b8a357d7_12 (e : Evidence) :
    review check_2db1b8a357d7_12 e = .recorded ↔ e.scope check_2db1b8a357d7_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2db1b8a357d7_12 e = .yes ∧ e.office check_2db1b8a357d7_12.handling = .yes ∧
      e.action check_2db1b8a357d7_12.handling = .yes :=
  recorded_iff check_2db1b8a357d7_12 e
example : tests check_2db1b8a357d7_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
