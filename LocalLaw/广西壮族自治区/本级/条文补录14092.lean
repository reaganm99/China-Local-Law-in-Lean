import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十条（节选）　司法行政部门负责化解矛盾纠纷政策研究，指导人民调解、行政调解等工作。
机构身份与职责记录
-/
def check_e482dc81a3c5_10 : Rule :=
  ⟨"司法行政部门", "化解矛盾纠纷政策研究，指导人民调解、行政调解等工作", .responsible⟩
theorem rule_e482dc81a3c5_10 (e : Evidence) :
    review check_e482dc81a3c5_10 e = finding check_e482dc81a3c5_10.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_10.office check_e482dc81a3c5_10.remit = .yes :=
  seen_iff check_e482dc81a3c5_10 e
example : tests check_e482dc81a3c5_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十二条（节选）　人民法院应当健全诉讼与非诉讼纠纷解决方式的衔接工作机制，完善诉前委派调解、委托调解与人民调解的衔接工作机制，推进与行政机关、调解组织、仲裁机构以及其他具有调解职能的组织在程序安排、效力确认、生效法律文书执行等方面的有机衔接，加强对人民调解的业务指导。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_12 : Rule :=
  ⟨"人民法院", "健全诉讼与非诉讼纠纷解决方式的衔接工作机制，完善诉前委派调解、委托调解与人民调解的衔接工作机制，推进与行政机关、调解组织、仲裁机构以及其他具有调解职能的组织在程序安排、效力确认、生效法律文书执行等方面的有机衔接，加强对人民调解的业务指导", .duty⟩
theorem rule_e482dc81a3c5_12 (e : Evidence) :
    review check_e482dc81a3c5_12 e = finding check_e482dc81a3c5_12.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_12.office check_e482dc81a3c5_12.remit = .yes :=
  seen_iff check_e482dc81a3c5_12 e
example : tests check_e482dc81a3c5_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十四条（节选）　信访部门应当建立健全访调对接机制，完善基层信访工作机制，指导有关单位依法开展信访工作。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_14 : Rule :=
  ⟨"信访部门", "建立健全访调对接机制，完善基层信访工作机制，指导有关单位依法开展信访工作", .duty⟩
theorem rule_e482dc81a3c5_14 (e : Evidence) :
    review check_e482dc81a3c5_14 e = finding check_e482dc81a3c5_14.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_14.office check_e482dc81a3c5_14.remit = .yes :=
  seen_iff check_e482dc81a3c5_14 e
example : tests check_e482dc81a3c5_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、国际贸易促进委员会、法学会等团体和社会组织应当发挥自身优势参与化解矛盾纠纷工作。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_16 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、国际贸易促进委员会、法学会等团体和社会组织", "发挥自身优势参与化解矛盾纠纷工作", .duty⟩
theorem rule_e482dc81a3c5_16 (e : Evidence) :
    review check_e482dc81a3c5_16 e = finding check_e482dc81a3c5_16.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_16.office check_e482dc81a3c5_16.remit = .yes :=
  seen_iff check_e482dc81a3c5_16 e
example : tests check_e482dc81a3c5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十七条（节选）　调解、仲裁、律师等行业协会应当加强行业自律，依法开展化解矛盾纠纷、维护权益、行业惩戒等工作，参与化解矛盾纠纷机制建设。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_17 : Rule :=
  ⟨"调解、仲裁、律师等行业协会", "加强行业自律，依法开展化解矛盾纠纷、维护权益、行业惩戒等工作，参与化解矛盾纠纷机制建设", .duty⟩
theorem rule_e482dc81a3c5_17 (e : Evidence) :
    review check_e482dc81a3c5_17 e = finding check_e482dc81a3c5_17.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_17.office check_e482dc81a3c5_17.remit = .yes :=
  seen_iff check_e482dc81a3c5_17 e
example : tests check_e482dc81a3c5_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十八条（节选）　行业协会、商会、民办非企业单位和其他组织可以依法设立行业性、专业性调解组织，调解特定行业、专业领域的矛盾纠纷。
机构身份与可选事项记录
-/
def check_e482dc81a3c5_18 : Rule :=
  ⟨"行业协会、商会、民办非企业单位和其他组织", "依法设立行业性、专业性调解组织，调解特定行业、专业领域的矛盾纠纷", .permission⟩
theorem rule_e482dc81a3c5_18 (e : Evidence) :
    review check_e482dc81a3c5_18 e = finding check_e482dc81a3c5_18.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_18.office check_e482dc81a3c5_18.remit = .yes :=
  seen_iff check_e482dc81a3c5_18 e
example : tests check_e482dc81a3c5_18 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十一条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的发生。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_21 : Rule :=
  ⟨"各级人民政府及其有关部门、人民法院、人民检察院", "坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的发生", .duty⟩
theorem rule_e482dc81a3c5_21 (e : Evidence) :
    review check_e482dc81a3c5_21 e = finding check_e482dc81a3c5_21.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_21.office check_e482dc81a3c5_21.remit = .yes :=
  seen_iff check_e482dc81a3c5_21 e
example : tests check_e482dc81a3c5_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十二条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当加强基层治理，促进多元化解矛盾纠纷资源向基层倾斜，充分发挥基层单位和基层群众性自治组织在矛盾纠纷预防中的作用。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_22 : Rule :=
  ⟨"各级人民政府及其有关部门、人民法院、人民检察院", "加强基层治理，促进多元化解矛盾纠纷资源向基层倾斜，充分发挥基层单位和基层群众性自治组织在矛盾纠纷预防中的作用", .duty⟩
theorem rule_e482dc81a3c5_22 (e : Evidence) :
    review check_e482dc81a3c5_22 e = finding check_e482dc81a3c5_22.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_22.office check_e482dc81a3c5_22.remit = .yes :=
  seen_iff check_e482dc81a3c5_22 e
example : tests check_e482dc81a3c5_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十三条（节选）　各级人民政府及其有关部门应当结合实际，完善和落实社会稳定风险评估机制，预防和减少利益冲突。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_23 : Rule :=
  ⟨"各级人民政府及其有关部门", "结合实际，完善和落实社会稳定风险评估机制，预防和减少利益冲突", .duty⟩
theorem rule_e482dc81a3c5_23 (e : Evidence) :
    review check_e482dc81a3c5_23 e = finding check_e482dc81a3c5_23.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_23.office check_e482dc81a3c5_23.remit = .yes :=
  seen_iff check_e482dc81a3c5_23 e
example : tests check_e482dc81a3c5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十五条（节选）　人民法院、人民检察院、行政复议机关应当运用司法建议书、检察建议书、行政复议意见书等形式，对在矛盾纠纷化解工作中发现的问题，向有关单位、组织提出建议，预防和减少矛盾纠纷的产生。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_25 : Rule :=
  ⟨"人民法院、人民检察院、行政复议机关", "运用司法建议书、检察建议书、行政复议意见书等形式，对在矛盾纠纷化解工作中发现的问题，向有关单位、组织提出建议，预防和减少矛盾纠纷的产生", .duty⟩
theorem rule_e482dc81a3c5_25 (e : Evidence) :
    review check_e482dc81a3c5_25 e = finding check_e482dc81a3c5_25.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_25.office check_e482dc81a3c5_25.remit = .yes :=
  seen_iff check_e482dc81a3c5_25 e
example : tests check_e482dc81a3c5_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十六条（节选）　各级人民政府及其有关部门应当加强多元化解矛盾纠纷工作诚信建设，构建政府、社会共同参与的跨地区、跨部门、跨领域的守信激励和失信惩戒机制，从源头预防和减少因失信行为而引发的矛盾纠纷。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_26 : Rule :=
  ⟨"各级人民政府及其有关部门", "加强多元化解矛盾纠纷工作诚信建设，构建政府、社会共同参与的跨地区、跨部门、跨领域的守信激励和失信惩戒机制，从源头预防和减少因失信行为而引发的矛盾纠纷", .duty⟩
theorem rule_e482dc81a3c5_26 (e : Evidence) :
    review check_e482dc81a3c5_26 e = finding check_e482dc81a3c5_26.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_26.office check_e482dc81a3c5_26.remit = .yes :=
  seen_iff check_e482dc81a3c5_26 e
example : tests check_e482dc81a3c5_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十九条（节选）　各级人民政府应当将多元化解矛盾纠纷工作经费、人民调解委员会补助经费、人民调解员补贴经费等列入本级预算。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_39 : Rule :=
  ⟨"各级人民政府", "将多元化解矛盾纠纷工作经费、人民调解委员会补助经费、人民调解员补贴经费等列入本级预算", .duty⟩
theorem rule_e482dc81a3c5_39 (e : Evidence) :
    review check_e482dc81a3c5_39 e = finding check_e482dc81a3c5_39.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_39.office check_e482dc81a3c5_39.remit = .yes :=
  seen_iff check_e482dc81a3c5_39 e
example : tests check_e482dc81a3c5_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十条（节选）　劳动人事争议仲裁机构、农村土地承包仲裁机构不得收取费用，其他仲裁机构按照规定收取仲裁费用。
机构身份与禁止事项记录
-/
def check_e482dc81a3c5_40 : Rule :=
  ⟨"劳动人事争议仲裁机构、农村土地承包仲裁机构", "收取费用，其他仲裁机构按照规定收取仲裁费用", .prohibition⟩
