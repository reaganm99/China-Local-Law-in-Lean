import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十一条（节选）　在流域内进行矿产资源开发，应当依法进行环境影响评价，按要求编制地质环境保护与恢复治理方案，并组织实施。
义务中的两项关联记录
-/
def check_573fad5025a7_31 : Rule :=
  ⟨"在流域内进行矿产资源开发，应当依法进行环境影响评价，按要求编制地质环境保护与恢复治理方案，并组织实施。", .duty, "依法进行环境影响评价，按要求编制地质环境保护与恢复治理方案", "组织实施"⟩
theorem rule_573fad5025a7_31 (e : Evidence)
    (hs : e.scope check_573fad5025a7_31.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_573fad5025a7_31 e = .both ↔
      e.recorded check_573fad5025a7_31.first = .yes ∧ e.recorded check_573fad5025a7_31.second = .yes :=
  complete_iff check_573fad5025a7_31 e hs hm
example : tests check_573fad5025a7_31 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
