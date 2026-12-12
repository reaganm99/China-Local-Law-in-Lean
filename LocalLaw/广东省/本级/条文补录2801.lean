import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十二条（节选）　自贸试验区应当推动公共服务领域的支付服务向港澳银行业开放，
推动职责核对
-/
def check_15853e7aa7af_52 : Rule := ⟨"自贸试验区", .promotion, "推动", "公共服务领域的支付服务向港澳银行业开放"⟩
theorem rule_15853e7aa7af_52 (e : Evidence) :
    review check_15853e7aa7af_52 e = .met ↔ fulfilled check_15853e7aa7af_52 e :=
  met_iff check_15853e7aa7af_52 e
example : tests check_15853e7aa7af_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十七条（节选）　自贸试验区应当加强知识产权保护工作，
加强工作力度核对
-/
def check_15853e7aa7af_77 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护工作"⟩
theorem rule_15853e7aa7af_77 (e : Evidence) :
    review check_15853e7aa7af_77 e = .met ↔ fulfilled check_15853e7aa7af_77 e :=
  met_iff check_15853e7aa7af_77 e
example : tests check_15853e7aa7af_77 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第八条（节选）　省人民政府、广州市人民政府应当推动实施广州南沙科学城总体发展规划，
推动职责核对
-/
def check_c761efce7b55_8 : Rule := ⟨"省人民政府、广州市人民政府", .promotion, "推动", "实施广州南沙科学城总体发展规划"⟩
theorem rule_c761efce7b55_8 (e : Evidence) :
    review check_c761efce7b55_8 e = .met ↔ fulfilled check_c761efce7b55_8 e :=
  met_iff check_c761efce7b55_8 e
example : tests check_c761efce7b55_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十八条（节选）　省人民政府、广州市人民政府应当加大对南沙交通枢纽、轨道交通、高等级道路、干线公路等重大公共基础设施建设的支持力度，
加强工作力度核对
-/
def check_c761efce7b55_28 : Rule := ⟨"省人民政府、广州市人民政府", .strengthen, "加大", "对南沙交通枢纽、轨道交通、高等级道路、干线公路等重大公共基础设施建设的支持力度"⟩
theorem rule_c761efce7b55_28 (e : Evidence) :
    review check_c761efce7b55_28 e = .met ↔ fulfilled check_c761efce7b55_28 e :=
  met_iff check_c761efce7b55_28 e
example : tests check_c761efce7b55_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十三条（节选）　省人民政府及其政务服务和数据管理等有关部门、广州市人民政府及其政务服务和数据管理等有关部门应当推动南沙建设粤港澳大湾区市民服务中心，
推动职责核对
-/
def check_c761efce7b55_43 : Rule := ⟨"省人民政府及其政务服务和数据管理等有关部门、广州市人民政府及其政务服务和数据管理等有关部门", .promotion, "推动", "南沙建设粤港澳大湾区市民服务中心"⟩
theorem rule_c761efce7b55_43 (e : Evidence) :
    review check_c761efce7b55_43 e = .met ↔ fulfilled check_c761efce7b55_43 e :=
  met_iff check_c761efce7b55_43 e
example : tests check_c761efce7b55_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第八条（节选）　人大街道工委应当加强制度建设，
加强工作力度核对
-/
def check_7fc7232fd51f_8 : Rule := ⟨"人大街道工委", .strengthen, "加强", "制度建设"⟩
theorem rule_7fc7232fd51f_8 (e : Evidence) :
    review check_7fc7232fd51f_8 e = .met ↔ fulfilled check_7fc7232fd51f_8 e :=
  met_iff check_7fc7232fd51f_8 e
example : tests check_7fc7232fd51f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十七条（节选）　发生旱情紧急情况的，经省人民政府水行政主管部门同意，流域管理机构应当会同相关市、县人民政府水行政主管部门组织实施旱情紧急情况的水量调度预案。
会同职责核对
-/
def check_7ddfa9096da2_17 : Rule := ⟨"发生旱情紧急情况的，经省人民政府水行政主管部门同意，流域管理机构", .coordination, "会同", "相关市、县人民政府水行政主管部门组织实施旱情紧急情况的水量调度预案"⟩
theorem rule_7ddfa9096da2_17 (e : Evidence) :
    review check_7ddfa9096da2_17 e = .met ↔ fulfilled check_7ddfa9096da2_17 e :=
  met_iff check_7ddfa9096da2_17 e
example : tests check_7ddfa9096da2_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十三条（节选）　乡镇人民代表大会会议审查和批准本级财政预算、预算执行情况的报告、本级财政预算的调整方案和本级决算时，应当加强全口径预算、决算审查，
加强工作力度核对
-/
def check_771f7932214d_13 : Rule := ⟨"乡镇人民代表大会会议审查和批准本级财政预算、预算执行情况的报告、本级财政预算的调整方案和本级决算时，", .strengthen, "加强", "全口径预算、决算审查"⟩
theorem rule_771f7932214d_13 (e : Evidence) :
    review check_771f7932214d_13 e = .met ↔ fulfilled check_771f7932214d_13 e :=
  met_iff check_771f7932214d_13 e
example : tests check_771f7932214d_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十八条（节选）　县级以上人民政府电力行政主管部门应当加强执法队伍建设，
加强工作力度核对
-/
def check_ee428110763c_38 : Rule := ⟨"县级以上人民政府电力行政主管部门", .strengthen, "加强", "执法队伍建设"⟩
theorem rule_ee428110763c_38 (e : Evidence) :
    review check_ee428110763c_38 e = .met ↔ fulfilled check_ee428110763c_38 e :=
  met_iff check_ee428110763c_38 e
example : tests check_ee428110763c_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第十条（节选）　县级以上人民政府及生态环境、住房城乡建设、水利、农业农村等部门应当支持民族地区村镇污水、垃圾处理等环保基础设施建设；
支持职责核对
-/
def check_f9501bf9e19b_10 : Rule := ⟨"县级以上人民政府及生态环境、住房城乡建设、水利、农业农村等部门", .assistance, "支持", "民族地区村镇污水、垃圾处理等环保基础设施建设"⟩
theorem rule_f9501bf9e19b_10 (e : Evidence) :
    review check_f9501bf9e19b_10 e = .met ↔ fulfilled check_f9501bf9e19b_10 e :=
  met_iff check_f9501bf9e19b_10 e
