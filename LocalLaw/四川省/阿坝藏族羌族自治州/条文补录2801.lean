import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_73c48b1aaf1b_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_73c48b1aaf1b_22 (e : Evidence) :
    review check_73c48b1aaf1b_22 e = .met ↔ fulfilled check_73c48b1aaf1b_22 e :=
  met_iff check_73c48b1aaf1b_22 e
example : tests check_73c48b1aaf1b_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第八条（节选）　自治州应当加强藏语言文字教学。
加强工作力度核对
-/
def check_13bff76714e9_8 : Rule := ⟨"自治州", .strengthen, "加强", "藏语言文字教学"⟩
theorem rule_13bff76714e9_8 (e : Evidence) :
    review check_13bff76714e9_8 e = .met ↔ fulfilled check_13bff76714e9_8 e :=
  met_iff check_13bff76714e9_8 e
example : tests check_13bff76714e9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第九条（节选）　自治州应当加强中小学校藏语言文字教育教材及其辅助资料、扫盲教材、乡土文化教材、职业技术教材、幼儿读物、课外读物、科普类读物等的编译、出版和发行工作。
加强工作力度核对
-/
def check_13bff76714e9_9 : Rule := ⟨"自治州", .strengthen, "加强", "中小学校藏语言文字教育教材及其辅助资料、扫盲教材、乡土文化教材、职业技术教材、幼儿读物、课外读物、科普类读物等的编译、出版和发行工作"⟩
theorem rule_13bff76714e9_9 (e : Evidence) :
    review check_13bff76714e9_9 e = .met ↔ fulfilled check_13bff76714e9_9 e :=
  met_iff check_13bff76714e9_9 e
example : tests check_13bff76714e9_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十九条（节选）　自治州应当加强辖区内藏语言文字新词术语的标准化、规范化、信息化研究。
加强工作力度核对
-/
def check_13bff76714e9_29 : Rule := ⟨"自治州", .strengthen, "加强", "辖区内藏语言文字新词术语的标准化、规范化、信息化研究"⟩
theorem rule_13bff76714e9_29 (e : Evidence) :
    review check_13bff76714e9_29 e = .met ↔ fulfilled check_13bff76714e9_29 e :=
  met_iff check_13bff76714e9_29 e
example : tests check_13bff76714e9_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
