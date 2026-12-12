import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十条（节选）　自贸试验区应当配合国家有关部门实施外商投资国家安全审查。
配合职责核对
-/
def check_8238a70eabf2_50 : Rule := ⟨"自贸试验区", .assistance, "配合", "国家有关部门实施外商投资国家安全审查"⟩
theorem rule_8238a70eabf2_50 (e : Evidence) :
    review check_8238a70eabf2_50 e = .met ↔ fulfilled check_8238a70eabf2_50 e :=
  met_iff check_8238a70eabf2_50 e
example : tests check_8238a70eabf2_50 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十五条（节选）　对涉及学生利益的重要事项，应当征求家长委员会的意见。
征求职责核对
-/
def check_6d460a97e7f6_25 : Rule := ⟨"对涉及学生利益的重要事项，", .procedure, "征求", "家长委员会的意见"⟩
theorem rule_6d460a97e7f6_25 (e : Evidence) :
    review check_6d460a97e7f6_25 e = .met ↔ fulfilled check_6d460a97e7f6_25 e :=
  met_iff check_6d460a97e7f6_25 e
example : tests check_6d460a97e7f6_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十一条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a8dc95d80edd_11 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a8dc95d80edd_11 (e : Evidence) :
    review check_a8dc95d80edd_11 e = .met ↔ fulfilled check_a8dc95d80edd_11 e :=
  met_iff check_a8dc95d80edd_11 e
example : tests check_a8dc95d80edd_11 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十七条（节选）　专门委员会、常务委员会工作机构进行调查研究、论证，应当邀请有关的省人民代表大会代表参加。
邀请职责核对
-/
def check_a8dc95d80edd_27 : Rule := ⟨"专门委员会、常务委员会工作机构进行调查研究、论证，", .procedure, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_a8dc95d80edd_27 (e : Evidence) :
    review check_a8dc95d80edd_27 e = .met ↔ fulfilled check_a8dc95d80edd_27 e :=
  met_iff check_a8dc95d80edd_27 e
example : tests check_a8dc95d80edd_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，应当征求有关的设区的市、县级人民代表大会常务委员会和基层立法联系点的意见。
征求职责核对
-/
def check_a8dc95d80edd_28 : Rule := ⟨"列入常务委员会会议议程的法规案，", .procedure, "征求", "有关的设区的市、县级人民代表大会常务委员会和基层立法联系点的意见"⟩
theorem rule_a8dc95d80edd_28 (e : Evidence) :
    review check_a8dc95d80edd_28 e = .met ↔ fulfilled check_a8dc95d80edd_28 e :=
  met_iff check_a8dc95d80edd_28 e
example : tests check_a8dc95d80edd_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六条（节选）　省人民代表大会会议举行前，常务委员会应当组织代表进行专题调研、集中视察，
组织职责核对
-/
def check_5c39907991c8_6 : Rule := ⟨"省人民代表大会会议举行前，常务委员会", .coordination, "组织", "代表进行专题调研、集中视察"⟩
theorem rule_5c39907991c8_6 (e : Evidence) :
    review check_5c39907991c8_6 e = .met ↔ fulfilled check_5c39907991c8_6 e :=
  met_iff check_5c39907991c8_6 e
example : tests check_5c39907991c8_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十八条（节选）　县级以上地方人民政府及其有关部门和提供公共服务的机构之间应当加强证明的互认共享，
加强工作力度核对
-/
def check_4cd3ec951b68_38 : Rule := ⟨"县级以上地方人民政府及其有关部门和提供公共服务的机构之间", .strengthen, "加强", "证明的互认共享"⟩
theorem rule_4cd3ec951b68_38 (e : Evidence) :
    review check_4cd3ec951b68_38 e = .met ↔ fulfilled check_4cd3ec951b68_38 e :=
  met_iff check_4cd3ec951b68_38 e
example : tests check_4cd3ec951b68_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第六十三条（节选）　县级以上地方人民政府应当强化政务服务热线建设和管理，
加强工作力度核对
-/
def check_4cd3ec951b68_63 : Rule := ⟨"县级以上地方人民政府", .strengthen, "强化", "政务服务热线建设和管理"⟩
theorem rule_4cd3ec951b68_63 (e : Evidence) :
    review check_4cd3ec951b68_63 e = .met ↔ fulfilled check_4cd3ec951b68_63 e :=
  met_iff check_4cd3ec951b68_63 e
example : tests check_4cd3ec951b68_63 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十条（节选）　公平竞争审查应当听取市场主体、行业协会、商会等利害关系人的意见，
听取职责核对
-/
def check_189e56389d61_30 : Rule := ⟨"公平竞争审查", .procedure, "听取", "市场主体、行业协会、商会等利害关系人的意见"⟩
theorem rule_189e56389d61_30 (e : Evidence) :
    review check_189e56389d61_30 e = .met ↔ fulfilled check_189e56389d61_30 e :=
  met_iff check_189e56389d61_30 e
example : tests check_189e56389d61_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十三条（节选）　物流主管部门、质量技术监督部门应当推进物流业标准化建设，
推进职责核对
-/
def check_63bd457f2811_13 : Rule := ⟨"物流主管部门、质量技术监督部门", .promotion, "推进", "物流业标准化建设"⟩
theorem rule_63bd457f2811_13 (e : Evidence) :
    review check_63bd457f2811_13 e = .met ↔ fulfilled check_63bd457f2811_13 e :=
  met_iff check_63bd457f2811_13 e