example : tests check_f9501bf9e19b_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十九条（节选）　省和地级以上市人民政府及其农业农村、民政等部门应当支持民族地区做好乡村振兴工作，
支持职责核对
-/
def check_f9501bf9e19b_29 : Rule := ⟨"省和地级以上市人民政府及其农业农村、民政等部门", .assistance, "支持", "民族地区做好乡村振兴工作"⟩
theorem rule_f9501bf9e19b_29 (e : Evidence) :
    review check_f9501bf9e19b_29 e = .met ↔ fulfilled check_f9501bf9e19b_29 e :=
  met_iff check_f9501bf9e19b_29 e
example : tests check_f9501bf9e19b_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十四条（节选）　省、地级以上市人民政府工业和信息化等有关主管部门应当推动海洋工程装备制造业巩固提升，
推动职责核对
-/
def check_16d08a6506ba_14 : Rule := ⟨"省、地级以上市人民政府工业和信息化等有关主管部门", .promotion, "推动", "海洋工程装备制造业巩固提升"⟩
theorem rule_16d08a6506ba_14 (e : Evidence) :
    review check_16d08a6506ba_14 e = .met ↔ fulfilled check_16d08a6506ba_14 e :=
  met_iff check_16d08a6506ba_14 e
example : tests check_16d08a6506ba_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十四条（节选）　省和内地九市应当加强12355热线建设，
加强工作力度核对
-/
def check_7f7d8a5744a6_24 : Rule := ⟨"省和内地九市", .strengthen, "加强", "12355热线建设"⟩
theorem rule_7f7d8a5744a6_24 (e : Evidence) :
    review check_7f7d8a5744a6_24 e = .met ↔ fulfilled check_7f7d8a5744a6_24 e :=
  met_iff check_7f7d8a5744a6_24 e
example : tests check_7f7d8a5744a6_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十五条（节选）　省人民政府交通运输主管部门应当组织建立地方铁路省级综合监控调度指挥平台，
组织职责核对
-/
def check_aa3c24ee55fb_15 : Rule := ⟨"省人民政府交通运输主管部门", .coordination, "组织", "建立地方铁路省级综合监控调度指挥平台"⟩
theorem rule_aa3c24ee55fb_15 (e : Evidence) :
    review check_aa3c24ee55fb_15 e = .met ↔ fulfilled check_aa3c24ee55fb_15 e :=
  met_iff check_aa3c24ee55fb_15 e
example : tests check_aa3c24ee55fb_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第二条（节选）　机关、团体、企业事业单位及其他组织（以下统称单位）应当组织本单位的人员参加义务植树活动。
组织职责核对
-/
def check_e41fec5872eb_2 : Rule := ⟨"机关、团体、企业事业单位及其他组织（以下统称单位）", .coordination, "组织", "本单位的人员参加义务植树活动"⟩
theorem rule_e41fec5872eb_2 (e : Evidence) :
    review check_e41fec5872eb_2 e = .met ↔ fulfilled check_e41fec5872eb_2 e :=
  met_iff check_e41fec5872eb_2 e
example : tests check_e41fec5872eb_2 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六十四条（节选）　县级以上人民政府应当支持发展品牌化和连锁经营的养老机构和其他养老服务组织，
支持职责核对
-/
def check_5097f06455cc_64 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "发展品牌化和连锁经营的养老机构和其他养老服务组织"⟩
theorem rule_5097f06455cc_64 (e : Evidence) :
    review check_5097f06455cc_64 e = .met ↔ fulfilled check_5097f06455cc_64 e :=
  met_iff check_5097f06455cc_64 e
example : tests check_5097f06455cc_64 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第七条（节选）　编制县级农村供水规划，应当征求乡镇人民政府意见，
征求职责核对
-/
def check_941dbcbe1aaf_7 : Rule := ⟨"编制县级农村供水规划，", .procedure, "征求", "乡镇人民政府意见"⟩
theorem rule_941dbcbe1aaf_7 (e : Evidence) :
    review check_941dbcbe1aaf_7 e = .met ↔ fulfilled check_941dbcbe1aaf_7 e :=
  met_iff check_941dbcbe1aaf_7 e
example : tests check_941dbcbe1aaf_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十一条（节选）　乡镇人民政府编制村道规划，应当征求沿线村民委员会和村民的意见。
征求职责核对
-/
def check_03304b9e1c24_11 : Rule := ⟨"乡镇人民政府编制村道规划，", .procedure, "征求", "沿线村民委员会和村民的意见"⟩
theorem rule_03304b9e1c24_11 (e : Evidence) :
    review check_03304b9e1c24_11 e = .met ↔ fulfilled check_03304b9e1c24_11 e :=
  met_iff check_03304b9e1c24_11 e
example : tests check_03304b9e1c24_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十二条（节选）　编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，应当征求同级人民政府交通运输主管部门的意见。
征求职责核对
-/
def check_03304b9e1c24_12 : Rule := ⟨"编制国民经济和社会发展规划、国土空间规划等，涉及农村公路规划内容的，", .procedure, "征求", "同级人民政府交通运输主管部门的意见"⟩
theorem rule_03304b9e1c24_12 (e : Evidence) :
    review check_03304b9e1c24_12 e = .met ↔ fulfilled check_03304b9e1c24_12 e :=
  met_iff check_03304b9e1c24_12 e
example : tests check_03304b9e1c24_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第十四条（节选）　人民代表大会常务委员会代表工作机构、乡镇人民代表大会办公室应当会同有关方面组织代表加强履职学习，
会同职责核对
-/
def check_80a74871a5b7_14 : Rule := ⟨"人民代表大会常务委员会代表工作机构、乡镇人民代表大会办公室", .coordination, "会同", "有关方面组织代表加强履职学习"⟩
theorem rule_80a74871a5b7_14 (e : Evidence) :
    review check_80a74871a5b7_14 e = .met ↔ fulfilled check_80a74871a5b7_14 e :=
  met_iff check_80a74871a5b7_14 e
example : tests check_80a74871a5b7_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十八条（节选）　人民代表大会常务委员会主任、副主任和乡镇人民代表大会主席、副主席每年应当参加检查督办代表建议、批评和意见办理工作。
参加职责核对
-/
def check_80a74871a5b7_38 : Rule := ⟨"人民代表大会常务委员会主任、副主任和乡镇人民代表大会主席、副主席每年", .procedure, "参加", "检查督办代表建议、批评和意见办理工作"⟩
theorem rule_80a74871a5b7_38 (e : Evidence) :
    review check_80a74871a5b7_38 e = .met ↔ fulfilled check_80a74871a5b7_38 e :=
  met_iff check_80a74871a5b7_38 e
