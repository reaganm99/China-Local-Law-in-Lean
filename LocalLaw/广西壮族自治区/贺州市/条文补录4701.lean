import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十八条（节选）　市、县（区）人民政府应当通过政府网站、办事大厅、服务窗口或者媒体等平台，依法向社会公布违法建设及查处情况。
层级履行核对
-/
def check_feb7e2f8412a_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过政府网站、办事大厅、服务窗口或者媒体等平台，依法向社会公布违法建设及查处情况"⟩
theorem rule_feb7e2f8412a_18 (e : Evidence) :
    review check_feb7e2f8412a_18 e = .differentLevel ↔
    (e check_feb7e2f8412a_18).area = .yes ∧ ∃ k, (e check_feb7e2f8412a_18).category = some k ∧
      k ∉ check_feb7e2f8412a_18.named := other_level_iff check_feb7e2f8412a_18 e
example : tests check_feb7e2f8412a_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
