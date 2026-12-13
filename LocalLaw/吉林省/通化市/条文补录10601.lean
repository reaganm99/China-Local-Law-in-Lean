import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十一条（节选）　市人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会全体会议通过。
明列事项的承办核对
-/
def check_cad2e06e1f75_41 : Rule :=
  ⟨"市人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会全体会议通过"⟩
theorem rule_cad2e06e1f75_41 (e : Evidence) :
    review check_cad2e06e1f75_41 e = .recorded ↔ e.scope check_cad2e06e1f75_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cad2e06e1f75_41 e = .yes ∧ e.office check_cad2e06e1f75_41.handling = .yes ∧
      e.action check_cad2e06e1f75_41.handling = .yes :=
  recorded_iff check_cad2e06e1f75_41 e
example : tests check_cad2e06e1f75_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十八条（节选）　只有一个业主，或者业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_60b93c32470a_18 : Rule :=
  ⟨"只有一个业主，或者业主人数较少且经全体业主一致同意决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_60b93c32470a_18 (e : Evidence) :
    review check_60b93c32470a_18 e = .recorded ↔ e.scope check_60b93c32470a_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_60b93c32470a_18 e = .yes ∧ e.office check_60b93c32470a_18.handling = .yes ∧
      e.action check_60b93c32470a_18.handling = .yes :=
  recorded_iff check_60b93c32470a_18 e
example : tests check_60b93c32470a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十四条（节选）　（三）单幢房屋涉及外墙面的维修、更新和改造，由单幢房屋内各业主按照各自拥有物业建筑面积的比例共同分摊。
明列事项的承办核对
-/
def check_60b93c32470a_64 : Rule :=
  ⟨"（三）单幢房屋涉及外墙面的维修、更新和改造", .matter, "单幢房屋内各业主按照各自拥有物业建筑面积的比例共同分摊"⟩
theorem rule_60b93c32470a_64 (e : Evidence) :
    review check_60b93c32470a_64 e = .recorded ↔ e.scope check_60b93c32470a_64.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_60b93c32470a_64 e = .yes ∧ e.office check_60b93c32470a_64.handling = .yes ∧
      e.action check_60b93c32470a_64.handling = .yes :=
  recorded_iff check_60b93c32470a_64 e
example : tests check_60b93c32470a_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十二条（节选）　被征收房屋用于出租的，由房屋征收部门对被征收人补偿，被征收人负责将房屋腾空。
明示前提的承办核对
-/
def check_bd5c2bb2fe08_42 : Rule :=
  ⟨"被征收房屋用于出租的", .ifCase, "房屋征收部门对被征收人补偿，被征收人负责将房屋腾空"⟩
theorem rule_bd5c2bb2fe08_42 (e : Evidence) :
    review check_bd5c2bb2fe08_42 e = .recorded ↔ e.scope check_bd5c2bb2fe08_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bd5c2bb2fe08_42 e = .yes ∧ e.office check_bd5c2bb2fe08_42.handling = .yes ∧
      e.action check_bd5c2bb2fe08_42.handling = .yes :=
  recorded_iff check_bd5c2bb2fe08_42 e
example : tests check_bd5c2bb2fe08_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十四条（节选）　其他镇的控制性详细规划，根据镇总体规划的要求，由镇人民政府组织编制，报市或者县人民政府审批。
明列事项的承办核对
-/
def check_b6e1b55a61ba_14 : Rule :=
  ⟨"其他镇的控制性详细规划，根据镇总体规划的要求", .matter, "镇人民政府组织编制，报市或者县人民政府审批"⟩
theorem rule_b6e1b55a61ba_14 (e : Evidence) :
    review check_b6e1b55a61ba_14 e = .recorded ↔ e.scope check_b6e1b55a61ba_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6e1b55a61ba_14 e = .yes ∧ e.office check_b6e1b55a61ba_14.handling = .yes ∧
      e.action check_b6e1b55a61ba_14.handling = .yes :=
  recorded_iff check_b6e1b55a61ba_14 e
example : tests check_b6e1b55a61ba_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
