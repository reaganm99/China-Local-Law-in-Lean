import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第四条（节选）　重点管理区的具体范围，由市、县（市、区）人民政府划定，并向社会公布。
明列事项的承办核对
-/
def check_7050ce6b1e91_4 : Rule :=
  ⟨"重点管理区的具体范围", .matter, "市、县（市、区）人民政府划定，并向社会公布"⟩
theorem rule_7050ce6b1e91_4 (e : Evidence) :
    review check_7050ce6b1e91_4 e = .recorded ↔ e.scope check_7050ce6b1e91_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7050ce6b1e91_4 e = .yes ∧ e.office check_7050ce6b1e91_4.handling = .yes ∧
      e.action check_7050ce6b1e91_4.handling = .yes :=
  recorded_iff check_7050ce6b1e91_4 e
example : tests check_7050ce6b1e91_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第三十四条（节选）　本条例相关行政部门的执法权限，被列入综合行政执法改革范围的，由相应的综合行政执法部门依法予以行使。
明示前提的承办核对
-/
def check_7050ce6b1e91_34 : Rule :=
  ⟨"本条例相关行政部门的执法权限，被列入综合行政执法改革范围的", .ifCase, "相应的综合行政执法部门依法予以行使"⟩
theorem rule_7050ce6b1e91_34 (e : Evidence) :
    review check_7050ce6b1e91_34 e = .recorded ↔ e.scope check_7050ce6b1e91_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7050ce6b1e91_34 e = .yes ∧ e.office check_7050ce6b1e91_34.handling = .yes ∧
      e.action check_7050ce6b1e91_34.handling = .yes :=
  recorded_iff check_7050ce6b1e91_34 e
example : tests check_7050ce6b1e91_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第二十三条（节选）　本条例相关行政部门的执法权限，被列入综合行政执法改革范围的，由相应的综合行政执法部门依法行使。
明示前提的承办核对
-/
def check_de020c3de45f_23 : Rule :=
  ⟨"本条例相关行政部门的执法权限，被列入综合行政执法改革范围的", .ifCase, "相应的综合行政执法部门依法行使"⟩
theorem rule_de020c3de45f_23 (e : Evidence) :
    review check_de020c3de45f_23 e = .recorded ↔ e.scope check_de020c3de45f_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de020c3de45f_23 e = .yes ∧ e.office check_de020c3de45f_23.handling = .yes ∧
      e.action check_de020c3de45f_23.handling = .yes :=
  recorded_iff check_de020c3de45f_23 e
example : tests check_de020c3de45f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
