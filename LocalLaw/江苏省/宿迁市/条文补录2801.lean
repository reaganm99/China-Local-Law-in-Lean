import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十八条（节选）　企业在作出重大决策时应当听取产业工人的意见，
听取职责核对
-/
def check_9dd47e6b6c41_28 : Rule := ⟨"企业在作出重大决策时", .procedure, "听取", "产业工人的意见"⟩
theorem rule_9dd47e6b6c41_28 (e : Evidence) :
    review check_9dd47e6b6c41_28 e = .met ↔ fulfilled check_9dd47e6b6c41_28 e :=
  met_iff check_9dd47e6b6c41_28 e
example : tests check_9dd47e6b6c41_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十条（节选）　编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，应当征求同级交通运输主管部门的意见。
征求职责核对
-/
def check_0bdce701464a_10 : Rule := ⟨"编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，", .procedure, "征求", "同级交通运输主管部门的意见"⟩
theorem rule_0bdce701464a_10 (e : Evidence) :
    review check_0bdce701464a_10 e = .met ↔ fulfilled check_0bdce701464a_10 e :=
  met_iff check_0bdce701464a_10 e
example : tests check_0bdce701464a_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十二条（节选）　编制和调整农村水体管护名录，应当听取所涉村（居）民委员会和利益相关方的意见。
听取职责核对
-/
def check_29418b13b1a1_12 : Rule := ⟨"编制和调整农村水体管护名录，", .procedure, "听取", "所涉村（居）民委员会和利益相关方的意见"⟩
theorem rule_29418b13b1a1_12 (e : Evidence) :
    review check_29418b13b1a1_12 e = .met ↔ fulfilled check_29418b13b1a1_12 e :=
  met_iff check_29418b13b1a1_12 e
example : tests check_29418b13b1a1_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十二条（节选）　确需改变农贸市场用途的，商务部门应当会同自然资源和规划、市场监督管理、住房和城乡建设、城市管理等部门举行听证会，
会同职责核对
-/
def check_713f456be461_12 : Rule := ⟨"确需改变农贸市场用途的，商务部门", .coordination, "会同", "自然资源和规划、市场监督管理、住房和城乡建设、城市管理等部门举行听证会"⟩
theorem rule_713f456be461_12 (e : Evidence) :
    review check_713f456be461_12 e = .met ↔ fulfilled check_713f456be461_12 e :=
  met_iff check_713f456be461_12 e
example : tests check_713f456be461_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_293e5007a7be_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_293e5007a7be_27 (e : Evidence) :
    review check_293e5007a7be_27 e = .met ↔ fulfilled check_293e5007a7be_27 e :=
  met_iff check_293e5007a7be_27 e
example : tests check_293e5007a7be_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_293e5007a7be_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_293e5007a7be_43 (e : Evidence) :
    review check_293e5007a7be_43 e = .met ↔ fulfilled check_293e5007a7be_43 e :=
  met_iff check_293e5007a7be_43 e
example : tests check_293e5007a7be_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当指导保护责任人履行保护责任，
指导职责核对
-/
def check_d5a0f0e57234_11 : Rule := ⟨"市、县（区）人民政府及其有关部门", .assistance, "指导", "保护责任人履行保护责任"⟩
theorem rule_d5a0f0e57234_11 (e : Evidence) :
    review check_d5a0f0e57234_11 e = .met ↔ fulfilled check_d5a0f0e57234_11 e :=
  met_iff check_d5a0f0e57234_11 e
example : tests check_d5a0f0e57234_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十六条（节选）　市、县（区）人民政府应当加大安全生产投入，
加强工作力度核对
-/
def check_e7605cb52c4c_46 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "安全生产投入"⟩
theorem rule_e7605cb52c4c_46 (e : Evidence) :
    review check_e7605cb52c4c_46 e = .met ↔ fulfilled check_e7605cb52c4c_46 e :=
  met_iff check_e7605cb52c4c_46 e
example : tests check_e7605cb52c4c_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门、新闻媒体应当加强海绵城市建设宣传，
加强工作力度核对
-/
def check_2e2b94654fd9_7 : Rule := ⟨"市、县（区）人民政府及其有关部门、新闻媒体", .strengthen, "加强", "海绵城市建设宣传"⟩
theorem rule_2e2b94654fd9_7 (e : Evidence) :
    review check_2e2b94654fd9_7 e = .met ↔ fulfilled check_2e2b94654fd9_7 e :=
  met_iff check_2e2b94654fd9_7 e
example : tests check_2e2b94654fd9_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第二十七条（节选）　市、县（区）人民政府应当加大海绵城市建设资金投入，
加强工作力度核对
-/
def check_2e2b94654fd9_27 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "海绵城市建设资金投入"⟩
theorem rule_2e2b94654fd9_27 (e : Evidence) :
    review check_2e2b94654fd9_27 e = .met ↔ fulfilled check_2e2b94654fd9_27 e :=
  met_iff check_2e2b94654fd9_27 e
example : tests check_2e2b94654fd9_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第四条（节选）　市、县（区）人民政府应当加强对电子商务产业发展工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_6b46de890ed9_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对电子商务产业发展工作的组织领导和统筹协调"⟩
theorem rule_6b46de890ed9_4 (e : Evidence) :
    review check_6b46de890ed9_4 e = .met ↔ fulfilled check_6b46de890ed9_4 e :=
  met_iff check_6b46de890ed9_4 e
example : tests check_6b46de890ed9_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第四十一条（节选）　市、县（区）人民政府及其有关部门应当推动电子商务信用体系建设，
推动职责核对
-/
def check_6b46de890ed9_41 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推动", "电子商务信用体系建设"⟩
theorem rule_6b46de890ed9_41 (e : Evidence) :
    review check_6b46de890ed9_41 e = .met ↔ fulfilled check_6b46de890ed9_41 e :=
  met_iff check_6b46de890ed9_41 e
example : tests check_6b46de890ed9_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十四条（节选）　编制本市地方失信惩戒措施补充清单，应当征求各县（区）、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见。
征求职责核对
-/
def check_5079ded6f420_34 : Rule := ⟨"编制本市地方失信惩戒措施补充清单，", .procedure, "征求", "各县（区）、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见"⟩
theorem rule_5079ded6f420_34 (e : Evidence) :
    review check_5079ded6f420_34 e = .met ↔ fulfilled check_5079ded6f420_34 e :=
  met_iff check_5079ded6f420_34 e
example : tests check_5079ded6f420_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第八条（节选）　住房和城乡建设部门、相关行业主管部门和维护管理责任主体应当加强窨井盖安全和应急防灾知识宣传教育，
加强工作力度核对
-/
def check_80136d626bf8_8 : Rule := ⟨"住房和城乡建设部门、相关行业主管部门和维护管理责任主体", .strengthen, "加强", "窨井盖安全和应急防灾知识宣传教育"⟩
theorem rule_80136d626bf8_8 (e : Evidence) :
    review check_80136d626bf8_8 e = .met ↔ fulfilled check_80136d626bf8_8 e :=
  met_iff check_80136d626bf8_8 e
example : tests check_80136d626bf8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
