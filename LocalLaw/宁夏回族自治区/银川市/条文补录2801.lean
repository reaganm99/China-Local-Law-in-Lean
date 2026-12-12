import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第八条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_008ac7551bd8_8 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_008ac7551bd8_8 (e : Evidence) :
    review check_008ac7551bd8_8 e = .met ↔ fulfilled check_008ac7551bd8_8 e :=
  met_iff check_008ac7551bd8_8 e
example : tests check_008ac7551bd8_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十八条（节选）　列入常务委员会会议议程的法规案，法制委员会和有关专门委员会应当听取各方面意见。
听取职责核对
-/
def check_008ac7551bd8_18 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会和有关专门委员会", .procedure, "听取", "各方面意见"⟩
theorem rule_008ac7551bd8_18 (e : Evidence) :
    review check_008ac7551bd8_18 e = .met ↔ fulfilled check_008ac7551bd8_18 e :=
  met_iff check_008ac7551bd8_18 e
example : tests check_008ac7551bd8_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十九条（节选）　常务委员会会议分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_008ac7551bd8_19 : Rule := ⟨"常务委员会会议分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_008ac7551bd8_19 (e : Evidence) :
    review check_008ac7551bd8_19 e = .met ↔ fulfilled check_008ac7551bd8_19 e :=
  met_iff check_008ac7551bd8_19 e
example : tests check_008ac7551bd8_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十一条（节选）　专业性、技术性较强的重大事项，应当组织专家、专业机构进行深入论证和评估。
组织职责核对
-/
def check_65b9e3a65d68_11 : Rule := ⟨"专业性、技术性较强的重大事项，", .coordination, "组织", "专家、专业机构进行深入论证和评估"⟩
theorem rule_65b9e3a65d68_11 (e : Evidence) :
    review check_65b9e3a65d68_11 e = .met ↔ fulfilled check_65b9e3a65d68_11 e :=
  met_iff check_65b9e3a65d68_11 e
example : tests check_65b9e3a65d68_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文节选
第二十一条（节选）　新闻媒体应当配合做好防空警报试鸣的宣传、公告工作。
配合职责核对
-/
def check_fd5faff8e381_21 : Rule := ⟨"新闻媒体", .assistance, "配合", "做好防空警报试鸣的宣传、公告工作"⟩
theorem rule_fd5faff8e381_21 (e : Evidence) :
    review check_fd5faff8e381_21 e = .met ↔ fulfilled check_fd5faff8e381_21 e :=
  met_iff check_fd5faff8e381_21 e
example : tests check_fd5faff8e381_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十五条（节选）　实施城市更新项目，应当统筹考虑停车场建设、改造。
统筹职责核对
-/
def check_ed070bb04c60_15 : Rule := ⟨"实施城市更新项目，", .coordination, "统筹", "考虑停车场建设、改造"⟩
theorem rule_ed070bb04c60_15 (e : Evidence) :
    review check_ed070bb04c60_15 e = .met ↔ fulfilled check_ed070bb04c60_15 e :=
  met_iff check_ed070bb04c60_15 e
example : tests check_ed070bb04c60_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十九条（节选）　公共体育设施的规划和建设应当统筹规划、合理布局、规范实用和方便群众，
统筹职责核对
-/
def check_4e84499d2e10_19 : Rule := ⟨"公共体育设施的规划和建设", .coordination, "统筹", "规划、合理布局、规范实用和方便群众"⟩
theorem rule_4e84499d2e10_19 (e : Evidence) :
    review check_4e84499d2e10_19 e = .met ↔ fulfilled check_4e84499d2e10_19 e :=
  met_iff check_4e84499d2e10_19 e
