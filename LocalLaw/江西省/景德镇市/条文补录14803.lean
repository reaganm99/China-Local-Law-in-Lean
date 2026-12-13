import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第六条（节选）　市市场监督管理部门负责“景德镇制”陶瓷保护工作，监督“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识的规范使用，依法查处侵权行为，并推动开展线上线下一体化执法与维权援助，维护“景德镇制”陶瓷声誉和市场秩序。
机构身份与职责记录
-/
def check_efecfacbb795_6 : Rule :=
  ⟨"市市场监督管理部门", "“景德镇制”陶瓷保护工作，监督“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识的规范使用，依法查处侵权行为，并推动开展线上线下一体化执法与维权援助，维护“景德镇制”陶瓷声誉和市场秩序", .responsible⟩
theorem rule_efecfacbb795_6 (e : Evidence) :
    review check_efecfacbb795_6 e = finding check_efecfacbb795_6.role true ↔ e.sameCase = true ∧
    e.identity check_efecfacbb795_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efecfacbb795_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efecfacbb795_6.office check_efecfacbb795_6.remit = .yes :=
  seen_iff check_efecfacbb795_6 e
example : tests check_efecfacbb795_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
