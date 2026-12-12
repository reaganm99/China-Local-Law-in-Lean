import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十条（节选）　市人民政府应当促进人才执业便利化和跨境交流合作。
促进职责核对
-/
def check_cc1e4a14e134_30 : Rule := ⟨"市人民政府", .promotion, "促进", "人才执业便利化和跨境交流合作"⟩
theorem rule_cc1e4a14e134_30 (e : Evidence) :
    review check_cc1e4a14e134_30 e = .met ↔ fulfilled check_cc1e4a14e134_30 e :=
  met_iff check_cc1e4a14e134_30 e
example : tests check_cc1e4a14e134_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十八条（节选）　市、镇人民政府、街道办事处应当支持引进人力资源服务机构，
支持职责核对
-/
def check_cc1e4a14e134_48 : Rule := ⟨"市、镇人民政府、街道办事处", .assistance, "支持", "引进人力资源服务机构"⟩
theorem rule_cc1e4a14e134_48 (e : Evidence) :
    review check_cc1e4a14e134_48 e = .met ↔ fulfilled check_cc1e4a14e134_48 e :=
  met_iff check_cc1e4a14e134_48 e
example : tests check_cc1e4a14e134_48 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第五十一条（节选）　市、镇人民政府、街道办事处应当加强高层次人才教育引导，
加强工作力度核对
-/
def check_cc1e4a14e134_51 : Rule := ⟨"市、镇人民政府、街道办事处", .strengthen, "加强", "高层次人才教育引导"⟩
theorem rule_cc1e4a14e134_51 (e : Evidence) :
    review check_cc1e4a14e134_51 e = .met ↔ fulfilled check_cc1e4a14e134_51 e :=
  met_iff check_cc1e4a14e134_51 e
example : tests check_cc1e4a14e134_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十八条（节选）　市人民政府应当支持完善市场主体融资综合服务平台，
支持职责核对
-/
def check_29b4573f3cc0_38 : Rule := ⟨"市人民政府", .assistance, "支持", "完善市场主体融资综合服务平台"⟩
theorem rule_29b4573f3cc0_38 (e : Evidence) :
    review check_29b4573f3cc0_38 e = .met ↔ fulfilled check_29b4573f3cc0_38 e :=
  met_iff check_29b4573f3cc0_38 e
example : tests check_29b4573f3cc0_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第二十七条（节选）　物业服务企业应当协助做好物业服务区域内供水设施的安全工作，
协助职责核对
-/
def check_16538e860a12_27 : Rule := ⟨"物业服务企业", .assistance, "协助", "做好物业服务区域内供水设施的安全工作"⟩
theorem rule_16538e860a12_27 (e : Evidence) :
    review check_16538e860a12_27 e = .met ↔ fulfilled check_16538e860a12_27 e :=
  met_iff check_16538e860a12_27 e
example : tests check_16538e860a12_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十八条（节选）　城市建设应当加强计划用水与定额管理，
加强工作力度核对
-/
def check_16538e860a12_38 : Rule := ⟨"城市建设", .strengthen, "加强", "计划用水与定额管理"⟩
theorem rule_16538e860a12_38 (e : Evidence) :
    review check_16538e860a12_38 e = .met ↔ fulfilled check_16538e860a12_38 e :=
  met_iff check_16538e860a12_38 e
example : tests check_16538e860a12_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构应当会同法制工作机构分别对立法建议项目进行初步审查，
会同职责核对
-/
def check_b88b5d80b6ad_9 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作机构", .coordination, "会同", "法制工作机构分别对立法建议项目进行初步审查"⟩
theorem rule_b88b5d80b6ad_9 (e : Evidence) :
    review check_b88b5d80b6ad_9 e = .met ↔ fulfilled check_b88b5d80b6ad_9 e :=
  met_iff check_b88b5d80b6ad_9 e
example : tests check_b88b5d80b6ad_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_b88b5d80b6ad_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_b88b5d80b6ad_24 (e : Evidence) :
    review check_b88b5d80b6ad_24 e = .met ↔ fulfilled check_b88b5d80b6ad_24 e :=
  met_iff check_b88b5d80b6ad_24 e
example : tests check_b88b5d80b6ad_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十五条（节选）　市人民代表大会常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_b88b5d80b6ad_45 : Rule := ⟨"市人民代表大会常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_b88b5d80b6ad_45 (e : Evidence) :
    review check_b88b5d80b6ad_45 e = .met ↔ fulfilled check_b88b5d80b6ad_45 e :=
  met_iff check_b88b5d80b6ad_45 e
example : tests check_b88b5d80b6ad_45 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十六条（节选）　饮用水厂应当加强环境污染应急工程建设，
加强工作力度核对
-/
def check_a0789d8a85d8_26 : Rule := ⟨"饮用水厂", .strengthen, "加强", "环境污染应急工程建设"⟩
theorem rule_a0789d8a85d8_26 (e : Evidence) :
    review check_a0789d8a85d8_26 e = .met ↔ fulfilled check_a0789d8a85d8_26 e :=
  met_iff check_a0789d8a85d8_26 e
example : tests check_a0789d8a85d8_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
