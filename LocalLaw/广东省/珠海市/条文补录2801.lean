import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4bf95396d49a_24 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4bf95396d49a_24 (e : Evidence) :
    review check_4bf95396d49a_24 e = .met ↔ fulfilled check_4bf95396d49a_24 e :=
  met_iff check_4bf95396d49a_24 e
example : tests check_4bf95396d49a_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十二条（节选）　法制委员会审议法规案时，应当邀请有关的专门委员会的成员列席会议，
邀请职责核对
-/
def check_4bf95396d49a_42 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关的专门委员会的成员列席会议"⟩
theorem rule_4bf95396d49a_42 (e : Evidence) :
    review check_4bf95396d49a_42 e = .met ↔ fulfilled check_4bf95396d49a_42 e :=
  met_iff check_4bf95396d49a_42 e
example : tests check_4bf95396d49a_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十一条（节选）　妇联、民政、卫生健康部门以及社会组织等应当加强妇女心理健康服务工作，
加强工作力度核对
-/
def check_ccfc7a60feb6_21 : Rule := ⟨"妇联、民政、卫生健康部门以及社会组织等", .strengthen, "加强", "妇女心理健康服务工作"⟩
theorem rule_ccfc7a60feb6_21 (e : Evidence) :
    review check_ccfc7a60feb6_21 e = .met ↔ fulfilled check_ccfc7a60feb6_21 e :=
  met_iff check_ccfc7a60feb6_21 e
example : tests check_ccfc7a60feb6_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十四条（节选）　生态环境主管部门应当加强指导服务业的污染防治工作，
加强工作力度核对
-/
def check_6fe909cd165b_24 : Rule := ⟨"生态环境主管部门", .strengthen, "加强", "指导服务业的污染防治工作"⟩
theorem rule_6fe909cd165b_24 (e : Evidence) :
    review check_6fe909cd165b_24 e = .met ↔ fulfilled check_6fe909cd165b_24 e :=
  met_iff check_6fe909cd165b_24 e
example : tests check_6fe909cd165b_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十九条（节选）　节假日、大型群众性活动等渡运繁忙期间，渡口所在地镇人民政府、街道办事处应当组织人员加强管理，
组织职责核对
-/
def check_3c4dcfe661fa_19 : Rule := ⟨"节假日、大型群众性活动等渡运繁忙期间，渡口所在地镇人民政府、街道办事处", .coordination, "组织", "人员加强管理"⟩
theorem rule_3c4dcfe661fa_19 (e : Evidence) :
    review check_3c4dcfe661fa_19 e = .met ↔ fulfilled check_3c4dcfe661fa_19 e :=
  met_iff check_3c4dcfe661fa_19 e
example : tests check_3c4dcfe661fa_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