theorem rule_e482dc81a3c5_40 (e : Evidence) :
    review check_e482dc81a3c5_40 e = finding check_e482dc81a3c5_40.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_40.office check_e482dc81a3c5_40.remit = .yes :=
  seen_iff check_e482dc81a3c5_40 e
example : tests check_e482dc81a3c5_40 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十二条（节选）　各级人民政府应当对调解员加强法律法规、政策文件、专业知识和调解技能等方面的教育培训。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_42 : Rule :=
  ⟨"各级人民政府", "对调解员加强法律法规、政策文件、专业知识和调解技能等方面的教育培训", .duty⟩
theorem rule_e482dc81a3c5_42 (e : Evidence) :
    review check_e482dc81a3c5_42 e = finding check_e482dc81a3c5_42.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_42.office check_e482dc81a3c5_42.remit = .yes :=
  seen_iff check_e482dc81a3c5_42 e
example : tests check_e482dc81a3c5_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十四条（节选）　各级人民政府及其有关部门应当建立健全多元化解矛盾纠纷工作责任制度和奖惩机制。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_44 : Rule :=
  ⟨"各级人民政府及其有关部门", "建立健全多元化解矛盾纠纷工作责任制度和奖惩机制", .duty⟩
theorem rule_e482dc81a3c5_44 (e : Evidence) :
    review check_e482dc81a3c5_44 e = finding check_e482dc81a3c5_44.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_44.office check_e482dc81a3c5_44.remit = .yes :=
  seen_iff check_e482dc81a3c5_44 e
example : tests check_e482dc81a3c5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十六条（节选）　县级以上人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查、询问等方式，对同级人民政府、人民法院、人民检察院履行多元化解矛盾纠纷工作职责情况进行监督。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_46 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "通过听取和审议专项工作报告、开展执法检查、询问等方式，对同级人民政府、人民法院、人民检察院履行多元化解矛盾纠纷工作职责情况进行监督", .duty⟩
theorem rule_e482dc81a3c5_46 (e : Evidence) :
    review check_e482dc81a3c5_46 e = finding check_e482dc81a3c5_46.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_46.office check_e482dc81a3c5_46.remit = .yes :=
  seen_iff check_e482dc81a3c5_46 e
example : tests check_e482dc81a3c5_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五条（节选）　设区的市、县（市、区）人民政府应当按照国家、自治区大数据发展总体部署和要求，依托区域优势，引导、支持相关产业发展，推进大数据在经济发展、民生改善、社会治理中的应用。
机构身份与应办事项记录
-/
def check_78b8edc354ce_5 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "按照国家、自治区大数据发展总体部署和要求，依托区域优势，引导、支持相关产业发展，推进大数据在经济发展、民生改善、社会治理中的应用", .duty⟩
theorem rule_78b8edc354ce_5 (e : Evidence) :
    review check_78b8edc354ce_5 e = finding check_78b8edc354ce_5.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_5.office check_78b8edc354ce_5.remit = .yes :=
  seen_iff check_78b8edc354ce_5 e
example : tests check_78b8edc354ce_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十条（节选）　县级以上人民政府及有关部门应当加强大数据发展法律、法规以及相关知识的宣传教育，提高全社会大数据应用意识和能力，营造有利于大数据发展的良好氛围。
机构身份与应办事项记录
-/
def check_78b8edc354ce_10 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强大数据发展法律、法规以及相关知识的宣传教育，提高全社会大数据应用意识和能力，营造有利于大数据发展的良好氛围", .duty⟩
theorem rule_78b8edc354ce_10 (e : Evidence) :
    review check_78b8edc354ce_10 e = finding check_78b8edc354ce_10.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_10.office check_78b8edc354ce_10.remit = .yes :=
  seen_iff check_78b8edc354ce_10 e
example : tests check_78b8edc354ce_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十二条（节选）　县级以上人民政府应当统筹协调，合理布局大数据基础设施建设，将政务基础设施、信息基础设施、融合基础设施、乡村大数据基础设施等建设纳入国土空间规划，结合实际组织有关部门编制和实施大数据基础设施建设规划，并与市政、交通、电力、水利、能源、生态环境、通信、公共安全等相关基础设施建设规划相互协调和衔接。
机构身份与应办事项记录
-/
def check_78b8edc354ce_12 : Rule :=
  ⟨"县级以上人民政府", "统筹协调，合理布局大数据基础设施建设，将政务基础设施、信息基础设施、融合基础设施、乡村大数据基础设施等建设纳入国土空间规划，结合实际组织有关部门编制和实施大数据基础设施建设规划，并与市政、交通、电力、水利、能源、生态环境、通信、公共安全等相关基础设施建设规划相互协调和衔接", .duty⟩
theorem rule_78b8edc354ce_12 (e : Evidence) :
    review check_78b8edc354ce_12 e = finding check_78b8edc354ce_12.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_12.office check_78b8edc354ce_12.remit = .yes :=
  seen_iff check_78b8edc354ce_12 e
example : tests check_78b8edc354ce_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十三条（节选）　县级以上人民政府应当加强对政务信息化项目在规划、资金、审批、建设等方面的统筹管理，依托自治区统一的电子政务网络、政务云，推动本行政区域内的政务信息化项目建设，提高财政资金使用效益，避免重复建设。
机构身份与应办事项记录
-/
def check_78b8edc354ce_13 : Rule :=
  ⟨"县级以上人民政府", "加强对政务信息化项目在规划、资金、审批、建设等方面的统筹管理，依托自治区统一的电子政务网络、政务云，推动本行政区域内的政务信息化项目建设，提高财政资金使用效益，避免重复建设", .duty⟩
theorem rule_78b8edc354ce_13 (e : Evidence) :
    review check_78b8edc354ce_13 e = finding check_78b8edc354ce_13.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_13.office check_78b8edc354ce_13.remit = .yes :=
  seen_iff check_78b8edc354ce_13 e
example : tests check_78b8edc354ce_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十四条（节选）　县级以上人民政府应当统筹规划和推进本行政区域内物联网、信息网络、人工智能、区块链等信息基础设施建设，推动信息基础设施共建共享、互联互通，提高信息基础设施网络化智能化协同化水平，提升数据开发应用支撑能力。
机构身份与应办事项记录
-/
def check_78b8edc354ce_14 : Rule :=
  ⟨"县级以上人民政府", "统筹规划和推进本行政区域内物联网、信息网络、人工智能、区块链等信息基础设施建设，推动信息基础设施共建共享、互联互通，提高信息基础设施网络化智能化协同化水平，提升数据开发应用支撑能力", .duty⟩
theorem rule_78b8edc354ce_14 (e : Evidence) :
    review check_78b8edc354ce_14 e = finding check_78b8edc354ce_14.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_14.office check_78b8edc354ce_14.remit = .yes :=
  seen_iff check_78b8edc354ce_14 e
example : tests check_78b8edc354ce_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当按照实施乡村振兴战略的要求，加强乡村大数据基础设施建设，提升乡村大数据基础设施建设水平和覆盖质量。
机构身份与应办事项记录
-/
def check_78b8edc354ce_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "按照实施乡村振兴战略的要求，加强乡村大数据基础设施建设，提升乡村大数据基础设施建设水平和覆盖质量", .duty⟩
theorem rule_78b8edc354ce_16 (e : Evidence) :
    review check_78b8edc354ce_16 e = finding check_78b8edc354ce_16.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_16.office check_78b8edc354ce_16.remit = .yes :=
  seen_iff check_78b8edc354ce_16 e
example : tests check_78b8edc354ce_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十七条（节选）　县级以上人民政府应当全面推进本行政区域内国民经济和社会发展各领域的数字化、网络化、智能化，促进数据的生产、汇聚、流通、应用，推动数据资源化。
机构身份与应办事项记录
-/
def check_78b8edc354ce_17 : Rule :=
  ⟨"县级以上人民政府", "全面推进本行政区域内国民经济和社会发展各领域的数字化、网络化、智能化，促进数据的生产、汇聚、流通、应用，推动数据资源化", .duty⟩
theorem rule_78b8edc354ce_17 (e : Evidence) :
    review check_78b8edc354ce_17 e = finding check_78b8edc354ce_17.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_17.office check_78b8edc354ce_17.remit = .yes :=
  seen_iff check_78b8edc354ce_17 e
example : tests check_78b8edc354ce_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十八条（节选）　县级以上人民政府大数据主管部门应当按照国家和自治区有关大数据管理、使用、收益等规定，依法统筹管理本行政区域内公共数据资源。
机构身份与应办事项记录
-/
def check_78b8edc354ce_18 : Rule :=
  ⟨"县级以上人民政府大数据主管部门", "按照国家和自治区有关大数据管理、使用、收益等规定，依法统筹管理本行政区域内公共数据资源", .duty⟩
theorem rule_78b8edc354ce_18 (e : Evidence) :
    review check_78b8edc354ce_18 e = finding check_78b8edc354ce_18.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_18.office check_78b8edc354ce_18.remit = .yes :=
  seen_iff check_78b8edc354ce_18 e
example : tests check_78b8edc354ce_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十九条（节选）　县级以上人民政府大数据主管部门应当按照国家和自治区有关规定建立健全公共数据资源体系，推进各类数据资源依法收集归集和共享开放。
机构身份与应办事项记录
-/
def check_78b8edc354ce_19 : Rule :=
  ⟨"县级以上人民政府大数据主管部门", "按照国家和自治区有关规定建立健全公共数据资源体系，推进各类数据资源依法收集归集和共享开放", .duty⟩
