import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十九条（节选）　实施征收的人民政府应当组织拟定征地补偿安置方案。
组织职责核对
-/
def check_ff1f1d0a0ad6_39 : Rule := ⟨"实施征收的人民政府", .coordination, "组织", "拟定征地补偿安置方案"⟩
theorem rule_ff1f1d0a0ad6_39 (e : Evidence) :
    review check_ff1f1d0a0ad6_39 e = .met ↔ fulfilled check_ff1f1d0a0ad6_39 e :=
  met_iff check_ff1f1d0a0ad6_39 e
example : tests check_ff1f1d0a0ad6_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
