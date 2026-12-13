import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第三十条（节选）　市人大常委会的执法检查报告及审议意见，市人民政府、市监察委员会、市中级人民法院和市人民检察院对其研究处理情况或者执行决议情况的报告，由市人大常委会办事机构以市人大常委会《公报》形式向市人民代表大会代表通报，并向社会公布。
办理事项与权限核对
-/
def check_a497df2b440f_30 : Rule :=
  ⟨"市人大常委会的执法检查报告及审议意见，市人民政府、市监察委员会、市中级人民法院和市人民检察院对其研究处理情况或者执行决议情况的报告，", "市人大常委会办事机构以市人大常委会《公报》形式向市人民代表大会代表", none, "通报，并向社会公布", false⟩
theorem rule_a497df2b440f_30 (e : Evidence) :
    review check_a497df2b440f_30 e = seen check_a497df2b440f_30 ↔
    e.scope check_a497df2b440f_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a497df2b440f_30.principal = .yes ∧ e.competent check_a497df2b440f_30.principal check_a497df2b440f_30.act = .yes ∧
    partnerStatus check_a497df2b440f_30 e = .yes ∧ e.recorded check_a497df2b440f_30.act = .yes :=
  seen_iff check_a497df2b440f_30 e
example : tests check_a497df2b440f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十四条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_64f67de40245_44 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_64f67de40245_44 (e : Evidence) :
    review check_64f67de40245_44 e = seen check_64f67de40245_44 ↔
    e.scope check_64f67de40245_44.context = .yes ∧ e.linked = .yes ∧
    e.actor check_64f67de40245_44.principal = .yes ∧ e.competent check_64f67de40245_44.principal check_64f67de40245_44.act = .yes ∧
    partnerStatus check_64f67de40245_44 e = .yes ∧ e.recorded check_64f67de40245_44.act = .yes :=
  seen_iff check_64f67de40245_44 e
example : tests check_64f67de40245_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十一条（节选）　一个物业服务区域，由一个物业服务人实施物业管理。
办理事项与权限核对
-/
def check_b6f896f333dd_21 : Rule :=
  ⟨"一个物业服务区域，", "一个物业服务人", none, "实施物业管理", false⟩
theorem rule_b6f896f333dd_21 (e : Evidence) :
    review check_b6f896f333dd_21 e = seen check_b6f896f333dd_21 ↔
    e.scope check_b6f896f333dd_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b6f896f333dd_21.principal = .yes ∧ e.competent check_b6f896f333dd_21.principal check_b6f896f333dd_21.act = .yes ∧
    partnerStatus check_b6f896f333dd_21 e = .yes ∧ e.recorded check_b6f896f333dd_21.act = .yes :=
  seen_iff check_b6f896f333dd_21 e
example : tests check_b6f896f333dd_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