theorem rule_78b8edc354ce_19 (e : Evidence) :
    review check_78b8edc354ce_19 e = finding check_78b8edc354ce_19.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_19.office check_78b8edc354ce_19.remit = .yes :=
  seen_iff check_78b8edc354ce_19 e
example : tests check_78b8edc354ce_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十条（节选）　设区的市人民政府大数据主管部门应当按照国家和自治区相关技术标准，将本级公共数据资源平台接入自治区公共数据资源平台。
机构身份与应办事项记录
-/
def check_78b8edc354ce_20 : Rule :=
  ⟨"设区的市人民政府大数据主管部门", "按照国家和自治区相关技术标准，将本级公共数据资源平台接入自治区公共数据资源平台", .duty⟩
theorem rule_78b8edc354ce_20 (e : Evidence) :
    review check_78b8edc354ce_20 e = finding check_78b8edc354ce_20.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_20.office check_78b8edc354ce_20.remit = .yes :=
  seen_iff check_78b8edc354ce_20 e
example : tests check_78b8edc354ce_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十三条（节选）　设区的市、县（市、区）人民政府大数据主管部门应当按照公共数据目录编制规范，组织编制和更新本级公共数据目录，并将本级公共数据目录纳入自治区公共数据总目录。
机构身份与应办事项记录
-/
def check_78b8edc354ce_23 : Rule :=
  ⟨"设区的市、县（市、区）人民政府大数据主管部门", "按照公共数据目录编制规范，组织编制和更新本级公共数据目录，并将本级公共数据目录纳入自治区公共数据总目录", .duty⟩
theorem rule_78b8edc354ce_23 (e : Evidence) :
    review check_78b8edc354ce_23 e = finding check_78b8edc354ce_23.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_23.office check_78b8edc354ce_23.remit = .yes :=
  seen_iff check_78b8edc354ce_23 e
example : tests check_78b8edc354ce_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十五条（节选）　县级以上人民政府大数据主管部门应当结合地方发展需要，指导和监督政务部门、公共服务组织按照公共数据共享开放的重点内容归集数据。
机构身份与应办事项记录
-/
def check_78b8edc354ce_25 : Rule :=
  ⟨"县级以上人民政府大数据主管部门", "结合地方发展需要，指导和监督政务部门、公共服务组织按照公共数据共享开放的重点内容归集数据", .duty⟩
theorem rule_78b8edc354ce_25 (e : Evidence) :
    review check_78b8edc354ce_25 e = finding check_78b8edc354ce_25.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_25.office check_78b8edc354ce_25.remit = .yes :=
  seen_iff check_78b8edc354ce_25 e
example : tests check_78b8edc354ce_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十六条（节选）　政务部门、公共服务组织应当按照公共数据分类分级规则和标准确定的公共数据类别和级别，实施差异化管理。
机构身份与应办事项记录
-/
def check_78b8edc354ce_26 : Rule :=
  ⟨"政务部门、公共服务组织", "按照公共数据分类分级规则和标准确定的公共数据类别和级别，实施差异化管理", .duty⟩
theorem rule_78b8edc354ce_26 (e : Evidence) :
    review check_78b8edc354ce_26 e = finding check_78b8edc354ce_26.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_26.office check_78b8edc354ce_26.remit = .yes :=
  seen_iff check_78b8edc354ce_26 e
example : tests check_78b8edc354ce_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十九条（节选）　县级以上人民政府大数据主管部门应当建立数据治理工作机制，明确数据质量责任主体，完善数据清洗加工、质量评价、核查、督导、反馈机制。
机构身份与应办事项记录
-/
def check_78b8edc354ce_29 : Rule :=
  ⟨"县级以上人民政府大数据主管部门", "建立数据治理工作机制，明确数据质量责任主体，完善数据清洗加工、质量评价、核查、督导、反馈机制", .duty⟩
theorem rule_78b8edc354ce_29 (e : Evidence) :
    review check_78b8edc354ce_29 e = finding check_78b8edc354ce_29.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_29.office check_78b8edc354ce_29.remit = .yes :=
  seen_iff check_78b8edc354ce_29 e
example : tests check_78b8edc354ce_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十三条（节选）　政务部门、公共服务组织应当按照国家和自治区有关规定对其收集、产生的公共数据进行评估，科学合理确定共享类型并定期更新。
机构身份与应办事项记录
-/
def check_78b8edc354ce_33 : Rule :=
  ⟨"政务部门、公共服务组织", "按照国家和自治区有关规定对其收集、产生的公共数据进行评估，科学合理确定共享类型并定期更新", .duty⟩
theorem rule_78b8edc354ce_33 (e : Evidence) :
    review check_78b8edc354ce_33 e = finding check_78b8edc354ce_33.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_33.office check_78b8edc354ce_33.remit = .yes :=
  seen_iff check_78b8edc354ce_33 e
example : tests check_78b8edc354ce_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十三条（节选）　县级以上人民政府及其大数据主管部门应当支持数据市场的培育和应用发展，引导自然人、法人和非法人组织等市场主体参与建设数据市场、研发数字技术、推进数据应用，发挥数据资源效益。
机构身份与应办事项记录
-/
def check_78b8edc354ce_43 : Rule :=
  ⟨"县级以上人民政府及其大数据主管部门", "支持数据市场的培育和应用发展，引导自然人、法人和非法人组织等市场主体参与建设数据市场、研发数字技术、推进数据应用，发挥数据资源效益", .duty⟩
theorem rule_78b8edc354ce_43 (e : Evidence) :
    review check_78b8edc354ce_43 e = finding check_78b8edc354ce_43.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_43.office check_78b8edc354ce_43.remit = .yes :=
  seen_iff check_78b8edc354ce_43 e
example : tests check_78b8edc354ce_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十六条（节选）　县级以上人民政府可以探索建立数据权属登记制度，依法保护自然人、法人和非法人组织合法处理数据享有的财产权益，推动数据交易活动开展。
机构身份与可选事项记录
-/
def check_78b8edc354ce_46 : Rule :=
  ⟨"县级以上人民政府", "探索建立数据权属登记制度，依法保护自然人、法人和非法人组织合法处理数据享有的财产权益，推动数据交易活动开展", .permission⟩
theorem rule_78b8edc354ce_46 (e : Evidence) :
    review check_78b8edc354ce_46 e = finding check_78b8edc354ce_46.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_46.office check_78b8edc354ce_46.remit = .yes :=
  seen_iff check_78b8edc354ce_46 e
example : tests check_78b8edc354ce_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十七条（节选）　县级以上人民政府应当授权符合运营条件的法人和非法人组织运营公共数据，并与其依法签订授权运营协议，明确授权运营范围、运营期限、收益测算方法、数据安全要求、期限届满后资产处置等内容。
机构身份与应办事项记录
-/
def check_78b8edc354ce_47 : Rule :=
  ⟨"县级以上人民政府", "授权符合运营条件的法人和非法人组织运营公共数据，并与其依法签订授权运营协议，明确授权运营范围、运营期限、收益测算方法、数据安全要求、期限届满后资产处置等内容", .duty⟩
theorem rule_78b8edc354ce_47 (e : Evidence) :
    review check_78b8edc354ce_47 e = finding check_78b8edc354ce_47.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_47.office check_78b8edc354ce_47.remit = .yes :=
  seen_iff check_78b8edc354ce_47 e
example : tests check_78b8edc354ce_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十四条（节选）　县级以上人民政府大数据主管部门应当加强对数据交易中介服务机构的监督管理，支持数据交易中介服务机构有序发展。
机构身份与应办事项记录
-/
def check_78b8edc354ce_54 : Rule :=
  ⟨"县级以上人民政府大数据主管部门", "加强对数据交易中介服务机构的监督管理，支持数据交易中介服务机构有序发展", .duty⟩
theorem rule_78b8edc354ce_54 (e : Evidence) :
    review check_78b8edc354ce_54 e = finding check_78b8edc354ce_54.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_54.office check_78b8edc354ce_54.remit = .yes :=
  seen_iff check_78b8edc354ce_54 e
example : tests check_78b8edc354ce_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十七条（节选）　县级以上人民政府应当坚持数字经济、数字政府、数字社会一体建设，营造良好数字生态。
机构身份与应办事项记录
-/
def check_78b8edc354ce_57 : Rule :=
  ⟨"县级以上人民政府", "坚持数字经济、数字政府、数字社会一体建设，营造良好数字生态", .duty⟩
theorem rule_78b8edc354ce_57 (e : Evidence) :
    review check_78b8edc354ce_57 e = finding check_78b8edc354ce_57.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_57.office check_78b8edc354ce_57.remit = .yes :=
  seen_iff check_78b8edc354ce_57 e
example : tests check_78b8edc354ce_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十条（节选）　县级以上人民政府应当通过政策支持、市场主体培育等方式，发展网络通信、空间信息、新型智能终端、新型显示等数字经济核心产业，推动大数据与云计算、人工智能、区块链、物联网、量子信息、数字孪生、云通信等信息技术的融合，培育虚拟现实、数字创意等新兴数字产业，推动数字产业全面发展。
机构身份与应办事项记录
-/
def check_78b8edc354ce_60 : Rule :=
  ⟨"县级以上人民政府", "通过政策支持、市场主体培育等方式，发展网络通信、空间信息、新型智能终端、新型显示等数字经济核心产业，推动大数据与云计算、人工智能、区块链、物联网、量子信息、数字孪生、云通信等信息技术的融合，培育虚拟现实、数字创意等新兴数字产业，推动数字产业全面发展", .duty⟩