example : tests check_80a74871a5b7_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十三条（节选）　人大常委会会议审议重大事项时，有关机关、组织应当派人到会听取意见，
派员职责核对
-/
def check_5feec32a7dcd_13 : Rule := ⟨"人大常委会会议审议重大事项时，有关机关、组织", .delegation, "派人", "到会听取意见"⟩
theorem rule_5feec32a7dcd_13 (e : Evidence) :
    review check_5feec32a7dcd_13 e = .met ↔ fulfilled check_5feec32a7dcd_13 e :=
  met_iff check_5feec32a7dcd_13 e
example : tests check_5feec32a7dcd_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十条（节选）　编纂地方志应当加强调查研究，
加强工作力度核对
-/
def check_86e00acbdc40_10 : Rule := ⟨"编纂地方志", .strengthen, "加强", "调查研究"⟩
theorem rule_86e00acbdc40_10 (e : Evidence) :
    review check_86e00acbdc40_10 e = .met ↔ fulfilled check_86e00acbdc40_10 e :=
  met_iff check_86e00acbdc40_10 e
example : tests check_86e00acbdc40_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十一条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_a9ef6a47ad76_31 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_a9ef6a47ad76_31 (e : Evidence) :
    review check_a9ef6a47ad76_31 e = .met ↔ fulfilled check_a9ef6a47ad76_31 e :=
  met_iff check_a9ef6a47ad76_31 e
example : tests check_a9ef6a47ad76_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十四条（节选）　华侨民族宗教委员会审查自治条例和单行条例，应当征求有关的专门委员会和常务委员会法制工作机构的意见。
征求职责核对
-/
def check_a9ef6a47ad76_84 : Rule := ⟨"华侨民族宗教委员会审查自治条例和单行条例，", .procedure, "征求", "有关的专门委员会和常务委员会法制工作机构的意见"⟩
theorem rule_a9ef6a47ad76_84 (e : Evidence) :
    review check_a9ef6a47ad76_84 e = .met ↔ fulfilled check_a9ef6a47ad76_84 e :=
  met_iff check_a9ef6a47ad76_84 e
example : tests check_a9ef6a47ad76_84 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十五条（节选）　城市、县人民政府城乡规划主管部门接到申请后，应当组织专家论证，
组织职责核对
-/
def check_af315c3996bd_65 : Rule := ⟨"城市、县人民政府城乡规划主管部门接到申请后，", .coordination, "组织", "专家论证"⟩
theorem rule_af315c3996bd_65 (e : Evidence) :
    review check_af315c3996bd_65 e = .met ↔ fulfilled check_af315c3996bd_65 e :=
  met_iff check_af315c3996bd_65 e
example : tests check_af315c3996bd_65 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第八条（节选）　用人单位以应当参加失业保险的职工的缴费工资之和为基数，
参加职责核对
-/
def check_9a248f14b8e5_8 : Rule := ⟨"用人单位以", .procedure, "参加", "失业保险的职工的缴费工资之和为基数"⟩
theorem rule_9a248f14b8e5_8 (e : Evidence) :
    review check_9a248f14b8e5_8 e = .met ↔ fulfilled check_9a248f14b8e5_8 e :=
  met_iff check_9a248f14b8e5_8 e
example : tests check_9a248f14b8e5_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十四条（节选）　相关管理单位应当加强对学校周边的河道堤防、山塘、水库的安全巡查，
加强工作力度核对
-/
def check_1f6be3fb7d81_44 : Rule := ⟨"相关管理单位", .strengthen, "加强", "对学校周边的河道堤防、山塘、水库的安全巡查"⟩
theorem rule_1f6be3fb7d81_44 (e : Evidence) :
    review check_1f6be3fb7d81_44 e = .met ↔ fulfilled check_1f6be3fb7d81_44 e :=
  met_iff check_1f6be3fb7d81_44 e
example : tests check_1f6be3fb7d81_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十五条（节选）　将宗教活动场所划入景区，应当征求该宗教活动场所和县级人民政府宗教事务部门的意见。
征求职责核对
-/
def check_64a6d65d61f0_25 : Rule := ⟨"将宗教活动场所划入景区，", .procedure, "征求", "该宗教活动场所和县级人民政府宗教事务部门的意见"⟩
theorem rule_64a6d65d61f0_25 (e : Evidence) :
    review check_64a6d65d61f0_25 e = .met ↔ fulfilled check_64a6d65d61f0_25 e :=
  met_iff check_64a6d65d61f0_25 e
example : tests check_64a6d65d61f0_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十五条（节选）　从事互联网宗教信息服务，应当加强对服务内容和传播平台的管理，
加强工作力度核对
-/
def check_64a6d65d61f0_35 : Rule := ⟨"从事互联网宗教信息服务，", .strengthen, "加强", "对服务内容和传播平台的管理"⟩
theorem rule_64a6d65d61f0_35 (e : Evidence) :
    review check_64a6d65d61f0_35 e = .met ↔ fulfilled check_64a6d65d61f0_35 e :=
  met_iff check_64a6d65d61f0_35 e
example : tests check_64a6d65d61f0_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十六条（节选）　县级以上的地方各级人民代表大会各专门委员会和常务委员会办事机构、工作机构应当加强具体指导。
加强工作力度核对
-/
def check_50cc24033005_16 : Rule := ⟨"县级以上的地方各级人民代表大会各专门委员会和常务委员会办事机构、工作机构", .strengthen, "加强", "具体指导"⟩
theorem rule_50cc24033005_16 (e : Evidence) :
    review check_50cc24033005_16 e = .met ↔ fulfilled check_50cc24033005_16 e :=
  met_iff check_50cc24033005_16 e
example : tests check_50cc24033005_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十六条（节选）　工会应当推动职工服务站点建设，
推动职责核对
-/
def check_9aa041a76dfb_16 : Rule := ⟨"工会", .promotion, "推动", "职工服务站点建设"⟩
theorem rule_9aa041a76dfb_16 (e : Evidence) :
    review check_9aa041a76dfb_16 e = .met ↔ fulfilled check_9aa041a76dfb_16 e :=
  met_iff check_9aa041a76dfb_16 e
example : tests check_9aa041a76dfb_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十二条（节选）　律师应当参加律师执业年度考核。
参加职责核对
-/
def check_3f7309f9e04f_52 : Rule := ⟨"律师", .procedure, "参加", "律师执业年度考核"⟩
theorem rule_3f7309f9e04f_52 (e : Evidence) :
    review check_3f7309f9e04f_52 e = .met ↔ fulfilled check_3f7309f9e04f_52 e :=
  met_iff check_3f7309f9e04f_52 e
