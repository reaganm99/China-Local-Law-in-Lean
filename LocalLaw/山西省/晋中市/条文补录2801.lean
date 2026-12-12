import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十三条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_f3155e3327e6_23 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f3155e3327e6_23 (e : Evidence) :
    review check_f3155e3327e6_23 e = .met ↔ fulfilled check_f3155e3327e6_23 e :=
  met_iff check_f3155e3327e6_23 e
example : tests check_f3155e3327e6_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十三条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f3155e3327e6_43 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f3155e3327e6_43 (e : Evidence) :
    review check_f3155e3327e6_43 e = .met ↔ fulfilled check_f3155e3327e6_43 e :=
  met_iff check_f3155e3327e6_43 e
example : tests check_f3155e3327e6_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十五条（节选）　展陈内容和讲解词应当征求宣传部门、史志研究机构的意见。
征求职责核对
-/
def check_833689853cc3_25 : Rule := ⟨"展陈内容和讲解词", .procedure, "征求", "宣传部门、史志研究机构的意见"⟩
theorem rule_833689853cc3_25 (e : Evidence) :
    review check_833689853cc3_25 e = .met ↔ fulfilled check_833689853cc3_25 e :=
  met_iff check_833689853cc3_25 e
example : tests check_833689853cc3_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第七条（节选）　市、县人民政府教育、人力资源社会保障主管部门应当支持平遥牛肉生产经营者与高等院校和职业院校开展合作，
支持职责核对
-/
def check_57375bba726f_7 : Rule := ⟨"市、县人民政府教育、人力资源社会保障主管部门", .assistance, "支持", "平遥牛肉生产经营者与高等院校和职业院校开展合作"⟩
theorem rule_57375bba726f_7 (e : Evidence) :
    review check_57375bba726f_7 e = .met ↔ fulfilled check_57375bba726f_7 e :=
  met_iff check_57375bba726f_7 e
example : tests check_57375bba726f_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十四条（节选）　市、县人民政府应当强化资金保障，
加强工作力度核对
-/
def check_57375bba726f_14 : Rule := ⟨"市、县人民政府", .strengthen, "强化", "资金保障"⟩
theorem rule_57375bba726f_14 (e : Evidence) :
    review check_57375bba726f_14 e = .met ↔ fulfilled check_57375bba726f_14 e :=
  met_iff check_57375bba726f_14 e
example : tests check_57375bba726f_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