example : tests check_63bd457f2811_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十六条（节选）　财政性资金资助形成的职务科技成果的权属单位及其科技成果完成人和参加人，应当促进职务科技成果转化。
促进职责核对
-/
def check_36b1793e431f_46 : Rule := ⟨"财政性资金资助形成的职务科技成果的权属单位及其科技成果完成人和参加人，", .promotion, "促进", "职务科技成果转化"⟩
theorem rule_36b1793e431f_46 (e : Evidence) :
    review check_36b1793e431f_46 e = .met ↔ fulfilled check_36b1793e431f_46 e :=
  met_iff check_36b1793e431f_46 e
example : tests check_36b1793e431f_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第七条（节选）　广播、电视、报刊、网络等应当加强全民健身宣传报道，
加强工作力度核对
-/
def check_5c63d7728e3c_7 : Rule := ⟨"广播、电视、报刊、网络等", .strengthen, "加强", "全民健身宣传报道"⟩
theorem rule_5c63d7728e3c_7 (e : Evidence) :
    review check_5c63d7728e3c_7 e = .met ↔ fulfilled check_5c63d7728e3c_7 e :=
  met_iff check_5c63d7728e3c_7 e
example : tests check_5c63d7728e3c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第九条（节选）　县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处应当加强文化和旅游资源统筹整合，
加强工作力度核对
-/
def check_21e41f5ac9d3_9 : Rule := ⟨"县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处", .strengthen, "加强", "文化和旅游资源统筹整合"⟩
theorem rule_21e41f5ac9d3_9 (e : Evidence) :
    review check_21e41f5ac9d3_9 e = .met ↔ fulfilled check_21e41f5ac9d3_9 e :=
  met_iff check_21e41f5ac9d3_9 e
example : tests check_21e41f5ac9d3_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十五条（节选）　省、设区的市人民政府标准化主管部门应当支持保障农产品质量所急需的地方标准项目立项。
支持职责核对
-/
def check_7638779670e2_15 : Rule := ⟨"省、设区的市人民政府标准化主管部门", .assistance, "支持", "保障农产品质量所急需的地方标准项目立项"⟩
theorem rule_7638779670e2_15 (e : Evidence) :
    review check_7638779670e2_15 e = .met ↔ fulfilled check_7638779670e2_15 e :=
  met_iff check_7638779670e2_15 e
example : tests check_7638779670e2_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第五条（节选）　各级监察、审计部门应当协助农民负担监督管理部门加强对农民负担情况的监察、审计，
协助职责核对
-/
def check_0e82387f850e_5 : Rule := ⟨"各级监察、审计部门", .assistance, "协助", "农民负担监督管理部门加强对农民负担情况的监察、审计"⟩
theorem rule_0e82387f850e_5 (e : Evidence) :
    review check_0e82387f850e_5 e = .met ↔ fulfilled check_0e82387f850e_5 e :=
  met_iff check_0e82387f850e_5 e
example : tests check_0e82387f850e_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十二条（节选）　历史文化名城、街区、名镇、名村和传统村落所在地县级以上地方人民政府应当统筹安排建设用地指标，
统筹职责核对
-/
def check_87beb5c038b7_32 : Rule := ⟨"历史文化名城、街区、名镇、名村和传统村落所在地县级以上地方人民政府", .coordination, "统筹", "安排建设用地指标"⟩
theorem rule_87beb5c038b7_32 (e : Evidence) :
    review check_87beb5c038b7_32 e = .met ↔ fulfilled check_87beb5c038b7_32 e :=
  met_iff check_87beb5c038b7_32 e
example : tests check_87beb5c038b7_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第六十条（节选）　设区的市人民政府在编制国土空间规划时，应当统筹固体废物循环利用项目的用地需求，
统筹职责核对
-/
def check_6ab292aad60d_60 : Rule := ⟨"设区的市人民政府在编制国土空间规划时，", .coordination, "统筹", "固体废物循环利用项目的用地需求"⟩
theorem rule_6ab292aad60d_60 (e : Evidence) :
    review check_6ab292aad60d_60 e = .met ↔ fulfilled check_6ab292aad60d_60 e :=
  met_iff check_6ab292aad60d_60 e
example : tests check_6ab292aad60d_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当协助政府有关部门做好学校安全管理工作。
协助职责核对
-/
def check_b5496b09eb24_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .assistance, "协助", "政府有关部门做好学校安全管理工作"⟩
theorem rule_b5496b09eb24_7 (e : Evidence) :
    review check_b5496b09eb24_7 e = .met ↔ fulfilled check_b5496b09eb24_7 e :=
  met_iff check_b5496b09eb24_7 e
example : tests check_b5496b09eb24_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十九条（节选）　发生学校安全事故，学生、学生监护人、其他有关人员应当配合学校和有关部门依法进行调查处理。
配合职责核对
-/
def check_b5496b09eb24_49 : Rule := ⟨"发生学校安全事故，学生、学生监护人、其他有关人员", .assistance, "配合", "学校和有关部门依法进行调查处理"⟩
theorem rule_b5496b09eb24_49 (e : Evidence) :
    review check_b5496b09eb24_49 e = .met ↔ fulfilled check_b5496b09eb24_49 e :=
  met_iff check_b5496b09eb24_49 e
example : tests check_b5496b09eb24_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第十八条（节选）　宗教院校应当加强爱国主义教育，
加强工作力度核对
-/
def check_ac423f2b220e_18 : Rule := ⟨"宗教院校", .strengthen, "加强", "爱国主义教育"⟩
theorem rule_ac423f2b220e_18 (e : Evidence) :
    review check_ac423f2b220e_18 e = .met ↔ fulfilled check_ac423f2b220e_18 e :=
  met_iff check_ac423f2b220e_18 e
