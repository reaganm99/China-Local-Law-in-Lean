import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十四条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当按照“一村一档”建立传统村落档案，并将有关信息录入传统村落管理信息系统。
义务中的两项关联记录
-/
def check_654e8fc2e62e_34 : Rule :=
  ⟨"县（市、区）人民政府住房和城乡建设主管部门应当按照“一村一档”建立传统村落档案，并将有关信息录入传统村落管理信息系统。", .duty, "按照“一村一档”建立传统村落档案", "将有关信息录入传统村落管理信息系统"⟩
theorem rule_654e8fc2e62e_34 (e : Evidence)
    (hs : e.scope check_654e8fc2e62e_34.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_654e8fc2e62e_34 e = .both ↔
      e.recorded check_654e8fc2e62e_34.first = .yes ∧ e.recorded check_654e8fc2e62e_34.second = .yes :=
  complete_iff check_654e8fc2e62e_34 e hs hm
example : tests check_654e8fc2e62e_34 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
