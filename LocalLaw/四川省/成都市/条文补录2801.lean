import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强三岔湖区域水环境保护公益宣传和舆论监督。
加强工作力度核对
-/
def check_fd93cda3a578_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "三岔湖区域水环境保护公益宣传和舆论监督"⟩
theorem rule_fd93cda3a578_7 (e : Evidence) :
    review check_fd93cda3a578_7 e = .met ↔ fulfilled check_fd93cda3a578_7 e :=
  met_iff check_fd93cda3a578_7 e
example : tests check_fd93cda3a578_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十一条（节选）　三岔湖区域相关规划涉及水利工程管理范围的内容，应当征求有管理权的水行政主管部门及其水利工程管理单位的意见。
征求职责核对
-/
def check_fd93cda3a578_11 : Rule := ⟨"三岔湖区域相关规划涉及水利工程管理范围的内容，", .procedure, "征求", "有管理权的水行政主管部门及其水利工程管理单位的意见"⟩
theorem rule_fd93cda3a578_11 (e : Evidence) :
    review check_fd93cda3a578_11 e = .met ↔ fulfilled check_fd93cda3a578_11 e :=
  met_iff check_fd93cda3a578_11 e
example : tests check_fd93cda3a578_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十九条（节选）　本市应当加强成渝地区双城经济圈、成都都市圈科技创新合作，
加强工作力度核对
-/
def check_aafa900937ca_29 : Rule := ⟨"本市", .strengthen, "加强", "成渝地区双城经济圈、成都都市圈科技创新合作"⟩
theorem rule_aafa900937ca_29 (e : Evidence) :
    review check_aafa900937ca_29 e = .met ↔ fulfilled check_aafa900937ca_29 e :=
  met_iff check_aafa900937ca_29 e
example : tests check_aafa900937ca_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十四条（节选）　本市应当加强大型赛事遗产保护，
加强工作力度核对
-/
def check_96e70077625b_34 : Rule := ⟨"本市", .strengthen, "加强", "大型赛事遗产保护"⟩
theorem rule_96e70077625b_34 (e : Evidence) :
    review check_96e70077625b_34 e = .met ↔ fulfilled check_96e70077625b_34 e :=
  met_iff check_96e70077625b_34 e
example : tests check_96e70077625b_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十六条（节选）　大型体育场馆运营方应当加强科学运营管理，
加强工作力度核对
-/
def check_96e70077625b_46 : Rule := ⟨"大型体育场馆运营方", .strengthen, "加强", "科学运营管理"⟩
theorem rule_96e70077625b_46 (e : Evidence) :
    review check_96e70077625b_46 e = .met ↔ fulfilled check_96e70077625b_46 e :=
  met_iff check_96e70077625b_46 e
example : tests check_96e70077625b_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第九条（节选）　市和县（市、区）人民政府应当组织有关部门及供水单位加强宣传和教育，
组织职责核对
-/
def check_2b41c3236617_9 : Rule := ⟨"市和县（市、区）人民政府", .coordination, "组织", "有关部门及供水单位加强宣传和教育"⟩
theorem rule_2b41c3236617_9 (e : Evidence) :
    review check_2b41c3236617_9 e = .met ↔ fulfilled check_2b41c3236617_9 e :=
  met_iff check_2b41c3236617_9 e
example : tests check_2b41c3236617_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十四条（节选）　市和县（市、区）人民政府及有关部门应当推动工业资源保护利用，
推动职责核对
-/
def check_81eb5e09953f_14 : Rule := ⟨"市和县（市、区）人民政府及有关部门", .promotion, "推动", "工业资源保护利用"⟩
theorem rule_81eb5e09953f_14 (e : Evidence) :
    review check_81eb5e09953f_14 e = .met ↔ fulfilled check_81eb5e09953f_14 e :=
  met_iff check_81eb5e09953f_14 e
example : tests check_81eb5e09953f_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第九条（节选）　村民委员会、居民委员会、业主委员会应当协助有关职能部门开展养犬管理工作，
协助职责核对
-/
def check_ee8c05b55d4d_9 : Rule := ⟨"村民委员会、居民委员会、业主委员会", .assistance, "协助", "有关职能部门开展养犬管理工作"⟩
theorem rule_ee8c05b55d4d_9 (e : Evidence) :
    review check_ee8c05b55d4d_9 e = .met ↔ fulfilled check_ee8c05b55d4d_9 e :=
  met_iff check_ee8c05b55d4d_9 e