example : tests check_3f7309f9e04f_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第八条（节选）　编制循环经济发展规划应当听取专家学者和社会公众的意见。
听取职责核对
-/
def check_c16cb11b4deb_8 : Rule := ⟨"编制循环经济发展规划", .procedure, "听取", "专家学者和社会公众的意见"⟩
theorem rule_c16cb11b4deb_8 (e : Evidence) :
    review check_c16cb11b4deb_8 e = .met ↔ fulfilled check_c16cb11b4deb_8 e :=
  met_iff check_c16cb11b4deb_8 e
example : tests check_c16cb11b4deb_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十条（节选）　县级以上文物行政主管部门和教育、科技、新闻出版、广播电视主管部门以及报刊、广播、电视、互联网等媒体，应当加强文物保护的宣传教育工作，
加强工作力度核对
-/
def check_796684305ebc_10 : Rule := ⟨"县级以上文物行政主管部门和教育、科技、新闻出版、广播电视主管部门以及报刊、广播、电视、互联网等媒体，", .strengthen, "加强", "文物保护的宣传教育工作"⟩
theorem rule_796684305ebc_10 (e : Evidence) :
    review check_796684305ebc_10 e = .met ↔ fulfilled check_796684305ebc_10 e :=
  met_iff check_796684305ebc_10 e
example : tests check_796684305ebc_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第十一条（节选）　各级人民政府和残疾人联合会应当鼓励残疾人自尊、自信、自强、自立，
鼓励职责核对
-/
def check_effc2d126e0f_11 : Rule := ⟨"各级人民政府和残疾人联合会", .promotion, "鼓励", "残疾人自尊、自信、自强、自立"⟩
theorem rule_effc2d126e0f_11 (e : Evidence) :
    review check_effc2d126e0f_11 e = .met ↔ fulfilled check_effc2d126e0f_11 e :=
  met_iff check_effc2d126e0f_11 e
example : tests check_effc2d126e0f_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十二条（节选）　残疾人就业服务机构，应当组织开展免费的职业指导、职业介绍和职业培训，
组织开展职责核对
-/
def check_effc2d126e0f_42 : Rule := ⟨"残疾人就业服务机构，", .combined, "组织开展", "免费的职业指导、职业介绍和职业培训"⟩
theorem rule_effc2d126e0f_42 (e : Evidence) :
    review check_effc2d126e0f_42 e = .met ↔ fulfilled check_effc2d126e0f_42 e :=
  met_iff check_effc2d126e0f_42 e
example : tests check_effc2d126e0f_42 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第五条（节选）　省、市国家机关作出有关民族自治地方的决议、决定、命令，应当听取民族自治地方和民族工作部门的意见，
听取职责核对
-/
def check_20b9e05bf9b0_5 : Rule := ⟨"省、市国家机关作出有关民族自治地方的决议、决定、命令，", .procedure, "听取", "民族自治地方和民族工作部门的意见"⟩
theorem rule_20b9e05bf9b0_5 (e : Evidence) :
    review check_20b9e05bf9b0_5 e = .met ↔ fulfilled check_20b9e05bf9b0_5 e :=
  met_iff check_20b9e05bf9b0_5 e
example : tests check_20b9e05bf9b0_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第七条（节选）　省、市人民政府及其有关部门应当加大对民族自治地方的扶贫资金投入，
加强工作力度核对
-/
def check_20b9e05bf9b0_7 : Rule := ⟨"省、市人民政府及其有关部门", .strengthen, "加大", "对民族自治地方的扶贫资金投入"⟩
theorem rule_20b9e05bf9b0_7 (e : Evidence) :
    review check_20b9e05bf9b0_7 e = .met ↔ fulfilled check_20b9e05bf9b0_7 e :=
  met_iff check_20b9e05bf9b0_7 e
example : tests check_20b9e05bf9b0_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十八条（节选）　省、市人民政府及其有关部门应当支持民族自治地方加强环境保护，
支持职责核对
-/
def check_20b9e05bf9b0_18 : Rule := ⟨"省、市人民政府及其有关部门", .assistance, "支持", "民族自治地方加强环境保护"⟩
theorem rule_20b9e05bf9b0_18 (e : Evidence) :
    review check_20b9e05bf9b0_18 e = .met ↔ fulfilled check_20b9e05bf9b0_18 e :=
  met_iff check_20b9e05bf9b0_18 e
example : tests check_20b9e05bf9b0_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十条（节选）　省、市人民政府及其有关部门应当支持民族自治地方发展寄宿制教育，
支持职责核对
-/
def check_20b9e05bf9b0_20 : Rule := ⟨"省、市人民政府及其有关部门", .assistance, "支持", "民族自治地方发展寄宿制教育"⟩
theorem rule_20b9e05bf9b0_20 (e : Evidence) :
    review check_20b9e05bf9b0_20 e = .met ↔ fulfilled check_20b9e05bf9b0_20 e :=
  met_iff check_20b9e05bf9b0_20 e
example : tests check_20b9e05bf9b0_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十五条（节选）　省、市人民政府及其有关部门应当加大对民族自治地方公共卫生体系建设的资金投入和技术支持，
加强工作力度核对
-/
def check_20b9e05bf9b0_25 : Rule := ⟨"省、市人民政府及其有关部门", .strengthen, "加大", "对民族自治地方公共卫生体系建设的资金投入和技术支持"⟩
theorem rule_20b9e05bf9b0_25 (e : Evidence) :
    review check_20b9e05bf9b0_25 e = .met ↔ fulfilled check_20b9e05bf9b0_25 e :=
  met_iff check_20b9e05bf9b0_25 e
example : tests check_20b9e05bf9b0_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十七条（节选）　省、市人民政府及其有关部门应当加大对民族自治地方劳动力的职业技能培训力度，
加强工作力度核对
-/
def check_20b9e05bf9b0_27 : Rule := ⟨"省、市人民政府及其有关部门", .strengthen, "加大", "对民族自治地方劳动力的职业技能培训力度"⟩
theorem rule_20b9e05bf9b0_27 (e : Evidence) :
    review check_20b9e05bf9b0_27 e = .met ↔ fulfilled check_20b9e05bf9b0_27 e :=
  met_iff check_20b9e05bf9b0_27 e
example : tests check_20b9e05bf9b0_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十五条（节选）　各级人民政府规划新建、扩建和改建城镇，应当组织自然资源、住房城乡建设、城市供水等有关部门和消防救援机构，
组织职责核对
-/
def check_376e2d9f083a_15 : Rule := ⟨"各级人民政府规划新建、扩建和改建城镇，", .coordination, "组织", "自然资源、住房城乡建设、城市供水等有关部门和消防救援机构"⟩
theorem rule_376e2d9f083a_15 (e : Evidence) :
    review check_376e2d9f083a_15 e = .met ↔ fulfilled check_376e2d9f083a_15 e :=
  met_iff check_376e2d9f083a_15 e
