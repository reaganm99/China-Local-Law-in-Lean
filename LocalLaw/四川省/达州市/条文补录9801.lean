import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十六条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_18b744163704_36 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_18b744163704_36 (e : Evidence) :
    review check_18b744163704_36 e = seen check_18b744163704_36 ↔
    e.scope check_18b744163704_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_18b744163704_36.principal = .yes ∧ e.competent check_18b744163704_36.principal check_18b744163704_36.act = .yes ∧
    partnerStatus check_18b744163704_36 e = .yes ∧ e.recorded check_18b744163704_36.act = .yes :=
  seen_iff check_18b744163704_36 e
example : tests check_18b744163704_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十六条（节选）　一个物业服务区域内住宅、商业、办公等物业及地下车位等配套建筑、共用设施设备由一个物业服务人提供物业服务。
办理事项与权限核对
-/
def check_098003c0081d_26 : Rule :=
  ⟨"一个物业服务区域内住宅、商业、办公等物业及地下车位等配套建筑、共用设施设备", "一个物业服务人", none, "提供物业服务", false⟩
theorem rule_098003c0081d_26 (e : Evidence) :
    review check_098003c0081d_26 e = seen check_098003c0081d_26 ↔
    e.scope check_098003c0081d_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_098003c0081d_26.principal = .yes ∧ e.competent check_098003c0081d_26.principal check_098003c0081d_26.act = .yes ∧
    partnerStatus check_098003c0081d_26 e = .yes ∧ e.recorded check_098003c0081d_26.act = .yes :=
  seen_iff check_098003c0081d_26 e
example : tests check_098003c0081d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十四条（节选）　跨县级行政区域划定集中式饮用水水源保护区的，由受益地和保护区所在地县级人民政府协商依法补偿。
办理事项与权限核对
-/
def check_2e4ec1da35e5_14 : Rule :=
  ⟨"跨县级行政区域划定集中式饮用水水源保护区的，", "受益地和保护区所在地县级人民政府", none, "协商依法补偿", false⟩
theorem rule_2e4ec1da35e5_14 (e : Evidence) :
    review check_2e4ec1da35e5_14 e = seen check_2e4ec1da35e5_14 ↔
    e.scope check_2e4ec1da35e5_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2e4ec1da35e5_14.principal = .yes ∧ e.competent check_2e4ec1da35e5_14.principal check_2e4ec1da35e5_14.act = .yes ∧
    partnerStatus check_2e4ec1da35e5_14 e = .yes ∧ e.recorded check_2e4ec1da35e5_14.act = .yes :=
  seen_iff check_2e4ec1da35e5_14 e
example : tests check_2e4ec1da35e5_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