example : tests check_ee8c05b55d4d_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十二条（节选）　市和县（市、区）人民政府、有关部门和新闻媒体应当加强依法养犬、文明养犬的宣传，
加强工作力度核对
-/
def check_ee8c05b55d4d_12 : Rule := ⟨"市和县（市、区）人民政府、有关部门和新闻媒体", .strengthen, "加强", "依法养犬、文明养犬的宣传"⟩
theorem rule_ee8c05b55d4d_12 (e : Evidence) :
    review check_ee8c05b55d4d_12 e = .met ↔ fulfilled check_ee8c05b55d4d_12 e :=
  met_iff check_ee8c05b55d4d_12 e
example : tests check_ee8c05b55d4d_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第二十一条（节选）　居民委员会、村民委员会应当协助对辖区内老年人的家庭情况、服务需求等进行调查；
协助职责核对
-/
def check_f429f881d0e9_21 : Rule := ⟨"居民委员会、村民委员会", .assistance, "协助", "对辖区内老年人的家庭情况、服务需求等进行调查"⟩
theorem rule_f429f881d0e9_21 (e : Evidence) :
    review check_f429f881d0e9_21 e = .met ↔ fulfilled check_f429f881d0e9_21 e :=
  met_iff check_f429f881d0e9_21 e
example : tests check_f429f881d0e9_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十一条（节选）　编制国土空间总体规划，应当统筹地上地下空间开发，
统筹职责核对
-/
def check_0b453f2f8185_11 : Rule := ⟨"编制国土空间总体规划，", .coordination, "统筹", "地上地下空间开发"⟩
theorem rule_0b453f2f8185_11 (e : Evidence) :
    review check_0b453f2f8185_11 e = .met ↔ fulfilled check_0b453f2f8185_11 e :=
  met_iff check_0b453f2f8185_11 e
example : tests check_0b453f2f8185_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第九条（节选）　地名的命名、更名应当征求社会各界、专家学者和当地居民的意见。
征求职责核对
-/
def check_9d4a7a2729ee_9 : Rule := ⟨"地名的命名、更名", .procedure, "征求", "社会各界、专家学者和当地居民的意见"⟩
theorem rule_9d4a7a2729ee_9 (e : Evidence) :
    review check_9d4a7a2729ee_9 e = .met ↔ fulfilled check_9d4a7a2729ee_9 e :=
  met_iff check_9d4a7a2729ee_9 e
example : tests check_9d4a7a2729ee_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第十三条（节选）　本市应当加强对南北城市轴线、东西城市轴线和龙泉山东侧沱江轴线沿线景观风貌的塑造和管理。
加强工作力度核对
-/
def check_9bd4cf5abcf3_13 : Rule := ⟨"本市", .strengthen, "加强", "对南北城市轴线、东西城市轴线和龙泉山东侧沱江轴线沿线景观风貌的塑造和管理"⟩
theorem rule_9bd4cf5abcf3_13 (e : Evidence) :
    review check_9bd4cf5abcf3_13 e = .met ↔ fulfilled check_9bd4cf5abcf3_13 e :=
  met_iff check_9bd4cf5abcf3_13 e
example : tests check_9bd4cf5abcf3_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第四条（节选）　城市更新工作应当统筹生态、生活、生产空间布局，
统筹职责核对
-/
def check_8b551e7085db_4 : Rule := ⟨"城市更新工作", .coordination, "统筹", "生态、生活、生产空间布局"⟩
theorem rule_8b551e7085db_4 (e : Evidence) :
    review check_8b551e7085db_4 e = .met ↔ fulfilled check_8b551e7085db_4 e :=
  met_iff check_8b551e7085db_4 e
example : tests check_8b551e7085db_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强城市更新的宣传，
加强工作力度核对
-/
def check_8b551e7085db_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "城市更新的宣传"⟩
theorem rule_8b551e7085db_8 (e : Evidence) :
    review check_8b551e7085db_8 e = .met ↔ fulfilled check_8b551e7085db_8 e :=
  met_iff check_8b551e7085db_8 e
