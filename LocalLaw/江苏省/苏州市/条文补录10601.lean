import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第五十九条（节选）　对地方性法规有关具体问题的询问，由法制工作委员会进行研究，并征求有关的专门委员会、常务委员会工作机构和市人民政府有关部门意见后予以答复，报常务委员会备案。
明列事项的承办核对
-/
def check_7b2fa61a8f39_59 : Rule :=
  ⟨"对地方性法规有关具体问题的询问", .matter, "法制工作委员会进行研究，并征求有关的专门委员会、常务委员会工作机构和市人民政府有关部门意见后予以答复，报常务委员会备案"⟩
theorem rule_7b2fa61a8f39_59 (e : Evidence) :
    review check_7b2fa61a8f39_59 e = .recorded ↔ e.scope check_7b2fa61a8f39_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7b2fa61a8f39_59 e = .yes ∧ e.office check_7b2fa61a8f39_59.handling = .yes ∧
      e.action check_7b2fa61a8f39_59.handling = .yes :=
  recorded_iff check_7b2fa61a8f39_59 e
example : tests check_7b2fa61a8f39_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十五条（节选）　城市桥涵安全保护区域为桥涵垂直投影面及两侧一定距离，由市政设施行政主管部门依据桥涵的结构、类型确定、公布。
明列事项的承办核对
-/
def check_8cac99031325_25 : Rule :=
  ⟨"城市桥涵安全保护区域为桥涵垂直投影面及两侧一定距离", .matter, "市政设施行政主管部门依据桥涵的结构、类型确定、公布"⟩
theorem rule_8cac99031325_25 (e : Evidence) :
    review check_8cac99031325_25 e = .recorded ↔ e.scope check_8cac99031325_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8cac99031325_25 e = .yes ∧ e.office check_8cac99031325_25.handling = .yes ∧
      e.action check_8cac99031325_25.handling = .yes :=
  recorded_iff check_8cac99031325_25 e
example : tests check_8cac99031325_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
