import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第七条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会以及有关社会组织等，应当协助各级人民政府及其有关部门、人民检察院和人民法院做好预防未成年人犯罪工作。
协助职责核对
-/
def check_b7d1c1323c52_7 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会以及有关社会组织等，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院和人民法院做好预防未成年人犯罪工作"⟩
theorem rule_b7d1c1323c52_7 (e : Evidence) :
    review check_b7d1c1323c52_7 e = .met ↔ fulfilled check_b7d1c1323c52_7 e :=
  met_iff check_b7d1c1323c52_7 e
example : tests check_b7d1c1323c52_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
