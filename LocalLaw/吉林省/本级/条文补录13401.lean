import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十八条（节选）　县级以上人民政府应当定期组织对中小企业促进工作情况进行监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时进行纠正，对相关责任人员依法给予处分。
机构身份与应办事项记录
-/
def check_29f2b5dcb97a_58 : Rule :=
  ⟨"县级以上人民政府", "定期组织对中小企业促进工作情况进行监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时进行纠正，对相关责任人员依法给予处分", .duty⟩
theorem rule_29f2b5dcb97a_58 (e : Evidence) :
    review check_29f2b5dcb97a_58 e = finding check_29f2b5dcb97a_58.role true ↔ e.sameCase = true ∧
    e.identity check_29f2b5dcb97a_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29f2b5dcb97a_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29f2b5dcb97a_58.office check_29f2b5dcb97a_58.remit = .yes :=
  seen_iff check_29f2b5dcb97a_58 e
example : tests check_29f2b5dcb97a_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十九条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构和中小学校、幼儿园组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务。
机构身份与可选事项记录
-/
def check_2c2c9f7ed72f_19 : Rule :=
  ⟨"居民委员会、村民委员会", "依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构和中小学校、幼儿园组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务", .permission⟩
theorem rule_2c2c9f7ed72f_19 (e : Evidence) :
    review check_2c2c9f7ed72f_19 e = finding check_2c2c9f7ed72f_19.role true ↔ e.sameCase = true ∧
    e.identity check_2c2c9f7ed72f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2c2c9f7ed72f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2c2c9f7ed72f_19.office check_2c2c9f7ed72f_19.remit = .yes :=
  seen_iff check_2c2c9f7ed72f_19 e
example : tests check_2c2c9f7ed72f_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十六条（节选）　所有军民和有关部门必须服从统一指挥。
机构身份与应办事项记录
-/
def check_686679d1da66_26 : Rule :=
  ⟨"所有军民和有关部门", "服从统一指挥", .duty⟩
theorem rule_686679d1da66_26 (e : Evidence) :
    review check_686679d1da66_26 e = finding check_686679d1da66_26.role true ↔ e.sameCase = true ∧
    e.identity check_686679d1da66_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_686679d1da66_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_686679d1da66_26.office check_686679d1da66_26.remit = .yes :=
  seen_iff check_686679d1da66_26 e
example : tests check_686679d1da66_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第三条（节选）　开发区管理委员会设立的劳动管理部门负责开发区的劳动管理工作，对开发区内的企业的劳动用工依法进行管理和监督。
机构身份与职责记录
-/
def check_c55ebd8bb030_3 : Rule :=
  ⟨"开发区管理委员会设立的劳动管理部门", "开发区的劳动管理工作，对开发区内的企业的劳动用工依法进行管理和监督", .responsible⟩
theorem rule_c55ebd8bb030_3 (e : Evidence) :
    review check_c55ebd8bb030_3 e = finding check_c55ebd8bb030_3.role true ↔ e.sameCase = true ∧
    e.identity check_c55ebd8bb030_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c55ebd8bb030_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c55ebd8bb030_3.office check_c55ebd8bb030_3.remit = .yes :=
  seen_iff check_c55ebd8bb030_3 e
example : tests check_c55ebd8bb030_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
