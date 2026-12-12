import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第二条（节选）　市、区人民政府应当推动本行政区域专利开放合作，
推动职责核对
-/
def check_710ef395e3dc_2 : Rule := ⟨"市、区人民政府", .promotion, "推动", "本行政区域专利开放合作"⟩
theorem rule_710ef395e3dc_2 (e : Evidence) :
    review check_710ef395e3dc_2 e = .met ↔ fulfilled check_710ef395e3dc_2 e :=
  met_iff check_710ef395e3dc_2 e
example : tests check_710ef395e3dc_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十九条（节选）　本市城乡规划应当统筹协调知识城与其周边地区的基础设施。
统筹协调职责核对
-/
def check_49c462488d24_19 : Rule := ⟨"本市城乡规划", .coordination, "统筹协调", "知识城与其周边地区的基础设施"⟩
theorem rule_49c462488d24_19 (e : Evidence) :
    review check_49c462488d24_19 e = .met ↔ fulfilled check_49c462488d24_19 e :=
  met_iff check_49c462488d24_19 e
example : tests check_49c462488d24_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十六条（节选）　知识城管委会应当组织建立人才信用记录制度，
组织职责核对
-/
def check_49c462488d24_46 : Rule := ⟨"知识城管委会", .coordination, "组织", "建立人才信用记录制度"⟩
theorem rule_49c462488d24_46 (e : Evidence) :
    review check_49c462488d24_46 e = .met ↔ fulfilled check_49c462488d24_46 e :=
  met_iff check_49c462488d24_46 e
example : tests check_49c462488d24_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十五条（节选）　知识城管委会应当指导和帮助知识城企业制定和实施商标战略，
指导帮助职责核对
-/
def check_49c462488d24_55 : Rule := ⟨"知识城管委会", .combined, "指导和帮助", "知识城企业制定和实施商标战略"⟩
theorem rule_49c462488d24_55 (e : Evidence) :
    review check_49c462488d24_55 e = .met ↔ fulfilled check_49c462488d24_55 e :=
  met_iff check_49c462488d24_55 e
example : tests check_49c462488d24_55 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十一条（节选）　管委会应当统筹临空经济区的产业布局、人口分布、资源利用和基础设施建设，
统筹职责核对
-/
def check_4c678874e1e1_11 : Rule := ⟨"管委会", .coordination, "统筹", "临空经济区的产业布局、人口分布、资源利用和基础设施建设"⟩
theorem rule_4c678874e1e1_11 (e : Evidence) :
    review check_4c678874e1e1_11 e = .met ↔ fulfilled check_4c678874e1e1_11 e :=
  met_iff check_4c678874e1e1_11 e
example : tests check_4c678874e1e1_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十四条（节选）　管委会应当会同市人民政府有关部门、属地区人民政府、海关、民用航空管理部门、机场管理机构等单位按照统筹规划、资源共享、需求主导、实用高效、融合创新、保障安全的原则，
会同职责核对
-/
def check_4c678874e1e1_24 : Rule := ⟨"管委会", .coordination, "会同", "市人民政府有关部门、属地区人民政府、海关、民用航空管理部门、机场管理机构等单位按照统筹规划、资源共享、需求主导、实用高效、融合创新、保障安全的原则"⟩
theorem rule_4c678874e1e1_24 (e : Evidence) :
    review check_4c678874e1e1_24 e = .met ↔ fulfilled check_4c678874e1e1_24 e :=
  met_iff check_4c678874e1e1_24 e
example : tests check_4c678874e1e1_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十八条（节选）　教育、人力资源社会保障、科技、工业和信息化等部门应当推动高等学校、职业学校、科研机构等加强低空经济相关专业建设，
推动职责核对
-/
def check_565ba11932a5_18 : Rule := ⟨"教育、人力资源社会保障、科技、工业和信息化等部门", .promotion, "推动", "高等学校、职业学校、科研机构等加强低空经济相关专业建设"⟩
theorem rule_565ba11932a5_18 (e : Evidence) :
    review check_565ba11932a5_18 e = .met ↔ fulfilled check_565ba11932a5_18 e :=
  met_iff check_565ba11932a5_18 e