example : tests check_ac423f2b220e_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十五条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处对临时活动地点的活动进行监管；
协助职责核对
-/
def check_ac423f2b220e_35 : Rule := ⟨"村（居）民委员会", .assistance, "协助", "乡（镇）人民政府、街道办事处对临时活动地点的活动进行监管"⟩
theorem rule_ac423f2b220e_35 (e : Evidence) :
    review check_ac423f2b220e_35 e = .met ↔ fulfilled check_ac423f2b220e_35 e :=
  met_iff check_ac423f2b220e_35 e
example : tests check_ac423f2b220e_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十六条（节选）　依法终止的单位，在办理注销登记之前，其单位负责人应当组织会计人员会同有关人员对财产、债权、债务及时进行清理，
组织职责核对
-/
def check_f07590512103_26 : Rule := ⟨"依法终止的单位，在办理注销登记之前，其单位负责人", .coordination, "组织", "会计人员会同有关人员对财产、债权、债务及时进行清理"⟩
theorem rule_f07590512103_26 (e : Evidence) :
    review check_f07590512103_26 e = .met ↔ fulfilled check_f07590512103_26 e :=
  met_iff check_f07590512103_26 e
example : tests check_f07590512103_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十三条（节选）　县级人民代表大会常务委员会及其在街道设立的工作机构，乡、民族乡、镇的人民代表大会主席团应当加强人大代表联系群众活动室（站、点）、网上代表联络站等代表履职平台建设。
加强工作力度核对
-/
def check_79188b42c64e_33 : Rule := ⟨"县级人民代表大会常务委员会及其在街道设立的工作机构，乡、民族乡、镇的人民代表大会主席团", .strengthen, "加强", "人大代表联系群众活动室（站、点）、网上代表联络站等代表履职平台建设"⟩
theorem rule_79188b42c64e_33 (e : Evidence) :
    review check_79188b42c64e_33 e = .met ↔ fulfilled check_79188b42c64e_33 e :=
  met_iff check_79188b42c64e_33 e
example : tests check_79188b42c64e_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十一条（节选）　编制城市、县人民政府所在地镇的总体规划，应当统筹考虑城市、县行政区域内的乡、镇发展布局，
统筹职责核对
-/
def check_8bb9819fece5_11 : Rule := ⟨"编制城市、县人民政府所在地镇的总体规划，", .coordination, "统筹", "考虑城市、县行政区域内的乡、镇发展布局"⟩
theorem rule_8bb9819fece5_11 (e : Evidence) :
    review check_8bb9819fece5_11 e = .met ↔ fulfilled check_8bb9819fece5_11 e :=
  met_iff check_8bb9819fece5_11 e
example : tests check_8bb9819fece5_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十九条（节选）　省会城市的总体规划、详细规划应当统筹考虑省级国家机关用地布局和空间安排的需要。
统筹职责核对
-/
def check_8bb9819fece5_19 : Rule := ⟨"省会城市的总体规划、详细规划", .coordination, "统筹", "考虑省级国家机关用地布局和空间安排的需要"⟩
theorem rule_8bb9819fece5_19 (e : Evidence) :
    review check_8bb9819fece5_19 e = .met ↔ fulfilled check_8bb9819fece5_19 e :=
  met_iff check_8bb9819fece5_19 e
example : tests check_8bb9819fece5_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十九条（节选）　工会应当督促企业科学确定新就业形态劳动者、灵活就业劳动者的工作量和劳动强度，
督促职责核对
-/
def check_e6a3cf3b0c02_39 : Rule := ⟨"工会", .procedure, "督促", "企业科学确定新就业形态劳动者、灵活就业劳动者的工作量和劳动强度"⟩
theorem rule_e6a3cf3b0c02_39 (e : Evidence) :
    review check_e6a3cf3b0c02_39 e = .met ↔ fulfilled check_e6a3cf3b0c02_39 e :=
  met_iff check_e6a3cf3b0c02_39 e
example : tests check_e6a3cf3b0c02_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十八条（节选）　拆迁无产权证明、产权人下落不明、暂时无法确认产权和其他产权不清的涉及华侨的房屋，县级以上地方人民政府负责管理房屋拆迁工作的部门在审核拆迁人提出的补偿安置方案时，应当征求县级以上地方人民政府负责侨务工作的机构的意见。
征求职责核对
-/
def check_1d876f5b6e0a_18 : Rule := ⟨"拆迁无产权证明、产权人下落不明、暂时无法确认产权和其他产权不清的涉及华侨的房屋，县级以上地方人民政府负责管理房屋拆迁工作的部门在审核拆迁人提出的补偿安置方案时，", .procedure, "征求", "县级以上地方人民政府负责侨务工作的机构的意见"⟩
theorem rule_1d876f5b6e0a_18 (e : Evidence) :
    review check_1d876f5b6e0a_18 e = .met ↔ fulfilled check_1d876f5b6e0a_18 e :=
  met_iff check_1d876f5b6e0a_18 e
