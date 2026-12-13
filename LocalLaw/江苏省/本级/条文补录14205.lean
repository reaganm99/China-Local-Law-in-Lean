import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，应当协助地方各级人民政府及有关部门、人民检察院和人民法院做好预防未成年人犯罪工作。
协助职责核对
-/
def check_e484e80ff537_6 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，", .assistance, "协助", "地方各级人民政府及有关部门、人民检察院和人民法院做好预防未成年人犯罪工作"⟩
theorem rule_e484e80ff537_6 (e : Evidence) :
    review check_e484e80ff537_6 e = .met ↔ fulfilled check_e484e80ff537_6 e :=
  met_iff check_e484e80ff537_6 e
example : tests check_e484e80ff537_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
