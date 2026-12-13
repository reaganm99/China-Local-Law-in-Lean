import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十二条（节选）　县级人民政府农业农村行政主管部门应当在禁止生产区设置标示牌，标明禁止生产区的名称、地点、范围、面积和禁止生产的农产品品种等内容。
层级履行核对
-/
def check_f553e5b81196_12 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "农业农村行政主管部门"), false, .duty, "在禁止生产区设置标示牌，标明禁止生产区的名称、地点、范围、面积和禁止生产的农产品品种等内容"⟩
theorem rule_f553e5b81196_12 (e : Evidence) :
    review check_f553e5b81196_12 e = .differentLevel ↔
    (e check_f553e5b81196_12).area = .yes ∧ ∃ k, (e check_f553e5b81196_12).category = some k ∧
      k ∉ check_f553e5b81196_12.named := other_level_iff check_f553e5b81196_12 e
example : tests check_f553e5b81196_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