example : tests check_1d876f5b6e0a_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二十八条（节选）　船长对渔业船舶的安全生产负直接责任，应当组织实施交通、生产各项安全作业制度和规程，
组织实施职责核对
-/
def check_8324ad2d5752_28 : Rule := ⟨"船长对渔业船舶的安全生产负直接责任，", .combined, "组织实施", "交通、生产各项安全作业制度和规程"⟩
theorem rule_8324ad2d5752_28 (e : Evidence) :
    review check_8324ad2d5752_28 e = .met ↔ fulfilled check_8324ad2d5752_28 e :=
  met_iff check_8324ad2d5752_28 e
example : tests check_8324ad2d5752_28 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十四条（节选）　沿海围垦、临海工程和对渔业资源有影响的矿山开采，有关主管部门在审批项目时，应当征求同级人民政府渔业行政主管部门意见。
征求职责核对
-/
def check_8324ad2d5752_44 : Rule := ⟨"沿海围垦、临海工程和对渔业资源有影响的矿山开采，有关主管部门在审批项目时，", .procedure, "征求", "同级人民政府渔业行政主管部门意见"⟩
theorem rule_8324ad2d5752_44 (e : Evidence) :
    review check_8324ad2d5752_44 e = .met ↔ fulfilled check_8324ad2d5752_44 e :=
  met_iff check_8324ad2d5752_44 e
example : tests check_8324ad2d5752_44 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十五条（节选）　用于渔业并兼有调蓄、灌溉等功能的水体，渔业行政主管部门应当会同水利行政主管部门科学确定渔业生产所需的最低水位线，
会同职责核对
-/
def check_8324ad2d5752_45 : Rule := ⟨"用于渔业并兼有调蓄、灌溉等功能的水体，渔业行政主管部门", .coordination, "会同", "水利行政主管部门科学确定渔业生产所需的最低水位线"⟩
theorem rule_8324ad2d5752_45 (e : Evidence) :
    review check_8324ad2d5752_45 e = .met ↔ fulfilled check_8324ad2d5752_45 e :=
  met_iff check_8324ad2d5752_45 e
example : tests check_8324ad2d5752_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第四条（节选）　县级以上地方人民政府负责本行政区域内的野生动物保护工作，应当加强野生动物及其栖息地保护，
加强工作力度核对
-/
def check_428e7be28098_4 : Rule := ⟨"县级以上地方人民政府负责本行政区域内的野生动物保护工作，", .strengthen, "加强", "野生动物及其栖息地保护"⟩
theorem rule_428e7be28098_4 (e : Evidence) :
    review check_428e7be28098_4 e = .met ↔ fulfilled check_428e7be28098_4 e :=
  met_iff check_428e7be28098_4 e
example : tests check_428e7be28098_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十八条（节选）　县（市、区）人民政府征兵办公室在审定新兵时，应当听取征兵体格检查组、政治审查组和接兵部队负责人的意见，
听取职责核对
-/
def check_39a786f2b6fd_18 : Rule := ⟨"县（市、区）人民政府征兵办公室在审定新兵时，", .procedure, "听取", "征兵体格检查组、政治审查组和接兵部队负责人的意见"⟩
theorem rule_39a786f2b6fd_18 (e : Evidence) :
    review check_39a786f2b6fd_18 e = .met ↔ fulfilled check_39a786f2b6fd_18 e :=
  met_iff check_39a786f2b6fd_18 e
example : tests check_39a786f2b6fd_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第六条（节选）　国家机关、企业事业单位和其他社会组织应当鼓励和支持志愿服务活动，
鼓励支持职责核对
-/
def check_6a930fcade2b_6 : Rule := ⟨"国家机关、企业事业单位和其他社会组织", .combined, "鼓励和支持", "志愿服务活动"⟩
theorem rule_6a930fcade2b_6 (e : Evidence) :
    review check_6a930fcade2b_6 e = .met ↔ fulfilled check_6a930fcade2b_6 e :=
  met_iff check_6a930fcade2b_6 e
example : tests check_6a930fcade2b_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十四条（节选）　因自然灾害造成一定区域内成片房屋受损，县（市、区）人民政府应当组织住房和城乡建设主管部门、相关行业主管部门委托房屋安全鉴定机构进行鉴定。
组织职责核对
-/
def check_acc8978a5a84_34 : Rule := ⟨"因自然灾害造成一定区域内成片房屋受损，县（市、区）人民政府", .coordination, "组织", "住房和城乡建设主管部门、相关行业主管部门委托房屋安全鉴定机构进行鉴定"⟩
theorem rule_acc8978a5a84_34 (e : Evidence) :
    review check_acc8978a5a84_34 e = .met ↔ fulfilled check_acc8978a5a84_34 e :=
  met_iff check_acc8978a5a84_34 e
example : tests check_acc8978a5a84_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助地方各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_db4030f7699c_5 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "地方各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_db4030f7699c_5 (e : Evidence) :
    review check_db4030f7699c_5 e = .met ↔ fulfilled check_db4030f7699c_5 e :=
  met_iff check_db4030f7699c_5 e
example : tests check_db4030f7699c_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十五条（节选）　学校、幼儿园应当加强对教职工的管理，
加强工作力度核对
-/
def check_db4030f7699c_25 : Rule := ⟨"学校、幼儿园", .strengthen, "加强", "对教职工的管理"⟩
theorem rule_db4030f7699c_25 (e : Evidence) :
    review check_db4030f7699c_25 e = .met ↔ fulfilled check_db4030f7699c_25 e :=
  met_iff check_db4030f7699c_25 e
example : tests check_db4030f7699c_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十三条（节选）　机关效能建设工作机构应当统筹规范效能督查，
统筹职责核对
-/
def check_711703063382_23 : Rule := ⟨"机关效能建设工作机构", .coordination, "统筹", "规范效能督查"⟩
theorem rule_711703063382_23 (e : Evidence) :
    review check_711703063382_23 e = .met ↔ fulfilled check_711703063382_23 e :=
  met_iff check_711703063382_23 e
