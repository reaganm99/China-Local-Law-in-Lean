import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第二十条（节选）　公共供水设施由所在区域供水单位负责管理和维护。
办理事项与权限核对
-/
def check_4e2181b9fd90_20 : Rule :=
  ⟨"公共供水设施", "所在区域供水单位", none, "负责管理和维护", false⟩
theorem rule_4e2181b9fd90_20 (e : Evidence) :
    review check_4e2181b9fd90_20 e = seen check_4e2181b9fd90_20 ↔
    e.scope check_4e2181b9fd90_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4e2181b9fd90_20.principal = .yes ∧ e.competent check_4e2181b9fd90_20.principal check_4e2181b9fd90_20.act = .yes ∧
    partnerStatus check_4e2181b9fd90_20 e = .yes ∧ e.recorded check_4e2181b9fd90_20.act = .yes :=
  seen_iff check_4e2181b9fd90_20 e
example : tests check_4e2181b9fd90_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第三十五条（节选）　设定房地产抵押权等他项权的，由当事人申请房地产他项权设定登记。
办理事项与权限核对
-/
def check_05334fdfe300_35 : Rule :=
  ⟨"设定房地产抵押权等他项权的，", "当事人", none, "申请房地产他项权设定登记", false⟩
theorem rule_05334fdfe300_35 (e : Evidence) :
    review check_05334fdfe300_35 e = seen check_05334fdfe300_35 ↔
    e.scope check_05334fdfe300_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_05334fdfe300_35.principal = .yes ∧ e.competent check_05334fdfe300_35.principal check_05334fdfe300_35.act = .yes ∧
    partnerStatus check_05334fdfe300_35 e = .yes ∧ e.recorded check_05334fdfe300_35.act = .yes :=
  seen_iff check_05334fdfe300_35 e
example : tests check_05334fdfe300_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十二条（节选）　考古调查、勘探和发掘发现文物，需要实施原址保护的，考古调查、勘探费用由市人民政府承担。
办理事项与权限核对
-/
def check_e055e87aa3da_32 : Rule :=
  ⟨"考古调查、勘探和发掘发现文物，需要实施原址保护的，考古调查、勘探费用", "市人民政府", none, "承担", false⟩
theorem rule_e055e87aa3da_32 (e : Evidence) :
    review check_e055e87aa3da_32 e = seen check_e055e87aa3da_32 ↔
    e.scope check_e055e87aa3da_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e055e87aa3da_32.principal = .yes ∧ e.competent check_e055e87aa3da_32.principal check_e055e87aa3da_32.act = .yes ∧
    partnerStatus check_e055e87aa3da_32 e = .yes ∧ e.recorded check_e055e87aa3da_32.act = .yes :=
  seen_iff check_e055e87aa3da_32 e
example : tests check_e055e87aa3da_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十三条（节选）　广州市导游服务费标准由旅行社协会和导游专业协会共同协商定期发布。
办理事项与权限核对
-/
def check_f7b9a5611aae_53 : Rule :=
  ⟨"广州市导游服务费标准", "旅行社协会和导游专业协会", none, "共同协商定期发布", false⟩
theorem rule_f7b9a5611aae_53 (e : Evidence) :
    review check_f7b9a5611aae_53 e = seen check_f7b9a5611aae_53 ↔
    e.scope check_f7b9a5611aae_53.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f7b9a5611aae_53.principal = .yes ∧ e.competent check_f7b9a5611aae_53.principal check_f7b9a5611aae_53.act = .yes ∧
    partnerStatus check_f7b9a5611aae_53 e = .yes ∧ e.recorded check_f7b9a5611aae_53.act = .yes :=
  seen_iff check_f7b9a5611aae_53 e
example : tests check_f7b9a5611aae_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十五条（节选）　加装专用烟道具体标准和程序，由市住房和城乡建设部门制定后向社会公布。
办理事项与权限核对
-/
def check_daa0d0b27457_15 : Rule :=
  ⟨"加装专用烟道具体标准和程序，", "市住房和城乡建设部门", none, "制定后向社会公布", false⟩
theorem rule_daa0d0b27457_15 (e : Evidence) :
    review check_daa0d0b27457_15 e = seen check_daa0d0b27457_15 ↔
    e.scope check_daa0d0b27457_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_daa0d0b27457_15.principal = .yes ∧ e.competent check_daa0d0b27457_15.principal check_daa0d0b27457_15.act = .yes ∧
    partnerStatus check_daa0d0b27457_15 e = .yes ∧ e.recorded check_daa0d0b27457_15.act = .yes :=
  seen_iff check_daa0d0b27457_15 e
example : tests check_daa0d0b27457_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
