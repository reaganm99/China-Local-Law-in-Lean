import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十八条（节选）　市场监督管理部门应当开展对“世界无烟日”停止售烟的宣传，并且加强对烟草制品销售者在“世界无烟日”停止售烟的监督。
义务中的两项关联记录
-/
def check_6da637f67460_18 : Rule :=
  ⟨"市场监督管理部门应当开展对“世界无烟日”停止售烟的宣传，并且加强对烟草制品销售者在“世界无烟日”停止售烟的监督。", .duty, "开展对“世界无烟日”停止售烟的宣传", "加强对烟草制品销售者在“世界无烟日”停止售烟的监督"⟩
theorem rule_6da637f67460_18 (e : Evidence)
    (hs : e.scope check_6da637f67460_18.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_6da637f67460_18 e = .both ↔
      e.recorded check_6da637f67460_18.first = .yes ∧ e.recorded check_6da637f67460_18.second = .yes :=
  complete_iff check_6da637f67460_18 e hs hm
example : tests check_6da637f67460_18 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
