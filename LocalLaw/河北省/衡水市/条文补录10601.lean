import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第三条（节选）　城市及实行城市化管理区域的具体范围，由市、县（市、区）人民政府划定、适时调整并向社会公布。
明列事项的承办核对
-/
def check_12861f829f4b_3 : Rule :=
  ⟨"城市及实行城市化管理区域的具体范围", .matter, "市、县（市、区）人民政府划定、适时调整并向社会公布"⟩
theorem rule_12861f829f4b_3 (e : Evidence) :
    review check_12861f829f4b_3 e = .recorded ↔ e.scope check_12861f829f4b_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12861f829f4b_3 e = .yes ∧ e.office check_12861f829f4b_3.handling = .yes ∧
      e.action check_12861f829f4b_3.handling = .yes :=
  recorded_iff check_12861f829f4b_3 e
example : tests check_12861f829f4b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第九条（节选）　对在文物保护工作中有突出贡献的单位或者个人，由市、县（市、区）人民政府及其文物行政主管部门和其他有关部门给予精神鼓励或者物质奖励。
明列事项的承办核对
-/
def check_ccd1e62d2979_9 : Rule :=
  ⟨"对在文物保护工作中有突出贡献的单位或者个人", .matter, "市、县（市、区）人民政府及其文物行政主管部门和其他有关部门给予精神鼓励或者物质奖励"⟩
theorem rule_ccd1e62d2979_9 (e : Evidence) :
    review check_ccd1e62d2979_9 e = .recorded ↔ e.scope check_ccd1e62d2979_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ccd1e62d2979_9 e = .yes ∧ e.office check_ccd1e62d2979_9.handling = .yes ∧
      e.action check_ccd1e62d2979_9.handling = .yes :=
  recorded_iff check_ccd1e62d2979_9 e
example : tests check_ccd1e62d2979_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十一条（节选）　具有历史、艺术、科学价值的尚未核定公布为文物保护单位的不可移动文物，由所在地县（市、区）人民政府文物行政主管部门予以登记，建立档案，向社会公布，并向省、市人民政府文物行政主管部门备案。
明列事项的承办核对
-/
def check_ccd1e62d2979_11 : Rule :=
  ⟨"具有历史、艺术、科学价值的尚未核定公布为文物保护单位的不可移动文物", .matter, "所在地县（市、区）人民政府文物行政主管部门予以登记，建立档案，向社会公布，并向省、市人民政府文物行政主管部门备案"⟩
theorem rule_ccd1e62d2979_11 (e : Evidence) :
    review check_ccd1e62d2979_11 e = .recorded ↔ e.scope check_ccd1e62d2979_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ccd1e62d2979_11 e = .yes ∧ e.office check_ccd1e62d2979_11.handling = .yes ∧
      e.action check_ccd1e62d2979_11.handling = .yes :=
  recorded_iff check_ccd1e62d2979_11 e
example : tests check_ccd1e62d2979_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
