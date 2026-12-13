import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十四条（节选）　城乡规划主管部门应当对违反城乡规划法律、法规进行建设、编制、设计、施工、测绘、监理、勘探的单位或者个人建立不良信用档案，及时将不良信用信息通报工商、税务、金融及资质审查部门。
机构身份与应办事项记录
-/
def check_3b41a35a9a30_34 : Rule :=
  ⟨"城乡规划主管部门", "对违反城乡规划法律、法规进行建设、编制、设计、施工、测绘、监理、勘探的单位或者个人建立不良信用档案，及时将不良信用信息通报工商、税务、金融及资质审查部门", .duty⟩
theorem rule_3b41a35a9a30_34 (e : Evidence) :
    review check_3b41a35a9a30_34 e = finding check_3b41a35a9a30_34.role true ↔ e.sameCase = true ∧
    e.identity check_3b41a35a9a30_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b41a35a9a30_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b41a35a9a30_34.office check_3b41a35a9a30_34.remit = .yes :=
  seen_iff check_3b41a35a9a30_34 e
example : tests check_3b41a35a9a30_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第四条（节选）　市和区、县（市）妇女联合会应当认真履行法律、法规赋予的职责，代表和维护妇女利益，协助国家机关检查、监督有关保障妇女权益的法律、法规的贯彻实施，提出保障妇女合法权益的意见和建议，支持妇女依法维护自身权益。
机构身份与应办事项记录
-/
def check_6c9e04c59817_4 : Rule :=
  ⟨"市和区、县（市）妇女联合会", "认真履行法律、法规赋予的职责，代表和维护妇女利益，协助国家机关检查、监督有关保障妇女权益的法律、法规的贯彻实施，提出保障妇女合法权益的意见和建议，支持妇女依法维护自身权益", .duty⟩
theorem rule_6c9e04c59817_4 (e : Evidence) :
    review check_6c9e04c59817_4 e = finding check_6c9e04c59817_4.role true ↔ e.sameCase = true ∧
    e.identity check_6c9e04c59817_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c9e04c59817_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c9e04c59817_4.office check_6c9e04c59817_4.remit = .yes :=
  seen_iff check_6c9e04c59817_4 e
example : tests check_6c9e04c59817_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第六条（节选）　市和区、县（市）人民政府应当对在民用建筑节能管理、科学研究和推广应用等工作中做出显著成绩以及检举严重违反民用建筑节能法规行为的单位和个人，给予表彰和奖励。
机构身份与应办事项记录
-/
def check_55810b30d087_6 : Rule :=
  ⟨"市和区、县（市）人民政府", "对在民用建筑节能管理、科学研究和推广应用等工作中做出显著成绩以及检举严重违反民用建筑节能法规行为的单位和个人，给予表彰和奖励", .duty⟩
theorem rule_55810b30d087_6 (e : Evidence) :
    review check_55810b30d087_6 e = finding check_55810b30d087_6.role true ↔ e.sameCase = true ∧
    e.identity check_55810b30d087_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55810b30d087_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55810b30d087_6.office check_55810b30d087_6.remit = .yes :=
  seen_iff check_55810b30d087_6 e
example : tests check_55810b30d087_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第八条（节选）　建设行政主管部门应当对民用建筑设计、施工、监理和竣工验收过程中的节能标准和规范实施情况进行监督检查，及时纠正和处理违反民用建筑节能法律法规和标准、规范的行为。
机构身份与应办事项记录
-/
def check_55810b30d087_8 : Rule :=
  ⟨"建设行政主管部门", "对民用建筑设计、施工、监理和竣工验收过程中的节能标准和规范实施情况进行监督检查，及时纠正和处理违反民用建筑节能法律法规和标准、规范的行为", .duty⟩
theorem rule_55810b30d087_8 (e : Evidence) :
    review check_55810b30d087_8 e = finding check_55810b30d087_8.role true ↔ e.sameCase = true ∧
    e.identity check_55810b30d087_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55810b30d087_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55810b30d087_8.office check_55810b30d087_8.remit = .yes :=
  seen_iff check_55810b30d087_8 e
example : tests check_55810b30d087_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第四十条（节选）　市和区、县（市）知识产权主管部门和有关部门应当在高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的知识产权状况进行分析、评估，防范知识产权风险。
机构身份与应办事项记录
-/
def check_e39de1ad2ede_40 : Rule :=
  ⟨"市和区、县（市）知识产权主管部门和有关部门", "在高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的知识产权状况进行分析、评估，防范知识产权风险", .duty⟩
theorem rule_e39de1ad2ede_40 (e : Evidence) :
    review check_e39de1ad2ede_40 e = finding check_e39de1ad2ede_40.role true ↔ e.sameCase = true ∧
    e.identity check_e39de1ad2ede_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e39de1ad2ede_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e39de1ad2ede_40.office check_e39de1ad2ede_40.remit = .yes :=
  seen_iff check_e39de1ad2ede_40 e
example : tests check_e39de1ad2ede_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第七条（节选）　市和区、县（市）人民政府负责公共信用信息工作的单位（以下统称公共信用信息工作机构），在市和区、县（市）发展改革主管部门的指导下，具体承担本行政区域内公共信用信息的归集、共享、应用服务以及公共信用信息共享平台和信用网站的建设、运行保障等相关工作。
机构身份与职责记录
-/
def check_7964b1f8de6f_7 : Rule :=
  ⟨"市和区、县（市）人民政府", "公共信用信息工作的单位（以下统称公共信用信息工作机构），在市和区、县（市）发展改革主管部门的指导下，具体承担本行政区域内公共信用信息的归集、共享、应用服务以及公共信用信息共享平台和信用网站的建设、运行保障等相关工作", .responsible⟩
theorem rule_7964b1f8de6f_7 (e : Evidence) :
    review check_7964b1f8de6f_7 e = finding check_7964b1f8de6f_7.role true ↔ e.sameCase = true ∧
    e.identity check_7964b1f8de6f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7964b1f8de6f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7964b1f8de6f_7.office check_7964b1f8de6f_7.remit = .yes :=
  seen_iff check_7964b1f8de6f_7 e
example : tests check_7964b1f8de6f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
