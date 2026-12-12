import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十七条（节选）　环城水带内水资源的开发利用应当加强雨水收集和再生水的利用，
加强工作力度核对
-/
def check_40258fe1ead0_17 : Rule := ⟨"环城水带内水资源的开发利用", .strengthen, "加强", "雨水收集和再生水的利用"⟩
theorem rule_40258fe1ead0_17 (e : Evidence) :
    review check_40258fe1ead0_17 e = .met ↔ fulfilled check_40258fe1ead0_17 e :=
  met_iff check_40258fe1ead0_17 e
example : tests check_40258fe1ead0_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十一条（节选）　编制立法规划和立法计划，常务委员会法制工作机构应当会同有关专门委员会进行可行性研究，
会同职责核对
-/
def check_6d9f1df4566d_11 : Rule := ⟨"编制立法规划和立法计划，常务委员会法制工作机构", .coordination, "会同", "有关专门委员会进行可行性研究"⟩
theorem rule_6d9f1df4566d_11 (e : Evidence) :
    review check_6d9f1df4566d_11 e = .met ↔ fulfilled check_6d9f1df4566d_11 e :=
  met_iff check_6d9f1df4566d_11 e
example : tests check_6d9f1df4566d_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6d9f1df4566d_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6d9f1df4566d_24 (e : Evidence) :
    review check_6d9f1df4566d_24 e = .met ↔ fulfilled check_6d9f1df4566d_24 e :=
  met_iff check_6d9f1df4566d_24 e
example : tests check_6d9f1df4566d_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6d9f1df4566d_36 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6d9f1df4566d_36 (e : Evidence) :
    review check_6d9f1df4566d_36 e = .met ↔ fulfilled check_6d9f1df4566d_36 e :=
  met_iff check_6d9f1df4566d_36 e
example : tests check_6d9f1df4566d_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十七条（节选）　常务委员会审议地方性法规案时，应当邀请市人民代表大会代表列席会议，
邀请职责核对
-/
def check_6d9f1df4566d_37 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "市人民代表大会代表列席会议"⟩
theorem rule_6d9f1df4566d_37 (e : Evidence) :
    review check_6d9f1df4566d_37 e = .met ↔ fulfilled check_6d9f1df4566d_37 e :=
  met_iff check_6d9f1df4566d_37 e
example : tests check_6d9f1df4566d_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十二条（节选）　常务委员会应当听取代表对各方面工作提出的建议、批评和意见，
听取职责核对
-/
def check_1e6d29cf4ee6_52 : Rule := ⟨"常务委员会", .procedure, "听取", "代表对各方面工作提出的建议、批评和意见"⟩
theorem rule_1e6d29cf4ee6_52 (e : Evidence) :
    review check_1e6d29cf4ee6_52 e = .met ↔ fulfilled check_1e6d29cf4ee6_52 e :=
  met_iff check_1e6d29cf4ee6_52 e
example : tests check_1e6d29cf4ee6_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十六条（节选）　物业服务人应当配合做好生活垃圾分类工作，
配合职责核对
-/
def check_09efb66b2d87_36 : Rule := ⟨"物业服务人", .assistance, "配合", "做好生活垃圾分类工作"⟩
theorem rule_09efb66b2d87_36 (e : Evidence) :
    review check_09efb66b2d87_36 e = .met ↔ fulfilled check_09efb66b2d87_36 e :=
  met_iff check_09efb66b2d87_36 e
example : tests check_09efb66b2d87_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十条（节选）　广播、电视、报刊等新闻媒体应当加强养犬管理的公益宣传，
加强工作力度核对
-/
def check_56534298c201_10 : Rule := ⟨"广播、电视、报刊等新闻媒体", .strengthen, "加强", "养犬管理的公益宣传"⟩
theorem rule_56534298c201_10 (e : Evidence) :
    review check_56534298c201_10 e = .met ↔ fulfilled check_56534298c201_10 e :=
  met_iff check_56534298c201_10 e
