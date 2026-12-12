import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十条（节选）　各级人民政府和有关部门以及新闻媒体应当加强有关优化营商环境的法律、法规、规章和政策措施的宣传，
加强工作力度核对
-/
def check_51c0390a6eaf_10 : Rule := ⟨"各级人民政府和有关部门以及新闻媒体", .strengthen, "加强", "有关优化营商环境的法律、法规、规章和政策措施的宣传"⟩
theorem rule_51c0390a6eaf_10 (e : Evidence) :
    review check_51c0390a6eaf_10 e = .met ↔ fulfilled check_51c0390a6eaf_10 e :=
  met_iff check_51c0390a6eaf_10 e
example : tests check_51c0390a6eaf_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十五条（节选）　市、县（市、区）人民政府应当推进市场主体年度报告涉及社保、市场监管、税务、海关等事项的多报合一制度。
推进职责核对
-/
def check_51c0390a6eaf_15 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "市场主体年度报告涉及社保、市场监管、税务、海关等事项的多报合一制度"⟩
theorem rule_51c0390a6eaf_15 (e : Evidence) :
    review check_51c0390a6eaf_15 e = .met ↔ fulfilled check_51c0390a6eaf_15 e :=
  met_iff check_51c0390a6eaf_15 e
example : tests check_51c0390a6eaf_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、记者、行业协会商会负责人、群众代表等担任监督员，
邀请职责核对
-/
def check_51c0390a6eaf_49 : Rule := ⟨"市、县（市、区）人民政府", .procedure, "邀请", "人大代表、政协委员、民主党派成员、专家学者、企业家代表、记者、行业协会商会负责人、群众代表等担任监督员"⟩
theorem rule_51c0390a6eaf_49 (e : Evidence) :
    review check_51c0390a6eaf_49 e = .met ↔ fulfilled check_51c0390a6eaf_49 e :=
  met_iff check_51c0390a6eaf_49 e
example : tests check_51c0390a6eaf_49 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十三条（节选）　农村人居环境基础设施应当统筹规划、合理布局、规范建设，
统筹职责核对
-/
def check_83908b107ac3_13 : Rule := ⟨"农村人居环境基础设施", .coordination, "统筹", "规划、合理布局、规范建设"⟩
theorem rule_83908b107ac3_13 (e : Evidence) :
    review check_83908b107ac3_13 e = .met ↔ fulfilled check_83908b107ac3_13 e :=
  met_iff check_83908b107ac3_13 e
example : tests check_83908b107ac3_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十六条（节选）　县（市、区）人民政府应当推进农村生活垃圾源头分类减量，
推进职责核对
-/
def check_83908b107ac3_16 : Rule := ⟨"县（市、区）人民政府", .promotion, "推进", "农村生活垃圾源头分类减量"⟩
theorem rule_83908b107ac3_16 (e : Evidence) :
    review check_83908b107ac3_16 e = .met ↔ fulfilled check_83908b107ac3_16 e :=
  met_iff check_83908b107ac3_16 e
example : tests check_83908b107ac3_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当统筹推进农村生活污水治理工作，
统筹推进职责核对
-/
def check_83908b107ac3_22 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "农村生活污水治理工作"⟩
theorem rule_83908b107ac3_22 (e : Evidence) :
    review check_83908b107ac3_22 e = .met ↔ fulfilled check_83908b107ac3_22 e :=
  met_iff check_83908b107ac3_22 e
example : tests check_83908b107ac3_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十三条（节选）　县（市、区）人民政府应当推进农村厕所粪污治理与农村生活污水治理有机衔接，
推进职责核对
-/
def check_83908b107ac3_33 : Rule := ⟨"县（市、区）人民政府", .promotion, "推进", "农村厕所粪污治理与农村生活污水治理有机衔接"⟩
theorem rule_83908b107ac3_33 (e : Evidence) :
    review check_83908b107ac3_33 e = .met ↔ fulfilled check_83908b107ac3_33 e :=
  met_iff check_83908b107ac3_33 e
