import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第八条（节选）　市、东海县人民政府及其有关部门应当推动搭建水晶产业展示、交流、交易、合作平台，
推动职责核对
-/
def check_8bf48785989b_8 : Rule := ⟨"市、东海县人民政府及其有关部门", .promotion, "推动", "搭建水晶产业展示、交流、交易、合作平台"⟩
theorem rule_8bf48785989b_8 (e : Evidence) :
    review check_8bf48785989b_8 e = .met ↔ fulfilled check_8bf48785989b_8 e :=
  met_iff check_8bf48785989b_8 e
example : tests check_8bf48785989b_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十六条（节选）　市、东海县人民政府及其有关部门应当支持水晶生产经营者电子商务发展，
支持职责核对
-/
def check_8bf48785989b_16 : Rule := ⟨"市、东海县人民政府及其有关部门", .assistance, "支持", "水晶生产经营者电子商务发展"⟩
theorem rule_8bf48785989b_16 (e : Evidence) :
    review check_8bf48785989b_16 e = .met ↔ fulfilled check_8bf48785989b_16 e :=
  met_iff check_8bf48785989b_16 e
example : tests check_8bf48785989b_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十一条（节选）　市、东海县工业和信息化、科技、数据等部门应当推动东海水晶产业智能化改造和数字化转型，
推动职责核对
-/
def check_8bf48785989b_31 : Rule := ⟨"市、东海县工业和信息化、科技、数据等部门", .promotion, "推动", "东海水晶产业智能化改造和数字化转型"⟩
theorem rule_8bf48785989b_31 (e : Evidence) :
    review check_8bf48785989b_31 e = .met ↔ fulfilled check_8bf48785989b_31 e :=
  met_iff check_8bf48785989b_31 e
example : tests check_8bf48785989b_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十六条（节选）　东海县人民政府及其有关部门对符合工艺美术专业资格条件的水晶雕刻人才，应当组织申报专业技术职称。
组织职责核对
-/
def check_8bf48785989b_46 : Rule := ⟨"东海县人民政府及其有关部门对符合工艺美术专业资格条件的水晶雕刻人才，", .coordination, "组织", "申报专业技术职称"⟩
theorem rule_8bf48785989b_46 (e : Evidence) :
    review check_8bf48785989b_46 e = .met ↔ fulfilled check_8bf48785989b_46 e :=
  met_iff check_8bf48785989b_46 e
example : tests check_8bf48785989b_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十九条（节选）　对情况较为复杂、需要两个以上部门共同研究解决的疑难事项，有关部门应当加强沟通协调，
加强工作力度核对
-/
def check_ee3cb8939a94_29 : Rule := ⟨"对情况较为复杂、需要两个以上部门共同研究解决的疑难事项，有关部门", .strengthen, "加强", "沟通协调"⟩
theorem rule_ee3cb8939a94_29 (e : Evidence) :
    review check_ee3cb8939a94_29 e = .met ↔ fulfilled check_ee3cb8939a94_29 e :=
  met_iff check_ee3cb8939a94_29 e
example : tests check_ee3cb8939a94_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第三十九条（节选）　负有社会信用管理职责的部门、法律法规授权的具有管理公共事务职能的组织，应当加强本行业、本领域信用管理。
加强工作力度核对
-/
def check_ee3cb8939a94_39 : Rule := ⟨"负有社会信用管理职责的部门、法律法规授权的具有管理公共事务职能的组织，", .strengthen, "加强", "本行业、本领域信用管理"⟩
theorem rule_ee3cb8939a94_39 (e : Evidence) :
    review check_ee3cb8939a94_39 e = .met ↔ fulfilled check_ee3cb8939a94_39 e :=
  met_iff check_ee3cb8939a94_39 e
example : tests check_ee3cb8939a94_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十八条（节选）　市、县（区）人民政府和有关部门、新闻媒体应当加强对优化营商环境法律法规、政策措施和成果的宣传解读，
加强工作力度核对
-/
def check_ee3cb8939a94_48 : Rule := ⟨"市、县（区）人民政府和有关部门、新闻媒体", .strengthen, "加强", "对优化营商环境法律法规、政策措施和成果的宣传解读"⟩
theorem rule_ee3cb8939a94_48 (e : Evidence) :
    review check_ee3cb8939a94_48 e = .met ↔ fulfilled check_ee3cb8939a94_48 e :=
  met_iff check_ee3cb8939a94_48 e
example : tests check_ee3cb8939a94_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第三十九条（节选）　市、县（区）人民政府应当支持有条件的村将经营收入、土地流转等集体经济收益，
支持职责核对
-/
def check_fa42ff21b7f9_39 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "有条件的村将经营收入、土地流转等集体经济收益"⟩
theorem rule_fa42ff21b7f9_39 (e : Evidence) :
    review check_fa42ff21b7f9_39 e = .met ↔ fulfilled check_fa42ff21b7f9_39 e :=
  met_iff check_fa42ff21b7f9_39 e
example : tests check_fa42ff21b7f9_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十五条（节选）　市、县（区）人民政府应当推进长期护理保险制度，
推进职责核对
-/
def check_fa42ff21b7f9_45 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "长期护理保险制度"⟩
theorem rule_fa42ff21b7f9_45 (e : Evidence) :
    review check_fa42ff21b7f9_45 e = .met ↔ fulfilled check_fa42ff21b7f9_45 e :=
  met_iff check_fa42ff21b7f9_45 e
