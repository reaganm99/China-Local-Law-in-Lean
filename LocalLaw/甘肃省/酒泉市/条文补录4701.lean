import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十二条（节选）　市、县（市、区）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要采取责令停止工地土石方作业和建筑物拆除施工等应急措施。
层级履行核对
-/
def check_7b82deb6ddfb_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依据重污染天气的预警等级，及时启动应急预案，根据应急需要采取责令停止工地土石方作业和建筑物拆除施工等应急措施"⟩
theorem rule_7b82deb6ddfb_12 (e : Evidence) :
    review check_7b82deb6ddfb_12 e = .differentLevel ↔
    (e check_7b82deb6ddfb_12).area = .yes ∧ ∃ k, (e check_7b82deb6ddfb_12).category = some k ∧
      k ∉ check_7b82deb6ddfb_12.named := other_level_iff check_7b82deb6ddfb_12 e
example : tests check_7b82deb6ddfb_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
