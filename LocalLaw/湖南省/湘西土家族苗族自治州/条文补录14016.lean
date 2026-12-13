import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第七条（节选）　州地质公园管理机构应当编制湘西世界地质公园发展行动计划（以下简称公园行动计划），并与州及相关县市国土空间规划和国家地质公园、省级地质公园、风景名胜区等自然保护地规划相衔接。
义务中的两项关联记录
-/
def check_da424802ed23_7 : Rule :=
  ⟨"州地质公园管理机构应当编制湘西世界地质公园发展行动计划（以下简称公园行动计划），并与州及相关县市国土空间规划和国家地质公园、省级地质公园、风景名胜区等自然保护地规划相衔接。", .duty, "编制湘西世界地质公园发展行动计划（以下简称公园行动计划）", "与州及相关县市国土空间规划和国家地质公园、省级地质公园、风景名胜区等自然保护地规划相衔接"⟩
theorem rule_da424802ed23_7 (e : Evidence)
    (hs : e.scope check_da424802ed23_7.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_da424802ed23_7 e = .both ↔
      e.recorded check_da424802ed23_7.first = .yes ∧ e.recorded check_da424802ed23_7.second = .yes :=
  complete_iff check_da424802ed23_7 e hs hm
example : tests check_da424802ed23_7 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
