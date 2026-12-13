import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十九条（节选）　省级单项体育协会应当结合体育项目的技术要求，制定公众参与不同项目的全民健身活动指引，为不同人群提供健身指导和服务。
机构身份与应办事项记录
-/
def check_6b7b02789fb2_29 : Rule :=
  ⟨"省级单项体育协会", "结合体育项目的技术要求，制定公众参与不同项目的全民健身活动指引，为不同人群提供健身指导和服务", .duty⟩
theorem rule_6b7b02789fb2_29 (e : Evidence) :
    review check_6b7b02789fb2_29 e = finding check_6b7b02789fb2_29.role true ↔ e.sameCase = true ∧
    e.identity check_6b7b02789fb2_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b7b02789fb2_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b7b02789fb2_29.office check_6b7b02789fb2_29.remit = .yes :=
  seen_iff check_6b7b02789fb2_29 e
example : tests check_6b7b02789fb2_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第五条（节选）　县级以上人民政府民政部门主管本行政区域的农村五保供养工作。
机构身份与职责记录
-/
def check_d1ef06c1e5ea_5 : Rule :=
  ⟨"县级以上人民政府民政部门", "本行政区域的农村五保供养工作", .responsible⟩
theorem rule_d1ef06c1e5ea_5 (e : Evidence) :
    review check_d1ef06c1e5ea_5 e = finding check_d1ef06c1e5ea_5.role true ↔ e.sameCase = true ∧
    e.identity check_d1ef06c1e5ea_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1ef06c1e5ea_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1ef06c1e5ea_5.office check_d1ef06c1e5ea_5.remit = .yes :=
  seen_iff check_d1ef06c1e5ea_5 e
example : tests check_d1ef06c1e5ea_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第五条（节选）　人民政府、人民法院、人民检察院应当建立完善相关制度，在作出重大决策前依法向本级人大常委会报告。
机构身份与应办事项记录
-/
def check_0944aa481ec4_5 : Rule :=
  ⟨"人民政府、人民法院、人民检察院", "建立完善相关制度，在作出重大决策前依法向本级人大常委会报告", .duty⟩
theorem rule_0944aa481ec4_5 (e : Evidence) :
    review check_0944aa481ec4_5 e = finding check_0944aa481ec4_5.role true ↔ e.sameCase = true ∧
    e.identity check_0944aa481ec4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0944aa481ec4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0944aa481ec4_5.office check_0944aa481ec4_5.remit = .yes :=
  seen_iff check_0944aa481ec4_5 e
example : tests check_0944aa481ec4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第三十四条（节选）　广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位应当按照规定制作、播放公益性广告。
机构身份与应办事项记录
-/
def check_361ff688f952_34 : Rule :=
  ⟨"广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位", "按照规定制作、播放公益性广告", .duty⟩
theorem rule_361ff688f952_34 (e : Evidence) :
    review check_361ff688f952_34 e = finding check_361ff688f952_34.role true ↔ e.sameCase = true ∧
    e.identity check_361ff688f952_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_361ff688f952_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_361ff688f952_34.office check_361ff688f952_34.remit = .yes :=
  seen_iff check_361ff688f952_34 e
example : tests check_361ff688f952_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
