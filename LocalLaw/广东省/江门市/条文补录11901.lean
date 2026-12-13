import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第八条（节选）　县级以上人民政府有关部门应当依托“江门市12345政府服务热线”受理不文明行为的投诉、举报，依法及时处理，并将处理结果向投诉人、举报人反馈。
义务中的两项关联记录
-/
def check_a3288ac936e8_8 : Rule :=
  ⟨"县级以上人民政府有关部门应当依托“江门市12345政府服务热线”受理不文明行为的投诉、举报，依法及时处理，并将处理结果向投诉人、举报人反馈。", .duty, "依托“江门市12345政府服务热线”受理不文明行为的投诉、举报，依法及时处理", "将处理结果向投诉人、举报人反馈"⟩
theorem rule_a3288ac936e8_8 (e : Evidence)
    (hs : e.scope check_a3288ac936e8_8.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_a3288ac936e8_8 e = .both ↔
      e.recorded check_a3288ac936e8_8.first = .yes ∧ e.recorded check_a3288ac936e8_8.second = .yes :=
  complete_iff check_a3288ac936e8_8 e hs hm
example : tests check_a3288ac936e8_8 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
