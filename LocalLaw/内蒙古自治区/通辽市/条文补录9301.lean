import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十三条（节选）　任何单位和个人不得有下列损害城市供水设施或者影响城市供水设施使用功能的行为：（一）擅自改装、拆除或者迁移城市供水设施；（二）擅自启闭供水阀门；（三）盗窃、圈占、掩埋供水井盖、阀门、管道；（四）损坏供水水井、输配水管道及其附属设施、加压泵站及输、变、配电设施和机泵设备等城市供水设施；（五）在规定的城市供水设施安全保护范围内，修建建筑物、构筑物或者埋设线杆、挖坑取土、堆放物品；（六）违反城市供水专项规划铺设管线；（七）其他损害城市供水设施或者影响其使用功能的行为。
按项核对明列禁止
-/
def check_4b196dc35cd1_23 : Rule :=
  ⟨"任何单位和个人不得有下列损害城市供水设施或者影响城市供水设施使用功能的行为：", .ban, ["擅自改装、拆除或者迁移城市供水设施", "擅自启闭供水阀门", "盗窃、圈占、掩埋供水井盖、阀门、管道", "损坏供水水井、输配水管道及其附属设施、加压泵站及输、变、配电设施和机泵设备等城市供水设施", "在规定的城市供水设施安全保护范围内，修建建筑物、构筑物或者埋设线杆、挖坑取土、堆放物品", "违反城市供水专项规划铺设管线", "其他损害城市供水设施或者影响其使用功能的行为"]⟩
theorem rule_4b196dc35cd1_23 (i : Nat) (e : Evidence) :
    review check_4b196dc35cd1_23 i e = positive check_4b196dc35cd1_23.mode ↔
    e.scope check_4b196dc35cd1_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b196dc35cd1_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b196dc35cd1_23 i e
example : tests check_4b196dc35cd1_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第十六条（节选）　热线工作机构应当按照下列规定进行派单：（一）对权责明确、管辖清晰的诉求事项，及时派单至承办单位；（二）涉及两个以上承办单位的诉求事项，确定一个承办单位牵头，其他承办单位配合办理；（三）难以确定承办单位的诉求事项，召集相关部门协商，明确具体承办单位。
按项核对办理要求
-/
def check_fab52d7cb7af_16 : Rule :=
  ⟨"热线工作机构应当按照下列规定进行派单：", .duty, ["对权责明确、管辖清晰的诉求事项，及时派单至承办单位", "涉及两个以上承办单位的诉求事项，确定一个承办单位牵头，其他承办单位配合办理", "难以确定承办单位的诉求事项，召集相关部门协商，明确具体承办单位"]⟩
theorem rule_fab52d7cb7af_16 (i : Nat) (e : Evidence) :
    review check_fab52d7cb7af_16 i e = positive check_fab52d7cb7af_16.mode ↔
    e.scope check_fab52d7cb7af_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fab52d7cb7af_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fab52d7cb7af_16 i e
example : tests check_fab52d7cb7af_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十六条（节选）　践行尊老爱幼、男女平等、夫妻和睦、勤俭持家等家庭美德，自觉遵守下列行为规范：（一）尊敬长辈，赡养老人，做到经济上供养、生活上照料、精神上慰藉；（二）夫妻之间应当互相忠实、互相尊重、互相关爱，共同勤俭持家；（三）父母或者其他监护人应当对未成年人实施道德品质、身体素质、生活技能、文化修养、行为习惯等方面的培育、引导和影响；（四）家庭成员应当互敬互爱、互相帮助、和睦相处，培育、传承和弘扬良好家风家训。
按项核对办理规定
-/
def check_bb92fda25d60_16 : Rule :=
  ⟨"践行尊老爱幼、男女平等、夫妻和睦、勤俭持家等家庭美德，自觉遵守下列行为规范：", .standard, ["尊敬长辈，赡养老人，做到经济上供养、生活上照料、精神上慰藉", "夫妻之间应当互相忠实、互相尊重、互相关爱，共同勤俭持家", "父母或者其他监护人应当对未成年人实施道德品质、身体素质、生活技能、文化修养、行为习惯等方面的培育、引导和影响", "家庭成员应当互敬互爱、互相帮助、和睦相处，培育、传承和弘扬良好家风家训"]⟩
theorem rule_bb92fda25d60_16 (i : Nat) (e : Evidence) :
    review check_bb92fda25d60_16 i e = positive check_bb92fda25d60_16.mode ↔
    e.scope check_bb92fda25d60_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb92fda25d60_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb92fda25d60_16 i e
example : tests check_bb92fda25d60_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第十条（节选）　蒙医正骨保护经费应当用于下列项目：（一）支持蒙医正骨非物质文化遗产代表性传承人开展传承活动；（二）调查蒙医正骨非物质文化遗产资源；（三）挖掘、整理、提升蒙医正骨代表性项目、疗法；（四）奖励为蒙医正骨保护做出突出贡献的单位和个人；（五）用于蒙医正骨保护的其他项目。
按项核对办理要求
-/
def check_79a6c54cd685_10 : Rule :=
  ⟨"蒙医正骨保护经费应当用于下列项目：", .duty, ["支持蒙医正骨非物质文化遗产代表性传承人开展传承活动", "调查蒙医正骨非物质文化遗产资源", "挖掘、整理、提升蒙医正骨代表性项目、疗法", "奖励为蒙医正骨保护做出突出贡献的单位和个人", "用于蒙医正骨保护的其他项目"]⟩
theorem rule_79a6c54cd685_10 (i : Nat) (e : Evidence) :
    review check_79a6c54cd685_10 i e = positive check_79a6c54cd685_10.mode ↔
    e.scope check_79a6c54cd685_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79a6c54cd685_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79a6c54cd685_10 i e
example : tests check_79a6c54cd685_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
