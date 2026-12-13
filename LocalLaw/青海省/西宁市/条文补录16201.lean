import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十六条（节选）　市、县（区）人民政府林业和草原、农业农村主管部门按照职责分工，加强湟水流域野生动物重要栖息地、迁徙洄游通道和野生植物原生境保护，对斑头雁、厚唇裸重唇鱼、花斑裸鲤、黄河裸裂尻鱼、拟鲇高原鳅等特有野生动物物种实行重点保护。
分句明示机构与承办事项
-/
def check_6ace1ba4279a_16 : Rule :=
  ⟨"市、县（区）人民政府林业和草原、农业农村主管部门", "按照职责分工，加强湟水流域野生动物重要栖息地、迁徙洄游通道和野生植物原生境保护，对斑头雁、厚唇裸重唇鱼、花斑裸鲤、黄河裸裂尻鱼、拟鲇高原鳅等特有野生动物物种实行重点保护", .responsible⟩
theorem rule_6ace1ba4279a_16 (e : Evidence) :
    review check_6ace1ba4279a_16 e = finding check_6ace1ba4279a_16.role true ↔ e.sameCase = true ∧
    e.identity check_6ace1ba4279a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ace1ba4279a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ace1ba4279a_16.office check_6ace1ba4279a_16.remit = .yes :=
  seen_iff check_6ace1ba4279a_16 e
example : tests check_6ace1ba4279a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
