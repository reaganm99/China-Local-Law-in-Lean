import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第六条（节选）　司法行政主管部门负责指导协调推动禁毒法治宣传、司法行政系统强制隔离戒毒等场所管理、涉毒服刑人员教育改造等工作，指导、支持社区戒毒、社区康复工作。
同一办理主体的机构身份与职责记录
-/
def check_22c99d627fbe_6 : Rule :=
  ⟨"司法行政主管部门", "指导协调推动禁毒法治宣传、司法行政系统强制隔离戒毒等场所管理、涉毒服刑人员教育改造等工作，指导、支持社区戒毒、社区康复工作", .responsible⟩
theorem rule_22c99d627fbe_6 (e : Evidence) :
    review check_22c99d627fbe_6 e = finding check_22c99d627fbe_6.role true ↔ e.sameCase = true ∧
    e.identity check_22c99d627fbe_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22c99d627fbe_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22c99d627fbe_6.office check_22c99d627fbe_6.remit = .yes :=
  seen_iff check_22c99d627fbe_6 e
example : tests check_22c99d627fbe_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十一条（节选）　强制隔离戒毒场所主管部门应当加强对强制隔离戒毒场所工作的检查监督，对侵犯戒毒人员人身安全和合法权益的违法犯罪行为，依法调查处理。
同一办理主体的机构身份与应办事项记录
-/
def check_22c99d627fbe_41 : Rule :=
  ⟨"强制隔离戒毒场所主管部门", "加强对强制隔离戒毒场所工作的检查监督，对侵犯戒毒人员人身安全和合法权益的违法犯罪行为，依法调查处理", .duty⟩
theorem rule_22c99d627fbe_41 (e : Evidence) :
    review check_22c99d627fbe_41 e = finding check_22c99d627fbe_41.role true ↔ e.sameCase = true ∧
    e.identity check_22c99d627fbe_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22c99d627fbe_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22c99d627fbe_41.office check_22c99d627fbe_41.remit = .yes :=
  seen_iff check_22c99d627fbe_41 e
example : tests check_22c99d627fbe_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十六条（节选）　理事会、监事会向会员代表大会负责并报告工作，接受其监督。
同一办理主体的机构身份与职责记录
-/
def check_16098ed68b90_16 : Rule :=
  ⟨"理事会、监事会向会员代表大会", "并报告工作，接受其监督", .responsible⟩
theorem rule_16098ed68b90_16 (e : Evidence) :
    review check_16098ed68b90_16 e = finding check_16098ed68b90_16.role true ↔ e.sameCase = true ∧
    e.identity check_16098ed68b90_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16098ed68b90_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16098ed68b90_16.office check_16098ed68b90_16.remit = .yes :=
  seen_iff check_16098ed68b90_16 e
example : tests check_16098ed68b90_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
