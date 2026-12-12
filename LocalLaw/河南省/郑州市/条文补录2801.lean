import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第九条（节选）　编制保护规划、实施有关建设项目等重大事项，应当征求专家意见。
征求职责核对
-/
def check_999762774db8_9 : Rule := ⟨"编制保护规划、实施有关建设项目等重大事项，", .procedure, "征求", "专家意见"⟩
theorem rule_999762774db8_9 (e : Evidence) :
    review check_999762774db8_9 e = .met ↔ fulfilled check_999762774db8_9 e :=
  met_iff check_999762774db8_9 e
example : tests check_999762774db8_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c00845561029_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c00845561029_23 (e : Evidence) :
    review check_c00845561029_23 e = .met ↔ fulfilled check_c00845561029_23 e :=
  met_iff check_c00845561029_23 e
example : tests check_c00845561029_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c00845561029_36 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c00845561029_36 (e : Evidence) :
    review check_c00845561029_36 e = .met ↔ fulfilled check_c00845561029_36 e :=
  met_iff check_c00845561029_36 e
example : tests check_c00845561029_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十四条（节选）　市、县（市）、上街区城乡规划主管部门应当组织有关部门和单位依据城市、镇总体规划编制专项规划，
组织职责核对
-/
def check_61601bbe5521_14 : Rule := ⟨"市、县（市）、上街区城乡规划主管部门", .coordination, "组织", "有关部门和单位依据城市、镇总体规划编制专项规划"⟩
theorem rule_61601bbe5521_14 (e : Evidence) :
    review check_61601bbe5521_14 e = .met ↔ fulfilled check_61601bbe5521_14 e :=
  met_iff check_61601bbe5521_14 e
example : tests check_61601bbe5521_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第五条（节选）　市、县（市）、上街区人民政府应当组织有关部门制定城市供水应急预案，
组织职责核对
-/
def check_9ce0e58db64b_5 : Rule := ⟨"市、县（市）、上街区人民政府", .coordination, "组织", "有关部门制定城市供水应急预案"⟩
theorem rule_9ce0e58db64b_5 (e : Evidence) :
    review check_9ce0e58db64b_5 e = .met ↔ fulfilled check_9ce0e58db64b_5 e :=
  met_iff check_9ce0e58db64b_5 e
example : tests check_9ce0e58db64b_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三十一条（节选）　制定、调整城市公共汽车客运票价，应当统筹考虑社会承受能力、企业运营成本、鼓励公交出行等因素，
统筹职责核对
-/
def check_30f08d120002_31 : Rule := ⟨"制定、调整城市公共汽车客运票价，", .coordination, "统筹", "考虑社会承受能力、企业运营成本、鼓励公交出行等因素"⟩
theorem rule_30f08d120002_31 (e : Evidence) :
    review check_30f08d120002_31 e = .met ↔ fulfilled check_30f08d120002_31 e :=
  met_iff check_30f08d120002_31 e
example : tests check_30f08d120002_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第六条（节选）　机关、企业事业单位、社会团体、学校、社区及其他组织，应当引导本单位人员、在校学生、居民等履行绿化义务，
引导职责核对
-/
def check_69f5f8104f3f_6 : Rule := ⟨"机关、企业事业单位、社会团体、学校、社区及其他组织，", .promotion, "引导", "本单位人员、在校学生、居民等履行绿化义务"⟩
theorem rule_69f5f8104f3f_6 (e : Evidence) :
    review check_69f5f8104f3f_6 e = .met ↔ fulfilled check_69f5f8104f3f_6 e :=
  met_iff check_69f5f8104f3f_6 e
