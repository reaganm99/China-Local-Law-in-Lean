import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第二十一条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当督促承办单位做好代表议案涉及事项的办理工作。
督促职责核对
-/
def check_c2046ba81427_21 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .procedure, "督促", "承办单位做好代表议案涉及事项的办理工作"⟩
theorem rule_c2046ba81427_21 (e : Evidence) :
    review check_c2046ba81427_21 e = .met ↔ fulfilled check_c2046ba81427_21 e :=
  met_iff check_c2046ba81427_21 e
example : tests check_c2046ba81427_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第八条（节选）　有关部门和新闻媒体等应当加强营商环境法律、法规和政策措施的宣传，
加强工作力度核对
-/
def check_2def7840c361_8 : Rule := ⟨"有关部门和新闻媒体等", .strengthen, "加强", "营商环境法律、法规和政策措施的宣传"⟩
theorem rule_2def7840c361_8 (e : Evidence) :
    review check_2def7840c361_8 e = .met ↔ fulfilled check_2def7840c361_8 e :=
  met_iff check_2def7840c361_8 e
example : tests check_2def7840c361_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十七条（节选）　市、县（市、区）人民政府以及有关部门应当指导企业加强对职工的人文关怀，
指导职责核对
-/
def check_2def7840c361_47 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .assistance, "指导", "企业加强对职工的人文关怀"⟩
theorem rule_2def7840c361_47 (e : Evidence) :
    review check_2def7840c361_47 e = .met ↔ fulfilled check_2def7840c361_47 e :=
  met_iff check_2def7840c361_47 e
example : tests check_2def7840c361_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十一条（节选）　物业服务企业应当配合评估活动。
配合职责核对
-/
def check_2af68e9d832a_41 : Rule := ⟨"物业服务企业", .assistance, "配合", "评估活动"⟩
theorem rule_2af68e9d832a_41 (e : Evidence) :
    review check_2af68e9d832a_41 e = .met ↔ fulfilled check_2af68e9d832a_41 e :=
  met_iff check_2af68e9d832a_41 e
example : tests check_2af68e9d832a_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四条（节选）　市、县级人民政府应当推动文旅空间布局有机融入区域重大发展战略，
推动职责核对
-/
def check_b5ae21e98051_4 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "文旅空间布局有机融入区域重大发展战略"⟩
theorem rule_b5ae21e98051_4 (e : Evidence) :
    review check_b5ae21e98051_4 e = .met ↔ fulfilled check_b5ae21e98051_4 e :=
  met_iff check_b5ae21e98051_4 e
example : tests check_b5ae21e98051_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第七条（节选）　市、县级人民政府应当统筹建立国内外旅游宣传推广机制，
统筹职责核对
-/
def check_b5ae21e98051_7 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "建立国内外旅游宣传推广机制"⟩
theorem rule_b5ae21e98051_7 (e : Evidence) :
    review check_b5ae21e98051_7 e = .met ↔ fulfilled check_b5ae21e98051_7 e :=
  met_iff check_b5ae21e98051_7 e
example : tests check_b5ae21e98051_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十二条（节选）　市、县级人民政府应当推进文旅与农业、工业、商业、体育、交通、水利、林业、教育等领域有机融合，
推进职责核对
-/
def check_b5ae21e98051_22 : Rule := ⟨"市、县级人民政府", .promotion, "推进", "文旅与农业、工业、商业、体育、交通、水利、林业、教育等领域有机融合"⟩
theorem rule_b5ae21e98051_22 (e : Evidence) :
    review check_b5ae21e98051_22 e = .met ↔ fulfilled check_b5ae21e98051_22 e :=
  met_iff check_b5ae21e98051_22 e
example : tests check_b5ae21e98051_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十四条（节选）　市、县级人民政府及其工业和信息化、旅游等部门应当鼓励和支持南通纺织、船舶海工、新一代信息技术等领域的企业开发观光工厂、工业文化体验馆、工业研学科普中心等旅游项目。
鼓励支持职责核对
-/
def check_b5ae21e98051_24 : Rule := ⟨"市、县级人民政府及其工业和信息化、旅游等部门", .combined, "鼓励和支持", "南通纺织、船舶海工、新一代信息技术等领域的企业开发观光工厂、工业文化体验馆、工业研学科普中心等旅游项目"⟩
theorem rule_b5ae21e98051_24 (e : Evidence) :
    review check_b5ae21e98051_24 e = .met ↔ fulfilled check_b5ae21e98051_24 e :=
  met_iff check_b5ae21e98051_24 e
example : tests check_b5ae21e98051_24 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十七条（节选）　市、县级人民政府及其旅游等部门应当鼓励和支持文博场馆增强旅游服务功能，
鼓励支持职责核对
-/
def check_b5ae21e98051_27 : Rule := ⟨"市、县级人民政府及其旅游等部门", .combined, "鼓励和支持", "文博场馆增强旅游服务功能"⟩
theorem rule_b5ae21e98051_27 (e : Evidence) :
    review check_b5ae21e98051_27 e = .met ↔ fulfilled check_b5ae21e98051_27 e :=
  met_iff check_b5ae21e98051_27 e
