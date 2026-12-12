import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十条（节选）　执法检查组成员，从市人大常委会、有关专门委员会组成人员和常委会工作机构负责人中确定，可以邀请市人大代表、相关领域专业人士和市民代表参加。
可选委托、授权及邀请
-/
def check_f1fee392650e_10 : Rule := ⟨"执法检查组成员，从市人大常委会、有关专门委员会组成人员和常委会工作机构负责人中确定，", none, none, .entrust, "邀请", "市人大代表、相关领域专业人士和市民代表参加"⟩
theorem rule_f1fee392650e_10 (e : Evidence) (c : Claim) :
    review check_f1fee392650e_10 e c = .supported ↔ supported check_f1fee392650e_10 e c :=
  supported_iff check_f1fee392650e_10 e c
example : tests check_f1fee392650e_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十七条（节选）　执法检查报告由执法检查组组长向市人大常委会会议报告，组长可以委托副组长报告，
可选委托、授权及邀请
-/
def check_f1fee392650e_17 : Rule := ⟨"执法检查报告由执法检查组组长向市人大常委会会议报告，组长", none, none, .entrust, "委托", "副组长报告"⟩
theorem rule_f1fee392650e_17 (e : Evidence) (c : Claim) :
    review check_f1fee392650e_17 e c = .supported ↔ supported check_f1fee392650e_17 e c :=
  supported_iff check_f1fee392650e_17 e c
example : tests check_f1fee392650e_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第二十二条（节选）　对执法检查中发现的重大问题，或者行政执法、司法活动中存在的普遍性、倾向性问题，常委会组成人员可以依法提出询问或者质询案，
可选申请及提议
-/
def check_f1fee392650e_22 : Rule := ⟨"对执法检查中发现的重大问题，或者行政执法、司法活动中存在的普遍性、倾向性问题，常委会组成人员", none, some "依法", .request, "提出", "询问或者质询案"⟩
theorem rule_f1fee392650e_22 (e : Evidence) (c : Claim) :
    review check_f1fee392650e_22 e c = .supported ↔ supported check_f1fee392650e_22 e c :=
  supported_iff check_f1fee392650e_22 e c
example : tests check_f1fee392650e_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十六条（节选）　国家机关、群团组织、事业单位、国有企业等可以通过购买服务的方式委托律师事务所提供法律服务。
可选办理方式
-/
def check_ec88b77a0d40_16 : Rule := ⟨"国家机关、群团组织、事业单位、国有企业等", none, none, .method, "通过", "购买服务的方式委托律师事务所提供法律服务"⟩
theorem rule_ec88b77a0d40_16 (e : Evidence) (c : Claim) :
    review check_ec88b77a0d40_16 e c = .supported ↔ supported check_ec88b77a0d40_16 e c :=
  supported_iff check_ec88b77a0d40_16 e c
example : tests check_ec88b77a0d40_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第四十一条（节选）　对制止犬只伤人和实施其他紧急救助行为的单位和个人，有突出表现的，市和县（市、区）人民政府可以给予表扬、奖励。
可选办理方式
-/
def check_ee8c05b55d4d_41 : Rule := ⟨"对制止犬只伤人和实施其他紧急救助行为的单位和个人，有突出表现的，市和县（市、区）人民政府", none, none, .method, "给予", "表扬、奖励"⟩
theorem rule_ee8c05b55d4d_41 (e : Evidence) (c : Claim) :
    review check_ee8c05b55d4d_41 e c = .supported ↔ supported check_ee8c05b55d4d_41 e c :=
  supported_iff check_ee8c05b55d4d_41 e c
example : tests check_ee8c05b55d4d_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第六条（节选）　捐资、认养的树木，可以设置标志牌。
可选组织及规划
-/
def check_09c8087cfe6e_6 : Rule := ⟨"捐资、认养的树木，", none, none, .organization, "设置", "标志牌"⟩
theorem rule_09c8087cfe6e_6 (e : Evidence) (c : Claim) :
    review check_09c8087cfe6e_6 e c = .supported ↔ supported check_09c8087cfe6e_6 e c :=
  supported_iff check_09c8087cfe6e_6 e c