example : tests check_fa42ff21b7f9_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十八条（节选）　市、县（区）人民政府应当加大对养老服务的财政投入，
加强工作力度核对
-/
def check_fa42ff21b7f9_48 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "对养老服务的财政投入"⟩
theorem rule_fa42ff21b7f9_48 (e : Evidence) :
    review check_fa42ff21b7f9_48 e = .met ↔ fulfilled check_fa42ff21b7f9_48 e :=
  met_iff check_fa42ff21b7f9_48 e
example : tests check_fa42ff21b7f9_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_f3d48d5c2350_30 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_f3d48d5c2350_30 (e : Evidence) :
    review check_f3d48d5c2350_30 e = .met ↔ fulfilled check_f3d48d5c2350_30 e :=
  met_iff check_f3d48d5c2350_30 e
example : tests check_f3d48d5c2350_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f3d48d5c2350_31 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f3d48d5c2350_31 (e : Evidence) :
    review check_f3d48d5c2350_31 e = .met ↔ fulfilled check_f3d48d5c2350_31 e :=
  met_iff check_f3d48d5c2350_31 e
example : tests check_f3d48d5c2350_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f3d48d5c2350_46 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f3d48d5c2350_46 (e : Evidence) :
    review check_f3d48d5c2350_46 e = .met ↔ fulfilled check_f3d48d5c2350_46 e :=
  met_iff check_f3d48d5c2350_46 e
example : tests check_f3d48d5c2350_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十七条（节选）　市、县（区）人民政府应当推进城乡文明建设，
推进职责核对
-/
def check_f27d0c44ca15_17 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "城乡文明建设"⟩
theorem rule_f27d0c44ca15_17 (e : Evidence) :
    review check_f27d0c44ca15_17 e = .met ↔ fulfilled check_f27d0c44ca15_17 e :=
  met_iff check_f27d0c44ca15_17 e
example : tests check_f27d0c44ca15_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十七条（节选）　教育部门和教育机构应当推进文明校园建设，
推进职责核对
-/
def check_f27d0c44ca15_27 : Rule := ⟨"教育部门和教育机构", .promotion, "推进", "文明校园建设"⟩
theorem rule_f27d0c44ca15_27 (e : Evidence) :
    review check_f27d0c44ca15_27 e = .met ↔ fulfilled check_f27d0c44ca15_27 e :=
  met_iff check_f27d0c44ca15_27 e
example : tests check_f27d0c44ca15_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第九条（节选）　市、县（区）人民政府编制国土空间规划，应当统筹兼顾相关旅游项目、基础设施的空间布局和建设用地需求。
统筹职责核对
-/
def check_1f5b34e1be37_9 : Rule := ⟨"市、县（区）人民政府编制国土空间规划，", .coordination, "统筹", "兼顾相关旅游项目、基础设施的空间布局和建设用地需求"⟩
theorem rule_1f5b34e1be37_9 (e : Evidence) :
    review check_1f5b34e1be37_9 e = .met ↔ fulfilled check_1f5b34e1be37_9 e :=
  met_iff check_1f5b34e1be37_9 e
example : tests check_1f5b34e1be37_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十四条（节选）　鼓励和支持河湖管理保护科学研究和技术创新，市人民政府及其有关部门应当组织开展关于河长制的科学研究，
组织开展职责核对
-/
def check_57a5cf561ff8_34 : Rule := ⟨"鼓励和支持河湖管理保护科学研究和技术创新，市人民政府及其有关部门", .combined, "组织开展", "关于河长制的科学研究"⟩
theorem rule_57a5cf561ff8_34 (e : Evidence) :
    review check_57a5cf561ff8_34 e = .met ↔ fulfilled check_57a5cf561ff8_34 e :=
  met_iff check_57a5cf561ff8_34 e
example : tests check_57a5cf561ff8_34 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十四条（节选）　海洋牧场投资经营主体应当配合海洋与渔业行政主管部门进入其开发经营的海洋牧场从事生态环境质量监测工作。
配合职责核对
-/
def check_a6b684cc7f61_24 : Rule := ⟨"海洋牧场投资经营主体", .assistance, "配合", "海洋与渔业行政主管部门进入其开发经营的海洋牧场从事生态环境质量监测工作"⟩
theorem rule_a6b684cc7f61_24 (e : Evidence) :
    review check_a6b684cc7f61_24 e = .met ↔ fulfilled check_a6b684cc7f61_24 e :=
  met_iff check_a6b684cc7f61_24 e
example : tests check_a6b684cc7f61_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十五条（节选）　住房和城乡建设、特种设备安全监督管理部门应当加强经济适用房、公租房和廉租房等保障性住房电梯的安全管理工作，
加强工作力度核对
-/
def check_27f5de6fba15_15 : Rule := ⟨"住房和城乡建设、特种设备安全监督管理部门", .strengthen, "加强", "经济适用房、公租房和廉租房等保障性住房电梯的安全管理工作"⟩
theorem rule_27f5de6fba15_15 (e : Evidence) :
    review check_27f5de6fba15_15 e = .met ↔ fulfilled check_27f5de6fba15_15 e :=
  met_iff check_27f5de6fba15_15 e
example : tests check_27f5de6fba15_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十条（节选）　突发灾害、事故、事件可能影响水质的，有关部门在影响期内应当加大监测频次，
加强工作力度核对
-/
def check_52b7c05a78a8_30 : Rule := ⟨"突发灾害、事故、事件可能影响水质的，有关部门在影响期内", .strengthen, "加大", "监测频次"⟩
theorem rule_52b7c05a78a8_30 (e : Evidence) :
    review check_52b7c05a78a8_30 e = .met ↔ fulfilled check_52b7c05a78a8_30 e :=
  met_iff check_52b7c05a78a8_30 e
example : tests check_52b7c05a78a8_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
