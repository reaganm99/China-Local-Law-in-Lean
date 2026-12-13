import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第七条（节选）　依法收回国有土地使用权的土地，由资源规划主管部门直接存入政府土地储备库。
办理事项与权限核对
-/
def check_24c136789d16_7 : Rule :=
  ⟨"依法收回国有土地使用权的土地，", "资源规划主管部门", none, "直接存入政府土地储备库", false⟩
theorem rule_24c136789d16_7 (e : Evidence) :
    review check_24c136789d16_7 e = seen check_24c136789d16_7 ↔
    e.scope check_24c136789d16_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_24c136789d16_7.principal = .yes ∧ e.competent check_24c136789d16_7.principal check_24c136789d16_7.act = .yes ∧
    partnerStatus check_24c136789d16_7 e = .yes ∧ e.recorded check_24c136789d16_7.act = .yes :=
  seen_iff check_24c136789d16_7 e
example : tests check_24c136789d16_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第二十二条（节选）　政府全额出资建设的综合管廊，由政府确定的单位负责运营管理。
办理事项与权限核对
-/
def check_917b78c19c03_22 : Rule :=
  ⟨"政府全额出资建设的综合管廊，", "政府", none, "确定的单位负责运营管理", false⟩
theorem rule_917b78c19c03_22 (e : Evidence) :
    review check_917b78c19c03_22 e = seen check_917b78c19c03_22 ↔
    e.scope check_917b78c19c03_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_917b78c19c03_22.principal = .yes ∧ e.competent check_917b78c19c03_22.principal check_917b78c19c03_22.act = .yes ∧
    partnerStatus check_917b78c19c03_22 e = .yes ∧ e.recorded check_917b78c19c03_22.act = .yes :=
  seen_iff check_917b78c19c03_22 e
example : tests check_917b78c19c03_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十四条（节选）　与市政工程设施连接的专用道路、桥涵、排水、照明设施，由产权单位按照市政工程设施技术规范和标准负责养护，并接受市政工程设施管理部门的监督管理。
办理事项与权限核对
-/
def check_138cc67b1861_14 : Rule :=
  ⟨"与市政工程设施连接的专用道路、桥涵、排水、照明设施，", "产权单位", none, "按照市政工程设施技术规范和标准负责养护，并接受市政工程设施管理部门的监督管理", false⟩
theorem rule_138cc67b1861_14 (e : Evidence) :
    review check_138cc67b1861_14 e = seen check_138cc67b1861_14 ↔
    e.scope check_138cc67b1861_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_138cc67b1861_14.principal = .yes ∧ e.competent check_138cc67b1861_14.principal check_138cc67b1861_14.act = .yes ∧
    partnerStatus check_138cc67b1861_14 e = .yes ∧ e.recorded check_138cc67b1861_14.act = .yes :=
  seen_iff check_138cc67b1861_14 e
example : tests check_138cc67b1861_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五十三条（节选）　社会服务的具体实施办法由市人民政府制定。
办理事项与权限核对
-/
def check_b941546247ee_53 : Rule :=
  ⟨"社会服务的具体实施办法", "市人民政府", none, "制定", false⟩
theorem rule_b941546247ee_53 (e : Evidence) :
    review check_b941546247ee_53 e = seen check_b941546247ee_53 ↔
    e.scope check_b941546247ee_53.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b941546247ee_53.principal = .yes ∧ e.competent check_b941546247ee_53.principal check_b941546247ee_53.act = .yes ∧
    partnerStatus check_b941546247ee_53 e = .yes ∧ e.recorded check_b941546247ee_53.act = .yes :=
  seen_iff check_b941546247ee_53 e
example : tests check_b941546247ee_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十三条（节选）　具体使用办法和比例由企业股东大会决定。
办理事项与权限核对
-/
def check_76c98eb6d021_33 : Rule :=
  ⟨"具体使用办法和比例", "企业股东大会", none, "决定", false⟩
theorem rule_76c98eb6d021_33 (e : Evidence) :
    review check_76c98eb6d021_33 e = seen check_76c98eb6d021_33 ↔
    e.scope check_76c98eb6d021_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_76c98eb6d021_33.principal = .yes ∧ e.competent check_76c98eb6d021_33.principal check_76c98eb6d021_33.act = .yes ∧
    partnerStatus check_76c98eb6d021_33 e = .yes ∧ e.recorded check_76c98eb6d021_33.act = .yes :=
  seen_iff check_76c98eb6d021_33 e
example : tests check_76c98eb6d021_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