example : tests check_09c8087cfe6e_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第七条（节选）　对园林绿化工作做出突出成绩的单位和个人，各级人民政府可以给予表彰和奖励。
可选办理方式
-/
def check_09c8087cfe6e_7 : Rule := ⟨"对园林绿化工作做出突出成绩的单位和个人，各级人民政府", none, none, .method, "给予", "表彰和奖励"⟩
theorem rule_09c8087cfe6e_7 (e : Evidence) (c : Claim) :
    review check_09c8087cfe6e_7 e c = .supported ↔ supported check_09c8087cfe6e_7 e c :=
  supported_iff check_09c8087cfe6e_7 e c
example : tests check_09c8087cfe6e_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十九条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_13842227fe27_29 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_13842227fe27_29 (e : Evidence) (c : Claim) :
    review check_13842227fe27_29 e c = .supported ↔ supported check_13842227fe27_29 e c :=
  supported_iff check_13842227fe27_29 e c
example : tests check_13842227fe27_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_13842227fe27_33 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_13842227fe27_33 (e : Evidence) (c : Claim) :
    review check_13842227fe27_33 e c = .supported ↔ supported check_13842227fe27_33 e c :=
  supported_iff check_13842227fe27_33 e c
example : tests check_13842227fe27_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_13842227fe27_35 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_13842227fe27_35 (e : Evidence) (c : Claim) :
    review check_13842227fe27_35 e c = .supported ↔ supported check_13842227fe27_35 e c :=
  supported_iff check_13842227fe27_35 e c
example : tests check_13842227fe27_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十九条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_13842227fe27_39 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_13842227fe27_39 (e : Evidence) (c : Claim) :
    review check_13842227fe27_39 e c = .supported ↔ supported check_13842227fe27_39 e c :=
  supported_iff check_13842227fe27_39 e c
example : tests check_13842227fe27_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十一条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_13842227fe27_51 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_13842227fe27_51 (e : Evidence) (c : Claim) :
    review check_13842227fe27_51 e c = .supported ↔ supported check_13842227fe27_51 e c :=
  supported_iff check_13842227fe27_51 e c
example : tests check_13842227fe27_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十三条（节选）　对安全隐患严重、配套设施落后、土地利用低效，且无法通过改造提升方式满足更新需求的区域，可以实施拆除新建。
可选办理方式
-/
def check_8b551e7085db_23 : Rule := ⟨"对安全隐患严重、配套设施落后、土地利用低效，且无法通过改造提升方式满足更新需求的区域，", none, none, .method, "实施", "拆除新建"⟩
theorem rule_8b551e7085db_23 (e : Evidence) (c : Claim) :
    review check_8b551e7085db_23 e c = .supported ↔ supported check_8b551e7085db_23 e c :=
  supported_iff check_8b551e7085db_23 e c
example : tests check_8b551e7085db_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十五条（节选）　国土空间规划确定的城市轨道交通用地范围及空间内，城市轨道交通运营单位可以利用城市轨道交通设施设备进行综合开发，
可选办理方式
-/
def check_41d7b33bcc53_25 : Rule := ⟨"国土空间规划确定的城市轨道交通用地范围及空间内，城市轨道交通运营单位", none, none, .method, "利用", "城市轨道交通设施设备进行综合开发"⟩
theorem rule_41d7b33bcc53_25 (e : Evidence) (c : Claim) :
    review check_41d7b33bcc53_25 e c = .supported ↔ supported check_41d7b33bcc53_25 e c :=
  supported_iff check_41d7b33bcc53_25 e c
example : tests check_41d7b33bcc53_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第二十条（节选）　结婚、离婚、丧偶的妇女依照本市户籍管理规定可以自行选择落户地点。
可选办理方式
-/
def check_02a158a1f9fd_20 : Rule := ⟨"结婚、离婚、丧偶的妇女依照本市户籍管理规定", none, some "自行", .method, "选择", "落户地点"⟩
theorem rule_02a158a1f9fd_20 (e : Evidence) (c : Claim) :
    review check_02a158a1f9fd_20 e c = .supported ↔ supported check_02a158a1f9fd_20 e c :=
  supported_iff check_02a158a1f9fd_20 e c
