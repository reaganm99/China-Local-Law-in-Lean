import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第四条（节选）　市、县（市）区人民政府和吉林高新技术产业开发区管理委员会、吉林经济技术开发区管理委员会等各开发区管理委员会（以下简称开发区管委会）应当加强对本辖区工业节能工作的领导，
加强工作力度核对
-/
def check_0939d49d0a2d_4 : Rule := ⟨"市、县（市）区人民政府和吉林高新技术产业开发区管理委员会、吉林经济技术开发区管理委员会等各开发区管理委员会（以下简称开发区管委会）", .strengthen, "加强", "对本辖区工业节能工作的领导"⟩
theorem rule_0939d49d0a2d_4 (e : Evidence) :
    review check_0939d49d0a2d_4 e = .met ↔ fulfilled check_0939d49d0a2d_4 e :=
  met_iff check_0939d49d0a2d_4 e
example : tests check_0939d49d0a2d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
