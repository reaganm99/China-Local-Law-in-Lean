import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十六条（节选）　职业学校、职业培训机构及其举办者应当鼓励和支持教师通过多种途径，
鼓励支持职责核对
-/
def check_98b9df1fa250_26 : Rule := ⟨"职业学校、职业培训机构及其举办者", .combined, "鼓励和支持", "教师通过多种途径"⟩
theorem rule_98b9df1fa250_26 (e : Evidence) :
    review check_98b9df1fa250_26 e = .met ↔ fulfilled check_98b9df1fa250_26 e :=
  met_iff check_98b9df1fa250_26 e
example : tests check_98b9df1fa250_26 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