example : tests check_711703063382_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第六条（节选）　武夷山国家公园所在地县级以上地方人民政府应当加大对国家公园内原住居民生产生活环境保护、建设、管理和绿色产业发展的财政投入。
加强工作力度核对
-/
def check_3111ea86d4ef_6 : Rule := ⟨"武夷山国家公园所在地县级以上地方人民政府", .strengthen, "加大", "对国家公园内原住居民生产生活环境保护、建设、管理和绿色产业发展的财政投入"⟩
theorem rule_3111ea86d4ef_6 (e : Evidence) :
    review check_3111ea86d4ef_6 e = .met ↔ fulfilled check_3111ea86d4ef_6 e :=
  met_iff check_3111ea86d4ef_6 e
example : tests check_3111ea86d4ef_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十条（节选）　武夷山国家公园管理机构和国家公园所在地县级以上地方人民政府，应当加强国家公园内交通、防灭火、电力、通信、水利、医疗救护、生态保护、科研监测、自然教育、生态旅游、人文资源保护等基础设施和公共服务设施的建设、管理和维护。
加强工作力度核对
-/
def check_3111ea86d4ef_10 : Rule := ⟨"武夷山国家公园管理机构和国家公园所在地县级以上地方人民政府，", .strengthen, "加强", "国家公园内交通、防灭火、电力、通信、水利、医疗救护、生态保护、科研监测、自然教育、生态旅游、人文资源保护等基础设施和公共服务设施的建设、管理和维护"⟩
theorem rule_3111ea86d4ef_10 (e : Evidence) :
    review check_3111ea86d4ef_10 e = .met ↔ fulfilled check_3111ea86d4ef_10 e :=
  met_iff check_3111ea86d4ef_10 e
example : tests check_3111ea86d4ef_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第二十条（节选）　县级以上地方人民政府有关部门在国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，应当统筹考虑气候可行性论证结果，
统筹职责核对
-/
def check_2f2ccac6d2cf_20 : Rule := ⟨"县级以上地方人民政府有关部门在国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，", .coordination, "统筹", "考虑气候可行性论证结果"⟩
theorem rule_2f2ccac6d2cf_20 (e : Evidence) :
    review check_2f2ccac6d2cf_20 e = .met ↔ fulfilled check_2f2ccac6d2cf_20 e :=
  met_iff check_2f2ccac6d2cf_20 e
example : tests check_2f2ccac6d2cf_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第九条（节选）　县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处应当加强河道保护管理的宣传教育，
加强工作力度核对
-/
def check_798fa7fb70fa_9 : Rule := ⟨"县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处", .strengthen, "加强", "河道保护管理的宣传教育"⟩
theorem rule_798fa7fb70fa_9 (e : Evidence) :
    review check_798fa7fb70fa_9 e = .met ↔ fulfilled check_798fa7fb70fa_9 e :=
  met_iff check_798fa7fb70fa_9 e
example : tests check_798fa7fb70fa_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十六条（节选）　县级以上地方人民政府水行政主管部门以及河道管理单位应当加强河道堤防及附属设施定期检查、观测，
加强工作力度核对
-/
def check_798fa7fb70fa_26 : Rule := ⟨"县级以上地方人民政府水行政主管部门以及河道管理单位", .strengthen, "加强", "河道堤防及附属设施定期检查、观测"⟩
theorem rule_798fa7fb70fa_26 (e : Evidence) :
    review check_798fa7fb70fa_26 e = .met ↔ fulfilled check_798fa7fb70fa_26 e :=
  met_iff check_798fa7fb70fa_26 e
example : tests check_798fa7fb70fa_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十二条（节选）　涉河建设项目施工期间，水行政主管部门应当加强现场监督检查，
加强工作力度核对
-/
def check_798fa7fb70fa_32 : Rule := ⟨"涉河建设项目施工期间，水行政主管部门", .strengthen, "加强", "现场监督检查"⟩
theorem rule_798fa7fb70fa_32 (e : Evidence) :
    review check_798fa7fb70fa_32 e = .met ↔ fulfilled check_798fa7fb70fa_32 e :=
  met_iff check_798fa7fb70fa_32 e
example : tests check_798fa7fb70fa_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第六条（节选）　沿海县级以上地方人民政府及其海上搜救中心应当加强海上搜寻救助的宣传教育工作，
加强工作力度核对
-/
def check_f310a655a25c_6 : Rule := ⟨"沿海县级以上地方人民政府及其海上搜救中心", .strengthen, "加强", "海上搜寻救助的宣传教育工作"⟩
theorem rule_f310a655a25c_6 (e : Evidence) :
    review check_f310a655a25c_6 e = .met ↔ fulfilled check_f310a655a25c_6 e :=
  met_iff check_f310a655a25c_6 e
example : tests check_f310a655a25c_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第八条（节选）　沿海乡（镇）人民政府、街道办事处应当协助做好海上搜寻救助相关工作。
协助职责核对
-/
def check_f310a655a25c_8 : Rule := ⟨"沿海乡（镇）人民政府、街道办事处", .assistance, "协助", "做好海上搜寻救助相关工作"⟩
theorem rule_f310a655a25c_8 (e : Evidence) :
    review check_f310a655a25c_8 e = .met ↔ fulfilled check_f310a655a25c_8 e :=
  met_iff check_f310a655a25c_8 e