theorem rule_78b8edc354ce_60 (e : Evidence) :
    review check_78b8edc354ce_60 e = finding check_78b8edc354ce_60.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_60.office check_78b8edc354ce_60.remit = .yes :=
  seen_iff check_78b8edc354ce_60 e
example : tests check_78b8edc354ce_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门应当创新监管理念和方式，对大数据发展领域的新技术、新产业、新业态和新模式等实行包容审慎监管，依法加强网络交易的监督管理，促进数字经济健康发展。
机构身份与应办事项记录
-/
def check_78b8edc354ce_63 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "创新监管理念和方式，对大数据发展领域的新技术、新产业、新业态和新模式等实行包容审慎监管，依法加强网络交易的监督管理，促进数字经济健康发展", .duty⟩
theorem rule_78b8edc354ce_63 (e : Evidence) :
    review check_78b8edc354ce_63 e = finding check_78b8edc354ce_63.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_63.office check_78b8edc354ce_63.remit = .yes :=
  seen_iff check_78b8edc354ce_63 e
example : tests check_78b8edc354ce_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十八条（节选）　政务部门、公共服务组织应当根据国家和自治区数据分类分级相关要求对公共数据进行分类分级，在数据收集、使用和人员管理等业务环节承担安全责任。
机构身份与应办事项记录
-/
def check_78b8edc354ce_68 : Rule :=
  ⟨"政务部门、公共服务组织", "根据国家和自治区数据分类分级相关要求对公共数据进行分类分级，在数据收集、使用和人员管理等业务环节承担安全责任", .duty⟩
theorem rule_78b8edc354ce_68 (e : Evidence) :
    review check_78b8edc354ce_68 e = finding check_78b8edc354ce_68.role true ↔ e.sameCase = true ∧
    e.identity check_78b8edc354ce_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78b8edc354ce_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78b8edc354ce_68.office check_78b8edc354ce_68.remit = .yes :=
  seen_iff check_78b8edc354ce_68 e
example : tests check_78b8edc354ce_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十二条（节选）　生产经营单位应当在特种作业人员上岗作业前对其资格进行核实。
机构身份与应办事项记录
-/
def check_5a84430c13b4_22 : Rule :=
  ⟨"生产经营单位", "在特种作业人员上岗作业前对其资格进行核实", .duty⟩
theorem rule_5a84430c13b4_22 (e : Evidence) :
    review check_5a84430c13b4_22 e = finding check_5a84430c13b4_22.role true ↔ e.sameCase = true ∧
    e.identity check_5a84430c13b4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a84430c13b4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a84430c13b4_22.office check_5a84430c13b4_22.remit = .yes :=
  seen_iff check_5a84430c13b4_22 e
example : tests check_5a84430c13b4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十二条（节选）　生产经营单位应当对其设置的户外生产经营设施进行经常性检查和维护，确保安全。
机构身份与应办事项记录
-/
def check_5a84430c13b4_32 : Rule :=
  ⟨"生产经营单位", "对其设置的户外生产经营设施进行经常性检查和维护，确保安全", .duty⟩
theorem rule_5a84430c13b4_32 (e : Evidence) :
    review check_5a84430c13b4_32 e = finding check_5a84430c13b4_32.role true ↔ e.sameCase = true ∧
    e.identity check_5a84430c13b4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a84430c13b4_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a84430c13b4_32.office check_5a84430c13b4_32.remit = .yes :=
  seen_iff check_5a84430c13b4_32 e
example : tests check_5a84430c13b4_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二条（节选）　县级以上人民政府及有关行政管理部门应当实行义务教育目标责任制，把实施义务教育的情况作为监督、检查和考核的重要内容。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_2 : Rule :=
  ⟨"县级以上人民政府及有关行政管理部门", "实行义务教育目标责任制，把实施义务教育的情况作为监督、检查和考核的重要内容", .duty⟩
theorem rule_ef1d1c65a24d_2 (e : Evidence) :
    review check_ef1d1c65a24d_2 e = finding check_ef1d1c65a24d_2.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_2.office check_ef1d1c65a24d_2.remit = .yes :=
  seen_iff check_ef1d1c65a24d_2 e
example : tests check_ef1d1c65a24d_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第六条（节选）　县级以上人民政府负责在本辖区内设置义务教育阶段学校。
机构身份与职责记录
-/
def check_ef1d1c65a24d_6 : Rule :=
  ⟨"县级以上人民政府", "在本辖区内设置义务教育阶段学校", .responsible⟩
theorem rule_ef1d1c65a24d_6 (e : Evidence) :
    review check_ef1d1c65a24d_6 e = finding check_ef1d1c65a24d_6.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_6.office check_ef1d1c65a24d_6.remit = .yes :=
  seen_iff check_ef1d1c65a24d_6 e
example : tests check_ef1d1c65a24d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第七条（节选）　县级人民政府应当按照国家规定的办学标准建设义务教育阶段学校，均衡配置师资等教育资源，逐步缩小区域之间、城乡之间、学校之间的办学条件差距。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_7 : Rule :=
  ⟨"县级人民政府", "按照国家规定的办学标准建设义务教育阶段学校，均衡配置师资等教育资源，逐步缩小区域之间、城乡之间、学校之间的办学条件差距", .duty⟩
theorem rule_ef1d1c65a24d_7 (e : Evidence) :
    review check_ef1d1c65a24d_7 e = finding check_ef1d1c65a24d_7.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_7.office check_ef1d1c65a24d_7.remit = .yes :=
  seen_iff check_ef1d1c65a24d_7 e
example : tests check_ef1d1c65a24d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第九条（节选）　村民委员会、居民委员会应当协助维护学校及其周边环境稳定。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_9 : Rule :=
  ⟨"村民委员会、居民委员会", "协助维护学校及其周边环境稳定", .duty⟩
theorem rule_ef1d1c65a24d_9 (e : Evidence) :
    review check_ef1d1c65a24d_9 e = finding check_ef1d1c65a24d_9.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_9.office check_ef1d1c65a24d_9.remit = .yes :=
  seen_iff check_ef1d1c65a24d_9 e
example : tests check_ef1d1c65a24d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十三条（节选）　义务教育阶段学校应当建立健全内部管理制度，按规定建立和完善校务委员会制度、教职工代表大会制度或者教职工会议制度、家长委员会制度，实施校务公开和社会公示制度，推进学校民主管理。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_13 : Rule :=
  ⟨"义务教育阶段学校", "建立健全内部管理制度，按规定建立和完善校务委员会制度、教职工代表大会制度或者教职工会议制度、家长委员会制度，实施校务公开和社会公示制度，推进学校民主管理", .duty⟩
theorem rule_ef1d1c65a24d_13 (e : Evidence) :
    review check_ef1d1c65a24d_13 e = finding check_ef1d1c65a24d_13.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_13.office check_ef1d1c65a24d_13.remit = .yes :=
  seen_iff check_ef1d1c65a24d_13 e
example : tests check_ef1d1c65a24d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十八条（节选）　义务教育阶段学校应当把德育放在首位，加强对学生的体育教育，提高学生身体素质，树立全面发展的观念，努力造就德智体美全面发展的高素质学生。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_18 : Rule :=
  ⟨"义务教育阶段学校", "把德育放在首位，加强对学生的体育教育，提高学生身体素质，树立全面发展的观念，努力造就德智体美全面发展的高素质学生", .duty⟩
theorem rule_ef1d1c65a24d_18 (e : Evidence) :
    review check_ef1d1c65a24d_18 e = finding check_ef1d1c65a24d_18.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_18.office check_ef1d1c65a24d_18.remit = .yes :=
  seen_iff check_ef1d1c65a24d_18 e
example : tests check_ef1d1c65a24d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十四条（节选）　县级以上人民政府应当按照义务教育阶段学校发展规划配套建设校舍及有关设施。
机构身份与应办事项记录
-/
def check_ef1d1c65a24d_24 : Rule :=
  ⟨"县级以上人民政府", "按照义务教育阶段学校发展规划配套建设校舍及有关设施", .duty⟩
theorem rule_ef1d1c65a24d_24 (e : Evidence) :
    review check_ef1d1c65a24d_24 e = finding check_ef1d1c65a24d_24.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_24.office check_ef1d1c65a24d_24.remit = .yes :=
  seen_iff check_ef1d1c65a24d_24 e
example : tests check_ef1d1c65a24d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十七条（节选）　义务教育阶段学校不得违反规定向学生收取任何费用。
机构身份与禁止事项记录
-/
def check_ef1d1c65a24d_27 : Rule :=
  ⟨"义务教育阶段学校", "违反规定向学生收取任何费用", .prohibition⟩
theorem rule_ef1d1c65a24d_27 (e : Evidence) :
    review check_ef1d1c65a24d_27 e = finding check_ef1d1c65a24d_27.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_27.office check_ef1d1c65a24d_27.remit = .yes :=
  seen_iff check_ef1d1c65a24d_27 e
