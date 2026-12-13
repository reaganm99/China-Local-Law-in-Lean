import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第四十四条（节选）　原已设置的户外广告期满后，设置人应当在期满之日起二十日内自行拆除,并将市政设施恢复原状。
义务中的两项关联记录
-/
def check_1d3a7abe210d_44 : Rule :=
  ⟨"原已设置的户外广告期满后，设置人应当在期满之日起二十日内自行拆除,并将市政设施恢复原状。", .duty, "在期满之日起二十日内自行拆除,", "将市政设施恢复原状"⟩
theorem rule_1d3a7abe210d_44 (e : Evidence)
    (hs : e.scope check_1d3a7abe210d_44.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_1d3a7abe210d_44 e = .both ↔
      e.recorded check_1d3a7abe210d_44.first = .yes ∧ e.recorded check_1d3a7abe210d_44.second = .yes :=
  complete_iff check_1d3a7abe210d_44 e hs hm
example : tests check_1d3a7abe210d_44 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
