import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十一条（节选）　物业服务人、业主委员会对维护保养、改造物业及配置固定设施设备而形成的资料，应当妥善保管并建立档案。
义务中的两项关联记录
-/
def check_0e50ab69a8e7_51 : Rule :=
  ⟨"物业服务人、业主委员会对维护保养、改造物业及配置固定设施设备而形成的资料，应当妥善保管并建立档案。", .duty, "妥善保管", "建立档案"⟩
theorem rule_0e50ab69a8e7_51 (e : Evidence)
    (hs : e.scope check_0e50ab69a8e7_51.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0e50ab69a8e7_51 e = .both ↔
      e.recorded check_0e50ab69a8e7_51.first = .yes ∧ e.recorded check_0e50ab69a8e7_51.second = .yes :=
  complete_iff check_0e50ab69a8e7_51 e hs hm
example : tests check_0e50ab69a8e7_51 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
