import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十四条（节选）　市、县（市、区）人民政府林业、农业（渔政）、水利、环境保护、卫计（血防）、水上交通（海事、港航、航道）、国土资源和公安等部门建立保护区生态环境保护联合执法机制，实施联合执法。
明示公共机构与工作事项核对
-/
def check_6c24c17b7428_14 : Rule :=
  ⟨"市、县（市、区）人民政府林业、农业（渔政）、水利、环境保护、卫计（血防）、水上交通（海事、港航、航道）、国土资源和公安等部门", "建立保护区生态环境保护联合执法机制，实施联合执法", .responsible⟩
theorem rule_6c24c17b7428_14 (e : Evidence) :
    review check_6c24c17b7428_14 e = finding check_6c24c17b7428_14.role true ↔ e.sameCase = true ∧
    e.identity check_6c24c17b7428_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c24c17b7428_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c24c17b7428_14.office check_6c24c17b7428_14.remit = .yes :=
  seen_iff check_6c24c17b7428_14 e
example : tests check_6c24c17b7428_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十一条（节选）　生态环境主管部门会同公安、城市管理、住房和城乡建设等相关主管部门建立联合执法机制，依法查处重大、复杂的扬尘污染违法行为。
明示公共机构与工作事项核对
-/
def check_0aa6eda68f80_11 : Rule :=
  ⟨"生态环境主管部门", "会同公安、城市管理、住房和城乡建设等相关主管部门建立联合执法机制，依法查处重大、复杂的扬尘污染违法行为", .responsible⟩
theorem rule_0aa6eda68f80_11 (e : Evidence) :
    review check_0aa6eda68f80_11 e = finding check_0aa6eda68f80_11.role true ↔ e.sameCase = true ∧
    e.identity check_0aa6eda68f80_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0aa6eda68f80_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0aa6eda68f80_11.office check_0aa6eda68f80_11.remit = .yes :=
  seen_iff check_0aa6eda68f80_11 e
example : tests check_0aa6eda68f80_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