example : tests check_565ba11932a5_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十六条（节选）　文化广电旅游、体育、交通运输、广州空港委等部门应当推动低空文化园区、飞行营地等建设，
推动职责核对
-/
def check_565ba11932a5_26 : Rule := ⟨"文化广电旅游、体育、交通运输、广州空港委等部门", .promotion, "推动", "低空文化园区、飞行营地等建设"⟩
theorem rule_565ba11932a5_26 (e : Evidence) :
    review check_565ba11932a5_26 e = .met ↔ fulfilled check_565ba11932a5_26 e :=
  met_iff check_565ba11932a5_26 e
example : tests check_565ba11932a5_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第四十条（节选）　供用电设施导致人员触电伤亡的，供电企业应当派员到场协助处理，
派员职责核对
-/
def check_29dd1a75d8ad_40 : Rule := ⟨"供用电设施导致人员触电伤亡的，供电企业", .delegation, "派员", "到场协助处理"⟩
theorem rule_29dd1a75d8ad_40 (e : Evidence) :
    review check_29dd1a75d8ad_40 e = .met ↔ fulfilled check_29dd1a75d8ad_40 e :=
  met_iff check_29dd1a75d8ad_40 e
example : tests check_29dd1a75d8ad_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十七条（节选）　镇人民政府、街道办事处应当组织社会体育指导员为本辖区内市民的体育健身活动提供指导。
组织职责核对
-/
def check_f8e710213dd4_37 : Rule := ⟨"镇人民政府、街道办事处", .coordination, "组织", "社会体育指导员为本辖区内市民的体育健身活动提供指导"⟩
theorem rule_f8e710213dd4_37 (e : Evidence) :
    review check_f8e710213dd4_37 e = .met ↔ fulfilled check_f8e710213dd4_37 e :=
  met_iff check_f8e710213dd4_37 e
example : tests check_f8e710213dd4_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第六条（节选）　总工会应当参加三方协商会议，
参加职责核对
-/
def check_a711f98c7327_6 : Rule := ⟨"总工会", .procedure, "参加", "三方协商会议"⟩
theorem rule_a711f98c7327_6 (e : Evidence) :
    review check_a711f98c7327_6 e = .met ↔ fulfilled check_a711f98c7327_6 e :=
  met_iff check_a711f98c7327_6 e
example : tests check_a711f98c7327_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十八条（节选）　南沙新区在作出涉及港澳合作重大事项的决策前应当听取港澳地区的专家和社会组织的意见，
听取职责核对
-/
def check_2779f59e98d6_28 : Rule := ⟨"南沙新区在作出涉及港澳合作重大事项的决策前", .procedure, "听取", "港澳地区的专家和社会组织的意见"⟩
theorem rule_2779f59e98d6_28 (e : Evidence) :
    review check_2779f59e98d6_28 e = .met ↔ fulfilled check_2779f59e98d6_28 e :=
  met_iff check_2779f59e98d6_28 e
example : tests check_2779f59e98d6_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十一条（节选）　南沙新区应当推进粤港澳科技合作，
推进职责核对
-/
def check_2779f59e98d6_31 : Rule := ⟨"南沙新区", .promotion, "推进", "粤港澳科技合作"⟩
theorem rule_2779f59e98d6_31 (e : Evidence) :
    review check_2779f59e98d6_31 e = .met ↔ fulfilled check_2779f59e98d6_31 e :=
  met_iff check_2779f59e98d6_31 e
example : tests check_2779f59e98d6_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十七条（节选）　南沙新区应当加强对市场主体生产、经营活动的监管，
加强工作力度核对
-/
def check_2779f59e98d6_47 : Rule := ⟨"南沙新区", .strengthen, "加强", "对市场主体生产、经营活动的监管"⟩
theorem rule_2779f59e98d6_47 (e : Evidence) :
    review check_2779f59e98d6_47 e = .met ↔ fulfilled check_2779f59e98d6_47 e :=
  met_iff check_2779f59e98d6_47 e
example : tests check_2779f59e98d6_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十一条（节选）　南沙新区应当推动在本辖区内居住的人员积极融入社区，
推动职责核对
-/
def check_2779f59e98d6_61 : Rule := ⟨"南沙新区", .promotion, "推动", "在本辖区内居住的人员积极融入社区"⟩
theorem rule_2779f59e98d6_61 (e : Evidence) :
    review check_2779f59e98d6_61 e = .met ↔ fulfilled check_2779f59e98d6_61 e :=
  met_iff check_2779f59e98d6_61 e