example : tests check_ef1d1c65a24d_27 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十八条（节选）　县级以上人民政府不得将上级政府安排的各项义务教育经费和所收取的城市教育费附加等扣减或者抵顶正常的年度财政教育经费预算。
机构身份与禁止事项记录
-/
def check_ef1d1c65a24d_28 : Rule :=
  ⟨"县级以上人民政府", "将上级政府安排的各项义务教育经费和所收取的城市教育费附加等扣减或者抵顶正常的年度财政教育经费预算", .prohibition⟩
theorem rule_ef1d1c65a24d_28 (e : Evidence) :
    review check_ef1d1c65a24d_28 e = finding check_ef1d1c65a24d_28.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_28.office check_ef1d1c65a24d_28.remit = .yes :=
  seen_iff check_ef1d1c65a24d_28 e
example : tests check_ef1d1c65a24d_28 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第九条（节选）　本级有关国家机关应当派负责人或者负责人员到会，听取意见，回答询问。
机构身份与应办事项记录
-/
def check_ffa403c61c12_9 : Rule :=
  ⟨"本级有关国家机关", "派负责人或者负责人员到会，听取意见，回答询问", .duty⟩
theorem rule_ffa403c61c12_9 (e : Evidence) :
    review check_ffa403c61c12_9 e = finding check_ffa403c61c12_9.role true ↔ e.sameCase = true ∧
    e.identity check_ffa403c61c12_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffa403c61c12_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffa403c61c12_9.office check_ffa403c61c12_9.remit = .yes :=
  seen_iff check_ffa403c61c12_9 e
example : tests check_ffa403c61c12_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十二条（节选）　代表所在单位应当按有关规定为代表阅读文件、参加有关会议和活动等提供必要的条件。
机构身份与应办事项记录
-/
def check_ffa403c61c12_22 : Rule :=
  ⟨"代表所在单位", "按有关规定为代表阅读文件、参加有关会议和活动等提供必要的条件", .duty⟩
theorem rule_ffa403c61c12_22 (e : Evidence) :
    review check_ffa403c61c12_22 e = finding check_ffa403c61c12_22.role true ↔ e.sameCase = true ∧
    e.identity check_ffa403c61c12_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffa403c61c12_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffa403c61c12_22.office check_ffa403c61c12_22.remit = .yes :=
  seen_iff check_ffa403c61c12_22 e
example : tests check_ffa403c61c12_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会应当建立联系本级人民代表大会代表制度，通过走访代表、接待代表来访、召开代表座谈会、邀请代表列席有关会议等多种方式，加强同本级人民代表大会代表的联系，扩大代表对本级人民代表大会常务委员会活动的参与。
机构身份与应办事项记录
-/
def check_ffa403c61c12_24 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "建立联系本级人民代表大会代表制度，通过走访代表、接待代表来访、召开代表座谈会、邀请代表列席有关会议等多种方式，加强同本级人民代表大会代表的联系，扩大代表对本级人民代表大会常务委员会活动的参与", .duty⟩
theorem rule_ffa403c61c12_24 (e : Evidence) :
    review check_ffa403c61c12_24 e = finding check_ffa403c61c12_24.role true ↔ e.sameCase = true ∧
    e.identity check_ffa403c61c12_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffa403c61c12_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffa403c61c12_24.office check_ffa403c61c12_24.remit = .yes :=
  seen_iff check_ffa403c61c12_24 e
example : tests check_ffa403c61c12_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十六条（节选）　县级人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团应当定期组织本级人民代表大会代表向原选区选民报告履职情况。
机构身份与应办事项记录
-/
def check_ffa403c61c12_26 : Rule :=
  ⟨"县级人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团", "定期组织本级人民代表大会代表向原选区选民报告履职情况", .duty⟩
theorem rule_ffa403c61c12_26 (e : Evidence) :
    review check_ffa403c61c12_26 e = finding check_ffa403c61c12_26.role true ↔ e.sameCase = true ∧
    e.identity check_ffa403c61c12_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffa403c61c12_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffa403c61c12_26.office check_ffa403c61c12_26.remit = .yes :=
  seen_iff check_ffa403c61c12_26 e
example : tests check_ffa403c61c12_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二条（节选）　县级以上人民政府交通运输主管部门主管本行政区域内的公路工作，负责本办法的组织实施。
机构身份与职责记录
-/
def check_88f858509487_2 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "本行政区域内的公路工作，负责本办法的组织实施", .responsible⟩
theorem rule_88f858509487_2 (e : Evidence) :
    review check_88f858509487_2 e = finding check_88f858509487_2.role true ↔ e.sameCase = true ∧
    e.identity check_88f858509487_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_88f858509487_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_88f858509487_2.office check_88f858509487_2.remit = .yes :=
  seen_iff check_88f858509487_2 e
example : tests check_88f858509487_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门应当依法加强公路建设项目质量的监督管理。
机构身份与应办事项记录
-/
def check_88f858509487_6 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "依法加强公路建设项目质量的监督管理", .duty⟩
theorem rule_88f858509487_6 (e : Evidence) :
    review check_88f858509487_6 e = finding check_88f858509487_6.role true ↔ e.sameCase = true ∧
    e.identity check_88f858509487_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_88f858509487_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_88f858509487_6.office check_88f858509487_6.remit = .yes :=
  seen_iff check_88f858509487_6 e
example : tests check_88f858509487_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第七条（节选）　县级以上人民政府财政、审计部门应当对公路建设工程概算、预算、决算进行监督。
机构身份与应办事项记录
-/
def check_88f858509487_7 : Rule :=
  ⟨"县级以上人民政府财政、审计部门", "对公路建设工程概算、预算、决算进行监督", .duty⟩
theorem rule_88f858509487_7 (e : Evidence) :
    review check_88f858509487_7 e = finding check_88f858509487_7.role true ↔ e.sameCase = true ∧
    e.identity check_88f858509487_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_88f858509487_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_88f858509487_7.office check_88f858509487_7.remit = .yes :=
  seen_iff check_88f858509487_7 e
example : tests check_88f858509487_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第九条（节选）　村民委员会应当配备一名农民技术人员负责农业技术推广工作。
机构身份与应办事项记录
-/
def check_6397d64f1279_9 : Rule :=
  ⟨"村民委员会", "配备一名农民技术人员负责农业技术推广工作", .duty⟩
theorem rule_6397d64f1279_9 (e : Evidence) :
    review check_6397d64f1279_9 e = finding check_6397d64f1279_9.role true ↔ e.sameCase = true ∧
    e.identity check_6397d64f1279_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6397d64f1279_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6397d64f1279_9.office check_6397d64f1279_9.remit = .yes :=
  seen_iff check_6397d64f1279_9 e
example : tests check_6397d64f1279_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十条（节选）　县级以上农业技术推广主管部门应当根据农业发展规划，制定年度农业技术推广计划。
机构身份与应办事项记录
-/
def check_6397d64f1279_10 : Rule :=
  ⟨"县级以上农业技术推广主管部门", "根据农业发展规划，制定年度农业技术推广计划", .duty⟩
theorem rule_6397d64f1279_10 (e : Evidence) :
    review check_6397d64f1279_10 e = finding check_6397d64f1279_10.role true ↔ e.sameCase = true ∧
    e.identity check_6397d64f1279_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6397d64f1279_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6397d64f1279_10.office check_6397d64f1279_10.remit = .yes :=
  seen_iff check_6397d64f1279_10 e
example : tests check_6397d64f1279_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十六条（节选）　各级人民政府应当逐年提高对农业技术推广的资金投入。
机构身份与应办事项记录
-/
def check_6397d64f1279_16 : Rule :=
  ⟨"各级人民政府", "逐年提高对农业技术推广的资金投入", .duty⟩
theorem rule_6397d64f1279_16 (e : Evidence) :
    review check_6397d64f1279_16 e = finding check_6397d64f1279_16.role true ↔ e.sameCase = true ∧
    e.identity check_6397d64f1279_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6397d64f1279_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6397d64f1279_16.office check_6397d64f1279_16.remit = .yes :=
  seen_iff check_6397d64f1279_16 e
example : tests check_6397d64f1279_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十七条（节选）　各级人民政府应当将农业技术推广机构的办公、生活和农业技术推广设施的建设列入基本建设计划。
机构身份与应办事项记录
-/
def check_6397d64f1279_17 : Rule :=
  ⟨"各级人民政府", "将农业技术推广机构的办公、生活和农业技术推广设施的建设列入基本建设计划", .duty⟩
theorem rule_6397d64f1279_17 (e : Evidence) :
    review check_6397d64f1279_17 e = finding check_6397d64f1279_17.role true ↔ e.sameCase = true ∧
    e.identity check_6397d64f1279_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6397d64f1279_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6397d64f1279_17.office check_6397d64f1279_17.remit = .yes :=
  seen_iff check_6397d64f1279_17 e
example : tests check_6397d64f1279_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十八条（节选）　县（市）、乡（镇）农业技术推广机构应当根据当地农业技术推广工作的实际需要，培训农民技术人员，使其达到初级以上专业技术水平，并按照国家有关规定评定相应的技术职称。
机构身份与应办事项记录
-/
def check_6397d64f1279_18 : Rule :=
  ⟨"县（市）、乡（镇）农业技术推广机构", "根据当地农业技术推广工作的实际需要，培训农民技术人员，使其达到初级以上专业技术水平，并按照国家有关规定评定相应的技术职称", .duty⟩
