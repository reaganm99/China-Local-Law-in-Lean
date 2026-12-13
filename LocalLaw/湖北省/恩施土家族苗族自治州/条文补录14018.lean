import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十六条（节选）　州、县（市）、乡（镇）人民政府应当加强传统村落、民族村寨道路、供水、供电、通信、绿化、公共照明、公共厕所、垃圾处理、污水处理等基础设施建设，
加强工作力度核对
-/
def check_d877b82cdf5d_36 : Rule := ⟨"州、县（市）、乡（镇）人民政府", .strengthen, "加强", "传统村落、民族村寨道路、供水、供电、通信、绿化、公共照明、公共厕所、垃圾处理、污水处理等基础设施建设"⟩
theorem rule_d877b82cdf5d_36 (e : Evidence) :
    review check_d877b82cdf5d_36 e = .met ↔ fulfilled check_d877b82cdf5d_36 e :=
  met_iff check_d877b82cdf5d_36 e
example : tests check_d877b82cdf5d_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
