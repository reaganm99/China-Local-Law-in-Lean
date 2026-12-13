import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十二条（节选）　传统村落保护发展规划应当处理好保护与发展的关系，体现地方特色和民族特点，保持传统村落完整性、真实性和延续性，符合国土空间、城乡建设等规划要求，并与文物保护规划、非物质文化遗产保护措施等相衔接。
义务中的两项关联记录
-/
def check_7bc50d582a7c_12 : Rule :=
  ⟨"传统村落保护发展规划应当处理好保护与发展的关系，体现地方特色和民族特点，保持传统村落完整性、真实性和延续性，符合国土空间、城乡建设等规划要求，并与文物保护规划、非物质文化遗产保护措施等相衔接。", .duty, "处理好保护与发展的关系，体现地方特色和民族特点，保持传统村落完整性、真实性和延续性，符合国土空间、城乡建设等规划要求", "与文物保护规划、非物质文化遗产保护措施等相衔接"⟩
theorem rule_7bc50d582a7c_12 (e : Evidence)
    (hs : e.scope check_7bc50d582a7c_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_7bc50d582a7c_12 e = .both ↔
      e.recorded check_7bc50d582a7c_12.first = .yes ∧ e.recorded check_7bc50d582a7c_12.second = .yes :=
  complete_iff check_7bc50d582a7c_12 e hs hm
example : tests check_7bc50d582a7c_12 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
