import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十一条（节选）　市、县级市（区）人民政府应当推进新型智慧城市建设，
推进职责核对
-/
def check_b18b82cdcd80_41 : Rule := ⟨"市、县级市（区）人民政府", .promotion, "推进", "新型智慧城市建设"⟩
theorem rule_b18b82cdcd80_41 (e : Evidence) :
    review check_b18b82cdcd80_41 e = .met ↔ fulfilled check_b18b82cdcd80_41 e :=
  met_iff check_b18b82cdcd80_41 e
example : tests check_b18b82cdcd80_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第二十六条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_d069e9d7b926_26 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_d069e9d7b926_26 (e : Evidence) :
    review check_d069e9d7b926_26 e = .met ↔ fulfilled check_d069e9d7b926_26 e :=
  met_iff check_d069e9d7b926_26 e
example : tests check_d069e9d7b926_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d069e9d7b926_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d069e9d7b926_27 (e : Evidence) :
    review check_d069e9d7b926_27 e = .met ↔ fulfilled check_d069e9d7b926_27 e :=
  met_iff check_d069e9d7b926_27 e
example : tests check_d069e9d7b926_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d069e9d7b926_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d069e9d7b926_43 (e : Evidence) :
    review check_d069e9d7b926_43 e = .met ↔ fulfilled check_d069e9d7b926_43 e :=
  met_iff check_d069e9d7b926_43 e
example : tests check_d069e9d7b926_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第七条（节选）　住房和城乡建设部门、相关行政管理部门、乡镇人民政府、街道办事处应当组织开展房屋安全知识的宣传教育活动，
组织开展职责核对
-/
def check_37e02e8eeca7_7 : Rule := ⟨"住房和城乡建设部门、相关行政管理部门、乡镇人民政府、街道办事处", .combined, "组织开展", "房屋安全知识的宣传教育活动"⟩
theorem rule_37e02e8eeca7_7 (e : Evidence) :
    review check_37e02e8eeca7_7 e = .met ↔ fulfilled check_37e02e8eeca7_7 e :=
  met_iff check_37e02e8eeca7_7 e
example : tests check_37e02e8eeca7_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第九条（节选）　市、县级市（区）、乡镇人民政府和街道办事处应当加强河长制工作机构能力建设，
加强工作力度核对
-/
def check_4aee7ae41467_9 : Rule := ⟨"市、县级市（区）、乡镇人民政府和街道办事处", .strengthen, "加强", "河长制工作机构能力建设"⟩
theorem rule_4aee7ae41467_9 (e : Evidence) :
    review check_4aee7ae41467_9 e = .met ↔ fulfilled check_4aee7ae41467_9 e :=
  met_iff check_4aee7ae41467_9 e
example : tests check_4aee7ae41467_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第三十条（节选）　市场监督管理（知识产权）、商务、海关等部门应当协同建立海外知识产权纠纷预警和应对机制，
协同职责核对
-/
def check_d96ca45a26fa_30 : Rule := ⟨"市场监督管理（知识产权）、商务、海关等部门", .coordination, "协同", "建立海外知识产权纠纷预警和应对机制"⟩
theorem rule_d96ca45a26fa_30 (e : Evidence) :
    review check_d96ca45a26fa_30 e = .met ↔ fulfilled check_d96ca45a26fa_30 e :=
  met_iff check_d96ca45a26fa_30 e
example : tests check_d96ca45a26fa_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第六条（节选）　机关、企业事业单位、学校、村（居）民委员会、新闻媒体应当加强绿化科学知识以及相关法律、法规的宣传，
加强工作力度核对
-/
def check_737f61e9ffd7_6 : Rule := ⟨"机关、企业事业单位、学校、村（居）民委员会、新闻媒体", .strengthen, "加强", "绿化科学知识以及相关法律、法规的宣传"⟩
theorem rule_737f61e9ffd7_6 (e : Evidence) :
    review check_737f61e9ffd7_6 e = .met ↔ fulfilled check_737f61e9ffd7_6 e :=
  met_iff check_737f61e9ffd7_6 e
example : tests check_737f61e9ffd7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
