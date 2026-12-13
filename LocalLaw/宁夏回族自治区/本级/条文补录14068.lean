import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十七条（节选）　根据主任会议的提请，决定撤销由常务委员会任命和批准任命的国家机关工作人员的职务。
办理事项与权限核对
-/
def check_68a99bfa92ab_17 : Rule :=
  ⟨"根据主任会议的提请，决定撤销", "常务委员会", none, "任命和批准任命的国家机关工作人员的职务", false⟩
theorem rule_68a99bfa92ab_17 (e : Evidence) :
    review check_68a99bfa92ab_17 e = seen check_68a99bfa92ab_17 ↔
    e.scope check_68a99bfa92ab_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_68a99bfa92ab_17.principal = .yes ∧ e.competent check_68a99bfa92ab_17.principal check_68a99bfa92ab_17.act = .yes ∧
    partnerStatus check_68a99bfa92ab_17 e = .yes ∧ e.recorded check_68a99bfa92ab_17.act = .yes :=
  seen_iff check_68a99bfa92ab_17 e
example : tests check_68a99bfa92ab_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十九条（节选）　根据自治区监察委员会主任的提请，决定撤销由常务委员会任命的监察机关工作人员的职务。
办理事项与权限核对
-/
def check_68a99bfa92ab_19 : Rule :=
  ⟨"根据自治区监察委员会主任的提请，决定撤销", "常务委员会", none, "任命的监察机关工作人员的职务", false⟩
theorem rule_68a99bfa92ab_19 (e : Evidence) :
    review check_68a99bfa92ab_19 e = seen check_68a99bfa92ab_19 ↔
    e.scope check_68a99bfa92ab_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_68a99bfa92ab_19.principal = .yes ∧ e.competent check_68a99bfa92ab_19.principal check_68a99bfa92ab_19.act = .yes ∧
    partnerStatus check_68a99bfa92ab_19 e = .yes ∧ e.recorded check_68a99bfa92ab_19.act = .yes :=
  seen_iff check_68a99bfa92ab_19 e
example : tests check_68a99bfa92ab_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十条（节选）　根据自治区高级人民法院院长的提请，决定撤销由常务委员会任命的审判机关工作人员的职务。
办理事项与权限核对
-/
def check_68a99bfa92ab_20 : Rule :=
  ⟨"根据自治区高级人民法院院长的提请，决定撤销", "常务委员会", none, "任命的审判机关工作人员的职务", false⟩
theorem rule_68a99bfa92ab_20 (e : Evidence) :
    review check_68a99bfa92ab_20 e = seen check_68a99bfa92ab_20 ↔
    e.scope check_68a99bfa92ab_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_68a99bfa92ab_20.principal = .yes ∧ e.competent check_68a99bfa92ab_20.principal check_68a99bfa92ab_20.act = .yes ∧
    partnerStatus check_68a99bfa92ab_20 e = .yes ∧ e.recorded check_68a99bfa92ab_20.act = .yes :=
  seen_iff check_68a99bfa92ab_20 e
example : tests check_68a99bfa92ab_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十四条（节选）　家庭服务经营者指派的家庭服务人员发生工伤的，按《工伤保险条例》的规定处理，未依法参加工伤保险的，由家庭服务经营者按照《工伤保险条例》规定的工伤保险待遇项目和标准为家庭服务人员支付费用。
办理事项与权限核对
-/
def check_0a83b2fe9373_44 : Rule :=
  ⟨"家庭服务经营者指派的家庭服务人员发生工伤的，按《工伤保险条例》的规定处理，未依法参加工伤保险的，", "家庭服务经营者", none, "按照《工伤保险条例》规定的工伤保险待遇项目和标准为家庭服务人员支付费用", false⟩
theorem rule_0a83b2fe9373_44 (e : Evidence) :
    review check_0a83b2fe9373_44 e = seen check_0a83b2fe9373_44 ↔
    e.scope check_0a83b2fe9373_44.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0a83b2fe9373_44.principal = .yes ∧ e.competent check_0a83b2fe9373_44.principal check_0a83b2fe9373_44.act = .yes ∧
    partnerStatus check_0a83b2fe9373_44 e = .yes ∧ e.recorded check_0a83b2fe9373_44.act = .yes :=
  seen_iff check_0a83b2fe9373_44 e
example : tests check_0a83b2fe9373_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
