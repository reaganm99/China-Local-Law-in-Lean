import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十九条（节选）　对公路管理工作成绩显著或制止、检举损坏公路及公路设施的行为有功的单位和个人，由人民政府或交通行政部门给予表彰、奖励。
办理事项与权限核对
-/
def check_6a80de6dc6a8_19 : Rule :=
  ⟨"对公路管理工作成绩显著或制止、检举损坏公路及公路设施的行为有功的单位和个人，", "人民政府或交通行政部门", none, "给予表彰、奖励", false⟩
theorem rule_6a80de6dc6a8_19 (e : Evidence) :
    review check_6a80de6dc6a8_19 e = seen check_6a80de6dc6a8_19 ↔
    e.scope check_6a80de6dc6a8_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6a80de6dc6a8_19.principal = .yes ∧ e.competent check_6a80de6dc6a8_19.principal check_6a80de6dc6a8_19.act = .yes ∧
    partnerStatus check_6a80de6dc6a8_19 e = .yes ∧ e.recorded check_6a80de6dc6a8_19.act = .yes :=
  seen_iff check_6a80de6dc6a8_19 e
example : tests check_6a80de6dc6a8_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第五条（节选）　在地下管线工程档案的移交、接收、收集、整理、保管和提供利用等管理工作方面成绩显著的单位和个人，由市人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_d5d0d0730aab_5 : Rule :=
  ⟨"在地下管线工程档案的移交、接收、收集、整理、保管和提供利用等管理工作方面成绩显著的单位和个人，", "市人民政府", none, "给予表彰和奖励", false⟩
theorem rule_d5d0d0730aab_5 (e : Evidence) :
    review check_d5d0d0730aab_5 e = seen check_d5d0d0730aab_5 ↔
    e.scope check_d5d0d0730aab_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d5d0d0730aab_5.principal = .yes ∧ e.competent check_d5d0d0730aab_5.principal check_d5d0d0730aab_5.act = .yes ∧
    partnerStatus check_d5d0d0730aab_5 e = .yes ∧ e.recorded check_d5d0d0730aab_5.act = .yes :=
  seen_iff check_d5d0d0730aab_5 e
example : tests check_d5d0d0730aab_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十七条（节选）　单独建设的，由地下管线建设单位申请办理。
办理事项与权限核对
-/
def check_526bc4b7236d_17 : Rule :=
  ⟨"单独建设的，", "地下管线建设单位", none, "申请办理", false⟩
theorem rule_526bc4b7236d_17 (e : Evidence) :
    review check_526bc4b7236d_17 e = seen check_526bc4b7236d_17 ↔
    e.scope check_526bc4b7236d_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_526bc4b7236d_17.principal = .yes ∧ e.competent check_526bc4b7236d_17.principal check_526bc4b7236d_17.act = .yes ∧
    partnerStatus check_526bc4b7236d_17 e = .yes ∧ e.recorded check_526bc4b7236d_17.act = .yes :=
  seen_iff check_526bc4b7236d_17 e
example : tests check_526bc4b7236d_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十条（节选）　地下管线信息数据由城建档案管理机构统一收集，并提交至地下管线综合信息管理平台。
办理事项与权限核对
-/
def check_526bc4b7236d_30 : Rule :=
  ⟨"地下管线信息数据", "城建档案管理机构", none, "统一收集，并提交至地下管线综合信息管理平台", false⟩
theorem rule_526bc4b7236d_30 (e : Evidence) :
    review check_526bc4b7236d_30 e = seen check_526bc4b7236d_30 ↔
    e.scope check_526bc4b7236d_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_526bc4b7236d_30.principal = .yes ∧ e.competent check_526bc4b7236d_30.principal check_526bc4b7236d_30.act = .yes ∧
    partnerStatus check_526bc4b7236d_30 e = .yes ∧ e.recorded check_526bc4b7236d_30.act = .yes :=
  seen_iff check_526bc4b7236d_30 e
example : tests check_526bc4b7236d_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