example : tests check_4e84499d2e10_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第六条（节选）　市、县（市）区人民政府及其有关部门应当加强历史文化名城保护的宣传教育，
加强工作力度核对
-/
def check_c0619fd4103b_6 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "加强", "历史文化名城保护的宣传教育"⟩
theorem rule_c0619fd4103b_6 (e : Evidence) :
    review check_c0619fd4103b_6 e = .met ↔ fulfilled check_c0619fd4103b_6 e :=
  met_iff check_c0619fd4103b_6 e
example : tests check_c0619fd4103b_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十二条（节选）　市、县（市）区人民政府及其有关部门，应当加强历史文化资源的搜集、整理、研究、展示和传播，
加强工作力度核对
-/
def check_c0619fd4103b_32 : Rule := ⟨"市、县（市）区人民政府及其有关部门，", .strengthen, "加强", "历史文化资源的搜集、整理、研究、展示和传播"⟩
theorem rule_c0619fd4103b_32 (e : Evidence) :
    review check_c0619fd4103b_32 e = .met ↔ fulfilled check_c0619fd4103b_32 e :=
  met_iff check_c0619fd4103b_32 e
example : tests check_c0619fd4103b_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十三条（节选）　市、县（市）人民政府及其自然资源主管部门，应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作力度核对
-/
def check_1b8f1ea5abd0_33 : Rule := ⟨"市、县（市）人民政府及其自然资源主管部门，", .strengthen, "加强", "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_1b8f1ea5abd0_33 (e : Evidence) :
    review check_1b8f1ea5abd0_33 e = .met ↔ fulfilled check_1b8f1ea5abd0_33 e :=
  met_iff check_1b8f1ea5abd0_33 e
example : tests check_1b8f1ea5abd0_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十四条（节选）　市、县（市）区城市更新主管部门应当会同有关部门依据城市更新专项规划，
会同职责核对
-/
def check_919a965d6b6f_14 : Rule := ⟨"市、县（市）区城市更新主管部门", .coordination, "会同有关部门", "依据城市更新专项规划"⟩
theorem rule_919a965d6b6f_14 (e : Evidence) :
    review check_919a965d6b6f_14 e = .met ↔ fulfilled check_919a965d6b6f_14 e :=
  met_iff check_919a965d6b6f_14 e
example : tests check_919a965d6b6f_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十二条（节选）　实施主体应当加强城市更新项目质量和安全管理。
加强工作力度核对
-/
def check_919a965d6b6f_22 : Rule := ⟨"实施主体", .strengthen, "加强", "城市更新项目质量和安全管理"⟩
theorem rule_919a965d6b6f_22 (e : Evidence) :
    review check_919a965d6b6f_22 e = .met ↔ fulfilled check_919a965d6b6f_22 e :=
  met_iff check_919a965d6b6f_22 e
example : tests check_919a965d6b6f_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第四条（节选）　市、县（市、区）人民政府编制国土空间规划和相关规划，应当统筹建筑垃圾转运、集中处置等设施、场所建设需求，
统筹职责核对
-/
def check_254ddd4837d0_4 : Rule := ⟨"市、县（市、区）人民政府编制国土空间规划和相关规划，", .coordination, "统筹", "建筑垃圾转运、集中处置等设施、场所建设需求"⟩
theorem rule_254ddd4837d0_4 (e : Evidence) :
    review check_254ddd4837d0_4 e = .met ↔ fulfilled check_254ddd4837d0_4 e :=
  met_iff check_254ddd4837d0_4 e
example : tests check_254ddd4837d0_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十八条（节选）　物业服务企业应当配合房产管理部门的房屋租赁巡查，
配合职责核对
-/
def check_a5bef903a226_18 : Rule := ⟨"物业服务企业", .assistance, "配合", "房产管理部门的房屋租赁巡查"⟩
theorem rule_a5bef903a226_18 (e : Evidence) :
    review check_a5bef903a226_18 e = .met ↔ fulfilled check_a5bef903a226_18 e :=
  met_iff check_a5bef903a226_18 e
