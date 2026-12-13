import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第四十二条（节选）　村民委员会、农村集体经济组织等应当在乡（镇）党委和村党组织的领导下，建立健全组织领导、宣传教育、服务群众、民主管理、维护稳定、推动发展等工作机制，实行村民自治，发展集体所有制经济，维护农民合法权益，并接受村民监督。
义务中的两项关联记录
-/
def check_442e73224606_42 : Rule :=
  ⟨"村民委员会、农村集体经济组织等应当在乡（镇）党委和村党组织的领导下，建立健全组织领导、宣传教育、服务群众、民主管理、维护稳定、推动发展等工作机制，实行村民自治，发展集体所有制经济，维护农民合法权益，并接受村民监督。", .duty, "在乡（镇）党委和村党组织的领导下，建立健全组织领导、宣传教育、服务群众、民主管理、维护稳定、推动发展等工作机制，实行村民自治，发展集体所有制经济，维护农民合法权益", "接受村民监督"⟩
theorem rule_442e73224606_42 (e : Evidence)
    (hs : e.scope check_442e73224606_42.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_442e73224606_42 e = .both ↔
      e.recorded check_442e73224606_42.first = .yes ∧ e.recorded check_442e73224606_42.second = .yes :=
  complete_iff check_442e73224606_42 e hs hm
example : tests check_442e73224606_42 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
