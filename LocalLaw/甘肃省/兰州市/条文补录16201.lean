import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第三十条（节选）　县（区）南北两山绿化主管部门按照市南北两山绿化主管部门统一制定的考核内容和指标，与绿化承包者签定年度目标责任书，组织年度检查和考评，将考评结果作为奖惩的依据；
分句明示机构与承办事项
-/
def check_c7b9dc5af577_30 : Rule :=
  ⟨"县（区）南北两山绿化主管部门", "按照市南北两山绿化主管部门统一制定的考核内容和指标，与绿化承包者签定年度目标责任书，组织年度检查和考评，将考评结果作为奖惩的依据", .responsible⟩
theorem rule_c7b9dc5af577_30 (e : Evidence) :
    review check_c7b9dc5af577_30 e = finding check_c7b9dc5af577_30.role true ↔ e.sameCase = true ∧
    e.identity check_c7b9dc5af577_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b9dc5af577_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b9dc5af577_30.office check_c7b9dc5af577_30.remit = .yes :=
  seen_iff check_c7b9dc5af577_30 e
example : tests check_c7b9dc5af577_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十九条（节选）　轨道交通建设单位、运营单位承担建设、运营安全主体责任。
分句明示机构与承办事项
-/
def check_2472ad7ec116_39 : Rule :=
  ⟨"轨道交通建设单位、运营单位", "承担建设、运营安全主体责任", .responsible⟩
theorem rule_2472ad7ec116_39 (e : Evidence) :
    review check_2472ad7ec116_39 e = finding check_2472ad7ec116_39.role true ↔ e.sameCase = true ∧
    e.identity check_2472ad7ec116_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2472ad7ec116_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2472ad7ec116_39.office check_2472ad7ec116_39.remit = .yes :=
  seen_iff check_2472ad7ec116_39 e
example : tests check_2472ad7ec116_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