theorem rule_6397d64f1279_18 (e : Evidence) :
    review check_6397d64f1279_18 e = finding check_6397d64f1279_18.role true ↔ e.sameCase = true ∧
    e.identity check_6397d64f1279_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6397d64f1279_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6397d64f1279_18.office check_6397d64f1279_18.remit = .yes :=
  seen_iff check_6397d64f1279_18 e
example : tests check_6397d64f1279_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十六条（节选）　县级以上人民政府应当在台湾同胞投资的地方指定有关部门，负责受理台湾同胞投资者的投诉事项。
机构身份与应办事项记录
-/
def check_60290c8d1d1c_26 : Rule :=
  ⟨"县级以上人民政府", "在台湾同胞投资的地方指定有关部门，负责受理台湾同胞投资者的投诉事项", .duty⟩
theorem rule_60290c8d1d1c_26 (e : Evidence) :
    review check_60290c8d1d1c_26 e = finding check_60290c8d1d1c_26.role true ↔ e.sameCase = true ∧
    e.identity check_60290c8d1d1c_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60290c8d1d1c_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60290c8d1d1c_26.office check_60290c8d1d1c_26.remit = .yes :=
  seen_iff check_60290c8d1d1c_26 e
example : tests check_60290c8d1d1c_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第三条（节选）　各级人民政府应当加强对国家通用语言文字工作的领导，采取措施推广普通话和推行规范汉字，为本行政区域内国家通用语言文字工作的正常开展提供必要的条件。
机构身份与应办事项记录
-/
def check_598f5d1b749b_3 : Rule :=
  ⟨"各级人民政府", "加强对国家通用语言文字工作的领导，采取措施推广普通话和推行规范汉字，为本行政区域内国家通用语言文字工作的正常开展提供必要的条件", .duty⟩
theorem rule_598f5d1b749b_3 (e : Evidence) :
    review check_598f5d1b749b_3 e = finding check_598f5d1b749b_3.role true ↔ e.sameCase = true ∧
    e.identity check_598f5d1b749b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_598f5d1b749b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_598f5d1b749b_3.office check_598f5d1b749b_3.remit = .yes :=
  seen_iff check_598f5d1b749b_3 e
example : tests check_598f5d1b749b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第四条（节选）　县级以上人民政府管理语言文字工作的部门负责对本行政区域内国家通用语言文字的使用进行指导、管理和监督。
机构身份与职责记录
-/
def check_598f5d1b749b_4 : Rule :=
  ⟨"县级以上人民政府管理语言文字工作的部门", "对本行政区域内国家通用语言文字的使用进行指导、管理和监督", .responsible⟩
theorem rule_598f5d1b749b_4 (e : Evidence) :
    review check_598f5d1b749b_4 e = finding check_598f5d1b749b_4.role true ↔ e.sameCase = true ∧
    e.identity check_598f5d1b749b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_598f5d1b749b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_598f5d1b749b_4.office check_598f5d1b749b_4.remit = .yes :=
  seen_iff check_598f5d1b749b_4 e
example : tests check_598f5d1b749b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第五条（节选）　人事、民政、建设、交通等其他行政部门以及行业主管部门应当在各自的职责范围内对本系统、本行业的用语用字进行管理监督。
机构身份与应办事项记录
-/
def check_598f5d1b749b_5 : Rule :=
  ⟨"人事、民政、建设、交通等其他行政部门以及行业主管部门", "在各自的职责范围内对本系统、本行业的用语用字进行管理监督", .duty⟩
theorem rule_598f5d1b749b_5 (e : Evidence) :
    review check_598f5d1b749b_5 e = finding check_598f5d1b749b_5.role true ↔ e.sameCase = true ∧
    e.identity check_598f5d1b749b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_598f5d1b749b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_598f5d1b749b_5.office check_598f5d1b749b_5.remit = .yes :=
  seen_iff check_598f5d1b749b_5 e
example : tests check_598f5d1b749b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第七条（节选）　学校及其他教育机构应当以普通话和规范汉字为基本的教育教学用语用字。
机构身份与应办事项记录
-/
def check_598f5d1b749b_7 : Rule :=
  ⟨"学校及其他教育机构", "以普通话和规范汉字为基本的教育教学用语用字", .duty⟩
theorem rule_598f5d1b749b_7 (e : Evidence) :
    review check_598f5d1b749b_7 e = finding check_598f5d1b749b_7.role true ↔ e.sameCase = true ∧
    e.identity check_598f5d1b749b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_598f5d1b749b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_598f5d1b749b_7.office check_598f5d1b749b_7.remit = .yes :=
  seen_iff check_598f5d1b749b_7 e
example : tests check_598f5d1b749b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四条（节选）　县级以上人民政府应当将城市、镇、乡、村庄规划的编制和管理经费纳入财政预算。
机构身份与应办事项记录
-/
def check_eb01f3285929_4 : Rule :=
  ⟨"县级以上人民政府", "将城市、镇、乡、村庄规划的编制和管理经费纳入财政预算", .duty⟩
theorem rule_eb01f3285929_4 (e : Evidence) :
    review check_eb01f3285929_4 e = finding check_eb01f3285929_4.role true ↔ e.sameCase = true ∧
    e.identity check_eb01f3285929_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb01f3285929_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb01f3285929_4.office check_eb01f3285929_4.remit = .yes :=
  seen_iff check_eb01f3285929_4 e
example : tests check_eb01f3285929_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六条（节选）　各级人民政府应当有计划地组织编制城乡规划。
机构身份与应办事项记录
-/
def check_eb01f3285929_6 : Rule :=
  ⟨"各级人民政府", "有计划地组织编制城乡规划", .duty⟩
theorem rule_eb01f3285929_6 (e : Evidence) :
    review check_eb01f3285929_6 e = finding check_eb01f3285929_6.role true ↔ e.sameCase = true ∧
    e.identity check_eb01f3285929_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb01f3285929_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb01f3285929_6.office check_eb01f3285929_6.remit = .yes :=
  seen_iff check_eb01f3285929_6 e
example : tests check_eb01f3285929_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十五条（节选）　设计单位不得为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供施工图设计文件，或者不按照建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证提供施工图设计文件。
机构身份与禁止事项记录
-/
def check_eb01f3285929_45 : Rule :=
  ⟨"设计单位", "为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供施工图设计文件，或者不按照建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证提供施工图设计文件", .prohibition⟩
theorem rule_eb01f3285929_45 (e : Evidence) :
    review check_eb01f3285929_45 e = finding check_eb01f3285929_45.role true ↔ e.sameCase = true ∧
    e.identity check_eb01f3285929_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb01f3285929_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb01f3285929_45.office check_eb01f3285929_45.remit = .yes :=
  seen_iff check_eb01f3285929_45 e
example : tests check_eb01f3285929_45 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十九条（节选）　测量单位应当按照国家、自治区有关测量技术规范和规划许可证的规定，开展建设工程放线和竣工测量，并对其成果的真实性和准确性负责。
机构身份与应办事项记录
-/
def check_eb01f3285929_49 : Rule :=
  ⟨"测量单位", "按照国家、自治区有关测量技术规范和规划许可证的规定，开展建设工程放线和竣工测量，并对其成果的真实性和准确性负责", .duty⟩
theorem rule_eb01f3285929_49 (e : Evidence) :
    review check_eb01f3285929_49 e = finding check_eb01f3285929_49.role true ↔ e.sameCase = true ∧
    e.identity check_eb01f3285929_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb01f3285929_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb01f3285929_49.office check_eb01f3285929_49.remit = .yes :=
  seen_iff check_eb01f3285929_49 e
example : tests check_eb01f3285929_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十二条（节选）　县级以上人民政府应当每年向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
机构身份与应办事项记录
-/
def check_eb01f3285929_52 : Rule :=
  ⟨"县级以上人民政府", "每年向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督", .duty⟩
theorem rule_eb01f3285929_52 (e : Evidence) :
    review check_eb01f3285929_52 e = finding check_eb01f3285929_52.role true ↔ e.sameCase = true ∧
    e.identity check_eb01f3285929_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb01f3285929_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb01f3285929_52.office check_eb01f3285929_52.remit = .yes :=
  seen_iff check_eb01f3285929_52 e
example : tests check_eb01f3285929_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第三条（节选）　基层群众自治指导监督部门负责指导和监督城市基层群众自治工作。
机构身份与职责记录
-/
def check_f322ead241b9_3 : Rule :=
  ⟨"基层群众自治指导监督部门", "指导和监督城市基层群众自治工作", .responsible⟩
theorem rule_f322ead241b9_3 (e : Evidence) :
    review check_f322ead241b9_3 e = finding check_f322ead241b9_3.role true ↔ e.sameCase = true ∧
    e.identity check_f322ead241b9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f322ead241b9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f322ead241b9_3.office check_f322ead241b9_3.remit = .yes :=
  seen_iff check_f322ead241b9_3 e
example : tests check_f322ead241b9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十七条（节选）　有关部门应当把居民委员会办公用房纳入调房计划，优先给予安排。
机构身份与应办事项记录
-/
def check_f322ead241b9_27 : Rule :=
  ⟨"有关部门", "把居民委员会办公用房纳入调房计划，优先给予安排", .duty⟩
