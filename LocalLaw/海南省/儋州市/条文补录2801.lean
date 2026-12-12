import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十四条（节选）　旅游文化、投资促进等主管部门及镇人民政府、办事处应当鼓励社会资本合理利用东坡文化资源开展以弘扬东坡文化为主要内容的各类活动。
鼓励职责核对
-/
def check_8065ca860bdc_14 : Rule := ⟨"旅游文化、投资促进等主管部门及镇人民政府、办事处", .promotion, "鼓励", "社会资本合理利用东坡文化资源开展以弘扬东坡文化为主要内容的各类活动"⟩
theorem rule_8065ca860bdc_14 (e : Evidence) :
    review check_8065ca860bdc_14 e = .met ↔ fulfilled check_8065ca860bdc_14 e :=
  met_iff check_8065ca860bdc_14 e
example : tests check_8065ca860bdc_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十二条（节选）　市镇人民政府、办事处及有关部门应当强化政务服务数字化能力建设，
加强工作力度核对
-/
def check_ad6a04e1e67a_12 : Rule := ⟨"市镇人民政府、办事处及有关部门", .strengthen, "强化", "政务服务数字化能力建设"⟩
theorem rule_ad6a04e1e67a_12 (e : Evidence) :
    review check_ad6a04e1e67a_12 e = .met ↔ fulfilled check_ad6a04e1e67a_12 e :=
  met_iff check_ad6a04e1e67a_12 e
example : tests check_ad6a04e1e67a_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十七条（节选）　对涉及多个行政管理部门的地方性法规草案，起草单位应当征求相关部门的意见。
征求职责核对
-/
def check_739ad2d3b121_17 : Rule := ⟨"对涉及多个行政管理部门的地方性法规草案，起草单位", .procedure, "征求", "相关部门的意见"⟩
theorem rule_739ad2d3b121_17 (e : Evidence) :
    review check_739ad2d3b121_17 e = .met ↔ fulfilled check_739ad2d3b121_17 e :=
  met_iff check_739ad2d3b121_17 e
example : tests check_739ad2d3b121_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
