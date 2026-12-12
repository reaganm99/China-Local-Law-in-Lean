import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十二条（节选）　对具有重大价值的仰韶文化遗址，市、县（市）、区人民政府应当支持申报世界文化遗产。
支持职责核对
-/
def check_249386732b22_22 : Rule := ⟨"对具有重大价值的仰韶文化遗址，市、县（市）、区人民政府", .assistance, "支持", "申报世界文化遗产"⟩
theorem rule_249386732b22_22 (e : Evidence) :
    review check_249386732b22_22 e = .met ↔ fulfilled check_249386732b22_22 e :=
  met_iff check_249386732b22_22 e
example : tests check_249386732b22_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处，村（居）民委员会应当协助林业行政主管部门做好白天鹅及其栖息地保护工作。
协助职责核对
-/
def check_2667b19caf67_9 : Rule := ⟨"乡（镇）人民政府、街道办事处，村（居）民委员会", .assistance, "协助", "林业行政主管部门做好白天鹅及其栖息地保护工作"⟩
theorem rule_2667b19caf67_9 (e : Evidence) :
    review check_2667b19caf67_9 e = .met ↔ fulfilled check_2667b19caf67_9 e :=
  met_iff check_2667b19caf67_9 e
example : tests check_2667b19caf67_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