example : tests check_f310a655a25c_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十三条（节选）　医疗、通信、保险、船舶运输、航空、港口等有关企业事业单位和个人，应当协助配合做好海上搜寻救助相关工作。
协助职责核对
-/
def check_f310a655a25c_13 : Rule := ⟨"医疗、通信、保险、船舶运输、航空、港口等有关企业事业单位和个人，", .assistance, "协助", "配合做好海上搜寻救助相关工作"⟩
theorem rule_f310a655a25c_13 (e : Evidence) :
    review check_f310a655a25c_13 e = .met ↔ fulfilled check_f310a655a25c_13 e :=
  met_iff check_f310a655a25c_13 e
example : tests check_f310a655a25c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十五条（节选）　省海上搜救中心应当加强省际海上搜寻救助的交流与合作，
加强工作力度核对
-/
def check_f310a655a25c_15 : Rule := ⟨"省海上搜救中心", .strengthen, "加强", "省际海上搜寻救助的交流与合作"⟩
theorem rule_f310a655a25c_15 (e : Evidence) :
    review check_f310a655a25c_15 e = .met ↔ fulfilled check_f310a655a25c_15 e :=
  met_iff check_f310a655a25c_15 e
example : tests check_f310a655a25c_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十六条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府及其有关部门应当加强对海岸带土地和海域资源的使用管理。
加强工作力度核对
-/
def check_f2574a4b8563_36 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府及其有关部门", .strengthen, "加强", "对海岸带土地和海域资源的使用管理"⟩
theorem rule_f2574a4b8563_36 (e : Evidence) :
    review check_f2574a4b8563_36 e = .met ↔ fulfilled check_f2574a4b8563_36 e :=
  met_iff check_f2574a4b8563_36 e
example : tests check_f2574a4b8563_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十条（节选）　沿海设区的市人民政府必须组织有关部门和单位制定海上污染事故应急预案；
组织职责核对
-/
def check_827a225daf50_10 : Rule := ⟨"沿海设区的市人民政府", .coordination, "组织", "有关部门和单位制定海上污染事故应急预案"⟩
theorem rule_827a225daf50_10 (e : Evidence) :
    review check_827a225daf50_10 e = .met ↔ fulfilled check_827a225daf50_10 e :=
  met_iff check_827a225daf50_10 e
example : tests check_827a225daf50_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四条（节选）　省、沿海设区的市人民政府和平潭综合实验区管委会应当加强对海洋经济促进工作的领导，
加强工作力度核对
-/
def check_94ce44fbded7_4 : Rule := ⟨"省、沿海设区的市人民政府和平潭综合实验区管委会", .strengthen, "加强", "对海洋经济促进工作的领导"⟩
theorem rule_94ce44fbded7_4 (e : Evidence) :
    review check_94ce44fbded7_4 e = .met ↔ fulfilled check_94ce44fbded7_4 e :=
  met_iff check_94ce44fbded7_4 e
example : tests check_94ce44fbded7_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第十三条（节选）　省、沿海设区的市人民政府和平潭综合实验区管委会应当加大港口设施投资力度，
加强工作力度核对
-/
def check_94ce44fbded7_13 : Rule := ⟨"省、沿海设区的市人民政府和平潭综合实验区管委会", .strengthen, "加大", "港口设施投资力度"⟩
theorem rule_94ce44fbded7_13 (e : Evidence) :
    review check_94ce44fbded7_13 e = .met ↔ fulfilled check_94ce44fbded7_13 e :=
  met_iff check_94ce44fbded7_13 e
example : tests check_94ce44fbded7_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第三十八条（节选）　省人民政府发展和改革、交通运输主管部门应当推进航海关键通道、临海重点城市和重大项目建设，
推进职责核对
-/
def check_94ce44fbded7_38 : Rule := ⟨"省人民政府发展和改革、交通运输主管部门", .promotion, "推进", "航海关键通道、临海重点城市和重大项目建设"⟩
theorem rule_94ce44fbded7_38 (e : Evidence) :
    review check_94ce44fbded7_38 e = .met ↔ fulfilled check_94ce44fbded7_38 e :=
  met_iff check_94ce44fbded7_38 e
example : tests check_94ce44fbded7_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十三条（节选）　省人民政府应当统筹推进海洋安全工作，
统筹推进职责核对
-/
def check_94ce44fbded7_53 : Rule := ⟨"省人民政府", .combined, "统筹推进", "海洋安全工作"⟩
theorem rule_94ce44fbded7_53 (e : Evidence) :
    review check_94ce44fbded7_53 e = .met ↔ fulfilled check_94ce44fbded7_53 e :=
  met_iff check_94ce44fbded7_53 e
example : tests check_94ce44fbded7_53 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十条（节选）　港口设施建设项目的审批或核准权限属国务院投资主管部门的，在上报前，省人民政府投资主管部门应当征求省人民政府交通主管部门的意见。
征求职责核对
-/
def check_5ab1fd097ab2_20 : Rule := ⟨"港口设施建设项目的审批或核准权限属国务院投资主管部门的，在上报前，省人民政府投资主管部门", .procedure, "征求", "省人民政府交通主管部门的意见"⟩
theorem rule_5ab1fd097ab2_20 (e : Evidence) :
    review check_5ab1fd097ab2_20 e = .met ↔ fulfilled check_5ab1fd097ab2_20 e :=
  met_iff check_5ab1fd097ab2_20 e