example : tests check_56534298c201_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第八条（节选）　市、旗县区人民政府应当统筹兼顾、优化配置各类博物馆。
统筹职责核对
-/
def check_088866b86a31_8 : Rule := ⟨"市、旗县区人民政府", .coordination, "统筹", "兼顾、优化配置各类博物馆"⟩
theorem rule_088866b86a31_8 (e : Evidence) :
    review check_088866b86a31_8 e = .met ↔ fulfilled check_088866b86a31_8 e :=
  met_iff check_088866b86a31_8 e
example : tests check_088866b86a31_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十六条（节选）　市、旗县区人民政府文物主管部门应当推动博物馆特色化发展，
推动职责核对
-/
def check_088866b86a31_16 : Rule := ⟨"市、旗县区人民政府文物主管部门", .promotion, "推动", "博物馆特色化发展"⟩
theorem rule_088866b86a31_16 (e : Evidence) :
    review check_088866b86a31_16 e = .met ↔ fulfilled check_088866b86a31_16 e :=
  met_iff check_088866b86a31_16 e
example : tests check_088866b86a31_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第四十条（节选）　广播、电视、报刊、网络等新闻媒体应当组织博物馆宣传推广工作，
组织职责核对
-/
def check_088866b86a31_40 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .coordination, "组织", "博物馆宣传推广工作"⟩
theorem rule_088866b86a31_40 (e : Evidence) :
    review check_088866b86a31_40 e = .met ↔ fulfilled check_088866b86a31_40 e :=
  met_iff check_088866b86a31_40 e
example : tests check_088866b86a31_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十四条（节选）　城乡规划的实施应当加强对历史文化街区、历史建筑和优秀近现代建筑的保护。
加强工作力度核对
-/
def check_24cb41f81f3e_24 : Rule := ⟨"城乡规划的实施", .strengthen, "加强", "对历史文化街区、历史建筑和优秀近现代建筑的保护"⟩
theorem rule_24cb41f81f3e_24 (e : Evidence) :
    review check_24cb41f81f3e_24 e = .met ↔ fulfilled check_24cb41f81f3e_24 e :=
  met_iff check_24cb41f81f3e_24 e
example : tests check_24cb41f81f3e_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二十九条（节选）　热用户应当配合供热单位对供热设施的检查、维修和室内温度检测工作，
配合职责核对
-/
def check_56ef24c27cfe_29 : Rule := ⟨"热用户", .assistance, "配合", "供热单位对供热设施的检查、维修和室内温度检测工作"⟩
theorem rule_56ef24c27cfe_29 (e : Evidence) :
    review check_56ef24c27cfe_29 e = .met ↔ fulfilled check_56ef24c27cfe_29 e :=
  met_iff check_56ef24c27cfe_29 e
example : tests check_56ef24c27cfe_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第六条（节选）　城市公共汽车客运是公益性事业，应当加大政府投入，
加强工作力度核对
-/
def check_207b63113ee8_6 : Rule := ⟨"城市公共汽车客运是公益性事业，", .strengthen, "加大", "政府投入"⟩
theorem rule_207b63113ee8_6 (e : Evidence) :
    review check_207b63113ee8_6 e = .met ↔ fulfilled check_207b63113ee8_6 e :=
  met_iff check_207b63113ee8_6 e
example : tests check_207b63113ee8_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第三条（节选）　国家机关及其所属部门，企业、事业单位和社会组织应当支持工会依法开展工作。
支持职责核对
-/
def check_267bdf562330_3 : Rule := ⟨"国家机关及其所属部门，企业、事业单位和社会组织", .assistance, "支持", "工会依法开展工作"⟩
theorem rule_267bdf562330_3 (e : Evidence) :
    review check_267bdf562330_3 e = .met ↔ fulfilled check_267bdf562330_3 e :=
  met_iff check_267bdf562330_3 e
