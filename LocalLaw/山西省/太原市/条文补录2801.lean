import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第十三条（节选）　市、县（市）人民政府应当加强地下空间的开发利用。
加强工作力度核对
-/
def check_3e9bd1489c3a_13 : Rule := ⟨"市、县（市）人民政府", .strengthen, "加强", "地下空间的开发利用"⟩
theorem rule_3e9bd1489c3a_13 (e : Evidence) :
    review check_3e9bd1489c3a_13 e = .met ↔ fulfilled check_3e9bd1489c3a_13 e :=
  met_iff check_3e9bd1489c3a_13 e
example : tests check_3e9bd1489c3a_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十条（节选）　市、县（市、区）人民政府及其文化行政部门应当推进文化体制改革。
推进职责核对
-/
def check_d51a232df57c_30 : Rule := ⟨"市、县（市、区）人民政府及其文化行政部门", .promotion, "推进", "文化体制改革"⟩
theorem rule_d51a232df57c_30 (e : Evidence) :
    review check_d51a232df57c_30 e = .met ↔ fulfilled check_d51a232df57c_30 e :=
  met_iff check_d51a232df57c_30 e
example : tests check_d51a232df57c_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十八条（节选）　家庭应当配合学校安排好学生的节假期活动。
配合职责核对
-/
def check_4a7065597de8_28 : Rule := ⟨"家庭", .assistance, "配合", "学校安排好学生的节假期活动"⟩
theorem rule_4a7065597de8_28 (e : Evidence) :
    review check_4a7065597de8_28 e = .met ↔ fulfilled check_4a7065597de8_28 e :=
  met_iff check_4a7065597de8_28 e
example : tests check_4a7065597de8_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十四条（节选）　市、县（市、区）人民政府应当鼓励合理开发利用荒山、荒沟、荒坡、盐碱地、水域、滩涂等农业后备资源。
鼓励职责核对
-/
def check_6b77e4da44fc_14 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "合理开发利用荒山、荒沟、荒坡、盐碱地、水域、滩涂等农业后备资源"⟩
theorem rule_6b77e4da44fc_14 (e : Evidence) :
    review check_6b77e4da44fc_14 e = .met ↔ fulfilled check_6b77e4da44fc_14 e :=
  met_iff check_6b77e4da44fc_14 e
example : tests check_6b77e4da44fc_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十八条（节选）　博物馆应当加强对藏品知识产权的管理，
加强工作力度核对
-/
def check_d61fdf7a08d0_28 : Rule := ⟨"博物馆", .strengthen, "加强", "对藏品知识产权的管理"⟩
theorem rule_d61fdf7a08d0_28 (e : Evidence) :
    review check_d61fdf7a08d0_28 e = .met ↔ fulfilled check_d61fdf7a08d0_28 e :=
  met_iff check_d61fdf7a08d0_28 e
example : tests check_d61fdf7a08d0_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第四条（节选）　坚持中国共产党对城乡建设档案工作的领导，市、县（市）人民政府应当加强城乡建设档案工作，
加强工作力度核对
-/
def check_3241ce50f9c9_4 : Rule := ⟨"坚持中国共产党对城乡建设档案工作的领导，市、县（市）人民政府", .strengthen, "加强", "城乡建设档案工作"⟩
theorem rule_3241ce50f9c9_4 (e : Evidence) :
    review check_3241ce50f9c9_4 e = .met ↔ fulfilled check_3241ce50f9c9_4 e :=
  met_iff check_3241ce50f9c9_4 e
example : tests check_3241ce50f9c9_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强对城乡社区治理工作的宣传，
加强工作力度核对
-/
def check_d8e921adfebe_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "对城乡社区治理工作的宣传"⟩
theorem rule_d8e921adfebe_9 (e : Evidence) :
    review check_d8e921adfebe_9 e = .met ↔ fulfilled check_d8e921adfebe_9 e :=
  met_iff check_d8e921adfebe_9 e
example : tests check_d8e921adfebe_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当支持居（村）民委员会、物业服务企业、社区社会组织等开展社区养老、护理、家政、休闲、健身、文化、培训、再生资源回收等社区服务。
支持职责核对
-/
def check_d8e921adfebe_36 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "居（村）民委员会、物业服务企业、社区社会组织等开展社区养老、护理、家政、休闲、健身、文化、培训、再生资源回收等社区服务"⟩
theorem rule_d8e921adfebe_36 (e : Evidence) :
    review check_d8e921adfebe_36 e = .met ↔ fulfilled check_d8e921adfebe_36 e :=
  met_iff check_d8e921adfebe_36 e