example : tests check_8b551e7085db_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第六条（节选）　本市各级人民政府和相关部门以及广播电台、电视台、报刊和互联网站等媒体应当加强城市管理领域法律、法规、规章的宣传，
加强工作力度核对
-/
def check_0828bd8d83dc_6 : Rule := ⟨"本市各级人民政府和相关部门以及广播电台、电视台、报刊和互联网站等媒体", .strengthen, "加强", "城市管理领域法律、法规、规章的宣传"⟩
theorem rule_0828bd8d83dc_6 (e : Evidence) :
    review check_0828bd8d83dc_6 e = .met ↔ fulfilled check_0828bd8d83dc_6 e :=
  met_iff check_0828bd8d83dc_6 e
example : tests check_0828bd8d83dc_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第九条（节选）　本市编制国民经济和社会发展规划、国土空间总体规划应当统筹考虑城镇排水与污水处理、再生水利用、污泥处理处置及资源化利用等内容。
统筹职责核对
-/
def check_c61c57343173_9 : Rule := ⟨"本市编制国民经济和社会发展规划、国土空间总体规划", .coordination, "统筹", "考虑城镇排水与污水处理、再生水利用、污泥处理处置及资源化利用等内容"⟩
theorem rule_c61c57343173_9 (e : Evidence) :
    review check_c61c57343173_9 e = .met ↔ fulfilled check_c61c57343173_9 e :=
  met_iff check_c61c57343173_9 e
example : tests check_c61c57343173_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十六条（节选）　本市应当加强成德眉资区域协同，
加强工作力度核对
-/
def check_e5d34c41c2db_46 : Rule := ⟨"本市", .strengthen, "加强", "成德眉资区域协同"⟩
theorem rule_e5d34c41c2db_46 (e : Evidence) :
    review check_e5d34c41c2db_46 e = .met ↔ fulfilled check_e5d34c41c2db_46 e :=
  met_iff check_e5d34c41c2db_46 e
example : tests check_e5d34c41c2db_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十七条（节选）　本市在制定大气污染防治相关政策与制度时，应当加强成德眉资区域城市间的协同交流，
加强工作力度核对
-/
def check_e5d34c41c2db_47 : Rule := ⟨"本市在制定大气污染防治相关政策与制度时，", .strengthen, "加强", "成德眉资区域城市间的协同交流"⟩
theorem rule_e5d34c41c2db_47 (e : Evidence) :
    review check_e5d34c41c2db_47 e = .met ↔ fulfilled check_e5d34c41c2db_47 e :=
  met_iff check_e5d34c41c2db_47 e
example : tests check_e5d34c41c2db_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十八条（节选）　本市应当推动建立成德眉资区域大气环境监测网络，
推动职责核对
-/
def check_e5d34c41c2db_48 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域大气环境监测网络"⟩
theorem rule_e5d34c41c2db_48 (e : Evidence) :
    review check_e5d34c41c2db_48 e = .met ↔ fulfilled check_e5d34c41c2db_48 e :=
  met_iff check_e5d34c41c2db_48 e
example : tests check_e5d34c41c2db_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十九条（节选）　本市应当推动建立成德眉资区域联合执法工作机制，
推动职责核对
-/
def check_e5d34c41c2db_49 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域联合执法工作机制"⟩
theorem rule_e5d34c41c2db_49 (e : Evidence) :
    review check_e5d34c41c2db_49 e = .met ↔ fulfilled check_e5d34c41c2db_49 e :=
  met_iff check_e5d34c41c2db_49 e
example : tests check_e5d34c41c2db_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十条（节选）　本市应当推动建立成德眉资区域重污染天气联合应对机制。
推动职责核对
-/
def check_e5d34c41c2db_50 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域重污染天气联合应对机制"⟩
theorem rule_e5d34c41c2db_50 (e : Evidence) :
    review check_e5d34c41c2db_50 e = .met ↔ fulfilled check_e5d34c41c2db_50 e :=
  met_iff check_e5d34c41c2db_50 e
example : tests check_e5d34c41c2db_50 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十一条（节选）　本市应当推动建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置及大气污染防治经验做法等专项信息平台，
推动职责核对
-/
def check_e5d34c41c2db_51 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置及大气污染防治经验做法等专项信息平台"⟩
theorem rule_e5d34c41c2db_51 (e : Evidence) :
    review check_e5d34c41c2db_51 e = .met ↔ fulfilled check_e5d34c41c2db_51 e :=
  met_iff check_e5d34c41c2db_51 e
