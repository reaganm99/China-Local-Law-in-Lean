import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十七条（节选）　村（居）民委员会可以通过开展道德模范学习宣传、“乡村光荣榜”选树、“星级文明户”创建等活动，树立移风易俗、勤俭节约的社会风尚，摒弃高额彩礼、大操大办等陈规陋习。
机构身份与可选事项记录
-/
def check_0adaa575d7d1_17 : Rule :=
  ⟨"村（居）民委员会", "通过开展道德模范学习宣传、“乡村光荣榜”选树、“星级文明户”创建等活动，树立移风易俗、勤俭节约的社会风尚，摒弃高额彩礼、大操大办等陈规陋习", .permission⟩
theorem rule_0adaa575d7d1_17 (e : Evidence) :
    review check_0adaa575d7d1_17 e = finding check_0adaa575d7d1_17.role true ↔ e.sameCase = true ∧
    e.identity check_0adaa575d7d1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0adaa575d7d1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0adaa575d7d1_17.office check_0adaa575d7d1_17.remit = .yes :=
  seen_iff check_0adaa575d7d1_17 e
example : tests check_0adaa575d7d1_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
