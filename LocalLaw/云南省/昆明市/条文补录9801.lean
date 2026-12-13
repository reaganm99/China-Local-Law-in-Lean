import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十一条（节选）　市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由市人民代表大会常务委员会交有关机关、组织研究办理。
办理事项与权限核对
-/
def check_2a43a59234a9_41 : Rule :=
  ⟨"市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，", "市人民代表大会常务委员会交有关机关、组织", none, "研究办理", false⟩
theorem rule_2a43a59234a9_41 (e : Evidence) :
    review check_2a43a59234a9_41 e = seen check_2a43a59234a9_41 ↔
    e.scope check_2a43a59234a9_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2a43a59234a9_41.principal = .yes ∧ e.competent check_2a43a59234a9_41.principal check_2a43a59234a9_41.act = .yes ∧
    partnerStatus check_2a43a59234a9_41 e = .yes ∧ e.recorded check_2a43a59234a9_41.act = .yes :=
  seen_iff check_2a43a59234a9_41 e
example : tests check_2a43a59234a9_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五十五条（节选）　建设单位或者个人以欺瞒等手段违法取得规划许可或者规划核实意见的，由城乡规划主管部门予以撤销。
办理事项与权限核对
-/
def check_56aa018d56cd_55 : Rule :=
  ⟨"建设单位或者个人以欺瞒等手段违法取得规划许可或者规划核实意见的，", "城乡规划主管部门", none, "予以撤销", false⟩
theorem rule_56aa018d56cd_55 (e : Evidence) :
    review check_56aa018d56cd_55 e = seen check_56aa018d56cd_55 ↔
    e.scope check_56aa018d56cd_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_56aa018d56cd_55.principal = .yes ∧ e.competent check_56aa018d56cd_55.principal check_56aa018d56cd_55.act = .yes ∧
    partnerStatus check_56aa018d56cd_55 e = .yes ∧ e.recorded check_56aa018d56cd_55.act = .yes :=
  seen_iff check_56aa018d56cd_55 e
example : tests check_56aa018d56cd_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十八条（节选）　超出计划用水指标的用水量，除据实交纳水费外，由市节约用水管理机构根据该单位实际执行的水价标准收取超计划用水累进加价水费。
办理事项与权限核对
-/
def check_07a174633bef_18 : Rule :=
  ⟨"超出计划用水指标的用水量，除据实交纳水费外，", "市节约用水管理机构", none, "根据该单位实际执行的水价标准收取超计划用水累进加价水费", false⟩
theorem rule_07a174633bef_18 (e : Evidence) :
    review check_07a174633bef_18 e = seen check_07a174633bef_18 ↔
    e.scope check_07a174633bef_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_07a174633bef_18.principal = .yes ∧ e.competent check_07a174633bef_18.principal check_07a174633bef_18.act = .yes ∧
    partnerStatus check_07a174633bef_18 e = .yes ∧ e.recorded check_07a174633bef_18.act = .yes :=
  seen_iff check_07a174633bef_18 e
example : tests check_07a174633bef_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十七条（节选）　国有不可移动文物，由使用人负责保护及修缮、保养，并接受当地文物保护管理机构的监督和指导。
办理事项与权限核对
-/
def check_1205c19a06f3_17 : Rule :=
  ⟨"国有不可移动文物，", "使用人", none, "负责保护及修缮、保养，并接受当地文物保护管理机构的监督和指导", false⟩
theorem rule_1205c19a06f3_17 (e : Evidence) :
    review check_1205c19a06f3_17 e = seen check_1205c19a06f3_17 ↔
    e.scope check_1205c19a06f3_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1205c19a06f3_17.principal = .yes ∧ e.competent check_1205c19a06f3_17.principal check_1205c19a06f3_17.act = .yes ∧
    partnerStatus check_1205c19a06f3_17 e = .yes ∧ e.recorded check_1205c19a06f3_17.act = .yes :=
  seen_iff check_1205c19a06f3_17 e
example : tests check_1205c19a06f3_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十五条（节选）　鼓励单位和个人参与度假区的招商引资工作，对成功引进资金、项目的，由管委会给予奖励。
办理事项与权限核对
-/
def check_673143c14a88_15 : Rule :=
  ⟨"鼓励单位和个人参与度假区的招商引资工作，对成功引进资金、项目的，", "管委会", none, "给予奖励", false⟩
theorem rule_673143c14a88_15 (e : Evidence) :
    review check_673143c14a88_15 e = seen check_673143c14a88_15 ↔
    e.scope check_673143c14a88_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_673143c14a88_15.principal = .yes ∧ e.competent check_673143c14a88_15.principal check_673143c14a88_15.act = .yes ∧
    partnerStatus check_673143c14a88_15 e = .yes ∧ e.recorded check_673143c14a88_15.act = .yes :=
  seen_iff check_673143c14a88_15 e
example : tests check_673143c14a88_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