example : tests check_376e2d9f083a_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第五条（节选）　县级以上人民政府管理矿山企业的主管部门（以下简称主管部门）必须加强对矿山安全工作的管理，
加强工作力度核对
-/
def check_0450a1482a92_5 : Rule := ⟨"县级以上人民政府管理矿山企业的主管部门（以下简称主管部门）", .strengthen, "加强", "对矿山安全工作的管理"⟩
theorem rule_0450a1482a92_5 (e : Evidence) :
    review check_0450a1482a92_5 e = .met ↔ fulfilled check_0450a1482a92_5 e :=
  met_iff check_0450a1482a92_5 e
example : tests check_0450a1482a92_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十五条（节选）　妇女联合会应当推动居民委员会、村民委员会设立社区家长学校等家庭教育指导服务站点，
推动职责核对
-/
def check_b7f049e921a7_25 : Rule := ⟨"妇女联合会", .promotion, "推动", "居民委员会、村民委员会设立社区家长学校等家庭教育指导服务站点"⟩
theorem rule_b7f049e921a7_25 (e : Evidence) :
    review check_b7f049e921a7_25 e = .met ↔ fulfilled check_b7f049e921a7_25 e :=
  met_iff check_b7f049e921a7_25 e
example : tests check_b7f049e921a7_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十九条（节选）　工艺美术主管部门、工艺美术社会组织应当引导企业、工艺美术从业人员开展跨门类、跨行业、跨学科、跨地域合作，
引导职责核对
-/
def check_b2616f76cfd7_29 : Rule := ⟨"工艺美术主管部门、工艺美术社会组织", .promotion, "引导", "企业、工艺美术从业人员开展跨门类、跨行业、跨学科、跨地域合作"⟩
theorem rule_b2616f76cfd7_29 (e : Evidence) :
    review check_b2616f76cfd7_29 e = .met ↔ fulfilled check_b2616f76cfd7_29 e :=
  met_iff check_b2616f76cfd7_29 e
example : tests check_b2616f76cfd7_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第三十三条（节选）　工艺美术主管部门应当协同文化和旅游等主管部门开发工艺美术工业旅游、乡村旅游产品，
协同职责核对
-/
def check_b2616f76cfd7_33 : Rule := ⟨"工艺美术主管部门", .coordination, "协同", "文化和旅游等主管部门开发工艺美术工业旅游、乡村旅游产品"⟩
theorem rule_b2616f76cfd7_33 (e : Evidence) :
    review check_b2616f76cfd7_33 e = .met ↔ fulfilled check_b2616f76cfd7_33 e :=
  met_iff check_b2616f76cfd7_33 e
example : tests check_b2616f76cfd7_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六条（节选）　市场主体应当加强内部管理和自我约束，
加强工作力度核对
-/
def check_4dc9ee201108_6 : Rule := ⟨"市场主体", .strengthen, "加强", "内部管理和自我约束"⟩
theorem rule_4dc9ee201108_6 (e : Evidence) :
    review check_4dc9ee201108_6 e = .met ↔ fulfilled check_4dc9ee201108_6 e :=
  met_iff check_4dc9ee201108_6 e
example : tests check_4dc9ee201108_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第六条（节选）　建设工程勘察、设计行业应当加强行业自律，
加强工作力度核对
-/
def check_7dc95508f848_6 : Rule := ⟨"建设工程勘察、设计行业", .strengthen, "加强", "行业自律"⟩
theorem rule_7dc95508f848_6 (e : Evidence) :
    review check_7dc95508f848_6 e = .met ↔ fulfilled check_7dc95508f848_6 e :=
  met_iff check_7dc95508f848_6 e
example : tests check_7dc95508f848_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十四条（节选）　建设单位在建设工程施工前，应当组织勘察、设计单位向施工单位和监理单位说明建设工程勘察、设计意图，
组织职责核对
-/
def check_7dc95508f848_24 : Rule := ⟨"建设单位在建设工程施工前，", .coordination, "组织", "勘察、设计单位向施工单位和监理单位说明建设工程勘察、设计意图"⟩
theorem rule_7dc95508f848_24 (e : Evidence) :
    review check_7dc95508f848_24 e = .met ↔ fulfilled check_7dc95508f848_24 e :=
  met_iff check_7dc95508f848_24 e
example : tests check_7dc95508f848_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十三条（节选）　省、地级以上市人民政府应当支持快递经营企业在境外依法开办快递服务机构、设置快件处理场所、建设国际快递服务网络。
支持职责核对
-/
def check_cddbaa8c4725_13 : Rule := ⟨"省、地级以上市人民政府", .assistance, "支持", "快递经营企业在境外依法开办快递服务机构、设置快件处理场所、建设国际快递服务网络"⟩
theorem rule_cddbaa8c4725_13 (e : Evidence) :
    review check_cddbaa8c4725_13 e = .met ↔ fulfilled check_cddbaa8c4725_13 e :=
  met_iff check_cddbaa8c4725_13 e
example : tests check_cddbaa8c4725_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十条（节选）　编制成品油零售网点发展规划，应当统筹考虑成品油市场需求、城乡区域均衡发展、新能源替代等因素，
统筹职责核对
-/
def check_c1cb9277218b_10 : Rule := ⟨"编制成品油零售网点发展规划，", .coordination, "统筹", "考虑成品油市场需求、城乡区域均衡发展、新能源替代等因素"⟩
theorem rule_c1cb9277218b_10 (e : Evidence) :
    review check_c1cb9277218b_10 e = .met ↔ fulfilled check_c1cb9277218b_10 e :=
  met_iff check_c1cb9277218b_10 e
example : tests check_c1cb9277218b_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十条（节选）　省人民政府及发展改革、科技、工业和信息化等有关部门应当统筹规划集成电路产业发展，
统筹职责核对
-/
def check_d52d99da2583_10 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化等有关部门", .coordination, "统筹", "规划集成电路产业发展"⟩
theorem rule_d52d99da2583_10 (e : Evidence) :
    review check_d52d99da2583_10 e = .met ↔ fulfilled check_d52d99da2583_10 e :=
  met_iff check_d52d99da2583_10 e