example : tests check_5ab1fd097ab2_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第三条（节选）　湿地保护工作应当加强原真性和完整性保护，
加强工作力度核对
-/
def check_34bc449f8e32_3 : Rule := ⟨"湿地保护工作", .strengthen, "加强", "原真性和完整性保护"⟩
theorem rule_34bc449f8e32_3 (e : Evidence) :
    review check_34bc449f8e32_3 e = .met ↔ fulfilled check_34bc449f8e32_3 e :=
  met_iff check_34bc449f8e32_3 e
example : tests check_34bc449f8e32_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处和各类开发区管理机构应当协助有关部门做好燃气安全监督检查等相关工作。
协助职责核对
-/
def check_1289ae3a3fe4_7 : Rule := ⟨"乡（镇）人民政府、街道办事处和各类开发区管理机构", .assistance, "协助", "有关部门做好燃气安全监督检查等相关工作"⟩
theorem rule_1289ae3a3fe4_7 (e : Evidence) :
    review check_1289ae3a3fe4_7 e = .met ↔ fulfilled check_1289ae3a3fe4_7 e :=
  met_iff check_1289ae3a3fe4_7 e
example : tests check_1289ae3a3fe4_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十五条（节选）　牲畜定点屠宰场点应当加强场点内工作人员卫生安全等方面的培训，
加强工作力度核对
-/
def check_f61940fa982d_35 : Rule := ⟨"牲畜定点屠宰场点", .strengthen, "加强", "场点内工作人员卫生安全等方面的培训"⟩
theorem rule_f61940fa982d_35 (e : Evidence) :
    review check_f61940fa982d_35 e = .met ↔ fulfilled check_f61940fa982d_35 e :=
  met_iff check_f61940fa982d_35 e
example : tests check_f61940fa982d_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十九条（节选）　对涉及特定利害关系人的生态文明建设决策事项，县级以上地方人民政府及其有关部门还应当征求特定利害关系人的意见。
征求职责核对
-/
def check_a6d04900bfbf_49 : Rule := ⟨"对涉及特定利害关系人的生态文明建设决策事项，县级以上地方人民政府及其有关部门还", .procedure, "征求", "特定利害关系人的意见"⟩
theorem rule_a6d04900bfbf_49 (e : Evidence) :
    review check_a6d04900bfbf_49 e = .met ↔ fulfilled check_a6d04900bfbf_49 e :=
  met_iff check_a6d04900bfbf_49 e
example : tests check_a6d04900bfbf_49 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第二十一条（节选）　省、设区的市人民政府生态环境主管部门及其派出机构应当会同有关部门依法建立健全环境信用评价制度，
会同职责核对
-/
def check_476cf185ee3b_21 : Rule := ⟨"省、设区的市人民政府生态环境主管部门及其派出机构", .coordination, "会同有关部门", "依法建立健全环境信用评价制度"⟩
theorem rule_476cf185ee3b_21 (e : Evidence) :
    review check_476cf185ee3b_21 e = .met ↔ fulfilled check_476cf185ee3b_21 e :=
  met_iff check_476cf185ee3b_21 e
example : tests check_476cf185ee3b_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十二条（节选）　规划、设计和建设车站、机场、港口、公路、铁路、城市道路、桥梁、隧道、城市轨道等交通建设项目，建设单位应当统筹电信设施的建设需求，
统筹职责核对
-/
def check_fdf5f53d1ffe_12 : Rule := ⟨"规划、设计和建设车站、机场、港口、公路、铁路、城市道路、桥梁、隧道、城市轨道等交通建设项目，建设单位", .coordination, "统筹", "电信设施的建设需求"⟩
theorem rule_fdf5f53d1ffe_12 (e : Evidence) :
    review check_fdf5f53d1ffe_12 e = .met ↔ fulfilled check_fdf5f53d1ffe_12 e :=
  met_iff check_fdf5f53d1ffe_12 e
example : tests check_fdf5f53d1ffe_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第六条（节选）　县级以上社会科学界联合会应当组织本地区的社会科学普及活动；
组织职责核对
-/
def check_aa9f8bfcad5f_6 : Rule := ⟨"县级以上社会科学界联合会", .coordination, "组织", "本地区的社会科学普及活动"⟩
theorem rule_aa9f8bfcad5f_6 (e : Evidence) :
    review check_aa9f8bfcad5f_6 e = .met ↔ fulfilled check_aa9f8bfcad5f_6 e :=
  met_iff check_aa9f8bfcad5f_6 e
example : tests check_aa9f8bfcad5f_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第八条（节选）　社会各界应当组织参加各类社会科学普及活动。
组织职责核对
-/
def check_aa9f8bfcad5f_8 : Rule := ⟨"社会各界", .coordination, "组织", "参加各类社会科学普及活动"⟩
theorem rule_aa9f8bfcad5f_8 (e : Evidence) :
    review check_aa9f8bfcad5f_8 e = .met ↔ fulfilled check_aa9f8bfcad5f_8 e :=
  met_iff check_aa9f8bfcad5f_8 e
example : tests check_aa9f8bfcad5f_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十八条（节选）　广播电台、电视台应当加强科普宣传，
加强工作力度核对
-/
def check_d253e906b541_18 : Rule := ⟨"广播电台、电视台", .strengthen, "加强", "科普宣传"⟩
theorem rule_d253e906b541_18 (e : Evidence) :
    review check_d253e906b541_18 e = .met ↔ fulfilled check_d253e906b541_18 e :=
  met_iff check_d253e906b541_18 e
