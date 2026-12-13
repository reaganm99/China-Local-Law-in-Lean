import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第七条（节选）　农村生活垃圾清运费用于农村生活垃圾清运员的补贴和奖励、购买和管护垃圾分类处理的器具等经费支出，由村（居）民委员会依照相关规定管理和使用，实行专款专用。
明列事项的承办核对
-/
def check_e2921eecb814_7 : Rule :=
  ⟨"农村生活垃圾清运费用于农村生活垃圾清运员的补贴和奖励、购买和管护垃圾分类处理的器具等经费支出", .matter, "村（居）民委员会依照相关规定管理和使用，实行专款专用"⟩
theorem rule_e2921eecb814_7 (e : Evidence) :
    review check_e2921eecb814_7 e = .recorded ↔ e.scope check_e2921eecb814_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e2921eecb814_7 e = .yes ∧ e.office check_e2921eecb814_7.handling = .yes ∧
      e.action check_e2921eecb814_7.handling = .yes :=
  recorded_iff check_e2921eecb814_7 e
example : tests check_e2921eecb814_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第七条（节选）　对超过重点水污染物排放总量控制指标或者未达到水环境质量改善目标的县（区），由市人民政府约谈县（区）人民政府主要负责人，并暂停审批该县（区）新增重点水污染物排放建设项目的环境影响评价文件。
明列事项的承办核对
-/
def check_8eb83104e554_7 : Rule :=
  ⟨"对超过重点水污染物排放总量控制指标或者未达到水环境质量改善目标的县（区）", .matter, "市人民政府约谈县（区）人民政府主要负责人，并暂停审批该县（区）新增重点水污染物排放建设项目的环境影响评价文件"⟩
theorem rule_8eb83104e554_7 (e : Evidence) :
    review check_8eb83104e554_7 e = .recorded ↔ e.scope check_8eb83104e554_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8eb83104e554_7 e = .yes ∧ e.office check_8eb83104e554_7.handling = .yes ∧
      e.action check_8eb83104e554_7.handling = .yes :=
  recorded_iff check_8eb83104e554_7 e
example : tests check_8eb83104e554_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