theorem rule_f322ead241b9_27 (e : Evidence) :
    review check_f322ead241b9_27 e = finding check_f322ead241b9_27.role true ↔ e.sameCase = true ∧
    e.identity check_f322ead241b9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f322ead241b9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f322ead241b9_27.office check_f322ead241b9_27.remit = .yes :=
  seen_iff check_f322ead241b9_27 e
example : tests check_f322ead241b9_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三条（节选）　各级人民政府应当采取必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视。
机构身份与应办事项记录
-/
def check_33663d30cb0a_3 : Rule :=
  ⟨"各级人民政府", "采取必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视", .duty⟩
theorem rule_33663d30cb0a_3 (e : Evidence) :
    review check_33663d30cb0a_3 e = finding check_33663d30cb0a_3.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_3.office check_33663d30cb0a_3.remit = .yes :=
  seen_iff check_33663d30cb0a_3 e
example : tests check_33663d30cb0a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第六条（节选）　工会、共产主义青年团以及其他社会团体应当在各自的工作范围内，做好维护妇女权益的工作。
机构身份与应办事项记录
-/
def check_33663d30cb0a_6 : Rule :=
  ⟨"工会、共产主义青年团以及其他社会团体", "在各自的工作范围内，做好维护妇女权益的工作", .duty⟩
theorem rule_33663d30cb0a_6 (e : Evidence) :
    review check_33663d30cb0a_6 e = finding check_33663d30cb0a_6.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_6.office check_33663d30cb0a_6.remit = .yes :=
  seen_iff check_33663d30cb0a_6 e
example : tests check_33663d30cb0a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第七条（节选）　新闻、出版、广播、电视等单位应当进行男女平等和维护妇女权益方面的宣传教育和舆论监督。
机构身份与应办事项记录
-/
def check_33663d30cb0a_7 : Rule :=
  ⟨"新闻、出版、广播、电视等单位", "进行男女平等和维护妇女权益方面的宣传教育和舆论监督", .duty⟩
theorem rule_33663d30cb0a_7 (e : Evidence) :
    review check_33663d30cb0a_7 e = finding check_33663d30cb0a_7.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_7.office check_33663d30cb0a_7.remit = .yes :=
  seen_iff check_33663d30cb0a_7 e
example : tests check_33663d30cb0a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十四条（节选）　各级人民政府和有关部门应当保障妇女在入学、升学、派出留学、职称评定、就业培训、岗位培训等方面享有与男子平等的权利。
机构身份与应办事项记录
-/
def check_33663d30cb0a_14 : Rule :=
  ⟨"各级人民政府和有关部门", "保障妇女在入学、升学、派出留学、职称评定、就业培训、岗位培训等方面享有与男子平等的权利", .duty⟩
theorem rule_33663d30cb0a_14 (e : Evidence) :
    review check_33663d30cb0a_14 e = finding check_33663d30cb0a_14.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_14.office check_33663d30cb0a_14.remit = .yes :=
  seen_iff check_33663d30cb0a_14 e
example : tests check_33663d30cb0a_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十五条（节选）　各级人民政府和有关部门应当重视和加强对妇女进行职业技术教育，根据城镇和农村妇女的需要，组织妇女接受职业教育、实用技术培训以及劳动力转移技能培训，为其从事生产经营活动和就业提供帮助。
机构身份与应办事项记录
-/
def check_33663d30cb0a_15 : Rule :=
  ⟨"各级人民政府和有关部门", "重视和加强对妇女进行职业技术教育，根据城镇和农村妇女的需要，组织妇女接受职业教育、实用技术培训以及劳动力转移技能培训，为其从事生产经营活动和就业提供帮助", .duty⟩
theorem rule_33663d30cb0a_15 (e : Evidence) :
    review check_33663d30cb0a_15 e = finding check_33663d30cb0a_15.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_15.office check_33663d30cb0a_15.remit = .yes :=
  seen_iff check_33663d30cb0a_15 e
example : tests check_33663d30cb0a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十条（节选）　用人单位应当定期安排女职工进行健康检查。
机构身份与应办事项记录
-/
def check_33663d30cb0a_20 : Rule :=
  ⟨"用人单位", "定期安排女职工进行健康检查", .duty⟩
theorem rule_33663d30cb0a_20 (e : Evidence) :
    review check_33663d30cb0a_20 e = finding check_33663d30cb0a_20.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_20.office check_33663d30cb0a_20.remit = .yes :=
  seen_iff check_33663d30cb0a_20 e
example : tests check_33663d30cb0a_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十一条（节选）　县级以上人民政府应当建立并完善生育保险制度，实行生育保险费用社会统筹。
机构身份与应办事项记录
-/
def check_33663d30cb0a_21 : Rule :=
  ⟨"县级以上人民政府", "建立并完善生育保险制度，实行生育保险费用社会统筹", .duty⟩
theorem rule_33663d30cb0a_21 (e : Evidence) :
    review check_33663d30cb0a_21 e = finding check_33663d30cb0a_21.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_21.office check_33663d30cb0a_21.remit = .yes :=
  seen_iff check_33663d30cb0a_21 e
example : tests check_33663d30cb0a_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十二条（节选）　人力资源和社会保障部门应当积极维护妇女求职就业的合法权益，做好劳动力市场的监管工作，规范用工管理和劳务派遣行为。
机构身份与应办事项记录
-/
def check_33663d30cb0a_22 : Rule :=
  ⟨"人力资源和社会保障部门", "积极维护妇女求职就业的合法权益，做好劳动力市场的监管工作，规范用工管理和劳务派遣行为", .duty⟩
theorem rule_33663d30cb0a_22 (e : Evidence) :
    review check_33663d30cb0a_22 e = finding check_33663d30cb0a_22.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_22.office check_33663d30cb0a_22.remit = .yes :=
  seen_iff check_33663d30cb0a_22 e
example : tests check_33663d30cb0a_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十五条（节选）　各级人民政府和有关部门应当履行管理和监督职能，保障妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面享有与男子平等的权利。
机构身份与应办事项记录
-/
def check_33663d30cb0a_25 : Rule :=
  ⟨"各级人民政府和有关部门", "履行管理和监督职能，保障妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面享有与男子平等的权利", .duty⟩
theorem rule_33663d30cb0a_25 (e : Evidence) :
    review check_33663d30cb0a_25 e = finding check_33663d30cb0a_25.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_25.office check_33663d30cb0a_25.remit = .yes :=
  seen_iff check_33663d30cb0a_25 e
example : tests check_33663d30cb0a_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十条（节选）　司法、卫生、妇女联合会等部门和组织应当及时为遭受性侵害的女性提供相应的司法救助和心理救助。
机构身份与应办事项记录
-/
def check_33663d30cb0a_30 : Rule :=
  ⟨"司法、卫生、妇女联合会等部门和组织", "及时为遭受性侵害的女性提供相应的司法救助和心理救助", .duty⟩
theorem rule_33663d30cb0a_30 (e : Evidence) :
    review check_33663d30cb0a_30 e = finding check_33663d30cb0a_30.role true ↔ e.sameCase = true ∧
    e.identity check_33663d30cb0a_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33663d30cb0a_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33663d30cb0a_30.office check_33663d30cb0a_30.remit = .yes :=
  seen_iff check_33663d30cb0a_30 e
example : tests check_33663d30cb0a_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三条（节选）　县级以上总工会应当推动建立区域性、行业性工会联合会，推进新经济组织、新社会组织、新就业群体工会组织建设。
机构身份与应办事项记录
-/
def check_2b85398524fc_3 : Rule :=
  ⟨"县级以上总工会", "推动建立区域性、行业性工会联合会，推进新经济组织、新社会组织、新就业群体工会组织建设", .duty⟩
theorem rule_2b85398524fc_3 (e : Evidence) :
    review check_2b85398524fc_3 e = finding check_2b85398524fc_3.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_3.office check_2b85398524fc_3.remit = .yes :=
  seen_iff check_2b85398524fc_3 e
example : tests check_2b85398524fc_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十一条（节选）　所在单位和有关部门应当及时处理，并在收到意见之日起十五日内书面答复。
机构身份与应办事项记录
-/
def check_2b85398524fc_11 : Rule :=
  ⟨"所在单位和有关部门", "及时处理，并在收到意见之日起十五日内书面答复", .duty⟩
theorem rule_2b85398524fc_11 (e : Evidence) :
    review check_2b85398524fc_11 e = finding check_2b85398524fc_11.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_11.office check_2b85398524fc_11.remit = .yes :=
  seen_iff check_2b85398524fc_11 e
example : tests check_2b85398524fc_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十二条（节选）　产业工会或者区域性、行业性工会联合会可以与相应的企业组织或者企业进行平等协商，签订集体合同。
机构身份与可选事项记录
-/
def check_2b85398524fc_12 : Rule :=
  ⟨"产业工会或者区域性、行业性工会联合会", "与相应的企业组织或者企业进行平等协商，签订集体合同", .permission⟩
theorem rule_2b85398524fc_12 (e : Evidence) :
    review check_2b85398524fc_12 e = finding check_2b85398524fc_12.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_12.office check_2b85398524fc_12.remit = .yes :=
  seen_iff check_2b85398524fc_12 e
