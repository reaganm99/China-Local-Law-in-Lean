import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十一条（节选）　执法检查方案审定后，由市人大常委会办事机构将执法检查方案通知被执法检查的相关单位或者部门。
所列节点之后的承办核对
-/
def check_a497df2b440f_11 : Rule :=
  ⟨"执法检查方案审定后", .later, "市人大常委会办事机构将执法检查方案通知被执法检查的相关单位或者部门"⟩
theorem rule_a497df2b440f_11 (e : Evidence) :
    review check_a497df2b440f_11 e = .recorded ↔ e.scope check_a497df2b440f_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a497df2b440f_11 e = .yes ∧ e.office check_a497df2b440f_11.handling = .yes ∧
      e.action check_a497df2b440f_11.handling = .yes :=
  recorded_iff check_a497df2b440f_11 e
example : tests check_a497df2b440f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十二条（节选）　涉及两个或者两个以上市人民代表大会专门委员会的执法检查，需要成立联合执法检查组的，由拟定执法检查方案的市人民代表大会有关的专门委员会或者市人大常委会有关工作机构提出建议名单并报请市人大常委会主任会议研究。
明示前提的承办核对
-/
def check_a497df2b440f_12 : Rule :=
  ⟨"涉及两个或者两个以上市人民代表大会专门委员会的执法检查，需要成立联合执法检查组的", .ifCase, "拟定执法检查方案的市人民代表大会有关的专门委员会或者市人大常委会有关工作机构提出建议名单并报请市人大常委会主任会议研究"⟩
theorem rule_a497df2b440f_12 (e : Evidence) :
    review check_a497df2b440f_12 e = .recorded ↔ e.scope check_a497df2b440f_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a497df2b440f_12 e = .yes ∧ e.office check_a497df2b440f_12.handling = .yes ∧
      e.action check_a497df2b440f_12.handling = .yes :=
  recorded_iff check_a497df2b440f_12 e
example : tests check_a497df2b440f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十二条（节选）　市人民代表大会各专门委员会组成人员的人选，由主席团在市人民代表大会代表中提名。
明列事项的承办核对
-/
def check_64f67de40245_42 : Rule :=
  ⟨"市人民代表大会各专门委员会组成人员的人选", .matter, "主席团在市人民代表大会代表中提名"⟩
theorem rule_64f67de40245_42 (e : Evidence) :
    review check_64f67de40245_42 e = .recorded ↔ e.scope check_64f67de40245_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_64f67de40245_42 e = .yes ∧ e.office check_64f67de40245_42.handling = .yes ∧
      e.action check_64f67de40245_42.handling = .yes :=
  recorded_iff check_64f67de40245_42 e
example : tests check_64f67de40245_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十二条（节选）　只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_b6f896f333dd_12 : Rule :=
  ⟨"只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_b6f896f333dd_12 (e : Evidence) :
    review check_b6f896f333dd_12 e = .recorded ↔ e.scope check_b6f896f333dd_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6f896f333dd_12 e = .yes ∧ e.office check_b6f896f333dd_12.handling = .yes ∧
      e.action check_b6f896f333dd_12.handling = .yes :=
  recorded_iff check_b6f896f333dd_12 e
example : tests check_b6f896f333dd_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
