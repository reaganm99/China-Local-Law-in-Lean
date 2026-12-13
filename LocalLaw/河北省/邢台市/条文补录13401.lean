import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区（村）家长学校等家庭教育指导服务站点，打造“知子花开”巾帼家教指导服务站等特色站点，配合家庭教育指导机构面向居民、村民开展家庭教育知识宣传，走访、了解辖区内未成年人家庭教育情况，为未成年人的父母或者其他监护人提供家庭教育指导服务。
机构身份与可选事项记录
-/
def check_bae0cf870a55_40 : Rule :=
  ⟨"居民委员会、村民委员会", "依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区（村）家长学校等家庭教育指导服务站点，打造“知子花开”巾帼家教指导服务站等特色站点，配合家庭教育指导机构面向居民、村民开展家庭教育知识宣传，走访、了解辖区内未成年人家庭教育情况，为未成年人的父母或者其他监护人提供家庭教育指导服务", .permission⟩
theorem rule_bae0cf870a55_40 (e : Evidence) :
    review check_bae0cf870a55_40 e = finding check_bae0cf870a55_40.role true ↔ e.sameCase = true ∧
    e.identity check_bae0cf870a55_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bae0cf870a55_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bae0cf870a55_40.office check_bae0cf870a55_40.remit = .yes :=
  seen_iff check_bae0cf870a55_40 e
example : tests check_bae0cf870a55_40 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十六条（节选）　市、县级政务服务管理部门应当依托全国一体化政务服务平台，加强和规范统一的政务服务平台移动端（含APP、小程序等）建设，在确保安全可控的前提下，发挥第三方平台渠道优势，实现更多政务服务事项“掌上办、指尖办”。
机构身份与应办事项记录
-/
def check_f181d0377f91_36 : Rule :=
  ⟨"市、县级政务服务管理部门", "依托全国一体化政务服务平台，加强和规范统一的政务服务平台移动端（含APP、小程序等）建设，在确保安全可控的前提下，发挥第三方平台渠道优势，实现更多政务服务事项“掌上办、指尖办”", .duty⟩
theorem rule_f181d0377f91_36 (e : Evidence) :
    review check_f181d0377f91_36 e = finding check_f181d0377f91_36.role true ↔ e.sameCase = true ∧
    e.identity check_f181d0377f91_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f181d0377f91_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f181d0377f91_36.office check_f181d0377f91_36.remit = .yes :=
  seen_iff check_f181d0377f91_36 e
example : tests check_f181d0377f91_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四十五条（节选）　市、县级政务服务中心应当设置“办不成事”反映窗口，帮助企业和群众解决办事过程中遇到的疑难事项和复杂问题。
机构身份与应办事项记录
-/
def check_f181d0377f91_45 : Rule :=
  ⟨"市、县级政务服务中心", "设置“办不成事”反映窗口，帮助企业和群众解决办事过程中遇到的疑难事项和复杂问题", .duty⟩
theorem rule_f181d0377f91_45 (e : Evidence) :
    review check_f181d0377f91_45 e = finding check_f181d0377f91_45.role true ↔ e.sameCase = true ∧
    e.identity check_f181d0377f91_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f181d0377f91_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f181d0377f91_45.office check_f181d0377f91_45.remit = .yes :=
  seen_iff check_f181d0377f91_45 e
example : tests check_f181d0377f91_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第二十九条（节选）　市和相关县级人民政府应当充分挖掘邢窑文化资源吸引力，将邢窑文化旅游纳入全域旅游专项规划，完善邢窑文化旅游配套设施，推动开发以邢窑文化为载体的观光、体验、休闲、研学等多种形式的旅游项目，培育邢窑文化旅游新业态，打造以邢窑文化为核心的系列旅游衍生产品，提供多样化、个性化的文化呈现形式和旅游体验，促进邢窑文旅文创融合发展。
机构身份与应办事项记录
-/
def check_fe77a4f81f68_29 : Rule :=
  ⟨"市和相关县级人民政府", "充分挖掘邢窑文化资源吸引力，将邢窑文化旅游纳入全域旅游专项规划，完善邢窑文化旅游配套设施，推动开发以邢窑文化为载体的观光、体验、休闲、研学等多种形式的旅游项目，培育邢窑文化旅游新业态，打造以邢窑文化为核心的系列旅游衍生产品，提供多样化、个性化的文化呈现形式和旅游体验，促进邢窑文旅文创融合发展", .duty⟩
theorem rule_fe77a4f81f68_29 (e : Evidence) :
    review check_fe77a4f81f68_29 e = finding check_fe77a4f81f68_29.role true ↔ e.sameCase = true ∧
    e.identity check_fe77a4f81f68_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe77a4f81f68_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe77a4f81f68_29.office check_fe77a4f81f68_29.remit = .yes :=
  seen_iff check_fe77a4f81f68_29 e
example : tests check_fe77a4f81f68_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