example : tests check_2779f59e98d6_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十五条（节选）　南沙新区应当推动各类社会组织规范、健康、有序的发展，
推动职责核对
-/
def check_2779f59e98d6_65 : Rule := ⟨"南沙新区", .promotion, "推动", "各类社会组织规范、健康、有序的发展"⟩
theorem rule_2779f59e98d6_65 (e : Evidence) :
    review check_2779f59e98d6_65 e = .met ↔ fulfilled check_2779f59e98d6_65 e :=
  met_iff check_2779f59e98d6_65 e
example : tests check_2779f59e98d6_65 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十七条（节选）　南沙新区应当加大财政扶持社会组织发展的力度，
加强工作力度核对
-/
def check_2779f59e98d6_67 : Rule := ⟨"南沙新区", .strengthen, "加大", "财政扶持社会组织发展的力度"⟩
theorem rule_2779f59e98d6_67 (e : Evidence) :
    review check_2779f59e98d6_67 e = .met ↔ fulfilled check_2779f59e98d6_67 e :=
  met_iff check_2779f59e98d6_67 e
example : tests check_2779f59e98d6_67 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十四条（节选）　建筑物、构筑物经鉴定为危房的，所在地住房城乡建设部门应当督促保护责任人进行危房治理，
督促职责核对
-/
def check_f9130055c8cc_34 : Rule := ⟨"建筑物、构筑物经鉴定为危房的，所在地住房城乡建设部门", .procedure, "督促", "保护责任人进行危房治理"⟩
theorem rule_f9130055c8cc_34 (e : Evidence) :
    review check_f9130055c8cc_34 e = .met ↔ fulfilled check_f9130055c8cc_34 e :=
  met_iff check_f9130055c8cc_34 e
example : tests check_f9130055c8cc_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十七条（节选）　市、区人民政府应当支持第三方运营主体，
支持职责核对
-/
def check_f9130055c8cc_47 : Rule := ⟨"市、区人民政府", .assistance, "支持", "第三方运营主体"⟩
theorem rule_f9130055c8cc_47 (e : Evidence) :
    review check_f9130055c8cc_47 e = .met ↔ fulfilled check_f9130055c8cc_47 e :=
  met_iff check_f9130055c8cc_47 e
example : tests check_f9130055c8cc_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十六条（节选）　单位食堂应当加强食品采购、储存、加工等环节的管理，
加强工作力度核对
-/
def check_dda2d2695802_16 : Rule := ⟨"单位食堂", .strengthen, "加强", "食品采购、储存、加工等环节的管理"⟩
theorem rule_dda2d2695802_16 (e : Evidence) :
    review check_dda2d2695802_16 e = .met ↔ fulfilled check_dda2d2695802_16 e :=
  met_iff check_dda2d2695802_16 e
example : tests check_dda2d2695802_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十条（节选）　市规划和自然资源行政主管部门应当会同市发展和改革部门收集汇总市、区编制需求后制定目录清单，
会同职责核对
-/
def check_394abda6a156_20 : Rule := ⟨"市规划和自然资源行政主管部门", .coordination, "会同", "市发展和改革部门收集汇总市、区编制需求后制定目录清单"⟩
theorem rule_394abda6a156_20 (e : Evidence) :
    review check_394abda6a156_20 e = .met ↔ fulfilled check_394abda6a156_20 e :=
  met_iff check_394abda6a156_20 e
example : tests check_394abda6a156_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十八条（节选）　专门委员会审议的时候，应当邀请提案人列席会议，
邀请职责核对
-/
def check_c864b564e634_18 : Rule := ⟨"专门委员会审议的时候，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_c864b564e634_18 (e : Evidence) :
    review check_c864b564e634_18 e = .met ↔ fulfilled check_c864b564e634_18 e :=
  met_iff check_c864b564e634_18 e
example : tests check_c864b564e634_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c864b564e634_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c864b564e634_21 (e : Evidence) :
    review check_c864b564e634_21 e = .met ↔ fulfilled check_c864b564e634_21 e :=
  met_iff check_c864b564e634_21 e
