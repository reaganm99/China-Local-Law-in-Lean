import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第五条（节选）　市人民政府负责全市扬尘污染防治工作，制定扬尘污染防治总体方案，建立扬尘污染防治统筹协调、长效管理和资金投入保障机制，健全大气污染公共监测机制和重污染天气应急管理机制，将扬尘污染防治工作纳入生态环境保护目标责任考核。
层级职责核对
-/
def check_31de57e66cc9_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "全市扬尘污染防治工作，制定扬尘污染防治总体方案，建立扬尘污染防治统筹协调、长效管理和资金投入保障机制，健全大气污染公共监测机制和重污染天气应急管理机制，将扬尘污染防治工作纳入生态环境保护目标责任考核"⟩
theorem rule_31de57e66cc9_5 (e : Evidence) :
    review check_31de57e66cc9_5 e = .differentLevel ↔
    (e check_31de57e66cc9_5).area = .yes ∧ ∃ k, (e check_31de57e66cc9_5).category = some k ∧
      k ∉ check_31de57e66cc9_5.named := other_level_iff check_31de57e66cc9_5 e
example : tests check_31de57e66cc9_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
