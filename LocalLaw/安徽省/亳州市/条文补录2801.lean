import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十一条（节选）　市、县（区）人民政府应当推进城市道路智慧交通秩序管理体系建设，
推进职责核对
-/
def check_cec91aac5cfd_21 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "城市道路智慧交通秩序管理体系建设"⟩
theorem rule_cec91aac5cfd_21 (e : Evidence) :
    review check_cec91aac5cfd_21 e = .met ↔ fulfilled check_cec91aac5cfd_21 e :=
  met_iff check_cec91aac5cfd_21 e
example : tests check_cec91aac5cfd_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
