import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责做好本区域内移风易俗促进工作的组织实施，宣传普及移风易俗法律、法规和政策，指导村民委员会、居民委员会完善村规民约、居民公约等，引导各民族群众尊重彼此风俗习惯，在婚丧嫁娶、节日民俗等活动中加强交流，共同培育文明新风。
机构身份与职责记录
-/
def check_52b903b3ab1c_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "做好本区域内移风易俗促进工作的组织实施，宣传普及移风易俗法律、法规和政策，指导村民委员会、居民委员会完善村规民约、居民公约等，引导各民族群众尊重彼此风俗习惯，在婚丧嫁娶、节日民俗等活动中加强交流，共同培育文明新风", .responsible⟩
theorem rule_52b903b3ab1c_6 (e : Evidence) :
    review check_52b903b3ab1c_6 e = finding check_52b903b3ab1c_6.role true ↔ e.sameCase = true ∧
    e.identity check_52b903b3ab1c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b903b3ab1c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b903b3ab1c_6.office check_52b903b3ab1c_6.remit = .yes :=
  seen_iff check_52b903b3ab1c_6 e
example : tests check_52b903b3ab1c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