example : tests check_d52d99da2583_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第五十条（节选）　县级以上人民政府及教育、科技、工业和信息化、财政等有关部门应当支持科研机构、高等学校和企业完善数字技术转移机制；
支持职责核对
-/
def check_d52d99da2583_50 : Rule := ⟨"县级以上人民政府及教育、科技、工业和信息化、财政等有关部门", .assistance, "支持", "科研机构、高等学校和企业完善数字技术转移机制"⟩
theorem rule_d52d99da2583_50 (e : Evidence) :
    review check_d52d99da2583_50 e = .met ↔ fulfilled check_d52d99da2583_50 e :=
  met_iff check_d52d99da2583_50 e
example : tests check_d52d99da2583_50 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十七条（节选）　情况复杂经调解不能达成协议的，调处机构应当邀请公众代表、相关专家、有关社会组织和当事方亲友代表参与再调解，
邀请职责核对
-/
def check_49b213a3db02_37 : Rule := ⟨"情况复杂经调解不能达成协议的，调处机构", .procedure, "邀请", "公众代表、相关专家、有关社会组织和当事方亲友代表参与再调解"⟩
theorem rule_49b213a3db02_37 (e : Evidence) :
    review check_49b213a3db02_37 e = .met ↔ fulfilled check_49b213a3db02_37 e :=
  met_iff check_49b213a3db02_37 e
example : tests check_49b213a3db02_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第十六条（节选）　县级以上林长应当推动运用科技手段加强林业资源保护，
推动职责核对
-/
def check_bbca3833c592_16 : Rule := ⟨"县级以上林长", .promotion, "推动", "运用科技手段加强林业资源保护"⟩
theorem rule_bbca3833c592_16 (e : Evidence) :
    review check_bbca3833c592_16 e = .met ↔ fulfilled check_bbca3833c592_16 e :=
  met_iff check_bbca3833c592_16 e
example : tests check_bbca3833c592_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第十八条（节选）　县级以上林长应当推动林业行政执法体系建设，
推动职责核对
-/
def check_bbca3833c592_18 : Rule := ⟨"县级以上林长", .promotion, "推动", "林业行政执法体系建设"⟩
theorem rule_bbca3833c592_18 (e : Evidence) :
    review check_bbca3833c592_18 e = .met ↔ fulfilled check_bbca3833c592_18 e :=
  met_iff check_bbca3833c592_18 e
example : tests check_bbca3833c592_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第二十九条（节选）　对生产、销售假冒伪劣商品的重点地区进行查处时，应当加强对大宗假冒伪劣商品批发商，
加强工作力度核对
-/
def check_cc1bc7fc310f_29 : Rule := ⟨"对生产、销售假冒伪劣商品的重点地区进行查处时，", .strengthen, "加强", "对大宗假冒伪劣商品批发商"⟩
theorem rule_cc1bc7fc310f_29 (e : Evidence) :
    review check_cc1bc7fc310f_29 e = .met ↔ fulfilled check_cc1bc7fc310f_29 e :=
  met_iff check_cc1bc7fc310f_29 e
example : tests check_cc1bc7fc310f_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十七条（节选）　报刊、广播、电视、网络等媒体应当加大舆论监督力度，
加强工作力度核对
-/
def check_cc1bc7fc310f_47 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加大", "舆论监督力度"⟩
theorem rule_cc1bc7fc310f_47 (e : Evidence) :
    review check_cc1bc7fc310f_47 e = .met ↔ fulfilled check_cc1bc7fc310f_47 e :=
  met_iff check_cc1bc7fc310f_47 e
example : tests check_cc1bc7fc310f_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第二十四条（节选）　城市的规划和建设应当统筹考虑大气流通、污染物扩散条件等因素，
统筹职责核对
-/
def check_c97c41010556_24 : Rule := ⟨"城市的规划和建设", .coordination, "统筹", "考虑大气流通、污染物扩散条件等因素"⟩
theorem rule_c97c41010556_24 (e : Evidence) :
    review check_c97c41010556_24 e = .met ↔ fulfilled check_c97c41010556_24 e :=
  met_iff check_c97c41010556_24 e
example : tests check_c97c41010556_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十三条（节选）　县级以上气象主管机构，应当加强雷电的监测、预报以及防御雷电灾害的技术研究和管理。
加强工作力度核对
-/
def check_0a929c6257c0_13 : Rule := ⟨"县级以上气象主管机构，", .strengthen, "加强", "雷电的监测、预报以及防御雷电灾害的技术研究和管理"⟩
theorem rule_0a929c6257c0_13 (e : Evidence) :
    review check_0a929c6257c0_13 e = .met ↔ fulfilled check_0a929c6257c0_13 e :=
  met_iff check_0a929c6257c0_13 e
example : tests check_0a929c6257c0_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第十六条（节选）　水产品行业协会、渔民专业合作经济组织应当指导其成员建立水产品质量安全管理制度，
指导职责核对
-/
def check_60ca16bfb4cf_16 : Rule := ⟨"水产品行业协会、渔民专业合作经济组织", .assistance, "指导", "其成员建立水产品质量安全管理制度"⟩
theorem rule_60ca16bfb4cf_16 (e : Evidence) :
    review check_60ca16bfb4cf_16 e = .met ↔ fulfilled check_60ca16bfb4cf_16 e :=
  met_iff check_60ca16bfb4cf_16 e
example : tests check_60ca16bfb4cf_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十三条（节选）　合作区应当推进高端现代服务业发展，
推进职责核对
-/
def check_4b047e1ff6a9_23 : Rule := ⟨"合作区", .promotion, "推进", "高端现代服务业发展"⟩
theorem rule_4b047e1ff6a9_23 (e : Evidence) :
    review check_4b047e1ff6a9_23 e = .met ↔ fulfilled check_4b047e1ff6a9_23 e :=
  met_iff check_4b047e1ff6a9_23 e
example : tests check_4b047e1ff6a9_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十八条（节选）　合作区应当推进土地管理改革创新，
推进职责核对
-/
def check_4b047e1ff6a9_28 : Rule := ⟨"合作区", .promotion, "推进", "土地管理改革创新"⟩
theorem rule_4b047e1ff6a9_28 (e : Evidence) :
    review check_4b047e1ff6a9_28 e = .met ↔ fulfilled check_4b047e1ff6a9_28 e :=
  met_iff check_4b047e1ff6a9_28 e