example : tests check_69f5f8104f3f_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十九条（节选）　在公园绿地周边规定区域内新建建筑物、构筑物，市、县（市）、上街区城乡规划行政主管部门在依法办理有关规划许可手续前，应当征求城市园林绿化行政主管部门的意见。
征求职责核对
-/
def check_69f5f8104f3f_29 : Rule := ⟨"在公园绿地周边规定区域内新建建筑物、构筑物，市、县（市）、上街区城乡规划行政主管部门在依法办理有关规划许可手续前，", .procedure, "征求", "城市园林绿化行政主管部门的意见"⟩
theorem rule_69f5f8104f3f_29 (e : Evidence) :
    review check_69f5f8104f3f_29 e = .met ↔ fulfilled check_69f5f8104f3f_29 e :=
  met_iff check_69f5f8104f3f_29 e
example : tests check_69f5f8104f3f_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十四条（节选）　市、县（市）、区人民政府研究制定本地区国民经济和社会发展计划，市人民政府研究起草法规、规章和政策涉及职工利益的重大问题，应当听取同级工会意见。
听取职责核对
-/
def check_f4fa7755f77a_24 : Rule := ⟨"市、县（市）、区人民政府研究制定本地区国民经济和社会发展计划，市人民政府研究起草法规、规章和政策涉及职工利益的重大问题，", .procedure, "听取", "同级工会意见"⟩
theorem rule_f4fa7755f77a_24 (e : Evidence) :
    review check_f4fa7755f77a_24 e = .met ↔ fulfilled check_f4fa7755f77a_24 e :=
  met_iff check_f4fa7755f77a_24 e
example : tests check_f4fa7755f77a_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十一条（节选）　实行公司制的企业研究决定有关生产经营的重大问题，制定重要的规章制度时，应当听取工会和职工的意见和建议；
听取职责核对
-/
def check_f4fa7755f77a_31 : Rule := ⟨"实行公司制的企业研究决定有关生产经营的重大问题，制定重要的规章制度时，", .procedure, "听取", "工会和职工的意见和建议"⟩
theorem rule_f4fa7755f77a_31 (e : Evidence) :
    review check_f4fa7755f77a_31 e = .met ↔ fulfilled check_f4fa7755f77a_31 e :=
  met_iff check_f4fa7755f77a_31 e
example : tests check_f4fa7755f77a_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十二条（节选）　沿河单位和居民应当协助有关部门维护好城市防洪设施。
协助职责核对
-/
def check_dacd27a390c5_42 : Rule := ⟨"沿河单位和居民", .assistance, "协助", "有关部门维护好城市防洪设施"⟩
theorem rule_dacd27a390c5_42 (e : Evidence) :
    review check_dacd27a390c5_42 e = .met ↔ fulfilled check_dacd27a390c5_42 e :=
  met_iff check_dacd27a390c5_42 e
example : tests check_dacd27a390c5_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十条（节选）　报刊杂志、广播电视、网络平台等大众传播媒介应当加强正面引导，
加强工作力度核对
-/
def check_e743afd45c70_10 : Rule := ⟨"报刊杂志、广播电视、网络平台等大众传播媒介", .strengthen, "加强", "正面引导"⟩
theorem rule_e743afd45c70_10 (e : Evidence) :
    review check_e743afd45c70_10 e = .met ↔ fulfilled check_e743afd45c70_10 e :=
  met_iff check_e743afd45c70_10 e
example : tests check_e743afd45c70_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十五条（节选）　市林业行政部门应当会同其他湿地保护管理部门定期对湿地资源监测数据进行评估。
会同职责核对
-/
def check_2f7b9219ebfa_35 : Rule := ⟨"市林业行政部门", .coordination, "会同", "其他湿地保护管理部门定期对湿地资源监测数据进行评估"⟩
theorem rule_2f7b9219ebfa_35 (e : Evidence) :
    review check_2f7b9219ebfa_35 e = .met ↔ fulfilled check_2f7b9219ebfa_35 e :=
  met_iff check_2f7b9219ebfa_35 e
example : tests check_2f7b9219ebfa_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第六条（节选）　各级人民政府的有关部门应当协助矿产资源主管部门对勘查、开采矿产资源和经营、加工矿产品进行监督管理。
协助职责核对
-/
def check_6360480652f7_6 : Rule := ⟨"各级人民政府的有关部门", .assistance, "协助", "矿产资源主管部门对勘查、开采矿产资源和经营、加工矿产品进行监督管理"⟩
theorem rule_6360480652f7_6 (e : Evidence) :
    review check_6360480652f7_6 e = .met ↔ fulfilled check_6360480652f7_6 e :=
  met_iff check_6360480652f7_6 e