example : tests check_d8e921adfebe_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门应当支持发展在城乡社区开展纠纷调解、健康养老、教育培训、志愿服务、公益慈善、防灾减灾、文体娱乐、移风易俗、邻里互助、居民融入以及农村生产技术服务等活动的社区社会组织，
支持职责核对
-/
def check_d8e921adfebe_39 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "发展在城乡社区开展纠纷调解、健康养老、教育培训、志愿服务、公益慈善、防灾减灾、文体娱乐、移风易俗、邻里互助、居民融入以及农村生产技术服务等活动的社区社会组织"⟩
theorem rule_d8e921adfebe_39 (e : Evidence) :
    review check_d8e921adfebe_39 e = .met ↔ fulfilled check_d8e921adfebe_39 e :=
  met_iff check_d8e921adfebe_39 e
example : tests check_d8e921adfebe_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十条（节选）　政府应当组织有关部门制定对既有建筑供热设施的改造计划，
组织职责核对
-/
def check_0d7fe684ef23_10 : Rule := ⟨"政府", .coordination, "组织", "有关部门制定对既有建筑供热设施的改造计划"⟩
theorem rule_0d7fe684ef23_10 (e : Evidence) :
    review check_0d7fe684ef23_10 e = .met ↔ fulfilled check_0d7fe684ef23_10 e :=
  met_iff check_0d7fe684ef23_10 e
example : tests check_0d7fe684ef23_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十三条（节选）　街道办事处、乡镇人民政府、居（村）民委员会及物业服务企业，应当协助做好房屋租赁管理工作。
协助职责核对
-/
def check_e25811167d23_43 : Rule := ⟨"街道办事处、乡镇人民政府、居（村）民委员会及物业服务企业，", .assistance, "协助", "做好房屋租赁管理工作"⟩
theorem rule_e25811167d23_43 (e : Evidence) :
    review check_e25811167d23_43 e = .met ↔ fulfilled check_e25811167d23_43 e :=
  met_iff check_e25811167d23_43 e
example : tests check_e25811167d23_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十五条（节选）　开发和利用城市绿地地下空间，应当征求市、县（市）人民政府城市绿化主管部门意见，
征求职责核对
-/
def check_c2ddfae5d921_25 : Rule := ⟨"开发和利用城市绿地地下空间，", .procedure, "征求", "市、县（市）人民政府城市绿化主管部门意见"⟩
theorem rule_c2ddfae5d921_25 (e : Evidence) :
    review check_c2ddfae5d921_25 e = .met ↔ fulfilled check_c2ddfae5d921_25 e :=
  met_iff check_c2ddfae5d921_25 e
example : tests check_c2ddfae5d921_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当推动数字技术与实体经济深度融合，
推动职责核对
-/
def check_6f42d9794473_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "数字技术与实体经济深度融合"⟩
theorem rule_6f42d9794473_16 (e : Evidence) :
    review check_6f42d9794473_16 e = .met ↔ fulfilled check_6f42d9794473_16 e :=
  met_iff check_6f42d9794473_16 e
example : tests check_6f42d9794473_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第五条（节选）　市、县（市）人民政府应当组织制定客运出租汽车行业发展规划，
组织职责核对
-/
def check_3d90e3285a65_5 : Rule := ⟨"市、县（市）人民政府", .coordination, "组织", "制定客运出租汽车行业发展规划"⟩
theorem rule_3d90e3285a65_5 (e : Evidence) :
    review check_3d90e3285a65_5 e = .met ↔ fulfilled check_3d90e3285a65_5 e :=
  met_iff check_3d90e3285a65_5 e
example : tests check_3d90e3285a65_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十九条（节选）　新闻出版、文化广电、宣传、普法、通信管理、城市管理等部门，应当组织报刊杂志、广播电视、网络媒体、移动客户端、户外广告设施等媒介和文艺团体宣传文明行为规范，
组织职责核对
-/
def check_d817394c7037_29 : Rule := ⟨"新闻出版、文化广电、宣传、普法、通信管理、城市管理等部门，", .coordination, "组织", "报刊杂志、广播电视、网络媒体、移动客户端、户外广告设施等媒介和文艺团体宣传文明行为规范"⟩
theorem rule_d817394c7037_29 (e : Evidence) :
    review check_d817394c7037_29 e = .met ↔ fulfilled check_d817394c7037_29 e :=
  met_iff check_d817394c7037_29 e