example : tests check_c864b564e634_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十条（节选）　有关的专门委员会审议的时候，应当邀请提案人列席会议，
邀请职责核对
-/
def check_c864b564e634_30 : Rule := ⟨"有关的专门委员会审议的时候，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_c864b564e634_30 (e : Evidence) :
    review check_c864b564e634_30 e = .met ↔ fulfilled check_c864b564e634_30 e :=
  met_iff check_c864b564e634_30 e
example : tests check_c864b564e634_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c864b564e634_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c864b564e634_35 (e : Evidence) :
    review check_c864b564e634_35 e = .met ↔ fulfilled check_c864b564e634_35 e :=
  met_iff check_c864b564e634_35 e
example : tests check_c864b564e634_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十六条（节选）　有关的专门委员会审议地方性法规案时，应当邀请法制委员会和其他有关的专门委员会的成员列席会议，
邀请职责核对
-/
def check_c864b564e634_36 : Rule := ⟨"有关的专门委员会审议地方性法规案时，", .procedure, "邀请", "法制委员会和其他有关的专门委员会的成员列席会议"⟩
theorem rule_c864b564e634_36 (e : Evidence) :
    review check_c864b564e634_36 e = .met ↔ fulfilled check_c864b564e634_36 e :=
  met_iff check_c864b564e634_36 e
example : tests check_c864b564e634_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十八条（节选）　拆除新建类城中村改造项目启动之前，区人民政府应当组织开展改造意愿征询，
组织开展职责核对
-/
def check_b0f3d1000090_18 : Rule := ⟨"拆除新建类城中村改造项目启动之前，区人民政府", .combined, "组织开展", "改造意愿征询"⟩
theorem rule_b0f3d1000090_18 (e : Evidence) :
    review check_b0f3d1000090_18 e = .met ↔ fulfilled check_b0f3d1000090_18 e :=
  met_iff check_b0f3d1000090_18 e
example : tests check_b0f3d1000090_18 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十条（节选）　涉及女职工权益的事项，应当听取女职工代表的意见和建议。
听取职责核对
-/
def check_74b8b6e1b7e0_10 : Rule := ⟨"涉及女职工权益的事项，", .procedure, "听取", "女职工代表的意见和建议"⟩
theorem rule_74b8b6e1b7e0_10 (e : Evidence) :
    review check_74b8b6e1b7e0_10 e = .met ↔ fulfilled check_74b8b6e1b7e0_10 e :=
  met_iff check_74b8b6e1b7e0_10 e
example : tests check_74b8b6e1b7e0_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十五条（节选）　巡游出租汽车客运行业协会应当指导巡游出租汽车经营者、驾驶员合理安排交接班时间，
指导职责核对
-/
def check_78c65d315673_35 : Rule := ⟨"巡游出租汽车客运行业协会", .assistance, "指导", "巡游出租汽车经营者、驾驶员合理安排交接班时间"⟩
theorem rule_78c65d315673_35 (e : Evidence) :
    review check_78c65d315673_35 e = .met ↔ fulfilled check_78c65d315673_35 e :=
  met_iff check_78c65d315673_35 e
example : tests check_78c65d315673_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四条（节选）　镇人民政府、街道办事处应当支持办好本辖区内幼儿园。
支持职责核对
-/
def check_9d783a2744d0_4 : Rule := ⟨"镇人民政府、街道办事处", .assistance, "支持", "办好本辖区内幼儿园"⟩
theorem rule_9d783a2744d0_4 (e : Evidence) :
    review check_9d783a2744d0_4 e = .met ↔ fulfilled check_9d783a2744d0_4 e :=
  met_iff check_9d783a2744d0_4 e
example : tests check_9d783a2744d0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第九条（节选）　市、区人民政府应当支持快递物流园区、快件处理中心、快递企业总部建设，
支持职责核对
-/
def check_66dcc5a3f5d9_9 : Rule := ⟨"市、区人民政府", .assistance, "支持", "快递物流园区、快件处理中心、快递企业总部建设"⟩
theorem rule_66dcc5a3f5d9_9 (e : Evidence) :
    review check_66dcc5a3f5d9_9 e = .met ↔ fulfilled check_66dcc5a3f5d9_9 e :=
  met_iff check_66dcc5a3f5d9_9 e