example : tests check_e5d34c41c2db_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第六条（节选）　本市制定地方性法规、规章，对涉及妇女权益保障的重大问题，有关单位应当听取本级妇女联合会的意见和建议。
听取职责核对
-/
def check_02a158a1f9fd_6 : Rule := ⟨"本市制定地方性法规、规章，对涉及妇女权益保障的重大问题，有关单位", .procedure, "听取", "本级妇女联合会的意见和建议"⟩
theorem rule_02a158a1f9fd_6 (e : Evidence) :
    review check_02a158a1f9fd_6 e = .met ↔ fulfilled check_02a158a1f9fd_6 e :=
  met_iff check_02a158a1f9fd_6 e
example : tests check_02a158a1f9fd_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十四条（节选）　人力资源服务行业应当加强诚信制度建设，
加强工作力度核对
-/
def check_b038cac912cf_54 : Rule := ⟨"人力资源服务行业", .strengthen, "加强", "诚信制度建设"⟩
theorem rule_b038cac912cf_54 (e : Evidence) :
    review check_b038cac912cf_54 e = .met ↔ fulfilled check_b038cac912cf_54 e :=
  met_iff check_b038cac912cf_54 e
example : tests check_b038cac912cf_54 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十条（节选）　城市管理部门及相关行政执法机关、学校、社区居民委员会等应当组织开展市容和环境卫生教育活动，
组织开展职责核对
-/
def check_20990d653258_10 : Rule := ⟨"城市管理部门及相关行政执法机关、学校、社区居民委员会等", .combined, "组织开展", "市容和环境卫生教育活动"⟩
theorem rule_20990d653258_10 (e : Evidence) :
    review check_20990d653258_10 e = .met ↔ fulfilled check_20990d653258_10 e :=
  met_iff check_20990d653258_10 e
example : tests check_20990d653258_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十七条（节选）　市政工程设施管理维护机构和作业单位，应当加强日常巡查，
加强工作力度核对
-/
def check_9d62371b0773_17 : Rule := ⟨"市政工程设施管理维护机构和作业单位，", .strengthen, "加强", "日常巡查"⟩
theorem rule_9d62371b0773_17 (e : Evidence) :
    review check_9d62371b0773_17 e = .met ↔ fulfilled check_9d62371b0773_17 e :=
  met_iff check_9d62371b0773_17 e
example : tests check_9d62371b0773_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第七条（节选）　国家机关、社会团体、企事业单位和个人应当鼓励和支持志愿服务活动。
鼓励支持职责核对
-/
def check_f8cb3d6c8e7b_7 : Rule := ⟨"国家机关、社会团体、企事业单位和个人", .combined, "鼓励和支持", "志愿服务活动"⟩
theorem rule_f8cb3d6c8e7b_7 (e : Evidence) :
    review check_f8cb3d6c8e7b_7 e = .met ↔ fulfilled check_f8cb3d6c8e7b_7 e :=
  met_iff check_f8cb3d6c8e7b_7 e
example : tests check_f8cb3d6c8e7b_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第七条（节选）　数据工作中涉及的重大决策，应当组织开展专家咨询论证。
组织开展职责核对
-/
def check_d102e837a934_7 : Rule := ⟨"数据工作中涉及的重大决策，", .combined, "组织开展", "专家咨询论证"⟩
theorem rule_d102e837a934_7 (e : Evidence) :
    review check_d102e837a934_7 e = .met ↔ fulfilled check_d102e837a934_7 e :=
  met_iff check_d102e837a934_7 e
example : tests check_d102e837a934_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十七条（节选）　市和县（市、区）人民政府及有关部门应当统筹构建智慧蓉城数据资源体系，
统筹职责核对
-/
def check_ebf144c54044_17 : Rule := ⟨"市和县（市、区）人民政府及有关部门", .coordination, "统筹", "构建智慧蓉城数据资源体系"⟩
theorem rule_ebf144c54044_17 (e : Evidence) :
    review check_ebf144c54044_17 e = .met ↔ fulfilled check_ebf144c54044_17 e :=
  met_iff check_ebf144c54044_17 e
example : tests check_ebf144c54044_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第八条（节选）　应当引导未成年人远离淫秽色情、凶杀暴力和封建迷信的音像制品、书刊、网络、声讯电话等媒介。
引导职责核对
-/
def check_999769ae7558_8 : Rule := ⟨"", .promotion, "引导", "未成年人远离淫秽色情、凶杀暴力和封建迷信的音像制品、书刊、网络、声讯电话等媒介"⟩
theorem rule_999769ae7558_8 (e : Evidence) :
    review check_999769ae7558_8 e = .met ↔ fulfilled check_999769ae7558_8 e :=
  met_iff check_999769ae7558_8 e