example : tests check_2b85398524fc_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十四条（节选）　各级产业工会和乡镇、城市街道、产业园区、社区以及企业或者职工较多的村的工会联合会可以会同有关方面的代表，建立劳动争议调解组织。
机构身份与可选事项记录
-/
def check_2b85398524fc_14 : Rule :=
  ⟨"各级产业工会和乡镇、城市街道、产业园区、社区以及企业或者职工较多的村的工会联合会", "会同有关方面的代表，建立劳动争议调解组织", .permission⟩
theorem rule_2b85398524fc_14 (e : Evidence) :
    review check_2b85398524fc_14 e = finding check_2b85398524fc_14.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_14.office check_2b85398524fc_14.remit = .yes :=
  seen_iff check_2b85398524fc_14 e
example : tests check_2b85398524fc_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十五条（节选）　县级以上总工会应当建立健全工会法律援助工作机制，依法为所属工会和职工提供法律援助等法律服务。
机构身份与应办事项记录
-/
def check_2b85398524fc_15 : Rule :=
  ⟨"县级以上总工会", "建立健全工会法律援助工作机制，依法为所属工会和职工提供法律援助等法律服务", .duty⟩
theorem rule_2b85398524fc_15 (e : Evidence) :
    review check_2b85398524fc_15 e = finding check_2b85398524fc_15.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_15.office check_2b85398524fc_15.remit = .yes :=
  seen_iff check_2b85398524fc_15 e
example : tests check_2b85398524fc_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十八条（节选）　县级以上人民政府应当将产业工人队伍建设纳入国民经济和社会发展规划，建立健全协调机制，研究落实相关工作。
机构身份与应办事项记录
-/
def check_2b85398524fc_18 : Rule :=
  ⟨"县级以上人民政府", "将产业工人队伍建设纳入国民经济和社会发展规划，建立健全协调机制，研究落实相关工作", .duty⟩
theorem rule_2b85398524fc_18 (e : Evidence) :
    review check_2b85398524fc_18 e = finding check_2b85398524fc_18.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_18.office check_2b85398524fc_18.remit = .yes :=
  seen_iff check_2b85398524fc_18 e
example : tests check_2b85398524fc_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十一条（节选）　县级以上人民政府应当与同级工会建立联席会议制度，通报工作情况，研究解决涉及职工切身利益的重大问题。
机构身份与应办事项记录
-/
def check_2b85398524fc_21 : Rule :=
  ⟨"县级以上人民政府", "与同级工会建立联席会议制度，通报工作情况，研究解决涉及职工切身利益的重大问题", .duty⟩
theorem rule_2b85398524fc_21 (e : Evidence) :
    review check_2b85398524fc_21 e = finding check_2b85398524fc_21.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_21.office check_2b85398524fc_21.remit = .yes :=
  seen_iff check_2b85398524fc_21 e
example : tests check_2b85398524fc_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十四条（节选）　企业、事业单位、社会组织应当依法建立健全以职工代表大会为基本形式的民主管理制度，保障职工依法行使民主权利。
机构身份与应办事项记录
-/
def check_2b85398524fc_24 : Rule :=
  ⟨"企业、事业单位、社会组织", "依法建立健全以职工代表大会为基本形式的民主管理制度，保障职工依法行使民主权利", .duty⟩
theorem rule_2b85398524fc_24 (e : Evidence) :
    review check_2b85398524fc_24 e = finding check_2b85398524fc_24.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_24.office check_2b85398524fc_24.remit = .yes :=
  seen_iff check_2b85398524fc_24 e
example : tests check_2b85398524fc_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十五条（节选）　政府财政部门应当将由财政拨款的机关和团体、事业单位的工会经费列入年度财政预算，并按时足额拨付。
机构身份与应办事项记录
-/
def check_2b85398524fc_25 : Rule :=
  ⟨"政府财政部门", "将由财政拨款的机关和团体、事业单位的工会经费列入年度财政预算，并按时足额拨付", .duty⟩
theorem rule_2b85398524fc_25 (e : Evidence) :
    review check_2b85398524fc_25 e = finding check_2b85398524fc_25.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_25.office check_2b85398524fc_25.remit = .yes :=
  seen_iff check_2b85398524fc_25 e
example : tests check_2b85398524fc_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十九条（节选）　工会经费审查委员会有权对下级工会以及所属企业、事业单位的经费收支和财务管理进行审查。
机构身份与权利行使记录
-/
def check_2b85398524fc_29 : Rule :=
  ⟨"工会经费审查委员会", "对下级工会以及所属企业、事业单位的经费收支和财务管理进行审查", .entitlement⟩
theorem rule_2b85398524fc_29 (e : Evidence) :
    review check_2b85398524fc_29 e = finding check_2b85398524fc_29.role true ↔ e.sameCase = true ∧
    e.identity check_2b85398524fc_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b85398524fc_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b85398524fc_29.office check_2b85398524fc_29.remit = .yes :=
  seen_iff check_2b85398524fc_29 e
example : tests check_2b85398524fc_29 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第二条（节选）　县级以上人民政府应当重视和加强归侨、侨眷的合法权益保护工作，为开展侨务工作提供切实的保障。
机构身份与应办事项记录
-/
def check_fc59ea3c9b87_2 : Rule :=
  ⟨"县级以上人民政府", "重视和加强归侨、侨眷的合法权益保护工作，为开展侨务工作提供切实的保障", .duty⟩
theorem rule_fc59ea3c9b87_2 (e : Evidence) :
    review check_fc59ea3c9b87_2 e = finding check_fc59ea3c9b87_2.role true ↔ e.sameCase = true ∧
    e.identity check_fc59ea3c9b87_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc59ea3c9b87_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc59ea3c9b87_2.office check_fc59ea3c9b87_2.remit = .yes :=
  seen_iff check_fc59ea3c9b87_2 e
example : tests check_fc59ea3c9b87_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第四条（节选）　县级以上人民政府发展和改革部门负责本行政区域内招标投标工作的指导和协调。
机构身份与职责记录
-/
def check_a840c81e489b_4 : Rule :=
  ⟨"县级以上人民政府发展和改革部门", "本行政区域内招标投标工作的指导和协调", .responsible⟩
theorem rule_a840c81e489b_4 (e : Evidence) :
    review check_a840c81e489b_4 e = finding check_a840c81e489b_4.role true ↔ e.sameCase = true ∧
    e.identity check_a840c81e489b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a840c81e489b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a840c81e489b_4.office check_a840c81e489b_4.remit = .yes :=
  seen_iff check_a840c81e489b_4 e
example : tests check_a840c81e489b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第八条（节选）　项目审批、核准部门应当自审批、核准之日起五个工作日内，将审批、核准确定的招标范围、招标方式、招标组织形式抄送有关行政监督部门。
机构身份与应办事项记录
-/
def check_a840c81e489b_8 : Rule :=
  ⟨"项目审批、核准部门", "自审批、核准之日起五个工作日内，将审批、核准确定的招标范围、招标方式、招标组织形式抄送有关行政监督部门", .duty⟩
theorem rule_a840c81e489b_8 (e : Evidence) :
    review check_a840c81e489b_8 e = finding check_a840c81e489b_8.role true ↔ e.sameCase = true ∧
    e.identity check_a840c81e489b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a840c81e489b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a840c81e489b_8.office check_a840c81e489b_8.remit = .yes :=
  seen_iff check_a840c81e489b_8 e
example : tests check_a840c81e489b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十七条（节选）　评标委员会应当按照招标文件确定的评标标准和方法进行评标。
机构身份与应办事项记录
-/
def check_a840c81e489b_27 : Rule :=
  ⟨"评标委员会", "按照招标文件确定的评标标准和方法进行评标", .duty⟩
theorem rule_a840c81e489b_27 (e : Evidence) :
    review check_a840c81e489b_27 e = finding check_a840c81e489b_27.role true ↔ e.sameCase = true ∧
    e.identity check_a840c81e489b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a840c81e489b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a840c81e489b_27.office check_a840c81e489b_27.remit = .yes :=
  seen_iff check_a840c81e489b_27 e
example : tests check_a840c81e489b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第五条（节选）　各级人民政府应当保障教师的合法权益，改善教师的工作条件和生活条件，提高教师的社会地位。
机构身份与应办事项记录
-/
def check_dc5ccb12a94a_5 : Rule :=
  ⟨"各级人民政府", "保障教师的合法权益，改善教师的工作条件和生活条件，提高教师的社会地位", .duty⟩
theorem rule_dc5ccb12a94a_5 (e : Evidence) :
    review check_dc5ccb12a94a_5 e = finding check_dc5ccb12a94a_5.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_5.office check_dc5ccb12a94a_5.remit = .yes :=
  seen_iff check_dc5ccb12a94a_5 e
example : tests check_dc5ccb12a94a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十二条（节选）　教育行政部门负责对教师资格的认定和教师资格证书发放工作进行管理。
机构身份与职责记录
-/
def check_dc5ccb12a94a_12 : Rule :=
  ⟨"教育行政部门", "对教师资格的认定和教师资格证书发放工作进行管理", .responsible⟩
theorem rule_dc5ccb12a94a_12 (e : Evidence) :
    review check_dc5ccb12a94a_12 e = finding check_dc5ccb12a94a_12.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_12.office check_dc5ccb12a94a_12.remit = .yes :=
  seen_iff check_dc5ccb12a94a_12 e
example : tests check_dc5ccb12a94a_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
