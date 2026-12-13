import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十七条（节选）　因教学、科研以及其他特殊需要经批准饲养的，必须圈养，并保持周围的环境卫生。
义务中的两项关联记录
-/
def check_d60bbb56fa37_27 : Rule :=
  ⟨"因教学、科研以及其他特殊需要经批准饲养的，必须圈养，并保持周围的环境卫生。", .duty, "圈养", "保持周围的环境卫生"⟩
theorem rule_d60bbb56fa37_27 (e : Evidence)
    (hs : e.scope check_d60bbb56fa37_27.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d60bbb56fa37_27 e = .both ↔
      e.recorded check_d60bbb56fa37_27.first = .yes ∧ e.recorded check_d60bbb56fa37_27.second = .yes :=
  complete_iff check_d60bbb56fa37_27 e hs hm
example : tests check_d60bbb56fa37_27 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
