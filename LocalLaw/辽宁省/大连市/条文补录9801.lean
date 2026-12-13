import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十八条（节选）　对在志愿服务活动中表现突出的志愿者和志愿服务组织以及对志愿服务事业做出突出贡献的其他组织和个人，由有关部门给予表彰和奖励。
办理事项与权限核对
-/
def check_674908747713_28 : Rule :=
  ⟨"对在志愿服务活动中表现突出的志愿者和志愿服务组织以及对志愿服务事业做出突出贡献的其他组织和个人，", "有关部门", none, "给予表彰和奖励", false⟩
theorem rule_674908747713_28 (e : Evidence) :
    review check_674908747713_28 e = seen check_674908747713_28 ↔
    e.scope check_674908747713_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_674908747713_28.principal = .yes ∧ e.competent check_674908747713_28.principal check_674908747713_28.act = .yes ∧
    partnerStatus check_674908747713_28 e = .yes ∧ e.recorded check_674908747713_28.act = .yes :=
  seen_iff check_674908747713_28 e
example : tests check_674908747713_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十六条（节选）　因特殊情况设置的室内吸烟室的具体要求，由市人民政府作出规定。
办理事项与权限核对
-/
def check_5201e509f8de_26 : Rule :=
  ⟨"因特殊情况设置的室内吸烟室的具体要求，", "市人民政府", none, "作出规定", false⟩
theorem rule_5201e509f8de_26 (e : Evidence) :
    review check_5201e509f8de_26 e = seen check_5201e509f8de_26 ↔
    e.scope check_5201e509f8de_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5201e509f8de_26.principal = .yes ∧ e.competent check_5201e509f8de_26.principal check_5201e509f8de_26.act = .yes ∧
    partnerStatus check_5201e509f8de_26 e = .yes ∧ e.recorded check_5201e509f8de_26.act = .yes :=
  seen_iff check_5201e509f8de_26 e
example : tests check_5201e509f8de_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第十八条（节选）　只有一个业主或者业主人数较少，且经全体业主同意不设立业主大会的，由业主共同履行业主大会、业主委员会职责。
办理事项与权限核对
-/
def check_588eaf6617b7_18 : Rule :=
  ⟨"只有一个业主或者业主人数较少，且经全体业主同意不设立业主大会的，", "业主", none, "共同履行业主大会、业主委员会职责", false⟩
theorem rule_588eaf6617b7_18 (e : Evidence) :
    review check_588eaf6617b7_18 e = seen check_588eaf6617b7_18 ↔
    e.scope check_588eaf6617b7_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_588eaf6617b7_18.principal = .yes ∧ e.competent check_588eaf6617b7_18.principal check_588eaf6617b7_18.act = .yes ∧
    partnerStatus check_588eaf6617b7_18 e = .yes ∧ e.recorded check_588eaf6617b7_18.act = .yes :=
  seen_iff check_588eaf6617b7_18 e
example : tests check_588eaf6617b7_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