example : tests check_66dcc5a3f5d9_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十二条（节选）　市、区人民政府应当支持快递企业进驻电子商务园区，
支持职责核对
-/
def check_66dcc5a3f5d9_32 : Rule := ⟨"市、区人民政府", .assistance, "支持", "快递企业进驻电子商务园区"⟩
theorem rule_66dcc5a3f5d9_32 (e : Evidence) :
    review check_66dcc5a3f5d9_32 e = .met ↔ fulfilled check_66dcc5a3f5d9_32 e :=
  met_iff check_66dcc5a3f5d9_32 e
example : tests check_66dcc5a3f5d9_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第五条（节选）　工商业联合会应当协助政府及其有关部门开展服务和指导工作，
协助职责核对
-/
def check_74a02a9f1691_5 : Rule := ⟨"工商业联合会", .assistance, "协助", "政府及其有关部门开展服务和指导工作"⟩
theorem rule_74a02a9f1691_5 (e : Evidence) :
    review check_74a02a9f1691_5 e = .met ↔ fulfilled check_74a02a9f1691_5 e :=
  met_iff check_74a02a9f1691_5 e
example : tests check_74a02a9f1691_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十二条（节选）　地方金融管理部门应当会同有关部门引导银行业金融机构和地方金融组织拓展贷款抵押质押物范围，
会同职责核对
-/
def check_74a02a9f1691_12 : Rule := ⟨"地方金融管理部门", .coordination, "会同有关部门", "引导银行业金融机构和地方金融组织拓展贷款抵押质押物范围"⟩
theorem rule_74a02a9f1691_12 (e : Evidence) :
    review check_74a02a9f1691_12 e = .met ↔ fulfilled check_74a02a9f1691_12 e :=
  met_iff check_74a02a9f1691_12 e
example : tests check_74a02a9f1691_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八条（节选）　市、区人民政府应当推动广州人工智能与数字经济试验区建设，
推动职责核对
-/
def check_7fd2a85a6232_8 : Rule := ⟨"市、区人民政府", .promotion, "推动", "广州人工智能与数字经济试验区建设"⟩
theorem rule_7fd2a85a6232_8 (e : Evidence) :
    review check_7fd2a85a6232_8 e = .met ↔ fulfilled check_7fd2a85a6232_8 e :=
  met_iff check_7fd2a85a6232_8 e
example : tests check_7fd2a85a6232_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十条（节选）　市、区人民政府及文化广电旅游、新闻出版、工业和信息化、科技、商务等部门应当统筹推动数字创意产业创新发展，
统筹职责核对
-/
def check_7fd2a85a6232_20 : Rule := ⟨"市、区人民政府及文化广电旅游、新闻出版、工业和信息化、科技、商务等部门", .coordination, "统筹", "推动数字创意产业创新发展"⟩
theorem rule_7fd2a85a6232_20 (e : Evidence) :
    review check_7fd2a85a6232_20 e = .met ↔ fulfilled check_7fd2a85a6232_20 e :=
  met_iff check_7fd2a85a6232_20 e
example : tests check_7fd2a85a6232_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十六条（节选）　市、区人民政府及工业和信息化、国有资产监督管理等部门应当推动大型企业发挥示范引领作用，
推动职责核对
-/
def check_7fd2a85a6232_26 : Rule := ⟨"市、区人民政府及工业和信息化、国有资产监督管理等部门", .promotion, "推动", "大型企业发挥示范引领作用"⟩
theorem rule_7fd2a85a6232_26 (e : Evidence) :
    review check_7fd2a85a6232_26 e = .met ↔ fulfilled check_7fd2a85a6232_26 e :=
  met_iff check_7fd2a85a6232_26 e
example : tests check_7fd2a85a6232_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十一条（节选）　住房城乡建设、交通运输、水务、林业园林等部门应当推动建筑企业数字化转型，
推动职责核对
-/
def check_7fd2a85a6232_31 : Rule := ⟨"住房城乡建设、交通运输、水务、林业园林等部门", .promotion, "推动", "建筑企业数字化转型"⟩
theorem rule_7fd2a85a6232_31 (e : Evidence) :
    review check_7fd2a85a6232_31 e = .met ↔ fulfilled check_7fd2a85a6232_31 e :=
  met_iff check_7fd2a85a6232_31 e