example : tests check_4b047e1ff6a9_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十九条（节选）　合作区应当统筹推进城乡交通路网、公用设施、生态环境基础设施、综合管廊、信息基础设施、公共文化设施等基础设施的建设改造和运营管理。
统筹推进职责核对
-/
def check_4b047e1ff6a9_29 : Rule := ⟨"合作区", .combined, "统筹推进", "城乡交通路网、公用设施、生态环境基础设施、综合管廊、信息基础设施、公共文化设施等基础设施的建设改造和运营管理"⟩
theorem rule_4b047e1ff6a9_29 (e : Evidence) :
    review check_4b047e1ff6a9_29 e = .met ↔ fulfilled check_4b047e1ff6a9_29 e :=
  met_iff check_4b047e1ff6a9_29 e
example : tests check_4b047e1ff6a9_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十条（节选）　合作区应当推动数字城市与现实城市同步规划、同步建设，
推动职责核对
-/
def check_4b047e1ff6a9_30 : Rule := ⟨"合作区", .promotion, "推动", "数字城市与现实城市同步规划、同步建设"⟩
theorem rule_4b047e1ff6a9_30 (e : Evidence) :
    review check_4b047e1ff6a9_30 e = .met ↔ fulfilled check_4b047e1ff6a9_30 e :=
  met_iff check_4b047e1ff6a9_30 e
example : tests check_4b047e1ff6a9_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十五条（节选）　合作区应当推动各类社会组织规范、健康、有序发展，
推动职责核对
-/
def check_4b047e1ff6a9_35 : Rule := ⟨"合作区", .promotion, "推动", "各类社会组织规范、健康、有序发展"⟩
theorem rule_4b047e1ff6a9_35 (e : Evidence) :
    review check_4b047e1ff6a9_35 e = .met ↔ fulfilled check_4b047e1ff6a9_35 e :=
  met_iff check_4b047e1ff6a9_35 e
example : tests check_4b047e1ff6a9_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十七条（节选）　合作区应当鼓励和支持市场主体提供公共服务，
鼓励支持职责核对
-/
def check_4b047e1ff6a9_37 : Rule := ⟨"合作区", .combined, "鼓励和支持", "市场主体提供公共服务"⟩
theorem rule_4b047e1ff6a9_37 (e : Evidence) :
    review check_4b047e1ff6a9_37 e = .met ↔ fulfilled check_4b047e1ff6a9_37 e :=
  met_iff check_4b047e1ff6a9_37 e
example : tests check_4b047e1ff6a9_37 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十条（节选）　合作区应当加强知识产权保护，
加强工作力度核对
-/
def check_4b047e1ff6a9_40 : Rule := ⟨"合作区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_4b047e1ff6a9_40 (e : Evidence) :
    review check_4b047e1ff6a9_40 e = .met ↔ fulfilled check_4b047e1ff6a9_40 e :=
  met_iff check_4b047e1ff6a9_40 e
example : tests check_4b047e1ff6a9_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十九条（节选）　深圳市应当支持合作区开展人才管理改革试验，
支持职责核对
-/
def check_4b047e1ff6a9_49 : Rule := ⟨"深圳市", .assistance, "支持", "合作区开展人才管理改革试验"⟩
theorem rule_4b047e1ff6a9_49 (e : Evidence) :
    review check_4b047e1ff6a9_49 e = .met ↔ fulfilled check_4b047e1ff6a9_49 e :=
  met_iff check_4b047e1ff6a9_49 e
example : tests check_4b047e1ff6a9_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十条（节选）　负责知识产权保护的主管部门、商务部门应当引导老字号商事主体通过申请专利、注册商标、登记著作权、申请地理标志产品保护以及商业秘密保护等方式维护自身合法权益，
引导职责核对
-/
def check_8e1f04055e97_20 : Rule := ⟨"负责知识产权保护的主管部门、商务部门", .promotion, "引导", "老字号商事主体通过申请专利、注册商标、登记著作权、申请地理标志产品保护以及商业秘密保护等方式维护自身合法权益"⟩
theorem rule_8e1f04055e97_20 (e : Evidence) :
    review check_8e1f04055e97_20 e = .met ↔ fulfilled check_8e1f04055e97_20 e :=
  met_iff check_8e1f04055e97_20 e
example : tests check_8e1f04055e97_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十三条（节选）　负责知识产权保护的主管部门、相关部门和司法机关应当加强知识产权行政执法和司法信息共享，
加强工作力度核对
-/
def check_8e1f04055e97_23 : Rule := ⟨"负责知识产权保护的主管部门、相关部门和司法机关", .strengthen, "加强", "知识产权行政执法和司法信息共享"⟩
theorem rule_8e1f04055e97_23 (e : Evidence) :
    review check_8e1f04055e97_23 e = .met ↔ fulfilled check_8e1f04055e97_23 e :=
  met_iff check_8e1f04055e97_23 e
example : tests check_8e1f04055e97_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十六条（节选）　负责知识产权保护的主管部门、相关部门和司法机关应当加强知识产权快速维权机制建设，
加强工作力度核对
-/
def check_8e1f04055e97_26 : Rule := ⟨"负责知识产权保护的主管部门、相关部门和司法机关", .strengthen, "加强", "知识产权快速维权机制建设"⟩
theorem rule_8e1f04055e97_26 (e : Evidence) :
    review check_8e1f04055e97_26 e = .met ↔ fulfilled check_8e1f04055e97_26 e :=
  met_iff check_8e1f04055e97_26 e
example : tests check_8e1f04055e97_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十九条（节选）　负责知识产权保护的主管部门、商务部门应当指导有关单位及社会组织对重点行业和领域的知识产权状况、发展趋势、竞争态势，
指导职责核对
-/
def check_8e1f04055e97_39 : Rule := ⟨"负责知识产权保护的主管部门、商务部门", .assistance, "指导", "有关单位及社会组织对重点行业和领域的知识产权状况、发展趋势、竞争态势"⟩
theorem rule_8e1f04055e97_39 (e : Evidence) :
    review check_8e1f04055e97_39 e = .met ↔ fulfilled check_8e1f04055e97_39 e :=
  met_iff check_8e1f04055e97_39 e
example : tests check_8e1f04055e97_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十六条（节选）　对于非本地户籍且无法提供有效当地居住证的临时救助申请人，当地乡镇人民政府、街道办事处应当协助其向县级人民政府设立的救助管理机构（包括救助管理站、未成年人救助保护中心等）申请救助；
协助职责核对
-/
def check_8df9b92c80c1_56 : Rule := ⟨"对于非本地户籍且无法提供有效当地居住证的临时救助申请人，当地乡镇人民政府、街道办事处", .assistance, "协助", "其向县级人民政府设立的救助管理机构（包括救助管理站、未成年人救助保护中心等）申请救助"⟩
theorem rule_8df9b92c80c1_56 (e : Evidence) :
    review check_8df9b92c80c1_56 e = .met ↔ fulfilled check_8df9b92c80c1_56 e :=
  met_iff check_8df9b92c80c1_56 e