example : tests check_267bdf562330_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十三条（节选）　市人民政府负责考评办法的制定和实施，制定考评办法时应当征求有关部门意见，
征求职责核对
-/
def check_31938b23826a_33 : Rule := ⟨"市人民政府负责考评办法的制定和实施，制定考评办法时", .procedure, "征求", "有关部门意见"⟩
theorem rule_31938b23826a_33 (e : Evidence) :
    review check_31938b23826a_33 e = .met ↔ fulfilled check_31938b23826a_33 e :=
  met_iff check_31938b23826a_33 e
example : tests check_31938b23826a_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第八条（节选）　市人民政府应当加大康复经费投入，
加强工作力度核对
-/
def check_b0f34160bb11_8 : Rule := ⟨"市人民政府", .strengthen, "加大", "康复经费投入"⟩
theorem rule_b0f34160bb11_8 (e : Evidence) :
    review check_b0f34160bb11_8 e = .met ↔ fulfilled check_b0f34160bb11_8 e :=
  met_iff check_b0f34160bb11_8 e
example : tests check_b0f34160bb11_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十条（节选）　规划组织编制机关在规划报请批准前应当征求同级人民政府水行政主管部门的意见。
征求职责核对
-/
def check_15edd20c3e19_10 : Rule := ⟨"规划组织编制机关在规划报请批准前", .procedure, "征求", "同级人民政府水行政主管部门的意见"⟩
theorem rule_15edd20c3e19_10 (e : Evidence) :
    review check_15edd20c3e19_10 e = .met ↔ fulfilled check_15edd20c3e19_10 e :=
  met_iff check_15edd20c3e19_10 e
example : tests check_15edd20c3e19_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十二条（节选）　市、旗县区人民政府供水行政主管部门应当加大公共供水工程建设，
加强工作力度核对
-/
def check_254c8a2a0995_22 : Rule := ⟨"市、旗县区人民政府供水行政主管部门", .strengthen, "加大", "公共供水工程建设"⟩
theorem rule_254c8a2a0995_22 (e : Evidence) :
    review check_254c8a2a0995_22 e = .met ↔ fulfilled check_254c8a2a0995_22 e :=
  met_iff check_254c8a2a0995_22 e
example : tests check_254c8a2a0995_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第五条（节选）　市、旗县区人民政府及有关部门应当加强湿地保护宣传教育工作。
加强工作力度核对
-/
def check_73999f8dd6fe_5 : Rule := ⟨"市、旗县区人民政府及有关部门", .strengthen, "加强", "湿地保护宣传教育工作"⟩
theorem rule_73999f8dd6fe_5 (e : Evidence) :
    review check_73999f8dd6fe_5 e = .met ↔ fulfilled check_73999f8dd6fe_5 e :=
  met_iff check_73999f8dd6fe_5 e
example : tests check_73999f8dd6fe_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十条（节选）　市、旗县区人民政府应当推动企业事业单位开展平安创建活动，
推动职责核对
-/
def check_926fa9078f70_10 : Rule := ⟨"市、旗县区人民政府", .promotion, "推动", "企业事业单位开展平安创建活动"⟩
theorem rule_926fa9078f70_10 (e : Evidence) :
    review check_926fa9078f70_10 e = .met ↔ fulfilled check_926fa9078f70_10 e :=
  met_iff check_926fa9078f70_10 e
example : tests check_926fa9078f70_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十九条（节选）　市平安建设（社会治理）领导小组应当推进互联网、物联网、大数据、人工智能和平安建设的深度融合，
推进职责核对
-/
def check_926fa9078f70_19 : Rule := ⟨"市平安建设（社会治理）领导小组", .promotion, "推进", "互联网、物联网、大数据、人工智能和平安建设的深度融合"⟩
theorem rule_926fa9078f70_19 (e : Evidence) :
    review check_926fa9078f70_19 e = .met ↔ fulfilled check_926fa9078f70_19 e :=
  met_iff check_926fa9078f70_19 e
