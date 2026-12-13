import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第二十八条（节选）　村（居）民委员会可以依托城乡社区公共服务设施，构建社区劳动教育实施机制，设置社区公益劳动岗位，配合家庭、学校开展劳动教育相关工作，推动学生参与社区治理。
机构身份与可选事项记录
-/
def check_7164a3c0e01f_28 : Rule :=
  ⟨"村（居）民委员会", "依托城乡社区公共服务设施，构建社区劳动教育实施机制，设置社区公益劳动岗位，配合家庭、学校开展劳动教育相关工作，推动学生参与社区治理", .permission⟩
theorem rule_7164a3c0e01f_28 (e : Evidence) :
    review check_7164a3c0e01f_28 e = finding check_7164a3c0e01f_28.role true ↔ e.sameCase = true ∧
    e.identity check_7164a3c0e01f_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7164a3c0e01f_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7164a3c0e01f_28.office check_7164a3c0e01f_28.remit = .yes :=
  seen_iff check_7164a3c0e01f_28 e
example : tests check_7164a3c0e01f_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三十四条（节选）　旅游主管部门应当会同商务、交通运输、市场监督管理等相关部门，研究制定并推广实施餐饮、住宿、交通、游览、购物、娱乐等领域的“常州礼遇”服务标准。
机构身份与应办事项记录
-/
def check_e3a47bcb1548_34 : Rule :=
  ⟨"旅游主管部门", "会同商务、交通运输、市场监督管理等相关部门，研究制定并推广实施餐饮、住宿、交通、游览、购物、娱乐等领域的“常州礼遇”服务标准", .duty⟩
theorem rule_e3a47bcb1548_34 (e : Evidence) :
    review check_e3a47bcb1548_34 e = finding check_e3a47bcb1548_34.role true ↔ e.sameCase = true ∧
    e.identity check_e3a47bcb1548_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e3a47bcb1548_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e3a47bcb1548_34.office check_e3a47bcb1548_34.remit = .yes :=
  seen_iff check_e3a47bcb1548_34 e
example : tests check_e3a47bcb1548_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
