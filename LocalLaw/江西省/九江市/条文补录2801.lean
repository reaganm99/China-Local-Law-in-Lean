import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十一条（节选）　市、县（市、区）人民政府（管委会）应当加强对长江九江段岸线的管理和保护，
加强工作力度核对
-/
def check_100dfc0d8cc8_11 : Rule := ⟨"市、县（市、区）人民政府（管委会）", .strengthen, "加强", "对长江九江段岸线的管理和保护"⟩
theorem rule_100dfc0d8cc8_11 (e : Evidence) :
    review check_100dfc0d8cc8_11 e = .met ↔ fulfilled check_100dfc0d8cc8_11 e :=
  met_iff check_100dfc0d8cc8_11 e
example : tests check_100dfc0d8cc8_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十三条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构组织起草的地方性法规草案，应当征求市人民政府和其他有关机关、组织的意见。
征求职责核对
-/
def check_ea03e2b1a720_13 : Rule := ⟨"市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构组织起草的地方性法规草案，", .procedure, "征求", "市人民政府和其他有关机关、组织的意见"⟩
theorem rule_ea03e2b1a720_13 (e : Evidence) :
    review check_ea03e2b1a720_13 e = .met ↔ fulfilled check_ea03e2b1a720_13 e :=
  met_iff check_ea03e2b1a720_13 e
example : tests check_ea03e2b1a720_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ea03e2b1a720_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ea03e2b1a720_21 (e : Evidence) :
    review check_ea03e2b1a720_21 e = .met ↔ fulfilled check_ea03e2b1a720_21 e :=
  met_iff check_ea03e2b1a720_21 e
example : tests check_ea03e2b1a720_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
