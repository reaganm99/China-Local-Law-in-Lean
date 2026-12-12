import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第四十四条（节选）　乡、镇人民政府应当对辖区内的饮用水水源进行日常巡查。
层级履行核对
-/
def check_c65d18a93cf7_44 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .duty, "对辖区内的饮用水水源进行日常巡查"⟩
theorem rule_c65d18a93cf7_44 (e : Evidence) :
    review check_c65d18a93cf7_44 e = .differentLevel ↔
    (e check_c65d18a93cf7_44).area = .yes ∧ ∃ k, (e check_c65d18a93cf7_44).category = some k ∧
      k ∉ check_c65d18a93cf7_44.named := other_level_iff check_c65d18a93cf7_44 e
example : tests check_c65d18a93cf7_44 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