example : tests check_83908b107ac3_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0d01e7fd8e81_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0d01e7fd8e81_14 (e : Evidence) :
    review check_0d01e7fd8e81_14 e = .met ↔ fulfilled check_0d01e7fd8e81_14 e :=
  met_iff check_0d01e7fd8e81_14 e
example : tests check_0d01e7fd8e81_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第二十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0d01e7fd8e81_28 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0d01e7fd8e81_28 (e : Evidence) :
    review check_0d01e7fd8e81_28 e = .met ↔ fulfilled check_0d01e7fd8e81_28 e :=
  met_iff check_0d01e7fd8e81_28 e
example : tests check_0d01e7fd8e81_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第七条（节选）　机关、学校及其他企事业单位、社区、新闻媒体等应当加强城市绿化宣传教育，
加强工作力度核对
-/
def check_ff61b9dc1ac9_7 : Rule := ⟨"机关、学校及其他企事业单位、社区、新闻媒体等", .strengthen, "加强", "城市绿化宣传教育"⟩
theorem rule_ff61b9dc1ac9_7 (e : Evidence) :
    review check_ff61b9dc1ac9_7 e = .met ↔ fulfilled check_ff61b9dc1ac9_7 e :=
  met_iff check_ff61b9dc1ac9_7 e
example : tests check_ff61b9dc1ac9_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹推进大运河岸线集约利用，
统筹推进职责核对
-/
def check_461c8651c8b6_21 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "大运河岸线集约利用"⟩
theorem rule_461c8651c8b6_21 (e : Evidence) :
    review check_461c8651c8b6_21 e = .met ↔ fulfilled check_461c8651c8b6_21 e :=
  met_iff check_461c8651c8b6_21 e
example : tests check_461c8651c8b6_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当推动港口岸线的统筹利用，
推动职责核对
-/
def check_461c8651c8b6_24 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "港口岸线的统筹利用"⟩
theorem rule_461c8651c8b6_24 (e : Evidence) :
    review check_461c8651c8b6_24 e = .met ↔ fulfilled check_461c8651c8b6_24 e :=
  met_iff check_461c8651c8b6_24 e
example : tests check_461c8651c8b6_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十六条（节选）　建设可能影响港口岸线使用功能的项目，有关部门在办理相关手续前应当征求市交通运输主管部门意见。
征求职责核对
-/
def check_461c8651c8b6_26 : Rule := ⟨"建设可能影响港口岸线使用功能的项目，有关部门在办理相关手续前", .procedure, "征求", "市交通运输主管部门意见"⟩
theorem rule_461c8651c8b6_26 (e : Evidence) :
    review check_461c8651c8b6_26 e = .met ↔ fulfilled check_461c8651c8b6_26 e :=
  met_iff check_461c8651c8b6_26 e
example : tests check_461c8651c8b6_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十一条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当指导保护责任人履行保护责任，
指导职责核对
-/
def check_1f90e138c4ab_11 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", .assistance, "指导", "保护责任人履行保护责任"⟩
theorem rule_1f90e138c4ab_11 (e : Evidence) :
    review check_1f90e138c4ab_11 e = .met ↔ fulfilled check_1f90e138c4ab_11 e :=
  met_iff check_1f90e138c4ab_11 e
example : tests check_1f90e138c4ab_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十七条（节选）　电信运营商应当推进业务融合和互联互通，
推进职责核对
-/
def check_9749cb09df81_17 : Rule := ⟨"电信运营商", .promotion, "推进", "业务融合和互联互通"⟩
theorem rule_9749cb09df81_17 (e : Evidence) :
    review check_9749cb09df81_17 e = .met ↔ fulfilled check_9749cb09df81_17 e :=
  met_iff check_9749cb09df81_17 e
example : tests check_9749cb09df81_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当支持软件人才培训、软件测试、软件服务外包等业务的发展，
支持职责核对
-/
def check_9749cb09df81_53 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "软件人才培训、软件测试、软件服务外包等业务的发展"⟩
theorem rule_9749cb09df81_53 (e : Evidence) :
    review check_9749cb09df81_53 e = .met ↔ fulfilled check_9749cb09df81_53 e :=
  met_iff check_9749cb09df81_53 e