example : tests check_7fd2a85a6232_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十三条（节选）　文化广电、新闻出版、规划、国土、房屋、建设、教育、科技、信息化、旅游等有关管理部门以及报刊、广播、电视等媒体，应当加强对文物保护的宣传教育工作，
加强工作力度核对
-/
def check_e055e87aa3da_13 : Rule := ⟨"文化广电、新闻出版、规划、国土、房屋、建设、教育、科技、信息化、旅游等有关管理部门以及报刊、广播、电视等媒体，", .strengthen, "加强", "对文物保护的宣传教育工作"⟩
theorem rule_e055e87aa3da_13 (e : Evidence) :
    review check_e055e87aa3da_13 e = .met ↔ fulfilled check_e055e87aa3da_13 e :=
  met_iff check_e055e87aa3da_13 e
example : tests check_e055e87aa3da_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十四条（节选）　具有明显旅游功能的区域，在其控制性详细规划编制阶段，市人民政府城乡规划主管部门等组织编制单位应当征求旅游行政主管部门的意见。
征求职责核对
-/
def check_f7b9a5611aae_24 : Rule := ⟨"具有明显旅游功能的区域，在其控制性详细规划编制阶段，市人民政府城乡规划主管部门等组织编制单位", .procedure, "征求", "旅游行政主管部门的意见"⟩
theorem rule_f7b9a5611aae_24 (e : Evidence) :
    review check_f7b9a5611aae_24 e = .met ↔ fulfilled check_f7b9a5611aae_24 e :=
  met_iff check_f7b9a5611aae_24 e
example : tests check_f7b9a5611aae_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第六条（节选）　智能网联汽车相关行业协会、商会、联盟等应当加强行业自律和政策宣传引导，
加强工作力度核对
-/
def check_892ede9c75cb_6 : Rule := ⟨"智能网联汽车相关行业协会、商会、联盟等", .strengthen, "加强", "行业自律和政策宣传引导"⟩
theorem rule_892ede9c75cb_6 (e : Evidence) :
    review check_892ede9c75cb_6 e = .met ↔ fulfilled check_892ede9c75cb_6 e :=
  met_iff check_892ede9c75cb_6 e
example : tests check_892ede9c75cb_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第十二条（节选）　市、区人民政府应当统筹安排资金，
统筹职责核对
-/
def check_892ede9c75cb_12 : Rule := ⟨"市、区人民政府", .coordination, "统筹", "安排资金"⟩
theorem rule_892ede9c75cb_12 (e : Evidence) :
    review check_892ede9c75cb_12 e = .met ↔ fulfilled check_892ede9c75cb_12 e :=
  met_iff check_892ede9c75cb_12 e
example : tests check_892ede9c75cb_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、科学技术协会以及其他相关社会团体和居民委员会、村民委员会应当协助各级人民政府做好未成年人保护工作。
协助职责核对
-/
def check_d166b0c88325_4 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、科学技术协会以及其他相关社会团体和居民委员会、村民委员会", .assistance, "协助", "各级人民政府做好未成年人保护工作"⟩
theorem rule_d166b0c88325_4 (e : Evidence) :
    review check_d166b0c88325_4 e = .met ↔ fulfilled check_d166b0c88325_4 e :=
  met_iff check_d166b0c88325_4 e
example : tests check_d166b0c88325_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第十四条（节选）　新闻媒体应当配合有关行政管理部门向社会及时公布流溪河流域的相关信息。
配合职责核对
-/
def check_d74ff28c1361_14 : Rule := ⟨"新闻媒体", .assistance, "配合", "有关行政管理部门向社会及时公布流溪河流域的相关信息"⟩
theorem rule_d74ff28c1361_14 (e : Evidence) :
    review check_d74ff28c1361_14 e = .met ↔ fulfilled check_d74ff28c1361_14 e :=
  met_iff check_d74ff28c1361_14 e
