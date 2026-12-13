import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第四十条（节选）　市、县级人民政府交通运输主管部门应当会同有关部门制定禁止乘客携带物品目录，并且向社会公布。
层级履行核对
-/
def check_ff77a28c0f33_40 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "会同有关部门制定禁止乘客携带物品目录，并且向社会公布"⟩
theorem rule_ff77a28c0f33_40 (e : Evidence) :
    review check_ff77a28c0f33_40 e = .differentLevel ↔
    (e check_ff77a28c0f33_40).area = .yes ∧ ∃ k, (e check_ff77a28c0f33_40).category = some k ∧
      k ∉ check_ff77a28c0f33_40.named := other_level_iff check_ff77a28c0f33_40 e
example : tests check_ff77a28c0f33_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