example : tests check_926fa9078f70_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第六条（节选）　市、旗县区人民政府及其有关部门、乡镇人民政府、街道办事处应当组织开展多种形式的节约用水宣传教育和知识普及活动，
组织开展职责核对
-/
def check_f1a076bad943_6 : Rule := ⟨"市、旗县区人民政府及其有关部门、乡镇人民政府、街道办事处", .combined, "组织开展", "多种形式的节约用水宣传教育和知识普及活动"⟩
theorem rule_f1a076bad943_6 (e : Evidence) :
    review check_f1a076bad943_6 e = .met ↔ fulfilled check_f1a076bad943_6 e :=
  met_iff check_f1a076bad943_6 e
example : tests check_f1a076bad943_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十六条（节选）　各级人民政府应当组织发展高效节水灌溉，
组织职责核对
-/
def check_f1a076bad943_26 : Rule := ⟨"各级人民政府", .coordination, "组织", "发展高效节水灌溉"⟩
theorem rule_f1a076bad943_26 (e : Evidence) :
    review check_f1a076bad943_26 e = .met ↔ fulfilled check_f1a076bad943_26 e :=
  met_iff check_f1a076bad943_26 e
example : tests check_f1a076bad943_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十条（节选）　市人民政府和新城区、赛罕区人民政府文化旅游主管部门应当统筹文化轴带内文化和旅游资源开发，
统筹职责核对
-/
def check_81a747b44da5_20 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府文化旅游主管部门", .coordination, "统筹", "文化轴带内文化和旅游资源开发"⟩
theorem rule_81a747b44da5_20 (e : Evidence) :
    review check_81a747b44da5_20 e = .met ↔ fulfilled check_81a747b44da5_20 e :=
  met_iff check_81a747b44da5_20 e
example : tests check_81a747b44da5_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第七条（节选）　街道办事处应当加强社会主义精神文明建设，
加强工作力度核对
-/
def check_f0d140b1bfe4_7 : Rule := ⟨"街道办事处", .strengthen, "加强", "社会主义精神文明建设"⟩
theorem rule_f0d140b1bfe4_7 (e : Evidence) :
    review check_f0d140b1bfe4_7 e = .met ↔ fulfilled check_f0d140b1bfe4_7 e :=
  met_iff check_f0d140b1bfe4_7 e
example : tests check_f0d140b1bfe4_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十条（节选）　街道办事处应当会同政府有关工作部门、派出（驻）机构、企业事业单位等建立联席会议制度，
会同职责核对
-/
def check_f0d140b1bfe4_10 : Rule := ⟨"街道办事处", .coordination, "会同", "政府有关工作部门、派出（驻）机构、企业事业单位等建立联席会议制度"⟩
theorem rule_f0d140b1bfe4_10 (e : Evidence) :
    review check_f0d140b1bfe4_10 e = .met ↔ fulfilled check_f0d140b1bfe4_10 e :=
  met_iff check_f0d140b1bfe4_10 e
example : tests check_f0d140b1bfe4_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十九条（节选）　街道办事处应当配合有关工作部门健全辖区教育和卫生服务体系，
配合职责核对
-/
def check_f0d140b1bfe4_19 : Rule := ⟨"街道办事处", .assistance, "配合", "有关工作部门健全辖区教育和卫生服务体系"⟩
theorem rule_f0d140b1bfe4_19 (e : Evidence) :
    review check_f0d140b1bfe4_19 e = .met ↔ fulfilled check_f0d140b1bfe4_19 e :=
  met_iff check_f0d140b1bfe4_19 e
example : tests check_f0d140b1bfe4_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十条（节选）　街道办事处应当配合有关工作部门建立完善辖区公共文化服务体系，
配合职责核对
-/
def check_f0d140b1bfe4_20 : Rule := ⟨"街道办事处", .assistance, "配合", "有关工作部门建立完善辖区公共文化服务体系"⟩
theorem rule_f0d140b1bfe4_20 (e : Evidence) :
    review check_f0d140b1bfe4_20 e = .met ↔ fulfilled check_f0d140b1bfe4_20 e :=
  met_iff check_f0d140b1bfe4_20 e
