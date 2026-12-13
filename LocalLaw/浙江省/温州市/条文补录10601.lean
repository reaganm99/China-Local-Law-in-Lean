import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十八条（节选）　地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和法规草案表决稿。
明示前提的承办核对
-/
def check_e2036c93dbaf_18 : Rule :=
  ⟨"地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和法规草案表决稿"⟩
theorem rule_e2036c93dbaf_18 (e : Evidence) :
    review check_e2036c93dbaf_18 e = .recorded ↔ e.scope check_e2036c93dbaf_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e2036c93dbaf_18 e = .yes ∧ e.office check_e2036c93dbaf_18.handling = .yes ∧
      e.action check_e2036c93dbaf_18.handling = .yes :=
  recorded_iff check_e2036c93dbaf_18 e
example : tests check_e2036c93dbaf_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十二条（节选）　政府投资建设以及移交政府管理的市政设施，由市、县（市、区）人民政府及其城市管理部门通过委托、特许经营或者其他方式确定养护维修单位。
明列事项的承办核对
-/
def check_dc034aa30139_12 : Rule :=
  ⟨"政府投资建设以及移交政府管理的市政设施", .matter, "市、县（市、区）人民政府及其城市管理部门通过委托、特许经营或者其他方式确定养护维修单位"⟩
theorem rule_dc034aa30139_12 (e : Evidence) :
    review check_dc034aa30139_12 e = .recorded ↔ e.scope check_dc034aa30139_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dc034aa30139_12 e = .yes ∧ e.office check_dc034aa30139_12.handling = .yes ∧
      e.action check_dc034aa30139_12.handling = .yes :=
  recorded_iff check_dc034aa30139_12 e
example : tests check_dc034aa30139_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
