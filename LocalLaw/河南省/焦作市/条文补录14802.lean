import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三条（节选）　市、县（市）、区人民政府应当将养老服务事业纳入国民经济和社会发展规划，制定养老服务体系和康养产业发展规划，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，保障养老服务事业发展经费。
机构身份与应办事项记录
-/
def check_fcbba564cc12_3 : Rule :=
  ⟨"市、县（市）、区人民政府", "将养老服务事业纳入国民经济和社会发展规划，制定养老服务体系和康养产业发展规划，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，保障养老服务事业发展经费", .duty⟩
theorem rule_fcbba564cc12_3 (e : Evidence) :
    review check_fcbba564cc12_3 e = finding check_fcbba564cc12_3.role true ↔ e.sameCase = true ∧
    e.identity check_fcbba564cc12_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcbba564cc12_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcbba564cc12_3.office check_fcbba564cc12_3.remit = .yes :=
  seen_iff check_fcbba564cc12_3 e
example : tests check_fcbba564cc12_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第四条（节选）　市、县（市）、区人民政府民政部门负责统筹推进、督促指导、监督管理本行政区域内的养老服务工作。
机构身份与职责记录
-/
def check_fcbba564cc12_4 : Rule :=
  ⟨"市、县（市）、区人民政府民政部门", "统筹推进、督促指导、监督管理本行政区域内的养老服务工作", .responsible⟩
theorem rule_fcbba564cc12_4 (e : Evidence) :
    review check_fcbba564cc12_4 e = finding check_fcbba564cc12_4.role true ↔ e.sameCase = true ∧
    e.identity check_fcbba564cc12_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcbba564cc12_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcbba564cc12_4.office check_fcbba564cc12_4.remit = .yes :=
  seen_iff check_fcbba564cc12_4 e
example : tests check_fcbba564cc12_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十条（节选）　市、县（市）、区人民政府应当建立完善城乡养老服务协作机制，通过合资合作、委托运营、对口支援等方式，推动城市养老服务资源向农村延伸，促进城乡养老服务协调发展。
机构身份与应办事项记录
-/
def check_fcbba564cc12_10 : Rule :=
  ⟨"市、县（市）、区人民政府", "建立完善城乡养老服务协作机制，通过合资合作、委托运营、对口支援等方式，推动城市养老服务资源向农村延伸，促进城乡养老服务协调发展", .duty⟩
theorem rule_fcbba564cc12_10 (e : Evidence) :
    review check_fcbba564cc12_10 e = finding check_fcbba564cc12_10.role true ↔ e.sameCase = true ∧
    e.identity check_fcbba564cc12_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcbba564cc12_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcbba564cc12_10.office check_fcbba564cc12_10.remit = .yes :=
  seen_iff check_fcbba564cc12_10 e
example : tests check_fcbba564cc12_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第四条（节选）　市、县（市）、区精神文明建设指导委员会办事机构负责本行政区域内文明行为促进的规划计划、组织协调、监督检查、宣传表彰等具体工作。
机构身份与职责记录
-/
def check_9d349b93e0eb_4 : Rule :=
  ⟨"市、县（市）、区精神文明建设指导委员会办事机构", "本行政区域内文明行为促进的规划计划、组织协调、监督检查、宣传表彰等具体工作", .responsible⟩
theorem rule_9d349b93e0eb_4 (e : Evidence) :
    review check_9d349b93e0eb_4 e = finding check_9d349b93e0eb_4.role true ↔ e.sameCase = true ∧
    e.identity check_9d349b93e0eb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d349b93e0eb_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d349b93e0eb_4.office check_9d349b93e0eb_4.remit = .yes :=
  seen_iff check_9d349b93e0eb_4 e
example : tests check_9d349b93e0eb_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第五条（节选）　市、县（市）、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算，推动文明行为促进工作与经济社会协调发展。
机构身份与应办事项记录
-/
def check_9d349b93e0eb_5 : Rule :=
  ⟨"市、县（市）、区人民政府", "将文明行为促进工作纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算，推动文明行为促进工作与经济社会协调发展", .duty⟩
theorem rule_9d349b93e0eb_5 (e : Evidence) :
    review check_9d349b93e0eb_5 e = finding check_9d349b93e0eb_5.role true ↔ e.sameCase = true ∧
    e.identity check_9d349b93e0eb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d349b93e0eb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d349b93e0eb_5.office check_9d349b93e0eb_5.remit = .yes :=
  seen_iff check_9d349b93e0eb_5 e
example : tests check_9d349b93e0eb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十条（节选）　市、县（市）、区人民政府应当加大对基础设施的投入，科学规划、合理布局，完善公共卫生、公共交通、公共停车场、文体活动、环境保护等设施建设，为践行文明行为提供保障。
机构身份与应办事项记录
-/
def check_9d349b93e0eb_20 : Rule :=
  ⟨"市、县（市）、区人民政府", "加大对基础设施的投入，科学规划、合理布局，完善公共卫生、公共交通、公共停车场、文体活动、环境保护等设施建设，为践行文明行为提供保障", .duty⟩
theorem rule_9d349b93e0eb_20 (e : Evidence) :
    review check_9d349b93e0eb_20 e = finding check_9d349b93e0eb_20.role true ↔ e.sameCase = true ∧
    e.identity check_9d349b93e0eb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d349b93e0eb_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d349b93e0eb_20.office check_9d349b93e0eb_20.remit = .yes :=
  seen_iff check_9d349b93e0eb_20 e
example : tests check_9d349b93e0eb_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十五条（节选）　市、县（市）、区精神文明建设指导委员会办事机构应当根据有关法律法规以及社会发展，适时调整文明行为规范要求，并向社会公布。
机构身份与应办事项记录
-/
def check_9d349b93e0eb_25 : Rule :=
  ⟨"市、县（市）、区精神文明建设指导委员会办事机构", "根据有关法律法规以及社会发展，适时调整文明行为规范要求，并向社会公布", .duty⟩
theorem rule_9d349b93e0eb_25 (e : Evidence) :
    review check_9d349b93e0eb_25 e = finding check_9d349b93e0eb_25.role true ↔ e.sameCase = true ∧
    e.identity check_9d349b93e0eb_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d349b93e0eb_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d349b93e0eb_25.office check_9d349b93e0eb_25.remit = .yes :=
  seen_iff check_9d349b93e0eb_25 e
example : tests check_9d349b93e0eb_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
