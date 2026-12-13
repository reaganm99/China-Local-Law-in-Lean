import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第八条（节选）　节庆、文体、喜庆、丧葬等活动产生的垃圾，由活动组织者负责清扫保洁。
明列事项的承办核对
-/
def check_863980df5f08_8 : Rule :=
  ⟨"节庆、文体、喜庆、丧葬等活动产生的垃圾", .matter, "活动组织者负责清扫保洁"⟩
theorem rule_863980df5f08_8 (e : Evidence) :
    review check_863980df5f08_8 e = .recorded ↔ e.scope check_863980df5f08_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_863980df5f08_8 e = .yes ∧ e.office check_863980df5f08_8.handling = .yes ∧
      e.action check_863980df5f08_8.handling = .yes :=
  recorded_iff check_863980df5f08_8 e
example : tests check_863980df5f08_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十三条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，由市、县（市、区）人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励。
明列事项的承办核对
-/
def check_17ad3fe628fc_33 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织", .matter, "市、县（市、区）人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励"⟩
theorem rule_17ad3fe628fc_33 (e : Evidence) :
    review check_17ad3fe628fc_33 e = .recorded ↔ e.scope check_17ad3fe628fc_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_17ad3fe628fc_33 e = .yes ∧ e.office check_17ad3fe628fc_33.handling = .yes ∧
      e.action check_17ad3fe628fc_33.handling = .yes :=
  recorded_iff check_17ad3fe628fc_33 e
example : tests check_17ad3fe628fc_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