example : tests check_d817394c7037_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十五条（节选）　市、县（市、区）人民政府应当组织有关部门加强农林交错区可燃物的清理工作。
组织职责核对
-/
def check_79e935a19015_15 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门加强农林交错区可燃物的清理工作"⟩
theorem rule_79e935a19015_15 (e : Evidence) :
    review check_79e935a19015_15 e = .met ↔ fulfilled check_79e935a19015_15 e :=
  met_iff check_79e935a19015_15 e
example : tests check_79e935a19015_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十四条（节选）　市、县（市、区）人民政府科技、文化和旅游、体育等部门和残疾人联合会应当组织残疾人开展科学文化、体育运动和各种娱乐活动，
组织职责核对
-/
def check_5adcd3d18e69_34 : Rule := ⟨"市、县（市、区）人民政府科技、文化和旅游、体育等部门和残疾人联合会", .coordination, "组织", "残疾人开展科学文化、体育运动和各种娱乐活动"⟩
theorem rule_5adcd3d18e69_34 (e : Evidence) :
    review check_5adcd3d18e69_34 e = .met ↔ fulfilled check_5adcd3d18e69_34 e :=
  met_iff check_5adcd3d18e69_34 e
example : tests check_5adcd3d18e69_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十二条（节选）　市、县（市、区）红十字会应当协助同级人民政府和卫生行政部门开展献血的宣传、动员和组织活动。
协助职责核对
-/
def check_0d1e46b165a9_12 : Rule := ⟨"市、县（市、区）红十字会", .assistance, "协助", "同级人民政府和卫生行政部门开展献血的宣传、动员和组织活动"⟩
theorem rule_0d1e46b165a9_12 (e : Evidence) :
    review check_0d1e46b165a9_12 e = .met ↔ fulfilled check_0d1e46b165a9_12 e :=
  met_iff check_0d1e46b165a9_12 e
example : tests check_0d1e46b165a9_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ed9f88aacf0d_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ed9f88aacf0d_25 (e : Evidence) :
    review check_ed9f88aacf0d_25 e = .met ↔ fulfilled check_ed9f88aacf0d_25 e :=
  met_iff check_ed9f88aacf0d_25 e
example : tests check_ed9f88aacf0d_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ed9f88aacf0d_40 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ed9f88aacf0d_40 (e : Evidence) :
    review check_ed9f88aacf0d_40 e = .met ↔ fulfilled check_ed9f88aacf0d_40 e :=
  met_iff check_ed9f88aacf0d_40 e
example : tests check_ed9f88aacf0d_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十八条（节选）　市、县（市、区）、乡镇人民政府、街道办事处应当加强学习型组织的创建工作。
加强工作力度核对
-/
def check_13ee6d05dd8e_18 : Rule := ⟨"市、县（市、区）、乡镇人民政府、街道办事处", .strengthen, "加强", "学习型组织的创建工作"⟩
theorem rule_13ee6d05dd8e_18 (e : Evidence) :
    review check_13ee6d05dd8e_18 e = .met ↔ fulfilled check_13ee6d05dd8e_18 e :=
  met_iff check_13ee6d05dd8e_18 e
example : tests check_13ee6d05dd8e_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第八条（节选）　赡养人的配偶应当协助赡养人履行赡养义务。
协助职责核对
-/
def check_8a3ff8ccc4bd_8 : Rule := ⟨"赡养人的配偶", .assistance, "协助", "赡养人履行赡养义务"⟩
theorem rule_8a3ff8ccc4bd_8 (e : Evidence) :
    review check_8a3ff8ccc4bd_8 e = .met ↔ fulfilled check_8a3ff8ccc4bd_8 e :=
  met_iff check_8a3ff8ccc4bd_8 e
example : tests check_8a3ff8ccc4bd_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当组织制定自然灾害、恶劣气象条件、环境污染以及其他影响道路交通安全的突发事件应急预案。
组织职责核对
-/
def check_58a46af76686_57 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "制定自然灾害、恶劣气象条件、环境污染以及其他影响道路交通安全的突发事件应急预案"⟩
theorem rule_58a46af76686_57 (e : Evidence) :
    review check_58a46af76686_57 e = .met ↔ fulfilled check_58a46af76686_57 e :=
  met_iff check_58a46af76686_57 e
example : tests check_58a46af76686_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织气象主管机构及有关部门按照布局合理、资源共享、有效利用的原则，
组织职责核对
-/
def check_16545f4b3045_8 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "气象主管机构及有关部门按照布局合理、资源共享、有效利用的原则"⟩
theorem rule_16545f4b3045_8 (e : Evidence) :
    review check_16545f4b3045_8 e = .met ↔ fulfilled check_16545f4b3045_8 e :=
  met_iff check_16545f4b3045_8 e
example : tests check_16545f4b3045_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