example : tests check_b5ae21e98051_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十八条（节选）　市、县级人民政府及其旅游、商务等部门应当鼓励旅游经营者开发家庭互动、休闲体验等亲子旅游产品，
鼓励职责核对
-/
def check_b5ae21e98051_28 : Rule := ⟨"市、县级人民政府及其旅游、商务等部门", .promotion, "鼓励", "旅游经营者开发家庭互动、休闲体验等亲子旅游产品"⟩
theorem rule_b5ae21e98051_28 (e : Evidence) :
    review check_b5ae21e98051_28 e = .met ↔ fulfilled check_b5ae21e98051_28 e :=
  met_iff check_b5ae21e98051_28 e
example : tests check_b5ae21e98051_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十条（节选）　市、县级人民政府应当鼓励和支持旅游经营者利用江海、森林、温泉和中医药等资源，
鼓励支持职责核对
-/
def check_b5ae21e98051_30 : Rule := ⟨"市、县级人民政府", .combined, "鼓励和支持", "旅游经营者利用江海、森林、温泉和中医药等资源"⟩
theorem rule_b5ae21e98051_30 (e : Evidence) :
    review check_b5ae21e98051_30 e = .met ↔ fulfilled check_b5ae21e98051_30 e :=
  met_iff check_b5ae21e98051_30 e
example : tests check_b5ae21e98051_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十一条（节选）　市、县级人民政府应当鼓励和支持有条件的地区推动航空飞行营地建设，
鼓励支持职责核对
-/
def check_b5ae21e98051_31 : Rule := ⟨"市、县级人民政府", .combined, "鼓励和支持", "有条件的地区推动航空飞行营地建设"⟩
theorem rule_b5ae21e98051_31 (e : Evidence) :
    review check_b5ae21e98051_31 e = .met ↔ fulfilled check_b5ae21e98051_31 e :=
  met_iff check_b5ae21e98051_31 e
example : tests check_b5ae21e98051_31 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十三条（节选）　商务、旅游等部门以及行业组织应当鼓励和支持餐饮商家传承名品制作技艺，
鼓励支持职责核对
-/
def check_b5ae21e98051_33 : Rule := ⟨"商务、旅游等部门以及行业组织", .combined, "鼓励和支持", "餐饮商家传承名品制作技艺"⟩
theorem rule_b5ae21e98051_33 (e : Evidence) :
    review check_b5ae21e98051_33 e = .met ↔ fulfilled check_b5ae21e98051_33 e :=
  met_iff check_b5ae21e98051_33 e
example : tests check_b5ae21e98051_33 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十七条（节选）　市、县级人民政府应当推动县域之间旅游资源的整合、共享，
推动职责核对
-/
def check_b5ae21e98051_37 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "县域之间旅游资源的整合、共享"⟩
theorem rule_b5ae21e98051_37 (e : Evidence) :
    review check_b5ae21e98051_37 e = .met ↔ fulfilled check_b5ae21e98051_37 e :=
  met_iff check_b5ae21e98051_37 e
example : tests check_b5ae21e98051_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十四条（节选）　民政部门应当推进老年人家庭适老化改造工作。
推进职责核对
-/
def check_0b0128ef2a8e_14 : Rule := ⟨"民政部门", .promotion, "推进", "老年人家庭适老化改造工作"⟩
theorem rule_0b0128ef2a8e_14 (e : Evidence) :
    review check_0b0128ef2a8e_14 e = .met ↔ fulfilled check_0b0128ef2a8e_14 e :=
  met_iff check_0b0128ef2a8e_14 e
example : tests check_0b0128ef2a8e_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十二条（节选）　市、县级人民政府应当推动老年教育融入居家社区养老服务，
推动职责核对
-/
def check_0b0128ef2a8e_42 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "老年教育融入居家社区养老服务"⟩
theorem rule_0b0128ef2a8e_42 (e : Evidence) :
    review check_0b0128ef2a8e_42 e = .met ↔ fulfilled check_0b0128ef2a8e_42 e :=
  met_iff check_0b0128ef2a8e_42 e
example : tests check_0b0128ef2a8e_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十三条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_87603b381bc0_23 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_87603b381bc0_23 (e : Evidence) :
    review check_87603b381bc0_23 e = .met ↔ fulfilled check_87603b381bc0_23 e :=
  met_iff check_87603b381bc0_23 e
example : tests check_87603b381bc0_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_87603b381bc0_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_87603b381bc0_24 (e : Evidence) :
    review check_87603b381bc0_24 e = .met ↔ fulfilled check_87603b381bc0_24 e :=
  met_iff check_87603b381bc0_24 e