example : tests check_f0d140b1bfe4_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十一条（节选）　街道办事处应当推动居民委员会制定和完善居民公约；
推动职责核对
-/
def check_f0d140b1bfe4_31 : Rule := ⟨"街道办事处", .promotion, "推动", "居民委员会制定和完善居民公约"⟩
theorem rule_f0d140b1bfe4_31 (e : Evidence) :
    review check_f0d140b1bfe4_31 e = .met ↔ fulfilled check_f0d140b1bfe4_31 e :=
  met_iff check_f0d140b1bfe4_31 e
example : tests check_f0d140b1bfe4_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十六条（节选）　街道办事处应当鼓励、支持辖区单位，
鼓励支持职责核对
-/
def check_f0d140b1bfe4_36 : Rule := ⟨"街道办事处", .combined, "鼓励、支持", "辖区单位"⟩
theorem rule_f0d140b1bfe4_36 (e : Evidence) :
    review check_f0d140b1bfe4_36 e = .met ↔ fulfilled check_f0d140b1bfe4_36 e :=
  met_iff check_f0d140b1bfe4_36 e
example : tests check_f0d140b1bfe4_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十八条（节选）　管委会应当加强产业用地开发建设进度管理和项目过程监管，
加强工作力度核对
-/
def check_0cf026b22bab_18 : Rule := ⟨"管委会", .strengthen, "加强", "产业用地开发建设进度管理和项目过程监管"⟩
theorem rule_0cf026b22bab_18 (e : Evidence) :
    review check_0cf026b22bab_18 e = .met ↔ fulfilled check_0cf026b22bab_18 e :=
  met_iff check_0cf026b22bab_18 e
example : tests check_0cf026b22bab_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十七条（节选）　开发区应当推动传统产业数字化转型，
推动职责核对
-/
def check_0cf026b22bab_27 : Rule := ⟨"开发区", .promotion, "推动", "传统产业数字化转型"⟩
theorem rule_0cf026b22bab_27 (e : Evidence) :
    review check_0cf026b22bab_27 e = .met ↔ fulfilled check_0cf026b22bab_27 e :=
  met_iff check_0cf026b22bab_27 e
example : tests check_0cf026b22bab_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十一条（节选）　开发区应当加强对外开放区域的建设发展，
加强工作力度核对
-/
def check_0cf026b22bab_31 : Rule := ⟨"开发区", .strengthen, "加强", "对外开放区域的建设发展"⟩
theorem rule_0cf026b22bab_31 (e : Evidence) :
    review check_0cf026b22bab_31 e = .met ↔ fulfilled check_0cf026b22bab_31 e :=
  met_iff check_0cf026b22bab_31 e
example : tests check_0cf026b22bab_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十二条（节选）　管委会应当加强政务信息公开建设，
加强工作力度核对
-/
def check_0cf026b22bab_42 : Rule := ⟨"管委会", .strengthen, "加强", "政务信息公开建设"⟩
theorem rule_0cf026b22bab_42 (e : Evidence) :
    review check_0cf026b22bab_42 e = .met ↔ fulfilled check_0cf026b22bab_42 e :=
  met_iff check_0cf026b22bab_42 e
example : tests check_0cf026b22bab_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十三条（节选）　管委会应当会同市人民政府有关部门制定和完善人才服务的具体政策措施，
会同职责核对
-/
def check_0cf026b22bab_43 : Rule := ⟨"管委会", .coordination, "会同", "市人民政府有关部门制定和完善人才服务的具体政策措施"⟩
theorem rule_0cf026b22bab_43 (e : Evidence) :
    review check_0cf026b22bab_43 e = .met ↔ fulfilled check_0cf026b22bab_43 e :=
  met_iff check_0cf026b22bab_43 e
example : tests check_0cf026b22bab_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
