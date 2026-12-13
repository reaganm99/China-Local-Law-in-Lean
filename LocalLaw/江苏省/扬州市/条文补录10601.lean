import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十九条（节选）　各机关、组织和公民提出的意见送法制工作委员会，由法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会有关工作机构，并根据需要印发常务委员会会议。
明列事项的承办核对
-/
def check_3416fc61315e_49 : Rule :=
  ⟨"各机关、组织和公民提出的意见送法制工作委员会", .matter, "法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会有关工作机构，并根据需要印发常务委员会会议"⟩
theorem rule_3416fc61315e_49 (e : Evidence) :
    review check_3416fc61315e_49 e = .recorded ↔ e.scope check_3416fc61315e_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3416fc61315e_49 e = .yes ∧ e.office check_3416fc61315e_49.handling = .yes ∧
      e.action check_3416fc61315e_49.handling = .yes :=
  recorded_iff check_3416fc61315e_49 e
example : tests check_3416fc61315e_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十四条（节选）　保护责任人无法确定的，由市、县（市、区）人民政府指定。
明示前提的承办核对
-/
def check_cf5176a3d232_14 : Rule :=
  ⟨"保护责任人无法确定的", .ifCase, "市、县（市、区）人民政府指定"⟩
theorem rule_cf5176a3d232_14 (e : Evidence) :
    review check_cf5176a3d232_14 e = .recorded ↔ e.scope check_cf5176a3d232_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cf5176a3d232_14 e = .yes ∧ e.office check_cf5176a3d232_14.handling = .yes ∧
      e.action check_cf5176a3d232_14.handling = .yes :=
  recorded_iff check_cf5176a3d232_14 e
example : tests check_cf5176a3d232_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十三条（节选）　市管河道日常管护除市水行政主管部门直接负责的外，按照属地管理原则，由县（市、区）水行政主管部门、管理委员会负责。
明列事项的承办核对
-/
def check_dbd6dfd775c8_13 : Rule :=
  ⟨"市管河道日常管护除市水行政主管部门直接负责的外，按照属地管理原则", .matter, "县（市、区）水行政主管部门、管理委员会负责"⟩
theorem rule_dbd6dfd775c8_13 (e : Evidence) :
    review check_dbd6dfd775c8_13 e = .recorded ↔ e.scope check_dbd6dfd775c8_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dbd6dfd775c8_13 e = .yes ∧ e.office check_dbd6dfd775c8_13.handling = .yes ∧
      e.action check_dbd6dfd775c8_13.handling = .yes :=
  recorded_iff check_dbd6dfd775c8_13 e
example : tests check_dbd6dfd775c8_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
