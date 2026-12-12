import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十二条（节选）　公园管理服务机构（单位）应当加强环境卫生管理，
加强工作力度核对
-/
def check_e0227a6c11db_22 : Rule := ⟨"公园管理服务机构（单位）", .strengthen, "加强", "环境卫生管理"⟩
theorem rule_e0227a6c11db_22 (e : Evidence) :
    review check_e0227a6c11db_22 e = .met ↔ fulfilled check_e0227a6c11db_22 e :=
  met_iff check_e0227a6c11db_22 e
example : tests check_e0227a6c11db_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十一条（节选）　对涉及多个行政管理部门的地方性法规草案，起草单位应当征求相关部门的意见。
征求职责核对
-/
def check_f499fe853f4c_21 : Rule := ⟨"对涉及多个行政管理部门的地方性法规草案，起草单位", .procedure, "征求", "相关部门的意见"⟩
theorem rule_f499fe853f4c_21 (e : Evidence) :
    review check_f499fe853f4c_21 e = .met ↔ fulfilled check_f499fe853f4c_21 e :=
  met_iff check_f499fe853f4c_21 e
example : tests check_f499fe853f4c_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十四条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_f499fe853f4c_24 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_f499fe853f4c_24 (e : Evidence) :
    review check_f499fe853f4c_24 e = .met ↔ fulfilled check_f499fe853f4c_24 e :=
  met_iff check_f499fe853f4c_24 e
example : tests check_f499fe853f4c_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第七条（节选）　市、区人民政府及其有关部门、社会组织、学校、新闻媒体、基层群众性自治组织等应当加强扬尘污染防治宣传教育。
加强工作力度核对
-/
def check_b054d8ec9ad5_7 : Rule := ⟨"市、区人民政府及其有关部门、社会组织、学校、新闻媒体、基层群众性自治组织等", .strengthen, "加强", "扬尘污染防治宣传教育"⟩
theorem rule_b054d8ec9ad5_7 (e : Evidence) :
    review check_b054d8ec9ad5_7 e = .met ↔ fulfilled check_b054d8ec9ad5_7 e :=
  met_iff check_b054d8ec9ad5_7 e
example : tests check_b054d8ec9ad5_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十二条（节选）　市、区人民政府应当加强闲置空地的环境卫生基础设施建设，
加强工作力度核对
-/
def check_d457c7ee24ad_22 : Rule := ⟨"市、区人民政府", .strengthen, "加强", "闲置空地的环境卫生基础设施建设"⟩
theorem rule_d457c7ee24ad_22 (e : Evidence) :
    review check_d457c7ee24ad_22 e = .met ↔ fulfilled check_d457c7ee24ad_22 e :=
  met_iff check_d457c7ee24ad_22 e
example : tests check_d457c7ee24ad_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第八条（节选）　市、区人民政府及有关部门、社会组织、学校、新闻媒体、基层群众性自治组织等应当加强餐饮业油烟污染防治宣传教育，
加强工作力度核对
-/
def check_314e030b4cd6_8 : Rule := ⟨"市、区人民政府及有关部门、社会组织、学校、新闻媒体、基层群众性自治组织等", .strengthen, "加强", "餐饮业油烟污染防治宣传教育"⟩
theorem rule_314e030b4cd6_8 (e : Evidence) :
    review check_314e030b4cd6_8 e = .met ↔ fulfilled check_314e030b4cd6_8 e :=
  met_iff check_314e030b4cd6_8 e
example : tests check_314e030b4cd6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
