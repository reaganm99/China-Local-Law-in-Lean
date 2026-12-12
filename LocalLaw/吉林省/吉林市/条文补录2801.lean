import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十二条（节选）　物业管理区域处于失管状态时，物业所在地的街道办事处、乡镇人民政府应当指导居（村）民委员会提供基本保洁、秩序维护等基础性应急物业服务，
指导职责核对
-/
def check_8b1d0031dabf_32 : Rule := ⟨"物业管理区域处于失管状态时，物业所在地的街道办事处、乡镇人民政府", .assistance, "指导", "居（村）民委员会提供基本保洁、秩序维护等基础性应急物业服务"⟩
theorem rule_8b1d0031dabf_32 (e : Evidence) :
    review check_8b1d0031dabf_32 e = .met ↔ fulfilled check_8b1d0031dabf_32 e :=
  met_iff check_8b1d0031dabf_32 e
example : tests check_8b1d0031dabf_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十七条（节选）　市人民代表大会财政经济委员会和有关专门委员会应当听取市人民政府有关部门关于国民经济和社会发展计划执行情况的汇报，
听取职责核对
-/
def check_23b58d4111ba_17 : Rule := ⟨"市人民代表大会财政经济委员会和有关专门委员会", .procedure, "听取", "市人民政府有关部门关于国民经济和社会发展计划执行情况的汇报"⟩
theorem rule_23b58d4111ba_17 (e : Evidence) :
    review check_23b58d4111ba_17 e = .met ↔ fulfilled check_23b58d4111ba_17 e :=
  met_iff check_23b58d4111ba_17 e
example : tests check_23b58d4111ba_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十八条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_e18200e5f990_18 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_e18200e5f990_18 (e : Evidence) :
    review check_e18200e5f990_18 e = .met ↔ fulfilled check_e18200e5f990_18 e :=
  met_iff check_e18200e5f990_18 e
example : tests check_e18200e5f990_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十六条（节选）　常务委员会审议法规案时，应当邀请有关的省人民代表大会代表、市人民代表大会代表列席会议，
邀请职责核对
-/
def check_e18200e5f990_36 : Rule := ⟨"常务委员会审议法规案时，", .procedure, "邀请", "有关的省人民代表大会代表、市人民代表大会代表列席会议"⟩
theorem rule_e18200e5f990_36 (e : Evidence) :
    review check_e18200e5f990_36 e = .met ↔ fulfilled check_e18200e5f990_36 e :=
  met_iff check_e18200e5f990_36 e
example : tests check_e18200e5f990_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十七条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e18200e5f990_37 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e18200e5f990_37 (e : Evidence) :
    review check_e18200e5f990_37 e = .met ↔ fulfilled check_e18200e5f990_37 e :=
  met_iff check_e18200e5f990_37 e
example : tests check_e18200e5f990_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十九条（节选）　热用户应当配合入户测温工作，
配合职责核对
-/
def check_2e87e7ba3a0c_39 : Rule := ⟨"热用户", .assistance, "配合", "入户测温工作"⟩
theorem rule_2e87e7ba3a0c_39 (e : Evidence) :
    review check_2e87e7ba3a0c_39 e = .met ↔ fulfilled check_2e87e7ba3a0c_39 e :=
  met_iff check_2e87e7ba3a0c_39 e
example : tests check_2e87e7ba3a0c_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第九条（节选）　规划和自然资源主管部门在审查、批准城市建设项目时，涉及市政设施调整、改造的，应当征求市市政设施、市城市管理行政主管部门的意见。
征求职责核对
-/
def check_0ecadfda04d0_9 : Rule := ⟨"规划和自然资源主管部门在审查、批准城市建设项目时，涉及市政设施调整、改造的，", .procedure, "征求", "市市政设施、市城市管理行政主管部门的意见"⟩
theorem rule_0ecadfda04d0_9 (e : Evidence) :
    review check_0ecadfda04d0_9 e = .met ↔ fulfilled check_0ecadfda04d0_9 e :=
  met_iff check_0ecadfda04d0_9 e
example : tests check_0ecadfda04d0_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十八条（节选）　林业主管部门应当协助乡镇进行薪炭林的规划、设计和种苗调剂。
协助职责核对
-/
def check_ccb04b3dc651_28 : Rule := ⟨"林业主管部门", .assistance, "协助", "乡镇进行薪炭林的规划、设计和种苗调剂"⟩
theorem rule_ccb04b3dc651_28 (e : Evidence) :
    review check_ccb04b3dc651_28 e = .met ↔ fulfilled check_ccb04b3dc651_28 e :=
  met_iff check_ccb04b3dc651_28 e
example : tests check_ccb04b3dc651_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第五条（节选）　市和各县（市）、区人民政府应当支持有清真饮食习惯的少数民族开办饭店、食品店、肉类供应网点和食品加工等企业。
支持职责核对
-/
def check_fb00f18dead6_5 : Rule := ⟨"市和各县（市）、区人民政府", .assistance, "支持", "有清真饮食习惯的少数民族开办饭店、食品店、肉类供应网点和食品加工等企业"⟩
theorem rule_fb00f18dead6_5 (e : Evidence) :
    review check_fb00f18dead6_5 e = .met ↔ fulfilled check_fb00f18dead6_5 e :=
  met_iff check_fb00f18dead6_5 e
