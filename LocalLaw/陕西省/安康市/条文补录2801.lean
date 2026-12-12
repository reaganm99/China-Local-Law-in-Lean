import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第六条（节选）　特色餐饮街区、商业综合体等餐饮聚集区域的运营管理者应当配合有关部门开展反餐饮浪费工作，
配合职责核对
-/
def check_c455d5cc0af8_6 : Rule := ⟨"特色餐饮街区、商业综合体等餐饮聚集区域的运营管理者", .assistance, "配合", "有关部门开展反餐饮浪费工作"⟩
theorem rule_c455d5cc0af8_6 (e : Evidence) :
    review check_c455d5cc0af8_6 e = .met ↔ fulfilled check_c455d5cc0af8_6 e :=
  met_iff check_c455d5cc0af8_6 e
example : tests check_c455d5cc0af8_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十三条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_3ecba978946f_13 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_3ecba978946f_13 (e : Evidence) :
    review check_3ecba978946f_13 e = .met ↔ fulfilled check_3ecba978946f_13 e :=
  met_iff check_3ecba978946f_13 e
example : tests check_3ecba978946f_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3ecba978946f_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3ecba978946f_15 (e : Evidence) :
    review check_3ecba978946f_15 e = .met ↔ fulfilled check_3ecba978946f_15 e :=
  met_iff check_3ecba978946f_15 e
example : tests check_3ecba978946f_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3ecba978946f_27 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3ecba978946f_27 (e : Evidence) :
    review check_3ecba978946f_27 e = .met ↔ fulfilled check_3ecba978946f_27 e :=
  met_iff check_3ecba978946f_27 e
example : tests check_3ecba978946f_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当推进医疗卫生服务与居家养老服务结合，
推进职责核对
-/
def check_7b9186209e1a_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推进", "医疗卫生服务与居家养老服务结合"⟩
theorem rule_7b9186209e1a_22 (e : Evidence) :
    review check_7b9186209e1a_22 e = .met ↔ fulfilled check_7b9186209e1a_22 e :=
  met_iff check_7b9186209e1a_22 e
example : tests check_7b9186209e1a_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十二条（节选）　农业农村、林业、水利等行政主管部门应当加大村（社区）人居环境治理力度，
加强工作力度核对
-/
def check_a08ed858e78d_32 : Rule := ⟨"农业农村、林业、水利等行政主管部门", .strengthen, "加大", "村（社区）人居环境治理力度"⟩
theorem rule_a08ed858e78d_32 (e : Evidence) :
    review check_a08ed858e78d_32 e = .met ↔ fulfilled check_a08ed858e78d_32 e :=
  met_iff check_a08ed858e78d_32 e
example : tests check_a08ed858e78d_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十三条（节选）　汉江流域旅游景区、景点和乡村旅游经营集中的地方应当加强公共卫生管理，
加强工作力度核对
-/
def check_cd8b0bce80e4_33 : Rule := ⟨"汉江流域旅游景区、景点和乡村旅游经营集中的地方", .strengthen, "加强", "公共卫生管理"⟩
theorem rule_cd8b0bce80e4_33 (e : Evidence) :
    review check_cd8b0bce80e4_33 e = .met ↔ fulfilled check_cd8b0bce80e4_33 e :=
  met_iff check_cd8b0bce80e4_33 e
example : tests check_cd8b0bce80e4_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十九条（节选）　汉阴县人民政府有关部门、凤堰梯田管理机构应当鼓励和支持社会组织、个人开发文化、旅游产品，
鼓励支持职责核对
-/
def check_f31e7a2909a0_29 : Rule := ⟨"汉阴县人民政府有关部门、凤堰梯田管理机构", .combined, "鼓励和支持", "社会组织、个人开发文化、旅游产品"⟩
theorem rule_f31e7a2909a0_29 (e : Evidence) :
    review check_f31e7a2909a0_29 e = .met ↔ fulfilled check_f31e7a2909a0_29 e :=
  met_iff check_f31e7a2909a0_29 e
example : tests check_f31e7a2909a0_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十四条（节选）　镇人民政府、街道办事处应当组织做好辖区内河湖岸线及周边区域垃圾、废弃物的清理、收集和处置，
组织职责核对
-/
def check_37668a2b39dc_34 : Rule := ⟨"镇人民政府、街道办事处", .coordination, "组织", "做好辖区内河湖岸线及周边区域垃圾、废弃物的清理、收集和处置"⟩
theorem rule_37668a2b39dc_34 (e : Evidence) :
    review check_37668a2b39dc_34 e = .met ↔ fulfilled check_37668a2b39dc_34 e :=
  met_iff check_37668a2b39dc_34 e
example : tests check_37668a2b39dc_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十四条（节选）　建设单位在选聘前期物业服务人过程中应当听取当地物业服务行业协会的意见和建议。
听取职责核对
-/
def check_653562bb8a03_14 : Rule := ⟨"建设单位在选聘前期物业服务人过程中", .procedure, "听取", "当地物业服务行业协会的意见和建议"⟩
theorem rule_653562bb8a03_14 (e : Evidence) :
    review check_653562bb8a03_14 e = .met ↔ fulfilled check_653562bb8a03_14 e :=
  met_iff check_653562bb8a03_14 e
example : tests check_653562bb8a03_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十八条（节选）　建设单位以及物业服务人应当协助业主大会筹备组工作，
协助职责核对
-/
def check_653562bb8a03_28 : Rule := ⟨"建设单位以及物业服务人", .assistance, "协助", "业主大会筹备组工作"⟩
theorem rule_653562bb8a03_28 (e : Evidence) :
    review check_653562bb8a03_28 e = .met ↔ fulfilled check_653562bb8a03_28 e :=
  met_iff check_653562bb8a03_28 e