example : tests check_a5bef903a226_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹地表水与地下水、天然水与再生水、常规水与非常规水，
统筹职责核对
-/
def check_7a952116babf_25 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "地表水与地下水、天然水与再生水、常规水与非常规水"⟩
theorem rule_7a952116babf_25 (e : Evidence) :
    review check_7a952116babf_25 e = .met ↔ fulfilled check_7a952116babf_25 e :=
  met_iff check_7a952116babf_25 e
example : tests check_7a952116babf_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二十六条（节选）　经百分之二十以上的业主提议，业主委员会应当组织召开业主大会临时会议。
组织职责核对
-/
def check_c722dd296872_26 : Rule := ⟨"经百分之二十以上的业主提议，业主委员会", .coordination, "组织", "召开业主大会临时会议"⟩
theorem rule_c722dd296872_26 (e : Evidence) :
    review check_c722dd296872_26 e = .met ↔ fulfilled check_c722dd296872_26 e :=
  met_iff check_c722dd296872_26 e
example : tests check_c722dd296872_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十五条（节选）　调度人员应当参加专业培训并考核合格。
参加职责核对
-/
def check_ce036b029e1f_15 : Rule := ⟨"调度人员", .procedure, "参加", "专业培训并考核合格"⟩
theorem rule_ce036b029e1f_15 (e : Evidence) :
    review check_ce036b029e1f_15 e = .met ↔ fulfilled check_ce036b029e1f_15 e :=
  met_iff check_ce036b029e1f_15 e
example : tests check_ce036b029e1f_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当推进互联网、物联网、人工智能等新技术在院前医疗急救领域的创新应用，
推进职责核对
-/
def check_ce036b029e1f_25 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "互联网、物联网、人工智能等新技术在院前医疗急救领域的创新应用"⟩
theorem rule_ce036b029e1f_25 (e : Evidence) :
    review check_ce036b029e1f_25 e = .met ↔ fulfilled check_ce036b029e1f_25 e :=
  met_iff check_ce036b029e1f_25 e
example : tests check_ce036b029e1f_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十六条（节选）　市、县（市、区）卫生健康、人力资源社会保障、财政等主管部门应当加强院前医疗急救人才队伍建设，
加强工作力度核对
-/
def check_ce036b029e1f_26 : Rule := ⟨"市、县（市、区）卫生健康、人力资源社会保障、财政等主管部门", .strengthen, "加强", "院前医疗急救人才队伍建设"⟩
theorem rule_ce036b029e1f_26 (e : Evidence) :
    review check_ce036b029e1f_26 e = .met ↔ fulfilled check_ce036b029e1f_26 e :=
  met_iff check_ce036b029e1f_26 e
example : tests check_ce036b029e1f_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十一条（节选）　各级司法行政机关应当督促法律援助机构为符合援助条件的家庭暴力受害人提供法律援助。
督促职责核对
-/
def check_ca49136fdf95_11 : Rule := ⟨"各级司法行政机关", .procedure, "督促", "法律援助机构为符合援助条件的家庭暴力受害人提供法律援助"⟩
theorem rule_ca49136fdf95_11 (e : Evidence) :
    review check_ca49136fdf95_11 e = .met ↔ fulfilled check_ca49136fdf95_11 e :=
  met_iff check_ca49136fdf95_11 e
example : tests check_ca49136fdf95_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十八条（节选）　开发区内企业、事业单位及个人的知识产权受他人侵犯的，开发区管委会应当协助其维护合法权益。
协助职责核对
-/
def check_d8d1d272783e_18 : Rule := ⟨"开发区内企业、事业单位及个人的知识产权受他人侵犯的，开发区管委会", .assistance, "协助", "其维护合法权益"⟩
theorem rule_d8d1d272783e_18 (e : Evidence) :
    review check_d8d1d272783e_18 e = .met ↔ fulfilled check_d8d1d272783e_18 e :=
  met_iff check_d8d1d272783e_18 e
example : tests check_d8d1d272783e_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