example : tests check_6360480652f7_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十一条（节选）　科学技术投入资金的投入部门或单位对投入资金的使用情况应当加强监督、检查，
加强工作力度核对
-/
def check_f1bcee1d83e9_31 : Rule := ⟨"科学技术投入资金的投入部门或单位对投入资金的使用情况", .strengthen, "加强", "监督、检查"⟩
theorem rule_f1bcee1d83e9_31 (e : Evidence) :
    review check_f1bcee1d83e9_31 e = .met ↔ fulfilled check_f1bcee1d83e9_31 e :=
  met_iff check_f1bcee1d83e9_31 e
example : tests check_f1bcee1d83e9_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第八条（节选）　市、贾鲁河流域县级人民政府及有关部门和新闻媒体应当加强贾鲁河保护的宣传教育，
加强工作力度核对
-/
def check_630ed554cab9_8 : Rule := ⟨"市、贾鲁河流域县级人民政府及有关部门和新闻媒体", .strengthen, "加强", "贾鲁河保护的宣传教育"⟩
theorem rule_630ed554cab9_8 (e : Evidence) :
    review check_630ed554cab9_8 e = .met ↔ fulfilled check_630ed554cab9_8 e :=
  met_iff check_630ed554cab9_8 e
example : tests check_630ed554cab9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十一条（节选）　贾鲁河干流区域的规划建设应当加强源头生态保护，
加强工作力度核对
-/
def check_630ed554cab9_21 : Rule := ⟨"贾鲁河干流区域的规划建设", .strengthen, "加强", "源头生态保护"⟩
theorem rule_630ed554cab9_21 (e : Evidence) :
    review check_630ed554cab9_21 e = .met ↔ fulfilled check_630ed554cab9_21 e :=
  met_iff check_630ed554cab9_21 e
example : tests check_630ed554cab9_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第七条（节选）　报刊、广播、电视、网络等新闻媒体应当加强郑韩故城遗址保护的宣传，
加强工作力度核对
-/
def check_bfe2488d6c84_7 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .strengthen, "加强", "郑韩故城遗址保护的宣传"⟩
theorem rule_bfe2488d6c84_7 (e : Evidence) :
    review check_bfe2488d6c84_7 e = .met ↔ fulfilled check_bfe2488d6c84_7 e :=
  met_iff check_bfe2488d6c84_7 e
example : tests check_bfe2488d6c84_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十二条（节选）　涉及矛盾纠纷的工单，应当引导进行人民调解、行政调解和行业性专业性调解联动化解；
引导职责核对
-/
def check_a143e5bd4fff_32 : Rule := ⟨"涉及矛盾纠纷的工单，", .promotion, "引导", "进行人民调解、行政调解和行业性专业性调解联动化解"⟩
theorem rule_a143e5bd4fff_32 (e : Evidence) :
    review check_a143e5bd4fff_32 e = .met ↔ fulfilled check_a143e5bd4fff_32 e :=
  met_iff check_a143e5bd4fff_32 e
example : tests check_a143e5bd4fff_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十七条（节选）　市、县（市）、区人民政府及其相关部门、新闻媒体应当加强网格化服务管理宣传，
加强工作力度核对
-/
def check_a143e5bd4fff_37 : Rule := ⟨"市、县（市）、区人民政府及其相关部门、新闻媒体", .strengthen, "加强", "网格化服务管理宣传"⟩
theorem rule_a143e5bd4fff_37 (e : Evidence) :
    review check_a143e5bd4fff_37 e = .met ↔ fulfilled check_a143e5bd4fff_37 e :=
  met_iff check_a143e5bd4fff_37 e
example : tests check_a143e5bd4fff_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