example : tests check_87603b381bc0_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_87603b381bc0_35 : Rule := ⟨"常务委员会会议审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_87603b381bc0_35 (e : Evidence) :
    review check_87603b381bc0_35 e = .met ↔ fulfilled check_87603b381bc0_35 e :=
  met_iff check_87603b381bc0_35 e
example : tests check_87603b381bc0_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十九条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_87603b381bc0_39 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_87603b381bc0_39 (e : Evidence) :
    review check_87603b381bc0_39 e = .met ↔ fulfilled check_87603b381bc0_39 e :=
  met_iff check_87603b381bc0_39 e
example : tests check_87603b381bc0_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第六条（节选）　市、县级人民政府应当推动建筑垃圾综合利用产品应用。
推动职责核对
-/
def check_3024b1473153_6 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "建筑垃圾综合利用产品应用"⟩
theorem rule_3024b1473153_6 (e : Evidence) :
    review check_3024b1473153_6 e = .met ↔ fulfilled check_3024b1473153_6 e :=
  met_iff check_3024b1473153_6 e
example : tests check_3024b1473153_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十八条（节选）　县（市、区）、镇人民政府（街道办事处）应当加强对小型农田水利工程的管理和保护，
加强工作力度核对
-/
def check_39f3af7ad3ce_28 : Rule := ⟨"县（市、区）、镇人民政府（街道办事处）", .strengthen, "加强", "对小型农田水利工程的管理和保护"⟩
theorem rule_39f3af7ad3ce_28 (e : Evidence) :
    review check_39f3af7ad3ce_28 e = .met ↔ fulfilled check_39f3af7ad3ce_28 e :=
  met_iff check_39f3af7ad3ce_28 e
example : tests check_39f3af7ad3ce_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第九条（节选）　市、县级人民政府应当推动建立以企业为主体、市场为导向、产学研服相结合的知识产权高质量创造和运用机制。
推动职责核对
-/
def check_6d630212b1b1_9 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "建立以企业为主体、市场为导向、产学研服相结合的知识产权高质量创造和运用机制"⟩
theorem rule_6d630212b1b1_9 (e : Evidence) :
    review check_6d630212b1b1_9 e = .met ↔ fulfilled check_6d630212b1b1_9 e :=
  met_iff check_6d630212b1b1_9 e
example : tests check_6d630212b1b1_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十条（节选）　市场监督管理（知识产权）等部门应当支持企业、高等学校、科研院所等加强自主创新，
支持职责核对
-/
def check_6d630212b1b1_10 : Rule := ⟨"市场监督管理（知识产权）等部门", .assistance, "支持", "企业、高等学校、科研院所等加强自主创新"⟩
theorem rule_6d630212b1b1_10 (e : Evidence) :
    review check_6d630212b1b1_10 e = .met ↔ fulfilled check_6d630212b1b1_10 e :=
  met_iff check_6d630212b1b1_10 e
example : tests check_6d630212b1b1_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十二条（节选）　市、县级人民政府及其有关部门应当促进知识产权服务与产业融合发展；
促进职责核对
-/
def check_6d630212b1b1_42 : Rule := ⟨"市、县级人民政府及其有关部门", .promotion, "促进", "知识产权服务与产业融合发展"⟩
theorem rule_6d630212b1b1_42 (e : Evidence) :
    review check_6d630212b1b1_42 e = .met ↔ fulfilled check_6d630212b1b1_42 e :=
  met_iff check_6d630212b1b1_42 e
example : tests check_6d630212b1b1_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十七条（节选）　市、县（市、区）人民政府应当支持新技术、新产品、新服务、新模式等科技创新所需的应用场景建设，
支持职责核对
-/
def check_84f95c50e780_17 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "新技术、新产品、新服务、新模式等科技创新所需的应用场景建设"⟩
theorem rule_84f95c50e780_17 (e : Evidence) :
    review check_84f95c50e780_17 e = .met ↔ fulfilled check_84f95c50e780_17 e :=
  met_iff check_84f95c50e780_17 e
example : tests check_84f95c50e780_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十条（节选）　市、县（市、区）人民政府应当推动以创新链为主线构建企业全生命周期金融产品链与融资服务链，
推动职责核对
-/
def check_84f95c50e780_40 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "以创新链为主线构建企业全生命周期金融产品链与融资服务链"⟩
theorem rule_84f95c50e780_40 (e : Evidence) :
    review check_84f95c50e780_40 e = .met ↔ fulfilled check_84f95c50e780_40 e :=
  met_iff check_84f95c50e780_40 e
example : tests check_84f95c50e780_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十九条（节选）　市、县级人民政府及其有关部门应当强化其他交通出行方式与轨道交通的衔接。
加强工作力度核对
-/
def check_512384e65fdf_29 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "强化", "其他交通出行方式与轨道交通的衔接"⟩
theorem rule_512384e65fdf_29 (e : Evidence) :
    review check_512384e65fdf_29 e = .met ↔ fulfilled check_512384e65fdf_29 e :=
  met_iff check_512384e65fdf_29 e
example : tests check_512384e65fdf_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