example : tests check_653562bb8a03_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十七条（节选）　市、县（市、区）、镇人民政府应当推进农村环境综合整治，
推进职责核对
-/
def check_5d7e0c0b3893_27 : Rule := ⟨"市、县（市、区）、镇人民政府", .promotion, "推进", "农村环境综合整治"⟩
theorem rule_5d7e0c0b3893_27 (e : Evidence) :
    review check_5d7e0c0b3893_27 e = .met ↔ fulfilled check_5d7e0c0b3893_27 e :=
  met_iff check_5d7e0c0b3893_27 e
example : tests check_5d7e0c0b3893_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当推动消费模式绿色转型，
推动职责核对
-/
def check_5d7e0c0b3893_46 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "消费模式绿色转型"⟩
theorem rule_5d7e0c0b3893_46 (e : Evidence) :
    review check_5d7e0c0b3893_46 e = .met ↔ fulfilled check_5d7e0c0b3893_46 e :=
  met_iff check_5d7e0c0b3893_46 e
example : tests check_5d7e0c0b3893_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十五条（节选）　市、县（市、区）人民政府应当支持依托特色优势生态资源，
支持职责核对
-/
def check_4bfbf97d6eb8_15 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "依托特色优势生态资源"⟩
theorem rule_4bfbf97d6eb8_15 (e : Evidence) :
    review check_4bfbf97d6eb8_15 e = .met ↔ fulfilled check_4bfbf97d6eb8_15 e :=
  met_iff check_4bfbf97d6eb8_15 e
example : tests check_4bfbf97d6eb8_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当鼓励依托生态旅游资源优势，
鼓励职责核对
-/
def check_4bfbf97d6eb8_18 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "依托生态旅游资源优势"⟩
theorem rule_4bfbf97d6eb8_18 (e : Evidence) :
    review check_4bfbf97d6eb8_18 e = .met ↔ fulfilled check_4bfbf97d6eb8_18 e :=
  met_iff check_4bfbf97d6eb8_18 e
example : tests check_4bfbf97d6eb8_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当支持研发具有地域特色的汉江石、毛绒玩具、安康丝绸等文化创意产品，
支持职责核对
-/
def check_4bfbf97d6eb8_26 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "研发具有地域特色的汉江石、毛绒玩具、安康丝绸等文化创意产品"⟩
theorem rule_4bfbf97d6eb8_26 (e : Evidence) :
    review check_4bfbf97d6eb8_26 e = .met ↔ fulfilled check_4bfbf97d6eb8_26 e :=
  met_iff check_4bfbf97d6eb8_26 e
example : tests check_4bfbf97d6eb8_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当统筹建设连接景区、旅游区、旅游村镇的道路、停车场等旅游基础设施和公共服务设施。
统筹职责核对
-/
def check_4bfbf97d6eb8_29 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "建设连接景区、旅游区、旅游村镇的道路、停车场等旅游基础设施和公共服务设施"⟩
theorem rule_4bfbf97d6eb8_29 (e : Evidence) :
    review check_4bfbf97d6eb8_29 e = .met ↔ fulfilled check_4bfbf97d6eb8_29 e :=
  met_iff check_4bfbf97d6eb8_29 e
example : tests check_4bfbf97d6eb8_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十六条（节选）　市、县（市、区）文物行政主管部门应当会同党史、退役军人事务、地方志等部门或工作机构编制红色文化遗存保护利用专项规划，
会同职责核对
-/
def check_279066df337a_16 : Rule := ⟨"市、县（市、区）文物行政主管部门", .coordination, "会同", "党史、退役军人事务、地方志等部门或工作机构编制红色文化遗存保护利用专项规划"⟩
theorem rule_279066df337a_16 (e : Evidence) :
    review check_279066df337a_16 e = .met ↔ fulfilled check_279066df337a_16 e :=
  met_iff check_279066df337a_16 e
example : tests check_279066df337a_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其相关部门应当推动红色旅游与文化旅游、乡村旅游、生态旅游等融合发展，
推动职责核对
-/
def check_279066df337a_31 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .promotion, "推动", "红色旅游与文化旅游、乡村旅游、生态旅游等融合发展"⟩
theorem rule_279066df337a_31 (e : Evidence) :
    review check_279066df337a_31 e = .met ↔ fulfilled check_279066df337a_31 e :=
  met_iff check_279066df337a_31 e
example : tests check_279066df337a_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第二十一条（节选）　人大街道工委应当加强对街道居民议事会成员的培训和指导，
加强工作力度核对
-/
def check_f027bfb22b4c_21 : Rule := ⟨"人大街道工委", .strengthen, "加强", "对街道居民议事会成员的培训和指导"⟩
theorem rule_f027bfb22b4c_21 (e : Evidence) :
    review check_f027bfb22b4c_21 e = .met ↔ fulfilled check_f027bfb22b4c_21 e :=
  met_iff check_f027bfb22b4c_21 e
example : tests check_f027bfb22b4c_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十七条（节选）　市、县（市、区）财政、审计、文化等部门应当加强对陕南民歌保护传承发展专项资金的监督管理，
加强工作力度核对
-/
def check_335dc8225a58_17 : Rule := ⟨"市、县（市、区）财政、审计、文化等部门", .strengthen, "加强", "对陕南民歌保护传承发展专项资金的监督管理"⟩
theorem rule_335dc8225a58_17 (e : Evidence) :
    review check_335dc8225a58_17 e = .met ↔ fulfilled check_335dc8225a58_17 e :=
  met_iff check_335dc8225a58_17 e
example : tests check_335dc8225a58_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
