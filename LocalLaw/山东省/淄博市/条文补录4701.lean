import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十一条（节选）　市、县人民政府民政部门应当会同自然资源和规划等部门，根据本行政区域国土空间总体规划、老年人分布等情况，按照就近可及、相对集中、医养结合的原则，编制养老服务设施布局规划，分级分类配置养老服务设施。
层级履行核对
-/
def check_027ede070cb1_11 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "民政部门"), false, .duty, "会同自然资源和规划等部门，根据本行政区域国土空间总体规划、老年人分布等情况，按照就近可及、相对集中、医养结合的原则，编制养老服务设施布局规划，分级分类配置养老服务设施"⟩
theorem rule_027ede070cb1_11 (e : Evidence) :
    review check_027ede070cb1_11 e = .differentLevel ↔
    (e check_027ede070cb1_11).area = .yes ∧ ∃ k, (e check_027ede070cb1_11).category = some k ∧
      k ∉ check_027ede070cb1_11.named := other_level_iff check_027ede070cb1_11 e
example : tests check_027ede070cb1_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
