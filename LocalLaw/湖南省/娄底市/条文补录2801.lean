import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c7b1e84ae1de_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c7b1e84ae1de_10 (e : Evidence) :
    review check_c7b1e84ae1de_10 e = .met ↔ fulfilled check_c7b1e84ae1de_10 e :=
  met_iff check_c7b1e84ae1de_10 e
example : tests check_c7b1e84ae1de_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人大代表列席会议。
邀请职责核对
-/
def check_c7b1e84ae1de_20 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人大代表列席会议"⟩
theorem rule_c7b1e84ae1de_20 (e : Evidence) :
    review check_c7b1e84ae1de_20 e = .met ↔ fulfilled check_c7b1e84ae1de_20 e :=
  met_iff check_c7b1e84ae1de_20 e
example : tests check_c7b1e84ae1de_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十三条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c7b1e84ae1de_23 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c7b1e84ae1de_23 (e : Evidence) :
    review check_c7b1e84ae1de_23 e = .met ↔ fulfilled check_c7b1e84ae1de_23 e :=
  met_iff check_c7b1e84ae1de_23 e
example : tests check_c7b1e84ae1de_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十六条（节选）　市、资江流域县（市）人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_38abec50d712_36 : Rule := ⟨"市、资江流域县（市）人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_38abec50d712_36 (e : Evidence) :
    review check_38abec50d712_36 e = .met ↔ fulfilled check_38abec50d712_36 e :=
  met_iff check_38abec50d712_36 e
example : tests check_38abec50d712_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