example : tests check_9749cb09df81_53 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当推动信息化与工业、农业、服务业等产业的深度融合，
推动职责核对
-/
def check_9749cb09df81_55 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "信息化与工业、农业、服务业等产业的深度融合"⟩
theorem rule_9749cb09df81_55 (e : Evidence) :
    review check_9749cb09df81_55 e = .met ↔ fulfilled check_9749cb09df81_55 e :=
  met_iff check_9749cb09df81_55 e
example : tests check_9749cb09df81_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十二条（节选）　饮用水水源保护坚持属地管理原则，县（市、区）人民政府应当强化饮用水水源的安全保护，
加强工作力度核对
-/
def check_037a28b8c8f0_32 : Rule := ⟨"饮用水水源保护坚持属地管理原则，县（市、区）人民政府", .strengthen, "强化", "饮用水水源的安全保护"⟩
theorem rule_037a28b8c8f0_32 (e : Evidence) :
    review check_037a28b8c8f0_32 e = .met ↔ fulfilled check_037a28b8c8f0_32 e :=
  met_iff check_037a28b8c8f0_32 e
example : tests check_037a28b8c8f0_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第五条（节选）　市、沿河县（市、区）人民政府，应当加强泗河保护管理的宣传教育，
加强工作力度核对
-/
def check_e4bb4907277a_5 : Rule := ⟨"市、沿河县（市、区）人民政府，", .strengthen, "加强", "泗河保护管理的宣传教育"⟩
theorem rule_e4bb4907277a_5 (e : Evidence) :
    review check_e4bb4907277a_5 e = .met ↔ fulfilled check_e4bb4907277a_5 e :=
  met_iff check_e4bb4907277a_5 e
example : tests check_e4bb4907277a_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十一条（节选）　县（市、区）物业主管部门和街道办事处、乡镇人民政府应当加强对物业服务档案管理工作的监督。
加强工作力度核对
-/
def check_c8b7975faa86_41 : Rule := ⟨"县（市、区）物业主管部门和街道办事处、乡镇人民政府", .strengthen, "加强", "对物业服务档案管理工作的监督"⟩
theorem rule_c8b7975faa86_41 (e : Evidence) :
    review check_c8b7975faa86_41 e = .met ↔ fulfilled check_c8b7975faa86_41 e :=
  met_iff check_c8b7975faa86_41 e
example : tests check_c8b7975faa86_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第八条（节选）　市、县（市、区）人民政府应当统筹利用地表水、地下水、黄河水、南水北调水和非常规水，
统筹职责核对
-/
def check_3cd031aac6db_8 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "利用地表水、地下水、黄河水、南水北调水和非常规水"⟩
theorem rule_3cd031aac6db_8 (e : Evidence) :
    review check_3cd031aac6db_8 e = .met ↔ fulfilled check_3cd031aac6db_8 e :=
  met_iff check_3cd031aac6db_8 e
example : tests check_3cd031aac6db_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十条（节选）　市、县（市、区）人民政府应当统筹南四湖防汛和水资源利用，
统筹职责核对
-/
def check_3cd031aac6db_10 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "南四湖防汛和水资源利用"⟩
theorem rule_3cd031aac6db_10 (e : Evidence) :
    review check_3cd031aac6db_10 e = .met ↔ fulfilled check_3cd031aac6db_10 e :=
  met_iff check_3cd031aac6db_10 e
example : tests check_3cd031aac6db_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十六条（节选）　矿山和建筑施工企业应当推进疏干排水的综合利用，
推进职责核对
-/
def check_3cd031aac6db_16 : Rule := ⟨"矿山和建筑施工企业", .promotion, "推进", "疏干排水的综合利用"⟩
theorem rule_3cd031aac6db_16 (e : Evidence) :
    review check_3cd031aac6db_16 e = .met ↔ fulfilled check_3cd031aac6db_16 e :=
  met_iff check_3cd031aac6db_16 e
example : tests check_3cd031aac6db_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