example : tests check_d74ff28c1361_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十九条（节选）　微型消防站应当加强日常管理，
加强工作力度核对
-/
def check_6ed59a425910_29 : Rule := ⟨"微型消防站", .strengthen, "加强", "日常管理"⟩
theorem rule_6ed59a425910_29 (e : Evidence) :
    review check_6ed59a425910_29 e = .met ↔ fulfilled check_6ed59a425910_29 e :=
  met_iff check_6ed59a425910_29 e
example : tests check_6ed59a425910_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第七条（节选）　本市各级人民政府及其有关部门和新闻媒体应当加强生态公益林保护和相关法律、法规的公益宣传，
加强工作力度核对
-/
def check_94541b94951b_7 : Rule := ⟨"本市各级人民政府及其有关部门和新闻媒体", .strengthen, "加强", "生态公益林保护和相关法律、法规的公益宣传"⟩
theorem rule_94541b94951b_7 (e : Evidence) :
    review check_94541b94951b_7 e = .met ↔ fulfilled check_94541b94951b_7 e :=
  met_iff check_94541b94951b_7 e
example : tests check_94541b94951b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十条（节选）　生态公益林的所有者、承包者和经营者应当配合生态公益林管护单位开展防火、防盗、造林、抚育、改造等管护工作。
配合职责核对
-/
def check_94541b94951b_20 : Rule := ⟨"生态公益林的所有者、承包者和经营者", .assistance, "配合", "生态公益林管护单位开展防火、防盗、造林、抚育、改造等管护工作"⟩
theorem rule_94541b94951b_20 (e : Evidence) :
    review check_94541b94951b_20 e = .met ↔ fulfilled check_94541b94951b_20 e :=
  met_iff check_94541b94951b_20 e
example : tests check_94541b94951b_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十条（节选）　生态环境损害赔偿资金应当统筹用于开展生态环境修复相关工作。
统筹职责核对
-/
def check_369481497de3_20 : Rule := ⟨"生态环境损害赔偿资金", .coordination, "统筹", "用于开展生态环境修复相关工作"⟩
theorem rule_369481497de3_20 (e : Evidence) :
    review check_369481497de3_20 e = .met ↔ fulfilled check_369481497de3_20 e :=
  met_iff check_369481497de3_20 e
example : tests check_369481497de3_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十八条（节选）　矛盾纠纷化解主体应当引导当事人就化解纠纷先行协商，
引导职责核对
-/
def check_ebb6bed89426_18 : Rule := ⟨"矛盾纠纷化解主体", .promotion, "引导", "当事人就化解纠纷先行协商"⟩
theorem rule_ebb6bed89426_18 (e : Evidence) :
    review check_ebb6bed89426_18 e = .met ↔ fulfilled check_ebb6bed89426_18 e :=
  met_iff check_ebb6bed89426_18 e
example : tests check_ebb6bed89426_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十五条（节选）　市、区人民政府应当统筹规划、布局建设重大科技基础设施，
统筹职责核对
-/
def check_ff3556877d73_15 : Rule := ⟨"市、区人民政府", .coordination, "统筹", "规划、布局建设重大科技基础设施"⟩
theorem rule_ff3556877d73_15 (e : Evidence) :
    review check_ff3556877d73_15 e = .met ↔ fulfilled check_ff3556877d73_15 e :=
  met_iff check_ff3556877d73_15 e
example : tests check_ff3556877d73_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十六条（节选）　市、区人民政府应当支持高层次科技人才和领军团队来穗发展，
支持职责核对
-/
def check_ff3556877d73_26 : Rule := ⟨"市、区人民政府", .assistance, "支持", "高层次科技人才和领军团队来穗发展"⟩
theorem rule_ff3556877d73_26 (e : Evidence) :
    review check_ff3556877d73_26 e = .met ↔ fulfilled check_ff3556877d73_26 e :=
  met_iff check_ff3556877d73_26 e
example : tests check_ff3556877d73_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十四条（节选）　市科技行政主管部门应当会同市金融工作部门与金融机构建立科技创新政策及信息沟通机制，
会同职责核对
-/
def check_ff3556877d73_44 : Rule := ⟨"市科技行政主管部门", .coordination, "会同", "市金融工作部门与金融机构建立科技创新政策及信息沟通机制"⟩
theorem rule_ff3556877d73_44 (e : Evidence) :
    review check_ff3556877d73_44 e = .met ↔ fulfilled check_ff3556877d73_44 e :=
  met_iff check_ff3556877d73_44 e
