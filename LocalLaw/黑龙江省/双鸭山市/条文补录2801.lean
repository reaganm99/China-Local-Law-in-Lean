import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_51f6c3c38542_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_51f6c3c38542_30 (e : Evidence) :
    review check_51f6c3c38542_30 e = .met ↔ fulfilled check_51f6c3c38542_30 e :=
  met_iff check_51f6c3c38542_30 e
example : tests check_51f6c3c38542_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_51f6c3c38542_42 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_51f6c3c38542_42 (e : Evidence) :
    review check_51f6c3c38542_42 e = .met ↔ fulfilled check_51f6c3c38542_42 e :=
  met_iff check_51f6c3c38542_42 e
example : tests check_51f6c3c38542_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十七条（节选）　大众传播媒介和公共场所的广告介质应当加强文明行为宣传，
加强工作力度核对
-/
def check_bfd708fa97c9_27 : Rule := ⟨"大众传播媒介和公共场所的广告介质", .strengthen, "加强", "文明行为宣传"⟩
theorem rule_bfd708fa97c9_27 (e : Evidence) :
    review check_bfd708fa97c9_27 e = .met ↔ fulfilled check_bfd708fa97c9_27 e :=
  met_iff check_bfd708fa97c9_27 e
example : tests check_bfd708fa97c9_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十九条（节选）　市、县人民政府文化广电和旅游、知识产权保护等主管部门应当指导有关个人和组织依法开展赫哲族鱼皮技艺及其制品、文化衍生品的专利申请、著作权登记、商标注册和地理标志认定。
指导职责核对
-/
def check_deaf38dfb11d_19 : Rule := ⟨"市、县人民政府文化广电和旅游、知识产权保护等主管部门", .assistance, "指导", "有关个人和组织依法开展赫哲族鱼皮技艺及其制品、文化衍生品的专利申请、著作权登记、商标注册和地理标志认定"⟩
theorem rule_deaf38dfb11d_19 (e : Evidence) :
    review check_deaf38dfb11d_19 e = .met ↔ fulfilled check_deaf38dfb11d_19 e :=
  met_iff check_deaf38dfb11d_19 e
example : tests check_deaf38dfb11d_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
