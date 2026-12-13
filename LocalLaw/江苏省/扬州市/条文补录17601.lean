import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第五条（节选）　发展和改革、民族宗教事务、公安、民政、财政、自然资源和规划、林业、生态环境、住房和城乡建设、城市管理、交通运输、水利、农业农村、文化广电和旅游、文物、应急管理、数据、市场监督管理、消防救援和扬州市世界遗产保护管理办公室等部门、单位按照各自职责，负责风景名胜区有关工作。
同一办理主体的机构身份与职责记录
-/
def check_d20a6d265fb1_5 : Rule :=
  ⟨"发展和改革、民族宗教事务、公安、民政、财政、自然资源和规划、林业、生态环境、住房和城乡建设、城市管理、交通运输、水利、农业农村、文化广电和旅游、文物、应急管理、数据、市场监督管理、消防救援和扬州市世界遗产保护管理办公室等部门、单位", "风景名胜区有关工作", .responsible⟩
theorem rule_d20a6d265fb1_5 (e : Evidence) :
    review check_d20a6d265fb1_5 e = finding check_d20a6d265fb1_5.role true ↔ e.sameCase = true ∧
    e.identity check_d20a6d265fb1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d20a6d265fb1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d20a6d265fb1_5.office check_d20a6d265fb1_5.remit = .yes :=
  seen_iff check_d20a6d265fb1_5 e
example : tests check_d20a6d265fb1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