example : tests check_ff3556877d73_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十六条（节选）　市、区人民政府应当加大对科技成果转化的财政支持力度，
加强工作力度核对
-/
def check_ff3556877d73_46 : Rule := ⟨"市、区人民政府", .strengthen, "加大", "对科技成果转化的财政支持力度"⟩
theorem rule_ff3556877d73_46 (e : Evidence) :
    review check_ff3556877d73_46 e = .met ↔ fulfilled check_ff3556877d73_46 e :=
  met_iff check_ff3556877d73_46 e
example : tests check_ff3556877d73_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十七条（节选）　市、区人民政府应当推进规范化、市场化的知识产权运营服务体系建设，
推进职责核对
-/
def check_ff3556877d73_57 : Rule := ⟨"市、区人民政府", .promotion, "推进", "规范化、市场化的知识产权运营服务体系建设"⟩
theorem rule_ff3556877d73_57 (e : Evidence) :
    review check_ff3556877d73_57 e = .met ↔ fulfilled check_ff3556877d73_57 e :=
  met_iff check_ff3556877d73_57 e
example : tests check_ff3556877d73_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十八条（节选）　项目承担单位应当加强对原始记录的管理，
加强工作力度核对
-/
def check_ff3556877d73_88 : Rule := ⟨"项目承担单位", .strengthen, "加强", "对原始记录的管理"⟩
theorem rule_ff3556877d73_88 (e : Evidence) :
    review check_ff3556877d73_88 e = .met ↔ fulfilled check_ff3556877d73_88 e :=
  met_iff check_ff3556877d73_88 e
example : tests check_ff3556877d73_88 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十五条（节选）　市、区人民政府应当推动本市职业学校与国际高水平职业学校、职业培训机构开展学术研究、标准制定、师生交流、技能竞赛等合作，
推动职责核对
-/
def check_3b41dc34f9c9_15 : Rule := ⟨"市、区人民政府", .promotion, "推动", "本市职业学校与国际高水平职业学校、职业培训机构开展学术研究、标准制定、师生交流、技能竞赛等合作"⟩
theorem rule_3b41dc34f9c9_15 (e : Evidence) :
    review check_3b41dc34f9c9_15 e = .met ↔ fulfilled check_3b41dc34f9c9_15 e :=
  met_iff check_3b41dc34f9c9_15 e
example : tests check_3b41dc34f9c9_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第八条（节选）　各级人民政府及其有关部门和社会团体、学校、居民委员会、村民委员会、新闻媒体应当加强餐饮场所污染防治宣传，
加强工作力度核对
-/
def check_daa0d0b27457_8 : Rule := ⟨"各级人民政府及其有关部门和社会团体、学校、居民委员会、村民委员会、新闻媒体", .strengthen, "加强", "餐饮场所污染防治宣传"⟩
theorem rule_daa0d0b27457_8 (e : Evidence) :
    review check_daa0d0b27457_8 e = .met ↔ fulfilled check_daa0d0b27457_8 e :=
  met_iff check_daa0d0b27457_8 e
example : tests check_daa0d0b27457_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十四条（节选）　管委会应当加强国际合作平台建设，
加强工作力度核对
-/
def check_fcb849798720_24 : Rule := ⟨"管委会", .strengthen, "加强", "国际合作平台建设"⟩
theorem rule_fcb849798720_24 (e : Evidence) :
    review check_fcb849798720_24 e = .met ↔ fulfilled check_fcb849798720_24 e :=
  met_iff check_fcb849798720_24 e
example : tests check_fcb849798720_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十八条（节选）　管委会应当推动政务数据互联共享，
推动职责核对
-/
def check_fcb849798720_28 : Rule := ⟨"管委会", .promotion, "推动", "政务数据互联共享"⟩
theorem rule_fcb849798720_28 (e : Evidence) :
    review check_fcb849798720_28 e = .met ↔ fulfilled check_fcb849798720_28 e :=
  met_iff check_fcb849798720_28 e
example : tests check_fcb849798720_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
