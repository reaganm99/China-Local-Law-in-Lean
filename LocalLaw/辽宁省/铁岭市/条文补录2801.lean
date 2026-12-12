import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十三条（节选）　涉及行政管理的法规草案，应当征求利益相关方的意见；
征求职责核对
-/
def check_7ec78885903d_23 : Rule := ⟨"涉及行政管理的法规草案，", .procedure, "征求", "利益相关方的意见"⟩
theorem rule_7ec78885903d_23 (e : Evidence) :
    review check_7ec78885903d_23 e = .met ↔ fulfilled check_7ec78885903d_23 e :=
  met_iff check_7ec78885903d_23 e
example : tests check_7ec78885903d_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7ec78885903d_28 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7ec78885903d_28 (e : Evidence) :
    review check_7ec78885903d_28 e = .met ↔ fulfilled check_7ec78885903d_28 e :=
  met_iff check_7ec78885903d_28 e
example : tests check_7ec78885903d_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7ec78885903d_45 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7ec78885903d_45 (e : Evidence) :
    review check_7ec78885903d_45 e = .met ↔ fulfilled check_7ec78885903d_45 e :=
  met_iff check_7ec78885903d_45 e
example : tests check_7ec78885903d_45 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生法律、法规以及城市市容和环境卫生知识的宣传，
加强工作力度核对
-/
def check_833ce8ac83b0_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "城市市容和环境卫生法律、法规以及城市市容和环境卫生知识的宣传"⟩
theorem rule_833ce8ac83b0_7 (e : Evidence) :
    review check_833ce8ac83b0_7 e = .met ↔ fulfilled check_833ce8ac83b0_7 e :=
  met_iff check_833ce8ac83b0_7 e
example : tests check_833ce8ac83b0_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十条（节选）　编制新能源发展相关规划，应当征求有关部门、相关企业和行业组织以及有关专家、公众的意见，
征求职责核对
-/
def check_4799a4c8793f_10 : Rule := ⟨"编制新能源发展相关规划，", .procedure, "征求", "有关部门、相关企业和行业组织以及有关专家、公众的意见"⟩
theorem rule_4799a4c8793f_10 (e : Evidence) :
    review check_4799a4c8793f_10 e = .met ↔ fulfilled check_4799a4c8793f_10 e :=
  met_iff check_4799a4c8793f_10 e
example : tests check_4799a4c8793f_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十二条（节选）　应急物业服务期间，街道办事处（乡镇人民政府）应当组织业主共同决定选聘新物业服务企业，
组织职责核对
-/
def check_834934156f6d_62 : Rule := ⟨"应急物业服务期间，街道办事处（乡镇人民政府）", .coordination, "组织", "业主共同决定选聘新物业服务企业"⟩
theorem rule_834934156f6d_62 (e : Evidence) :
    review check_834934156f6d_62 e = .met ↔ fulfilled check_834934156f6d_62 e :=
  met_iff check_834934156f6d_62 e
example : tests check_834934156f6d_62 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