example : tests check_999769ae7558_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当加强社区发展治理宣传，
加强工作力度核对
-/
def check_67152250d4cb_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "社区发展治理宣传"⟩
theorem rule_67152250d4cb_10 (e : Evidence) :
    review check_67152250d4cb_10 e = .met ↔ fulfilled check_67152250d4cb_10 e :=
  met_iff check_67152250d4cb_10 e
example : tests check_67152250d4cb_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十七条（节选）　农业农村、规划和自然资源、财政等部门应当鼓励农村集体经济组织利用集体土地、房屋、设施等资源和资产，
鼓励职责核对
-/
def check_67152250d4cb_17 : Rule := ⟨"农业农村、规划和自然资源、财政等部门", .promotion, "鼓励", "农村集体经济组织利用集体土地、房屋、设施等资源和资产"⟩
theorem rule_67152250d4cb_17 (e : Evidence) :
    review check_67152250d4cb_17 e = .met ↔ fulfilled check_67152250d4cb_17 e :=
  met_iff check_67152250d4cb_17 e
example : tests check_67152250d4cb_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第二十九条（节选）　公园城市风貌管控应当强化城市天际线规划管理和南北城市轴线、东西城市轴线、龙泉山东侧沱江轴线沿线景观风貌塑造管控，
加强工作力度核对
-/
def check_959632bbfd68_29 : Rule := ⟨"公园城市风貌管控", .strengthen, "强化", "城市天际线规划管理和南北城市轴线、东西城市轴线、龙泉山东侧沱江轴线沿线景观风貌塑造管控"⟩
theorem rule_959632bbfd68_29 (e : Evidence) :
    review check_959632bbfd68_29 e = .met ↔ fulfilled check_959632bbfd68_29 e :=
  met_iff check_959632bbfd68_29 e
example : tests check_959632bbfd68_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第五十条（节选）　市和区（市）县人民政府有关部门应当统筹社区景观与城市公园设计，
统筹职责核对
-/
def check_959632bbfd68_50 : Rule := ⟨"市和区（市）县人民政府有关部门", .coordination, "统筹", "社区景观与城市公园设计"⟩
theorem rule_959632bbfd68_50 (e : Evidence) :
    review check_959632bbfd68_50 e = .met ↔ fulfilled check_959632bbfd68_50 e :=
  met_iff check_959632bbfd68_50 e
example : tests check_959632bbfd68_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十六条（节选）　职业院校应当配合企业开展技术改造、产品研发和科技项目攻关，
配合职责核对
-/
def check_76cf1a8fa0d1_36 : Rule := ⟨"职业院校", .assistance, "配合", "企业开展技术改造、产品研发和科技项目攻关"⟩
theorem rule_76cf1a8fa0d1_36 (e : Evidence) :
    review check_76cf1a8fa0d1_36 e = .met ↔ fulfilled check_76cf1a8fa0d1_36 e :=
  met_iff check_76cf1a8fa0d1_36 e
example : tests check_76cf1a8fa0d1_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十条（节选）　畜禽散养密集区所在的区（市）县人民政府和镇（乡）人民政府、街道办事处应当组织对畜禽粪便污水进行无害化处理和综合利用。
组织职责核对
-/
def check_54ccddac04ca_40 : Rule := ⟨"畜禽散养密集区所在的区（市）县人民政府和镇（乡）人民政府、街道办事处", .coordination, "组织", "对畜禽粪便污水进行无害化处理和综合利用"⟩
theorem rule_54ccddac04ca_40 (e : Evidence) :
    review check_54ccddac04ca_40 e = .met ↔ fulfilled check_54ccddac04ca_40 e :=
  met_iff check_54ccddac04ca_40 e
example : tests check_54ccddac04ca_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十一条（节选）　城市森林公园管理机构应当会同市人民政府有关主管部门分区制定环境准入负面清单，
会同职责核对
-/
def check_e581c3678186_11 : Rule := ⟨"城市森林公园管理机构", .coordination, "会同", "市人民政府有关主管部门分区制定环境准入负面清单"⟩
theorem rule_e581c3678186_11 (e : Evidence) :
    review check_e581c3678186_11 e = .met ↔ fulfilled check_e581c3678186_11 e :=
  met_iff check_e581c3678186_11 e
example : tests check_e581c3678186_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
