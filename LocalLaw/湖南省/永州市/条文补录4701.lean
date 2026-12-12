import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十九条（节选）　市、县（区）人民政府应当对公布的历史文化街区、历史文化名镇、历史文化名村和传统村落、文物保护单位、历史建筑设置明显的保护标志，标明保护范围。
层级履行核对
-/
def check_a45f5beba1f6_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对公布的历史文化街区、历史文化名镇、历史文化名村和传统村落、文物保护单位、历史建筑设置明显的保护标志，标明保护范围"⟩
theorem rule_a45f5beba1f6_19 (e : Evidence) :
    review check_a45f5beba1f6_19 e = .differentLevel ↔
    (e check_a45f5beba1f6_19).area = .yes ∧ ∃ k, (e check_a45f5beba1f6_19).category = some k ∧
      k ∉ check_a45f5beba1f6_19.named := other_level_iff check_a45f5beba1f6_19 e
example : tests check_a45f5beba1f6_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
