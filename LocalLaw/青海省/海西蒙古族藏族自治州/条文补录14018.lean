import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十一条（节选）　景观灯光设施的所有者、管理者，应当保持景观灯光设施的完好，并按照规定的时间启闭景观灯光。
义务中的两项关联记录
-/
def check_0a398d4df8c8_21 : Rule :=
  ⟨"景观灯光设施的所有者、管理者，应当保持景观灯光设施的完好，并按照规定的时间启闭景观灯光。", .duty, "保持景观灯光设施的完好", "按照规定的时间启闭景观灯光"⟩
theorem rule_0a398d4df8c8_21 (e : Evidence)
    (hs : e.scope check_0a398d4df8c8_21.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0a398d4df8c8_21 e = .both ↔
      e.recorded check_0a398d4df8c8_21.first = .yes ∧ e.recorded check_0a398d4df8c8_21.second = .yes :=
  complete_iff check_0a398d4df8c8_21 e hs hm
example : tests check_0a398d4df8c8_21 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
