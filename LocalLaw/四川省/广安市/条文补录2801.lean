import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第四条（节选）　市、县级人民政府应当统筹推进本行政区域内的海绵城市建设管理工作，
统筹推进职责核对
-/
def check_5e4999fb96d6_4 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "本行政区域内的海绵城市建设管理工作"⟩
theorem rule_5e4999fb96d6_4 (e : Evidence) :
    review check_5e4999fb96d6_4 e = .met ↔ fulfilled check_5e4999fb96d6_4 e :=
  met_iff check_5e4999fb96d6_4 e
example : tests check_5e4999fb96d6_4 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十三条（节选）　海绵城市建设应当加强对城市及其周边自然生态空间的保护和利用。
加强工作力度核对
-/
def check_5e4999fb96d6_13 : Rule := ⟨"海绵城市建设", .strengthen, "加强", "对城市及其周边自然生态空间的保护和利用"⟩
theorem rule_5e4999fb96d6_13 (e : Evidence) :
    review check_5e4999fb96d6_13 e = .met ↔ fulfilled check_5e4999fb96d6_13 e :=
  met_iff check_5e4999fb96d6_13 e
example : tests check_5e4999fb96d6_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