example : tests check_02a158a1f9fd_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第十九条（节选）　志愿者组织可以根据服务对象的申请或者实际需要，提供相应的志愿服务。
可选办理方式
-/
def check_f8cb3d6c8e7b_19 : Rule := ⟨"志愿者组织", none, some "根据服务对象的申请或者实际需要", .method, "提供", "相应的志愿服务"⟩
theorem rule_f8cb3d6c8e7b_19 (e : Evidence) (c : Claim) :
    review check_f8cb3d6c8e7b_19 e c = .supported ↔ supported check_f8cb3d6c8e7b_19 e c :=
  supported_iff check_f8cb3d6c8e7b_19 e c
example : tests check_f8cb3d6c8e7b_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第七条（节选）　对在规划、开发、利用、节约、保护以及管理水资源和防治水害工作中做出突出成绩的单位或者个人，市和区（市）县人民政府可以给予表彰和奖励。
可选办理方式
-/
def check_a0564e1806c3_7 : Rule := ⟨"对在规划、开发、利用、节约、保护以及管理水资源和防治水害工作中做出突出成绩的单位或者个人，市和区（市）县人民政府", none, none, .method, "给予", "表彰和奖励"⟩
theorem rule_a0564e1806c3_7 (e : Evidence) (c : Claim) :
    review check_a0564e1806c3_7 e c = .supported ↔ supported check_a0564e1806c3_7 e c :=
  supported_iff check_a0564e1806c3_7 e c
example : tests check_a0564e1806c3_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十条（节选）　科学技术研究开发机构、高等院校可以依法开展科学技术成果使用权、处置权和收益权改革，
可选组织及规划
-/
def check_dc9e860d555c_30 : Rule := ⟨"科学技术研究开发机构、高等院校", none, some "依法", .organization, "开展", "科学技术成果使用权、处置权和收益权改革"⟩
theorem rule_dc9e860d555c_30 (e : Evidence) (c : Claim) :
    review check_dc9e860d555c_30 e c = .supported ↔ supported check_dc9e860d555c_30 e c :=
  supported_iff check_dc9e860d555c_30 e c
example : tests check_dc9e860d555c_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十二条（节选）　鼓励企业、高等院校、科研机构研究开发绿色建筑新技术、新工艺、新材料和新设备，相关研发费用可以按照国家规定享受税收优惠政策。
可选办理方式
-/
def check_f0914e60044f_42 : Rule := ⟨"鼓励企业、高等院校、科研机构研究开发绿色建筑新技术、新工艺、新材料和新设备，相关研发费用", none, some "按照国家规定", .method, "享受", "税收优惠政策"⟩
theorem rule_f0914e60044f_42 (e : Evidence) (c : Claim) :
    review check_f0914e60044f_42 e c = .supported ↔ supported check_f0914e60044f_42 e c :=
  supported_iff check_f0914e60044f_42 e c
example : tests check_f0914e60044f_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十四条（节选）　建立健全绿色建筑信用信息归集、评价、应用机制，按照有关规定，对获得表彰、奖励或者被评为示范项目的绿色建筑项目，可以给予建设、勘察、设计、施工、监理单位信用激励加分。
可选办理方式
-/
def check_f0914e60044f_44 : Rule := ⟨"建立健全绿色建筑信用信息归集、评价、应用机制，按照有关规定，对获得表彰、奖励或者被评为示范项目的绿色建筑项目，", none, none, .method, "给予", "建设、勘察、设计、施工、监理单位信用激励加分"⟩
theorem rule_f0914e60044f_44 (e : Evidence) (c : Claim) :
    review check_f0914e60044f_44 e c = .supported ↔ supported check_f0914e60044f_44 e c :=
  supported_iff check_f0914e60044f_44 e c
example : tests check_f0914e60044f_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