example : tests check_fb00f18dead6_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第九条（节选）　科协应当组织科学技术工作者参与本地地方事务的政治协商、民主监督、科学决策，
组织职责核对
-/
def check_5f03ad9ae78d_9 : Rule := ⟨"科协", .coordination, "组织", "科学技术工作者参与本地地方事务的政治协商、民主监督、科学决策"⟩
theorem rule_5f03ad9ae78d_9 (e : Evidence) :
    review check_5f03ad9ae78d_9 e = .met ↔ fulfilled check_5f03ad9ae78d_9 e :=
  met_iff check_5f03ad9ae78d_9 e
example : tests check_5f03ad9ae78d_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十条（节选）　市、县级人民政府及有关行政主管部门应当鼓励发展高新技术产业，
鼓励职责核对
-/
def check_86bf61c1e355_10 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .promotion, "鼓励", "发展高新技术产业"⟩
theorem rule_86bf61c1e355_10 (e : Evidence) :
    review check_86bf61c1e355_10 e = .met ↔ fulfilled check_86bf61c1e355_10 e :=
  met_iff check_86bf61c1e355_10 e
example : tests check_86bf61c1e355_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十一条（节选）　市、县级人民政府及有关行政主管部门应当鼓励和支持农业先进适用技术的研究、示范，
鼓励支持职责核对
-/
def check_86bf61c1e355_11 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .combined, "鼓励和支持", "农业先进适用技术的研究、示范"⟩
theorem rule_86bf61c1e355_11 (e : Evidence) :
    review check_86bf61c1e355_11 e = .met ↔ fulfilled check_86bf61c1e355_11 e :=
  met_iff check_86bf61c1e355_11 e
example : tests check_86bf61c1e355_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十五条（节选）　市、县级人民政府及有关行政主管部门应当鼓励和支持各类科学技术组织和人员在资源与环境、新能源与节能、人口与健康、防灾减灾、公共安全等社会事业方面的研究、开发和利用。
鼓励支持职责核对
-/
def check_86bf61c1e355_15 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .combined, "鼓励和支持", "各类科学技术组织和人员在资源与环境、新能源与节能、人口与健康、防灾减灾、公共安全等社会事业方面的研究、开发和利用"⟩
theorem rule_86bf61c1e355_15 (e : Evidence) :
    review check_86bf61c1e355_15 e = .met ↔ fulfilled check_86bf61c1e355_15 e :=
  met_iff check_86bf61c1e355_15 e
example : tests check_86bf61c1e355_15 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十七条（节选）　市、县级人民政府应当组织科学技术攻关，
组织职责核对
-/
def check_86bf61c1e355_17 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "科学技术攻关"⟩
theorem rule_86bf61c1e355_17 (e : Evidence) :
    review check_86bf61c1e355_17 e = .met ↔ fulfilled check_86bf61c1e355_17 e :=
  met_iff check_86bf61c1e355_17 e
example : tests check_86bf61c1e355_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十九条（节选）　市、县级人民政府及有关行政主管部门应当鼓励发展各类高新技术企业，
鼓励职责核对
-/
def check_86bf61c1e355_19 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .promotion, "鼓励", "发展各类高新技术企业"⟩
theorem rule_86bf61c1e355_19 (e : Evidence) :
    review check_86bf61c1e355_19 e = .met ↔ fulfilled check_86bf61c1e355_19 e :=
  met_iff check_86bf61c1e355_19 e
example : tests check_86bf61c1e355_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十三条（节选）　市、县级人民政府及有关行政主管部门应当鼓励国（域）内外组织和个人在本市依法创办科学技术研究开发和中介服务机构。
鼓励职责核对
-/
def check_86bf61c1e355_23 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .promotion, "鼓励", "国（域）内外组织和个人在本市依法创办科学技术研究开发和中介服务机构"⟩
theorem rule_86bf61c1e355_23 (e : Evidence) :
    review check_86bf61c1e355_23 e = .met ↔ fulfilled check_86bf61c1e355_23 e :=
  met_iff check_86bf61c1e355_23 e
example : tests check_86bf61c1e355_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十三条（节选）　市、县级人民政府及有关行政主管部门应当鼓励企业增加对技术开发和技术创新的投入。
鼓励职责核对
-/
def check_86bf61c1e355_33 : Rule := ⟨"市、县级人民政府及有关行政主管部门", .promotion, "鼓励", "企业增加对技术开发和技术创新的投入"⟩
theorem rule_86bf61c1e355_33 (e : Evidence) :
    review check_86bf61c1e355_33 e = .met ↔ fulfilled check_86bf61c1e355_33 e :=
  met_iff check_86bf61c1e355_33 e
example : tests check_86bf61c1e355_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