example : tests check_d253e906b541_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第六条（节选）　出席常务委员会会议的常务委员会组成人员，必须参加对议案的表决，
参加职责核对
-/
def check_8230a356aaac_6 : Rule := ⟨"出席常务委员会会议的常务委员会组成人员，", .procedure, "参加", "对议案的表决"⟩
theorem rule_8230a356aaac_6 (e : Evidence) :
    review check_8230a356aaac_6 e = .met ↔ fulfilled check_8230a356aaac_6 e :=
  met_iff check_8230a356aaac_6 e
example : tests check_8230a356aaac_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十一条（节选）　县级以上地方红十字会应当协同教育、卫生健康等部门和共青团组织，
协同职责核对
-/
def check_73a95ddf73e6_11 : Rule := ⟨"县级以上地方红十字会", .coordination, "协同", "教育、卫生健康等部门和共青团组织"⟩
theorem rule_73a95ddf73e6_11 (e : Evidence) :
    review check_73a95ddf73e6_11 e = .met ↔ fulfilled check_73a95ddf73e6_11 e :=
  met_iff check_73a95ddf73e6_11 e
example : tests check_73a95ddf73e6_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十条（节选）　上级红十字会应当加强对下级红十字会的财务监督。
加强工作力度核对
-/
def check_73a95ddf73e6_20 : Rule := ⟨"上级红十字会", .strengthen, "加强", "对下级红十字会的财务监督"⟩
theorem rule_73a95ddf73e6_20 (e : Evidence) :
    review check_73a95ddf73e6_20 e = .met ↔ fulfilled check_73a95ddf73e6_20 e :=
  met_iff check_73a95ddf73e6_20 e
example : tests check_73a95ddf73e6_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第九条（节选）　政府和社会应当加强法制宣传，
加强工作力度核对
-/
def check_852b3b54a213_9 : Rule := ⟨"政府和社会", .strengthen, "加强", "法制宣传"⟩
theorem rule_852b3b54a213_9 (e : Evidence) :
    review check_852b3b54a213_9 e = .met ↔ fulfilled check_852b3b54a213_9 e :=
  met_iff check_852b3b54a213_9 e
example : tests check_852b3b54a213_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十六条（节选）　制定地方性法规和政府规章，涉及行政事业性收费的，应当征求财政、价格主管部门的意见。
征求职责核对
-/
def check_f3d71c1a3787_16 : Rule := ⟨"制定地方性法规和政府规章，涉及行政事业性收费的，", .procedure, "征求", "财政、价格主管部门的意见"⟩
theorem rule_f3d71c1a3787_16 (e : Evidence) :
    review check_f3d71c1a3787_16 e = .met ↔ fulfilled check_f3d71c1a3787_16 e :=
  met_iff check_f3d71c1a3787_16 e
example : tests check_f3d71c1a3787_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第七条（节选）　财政监督应当加强源头监管、过程跟踪和效果考核，
加强工作力度核对
-/
def check_69957600e75c_7 : Rule := ⟨"财政监督", .strengthen, "加强", "源头监管、过程跟踪和效果考核"⟩
theorem rule_69957600e75c_7 (e : Evidence) :
    review check_69957600e75c_7 e = .met ↔ fulfilled check_69957600e75c_7 e :=
  met_iff check_69957600e75c_7 e
example : tests check_69957600e75c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十八条（节选）　方案编制过程中应当征求省人民政府有关部门以及相关设区的市人民政府的意见。
征求职责核对
-/
def check_c69bb6a47609_18 : Rule := ⟨"方案编制过程中", .procedure, "征求", "省人民政府有关部门以及相关设区的市人民政府的意见"⟩
theorem rule_c69bb6a47609_18 (e : Evidence) :
    review check_c69bb6a47609_18 e = .met ↔ fulfilled check_c69bb6a47609_18 e :=
  met_iff check_c69bb6a47609_18 e
example : tests check_c69bb6a47609_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十四条（节选）　广播、电视、互联网、移动通信等媒体应当配合地震部门做好地震预警信息的迅速发布。
配合职责核对
-/
def check_184ed64d7549_34 : Rule := ⟨"广播、电视、互联网、移动通信等媒体", .assistance, "配合", "地震部门做好地震预警信息的迅速发布"⟩
theorem rule_184ed64d7549_34 (e : Evidence) :
    review check_184ed64d7549_34 e = .met ↔ fulfilled check_184ed64d7549_34 e :=
  met_iff check_184ed64d7549_34 e
example : tests check_184ed64d7549_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十四条（节选）　风景名胜区应当加强无障碍设施的配套建设，
加强工作力度核对
-/
def check_73e408255b19_34 : Rule := ⟨"风景名胜区", .strengthen, "加强", "无障碍设施的配套建设"⟩
theorem rule_73e408255b19_34 (e : Evidence) :
    review check_73e408255b19_34 e = .met ↔ fulfilled check_73e408255b19_34 e :=
  met_iff check_73e408255b19_34 e
example : tests check_73e408255b19_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十九条（节选）　食品生产经营者应当配合相关部门进行监督检查，
配合职责核对
-/
def check_13c31f72871c_89 : Rule := ⟨"食品生产经营者", .assistance, "配合", "相关部门进行监督检查"⟩
theorem rule_13c31f72871c_89 (e : Evidence) :
    review check_13c31f72871c_89 e = .met ↔ fulfilled check_13c31f72871c_89 e :=
  met_iff check_13c31f72871c_89 e
example : tests check_13c31f72871c_89 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
