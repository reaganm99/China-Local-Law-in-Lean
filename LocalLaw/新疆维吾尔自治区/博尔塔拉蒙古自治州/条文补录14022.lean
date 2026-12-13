import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十一条（节选）　珍稀候鸟栖息的沼泽及湖心岛，应当设置观测点、观赏区域，并设立标牌标志。
义务中的两项关联记录
-/
def check_3f5eb158991d_21 : Rule :=
  ⟨"珍稀候鸟栖息的沼泽及湖心岛，应当设置观测点、观赏区域，并设立标牌标志。", .duty, "设置观测点、观赏区域", "设立标牌标志"⟩
theorem rule_3f5eb158991d_21 (e : Evidence)
    (hs : e.scope check_3f5eb158991d_21.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_3f5eb158991d_21 e = .both ↔
      e.recorded check_3f5eb158991d_21.first = .yes ∧ e.recorded check_3f5eb158991d_21.second = .yes :=
  complete_iff check_3f5eb158991d_21 e hs hm
example : tests check_3f5eb158991d_21 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
