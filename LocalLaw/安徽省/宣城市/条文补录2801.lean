import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第七条（节选）　村民委员会、居民委员会、业主委员会、物业服务企业、公共场所管理者应当协助相关管理部门开展养犬管理工作，
协助职责核对
-/
def check_0785eb40962d_7 : Rule := ⟨"村民委员会、居民委员会、业主委员会、物业服务企业、公共场所管理者", .assistance, "协助", "相关管理部门开展养犬管理工作"⟩
theorem rule_0785eb40962d_7 (e : Evidence) :
    review check_0785eb40962d_7 e = .met ↔ fulfilled check_0785eb40962d_7 e :=
  met_iff check_0785eb40962d_7 e
example : tests check_0785eb40962d_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