example : tests check_8df9b92c80c1_56 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第六条（节选）　省人民政府应当支持科普工作的对外合作和交流；
支持职责核对
-/
def check_f0bfc5e30677_6 : Rule := ⟨"省人民政府", .assistance, "支持", "科普工作的对外合作和交流"⟩
theorem rule_f0bfc5e30677_6 (e : Evidence) :
    review check_f0bfc5e30677_6 e = .met ↔ fulfilled check_f0bfc5e30677_6 e :=
  met_iff check_f0bfc5e30677_6 e
example : tests check_f0bfc5e30677_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第十四条（节选）　社区卫生服务机构应当协助有关部门、医疗卫生机构落实本地区突发事件应急的有关措施。
协助职责核对
-/
def check_e2a7e3873933_14 : Rule := ⟨"社区卫生服务机构", .assistance, "协助", "有关部门、医疗卫生机构落实本地区突发事件应急的有关措施"⟩
theorem rule_e2a7e3873933_14 (e : Evidence) :
    review check_e2a7e3873933_14 e = .met ↔ fulfilled check_e2a7e3873933_14 e :=
  met_iff check_e2a7e3873933_14 e
example : tests check_e2a7e3873933_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十五条（节选）　企业和行业协会应当配合提供统计调查所需资料。
配合职责核对
-/
def check_d237fbc480b7_15 : Rule := ⟨"企业和行业协会", .assistance, "配合", "提供统计调查所需资料"⟩
theorem rule_d237fbc480b7_15 (e : Evidence) :
    review check_d237fbc480b7_15 e = .met ↔ fulfilled check_d237fbc480b7_15 e :=
  met_iff check_d237fbc480b7_15 e
example : tests check_d237fbc480b7_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当支持红十字会开展人道主义救助等宣传活动，
支持职责核对
-/
def check_fc2036c8f60a_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .assistance, "支持", "红十字会开展人道主义救助等宣传活动"⟩
theorem rule_fc2036c8f60a_7 (e : Evidence) :
    review check_fc2036c8f60a_7 e = .met ↔ fulfilled check_fc2036c8f60a_7 e :=
  met_iff check_fc2036c8f60a_7 e
example : tests check_fc2036c8f60a_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十条（节选）　县级以上红十字会应当组织红十字会会员和志愿者，
组织职责核对
-/
def check_fc2036c8f60a_20 : Rule := ⟨"县级以上红十字会", .coordination, "组织", "红十字会会员和志愿者"⟩
theorem rule_fc2036c8f60a_20 (e : Evidence) :
    review check_fc2036c8f60a_20 e = .met ↔ fulfilled check_fc2036c8f60a_20 e :=
  met_iff check_fc2036c8f60a_20 e
example : tests check_fc2036c8f60a_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第四条（节选）　基层群众性自治组织应当协助开展统计工作。
协助职责核对
-/
def check_61ad0282761c_4 : Rule := ⟨"基层群众性自治组织", .assistance, "协助", "开展统计工作"⟩
theorem rule_61ad0282761c_4 (e : Evidence) :
    review check_61ad0282761c_4 e = .met ↔ fulfilled check_61ad0282761c_4 e :=
  met_iff check_61ad0282761c_4 e
example : tests check_61ad0282761c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十一条（节选）　国家机关、企业事业单位和其他组织等统计调查对象应当加强统计基础工作，
加强工作力度核对
-/
def check_61ad0282761c_11 : Rule := ⟨"国家机关、企业事业单位和其他组织等统计调查对象", .strengthen, "加强", "统计基础工作"⟩
theorem rule_61ad0282761c_11 (e : Evidence) :
    review check_61ad0282761c_11 e = .met ↔ fulfilled check_61ad0282761c_11 e :=
  met_iff check_61ad0282761c_11 e
example : tests check_61ad0282761c_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三条（节选）　思想政治教育和职业道德教育应当加强中国特色社会主义思想教育，
加强工作力度核对
-/
def check_dcad5e46f835_3 : Rule := ⟨"思想政治教育和职业道德教育", .strengthen, "加强", "中国特色社会主义思想教育"⟩
theorem rule_dcad5e46f835_3 (e : Evidence) :
    review check_dcad5e46f835_3 e = .met ↔ fulfilled check_dcad5e46f835_3 e :=
  met_iff check_dcad5e46f835_3 e
example : tests check_dcad5e46f835_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十九条（节选）　在铁路线路安全保护区及其邻近区域建造建筑物、构筑物等设施，县级以上人民政府城乡规划主管部门在审批前应当征求铁路运输企业的意见，
征求职责核对
-/
def check_e0da50bc38ba_19 : Rule := ⟨"在铁路线路安全保护区及其邻近区域建造建筑物、构筑物等设施，县级以上人民政府城乡规划主管部门在审批前", .procedure, "征求", "铁路运输企业的意见"⟩
theorem rule_e0da50bc38ba_19 (e : Evidence) :
    review check_e0da50bc38ba_19 e = .met ↔ fulfilled check_e0da50bc38ba_19 e :=
  met_iff check_e0da50bc38ba_19 e
example : tests check_e0da50bc38ba_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十六条（节选）　在汛期，各级防汛防旱防风指挥机构的成员单位及其他有防汛防旱防风任务的单位应当加强值班值守。
加强工作力度核对
-/
def check_86217c80e785_16 : Rule := ⟨"在汛期，各级防汛防旱防风指挥机构的成员单位及其他有防汛防旱防风任务的单位", .strengthen, "加强", "值班值守"⟩
theorem rule_86217c80e785_16 (e : Evidence) :
    review check_86217c80e785_16 e = .met ↔ fulfilled check_86217c80e785_16 e :=
  met_iff check_86217c80e785_16 e
example : tests check_86217c80e785_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四条（节选）　各级人民代表大会有关专门委员会进行初步审查、常务委员会有关工作机构研究提出意见时，应当邀请本级人民代表大会代表参加，
邀请职责核对
-/
def check_591612901918_4 : Rule := ⟨"各级人民代表大会有关专门委员会进行初步审查、常务委员会有关工作机构研究提出意见时，", .procedure, "邀请", "本级人民代表大会代表参加"⟩
theorem rule_591612901918_4 (e : Evidence) :
    review check_591612901918_4 e = .met ↔ fulfilled check_591612901918_4 e :=
  met_iff check_591612901918_4 e
example : tests check_591612901918_4 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
