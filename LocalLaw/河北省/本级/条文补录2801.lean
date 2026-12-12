import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十五条（节选）　自贸试验区应当推动综合行政执法体系建设，
推动职责核对
-/
def check_655c23a0381a_45 : Rule := ⟨"自贸试验区", .promotion, "推动", "综合行政执法体系建设"⟩
theorem rule_655c23a0381a_45 (e : Evidence) :
    review check_655c23a0381a_45 e = .met ↔ fulfilled check_655c23a0381a_45 e :=
  met_iff check_655c23a0381a_45 e
example : tests check_655c23a0381a_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十八条（节选）　自贸试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_655c23a0381a_48 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_655c23a0381a_48 (e : Evidence) :
    review check_655c23a0381a_48 e = .met ↔ fulfilled check_655c23a0381a_48 e :=
  met_iff check_655c23a0381a_48 e
example : tests check_655c23a0381a_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十五条（节选）　自贸试验区应当加强社会信用体系建设，
加强工作力度核对
-/
def check_655c23a0381a_55 : Rule := ⟨"自贸试验区", .strengthen, "加强", "社会信用体系建设"⟩
theorem rule_655c23a0381a_55 (e : Evidence) :
    review check_655c23a0381a_55 e = .met ↔ fulfilled check_655c23a0381a_55 e :=
  met_iff check_655c23a0381a_55 e
example : tests check_655c23a0381a_55 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十六条（节选）　自贸试验区应当加强对内对外宣传，
加强工作力度核对
-/
def check_655c23a0381a_56 : Rule := ⟨"自贸试验区", .strengthen, "加强", "对内对外宣传"⟩
theorem rule_655c23a0381a_56 (e : Evidence) :
    review check_655c23a0381a_56 e = .met ↔ fulfilled check_655c23a0381a_56 e :=
  met_iff check_655c23a0381a_56 e
example : tests check_655c23a0381a_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十四条（节选）　报刊、广播、电视、互联网等新闻媒体应当加强塞罕坝森林草原防火宣传和舆论监督。
加强工作力度核对
-/
def check_53829ec33b70_34 : Rule := ⟨"报刊、广播、电视、互联网等新闻媒体", .strengthen, "加强", "塞罕坝森林草原防火宣传和舆论监督"⟩
theorem rule_53829ec33b70_34 (e : Evidence) :
    review check_53829ec33b70_34 e = .met ↔ fulfilled check_53829ec33b70_34 e :=
  met_iff check_53829ec33b70_34 e
example : tests check_53829ec33b70_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十二条（节选）　在塞罕坝机械林场以及周边区域内，供电、用电单位和个人应当加强供电、用电安全管理，
加强工作力度核对
-/
def check_53829ec33b70_42 : Rule := ⟨"在塞罕坝机械林场以及周边区域内，供电、用电单位和个人", .strengthen, "加强", "供电、用电安全管理"⟩
theorem rule_53829ec33b70_42 (e : Evidence) :
    review check_53829ec33b70_42 e = .met ↔ fulfilled check_53829ec33b70_42 e :=
  met_iff check_53829ec33b70_42 e
example : tests check_53829ec33b70_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第三十六条（节选）　各级人民政府有关部门应当推进实施村内道路硬化工程，
推进职责核对
-/
def check_7b6cd4d00a7e_36 : Rule := ⟨"各级人民政府有关部门", .promotion, "推进", "实施村内道路硬化工程"⟩
theorem rule_7b6cd4d00a7e_36 (e : Evidence) :
    review check_7b6cd4d00a7e_36 e = .met ↔ fulfilled check_7b6cd4d00a7e_36 e :=
  met_iff check_7b6cd4d00a7e_36 e
example : tests check_7b6cd4d00a7e_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十一条（节选）　省人大专门委员会负责重点督办建议、批评和意见的督促办理，应当加强统筹协调，
加强工作力度核对
-/
def check_4a7ff8c618e2_31 : Rule := ⟨"省人大专门委员会负责重点督办建议、批评和意见的督促办理，", .strengthen, "加强", "统筹协调"⟩
theorem rule_4a7ff8c618e2_31 (e : Evidence) :
    review check_4a7ff8c618e2_31 e = .met ↔ fulfilled check_4a7ff8c618e2_31 e :=
  met_iff check_4a7ff8c618e2_31 e
example : tests check_4a7ff8c618e2_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第六条（节选）　省人大常委会法制工作机构和省政府法制工作机构，省人大专门委员会、省人大常委会工作机构和省政府法规起草部门应当加强对立法项目的组织协调，
加强工作力度核对
-/
def check_1d20e7b2c661_6 : Rule := ⟨"省人大常委会法制工作机构和省政府法制工作机构，省人大专门委员会、省人大常委会工作机构和省政府法规起草部门", .strengthen, "加强", "对立法项目的组织协调"⟩
theorem rule_1d20e7b2c661_6 (e : Evidence) :
    review check_1d20e7b2c661_6 e = .met ↔ fulfilled check_1d20e7b2c661_6 e :=
  met_iff check_1d20e7b2c661_6 e
example : tests check_1d20e7b2c661_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十七条（节选）　省人大有关专门委员会和省人大常委会有关工作机构召开立法座谈会，应当邀请人大代表和基层群众参加。
邀请职责核对
-/
def check_1d20e7b2c661_17 : Rule := ⟨"省人大有关专门委员会和省人大常委会有关工作机构召开立法座谈会，", .procedure, "邀请", "人大代表和基层群众参加"⟩
theorem rule_1d20e7b2c661_17 (e : Evidence) :
    review check_1d20e7b2c661_17 e = .met ↔ fulfilled check_1d20e7b2c661_17 e :=
  met_iff check_1d20e7b2c661_17 e
example : tests check_1d20e7b2c661_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十九条（节选）　对立法中涉及的综合性、基础性、专业性问题，应当组织立法论证，
组织职责核对
-/
def check_1d20e7b2c661_19 : Rule := ⟨"对立法中涉及的综合性、基础性、专业性问题，", .coordination, "组织", "立法论证"⟩
theorem rule_1d20e7b2c661_19 (e : Evidence) :
    review check_1d20e7b2c661_19 e = .met ↔ fulfilled check_1d20e7b2c661_19 e :=
  met_iff check_1d20e7b2c661_19 e
example : tests check_1d20e7b2c661_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十五条（节选）　省人民代表大会常务委员会讨论、决定重大事项，应当加强合法性审查，
加强工作力度核对
-/
def check_f9c78d68042c_15 : Rule := ⟨"省人民代表大会常务委员会讨论、决定重大事项，", .strengthen, "加强", "合法性审查"⟩
theorem rule_f9c78d68042c_15 (e : Evidence) :
    review check_f9c78d68042c_15 e = .met ↔ fulfilled check_f9c78d68042c_15 e :=
  met_iff check_f9c78d68042c_15 e
example : tests check_f9c78d68042c_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加，
邀请职责核对
-/
def check_e331197abdc3_40 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "省人民代表大会代表参加"⟩
theorem rule_e331197abdc3_40 (e : Evidence) :
    review check_e331197abdc3_40 e = .met ↔ fulfilled check_e331197abdc3_40 e :=
  met_iff check_e331197abdc3_40 e
example : tests check_e331197abdc3_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第二十八条（节选）　职工代表应当听取收集职工的意见建议，
听取职责核对
-/
def check_0137303619b7_28 : Rule := ⟨"职工代表", .procedure, "听取", "收集职工的意见建议"⟩
theorem rule_0137303619b7_28 (e : Evidence) :
    review check_0137303619b7_28 e = .met ↔ fulfilled check_0137303619b7_28 e :=
  met_iff check_0137303619b7_28 e
example : tests check_0137303619b7_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十八条（节选）　职工代表大会闭会期间，企业工会应当组织职工代表对职工代表大会决议、决定执行和提案落实情况进行检查和监督，
组织职责核对
-/
def check_0137303619b7_38 : Rule := ⟨"职工代表大会闭会期间，企业工会", .coordination, "组织", "职工代表对职工代表大会决议、决定执行和提案落实情况进行检查和监督"⟩
theorem rule_0137303619b7_38 (e : Evidence) :
    review check_0137303619b7_38 e = .met ↔ fulfilled check_0137303619b7_38 e :=
  met_iff check_0137303619b7_38 e
example : tests check_0137303619b7_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十六条（节选）　县级以上人民政府有关部门、群团组织、新闻媒体等应当加强对企业职工职业技能竞赛的宣传，
加强工作力度核对
-/
def check_a2bb8f6914d8_16 : Rule := ⟨"县级以上人民政府有关部门、群团组织、新闻媒体等", .strengthen, "加强", "对企业职工职业技能竞赛的宣传"⟩
theorem rule_a2bb8f6914d8_16 (e : Evidence) :
    review check_a2bb8f6914d8_16 e = .met ↔ fulfilled check_a2bb8f6914d8_16 e :=
  met_iff check_a2bb8f6914d8_16 e
example : tests check_a2bb8f6914d8_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第四十六条（节选）　报纸、广播、电视、网络等媒体应当加强对科学、文明、健康的全民健身项目和方法的宣传，
加强工作力度核对
-/
def check_0ddd2fef7141_46 : Rule := ⟨"报纸、广播、电视、网络等媒体", .strengthen, "加强", "对科学、文明、健康的全民健身项目和方法的宣传"⟩
theorem rule_0ddd2fef7141_46 (e : Evidence) :
    review check_0ddd2fef7141_46 e = .met ↔ fulfilled check_0ddd2fef7141_46 e :=
  met_iff check_0ddd2fef7141_46 e
example : tests check_0ddd2fef7141_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强老年人权益保障法律、法规和养老服务政策公益宣传，
加强工作力度核对
-/
def check_12d8829bab6e_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "老年人权益保障法律、法规和养老服务政策公益宣传"⟩
theorem rule_12d8829bab6e_9 (e : Evidence) :
    review check_12d8829bab6e_9 e = .met ↔ fulfilled check_12d8829bab6e_9 e :=
  met_iff check_12d8829bab6e_9 e
example : tests check_12d8829bab6e_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第七条（节选）　受水区各级人民政府及其有关部门、新闻媒体应当加强配套工程安全宣传教育，
加强工作力度核对
-/
def check_2d3df403292f_7 : Rule := ⟨"受水区各级人民政府及其有关部门、新闻媒体", .strengthen, "加强", "配套工程安全宣传教育"⟩
theorem rule_2d3df403292f_7 (e : Evidence) :
    review check_2d3df403292f_7 e = .met ↔ fulfilled check_2d3df403292f_7 e :=
  met_iff check_2d3df403292f_7 e
example : tests check_2d3df403292f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第四十一条（节选）　设区的市、县（市）人民政府及其有关部门应当鼓励具备条件的钢铁、水泥、电力等行业的企业协同处理垃圾、污泥等废弃物，
鼓励职责核对
-/
def check_7403c2f65118_41 : Rule := ⟨"设区的市、县（市）人民政府及其有关部门", .promotion, "鼓励", "具备条件的钢铁、水泥、电力等行业的企业协同处理垃圾、污泥等废弃物"⟩
theorem rule_7403c2f65118_41 (e : Evidence) :
    review check_7403c2f65118_41 e = .met ↔ fulfilled check_7403c2f65118_41 e :=
  met_iff check_7403c2f65118_41 e
example : tests check_7403c2f65118_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十七条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_947ea75fd192_27 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_947ea75fd192_27 (e : Evidence) :
    review check_947ea75fd192_27 e = .met ↔ fulfilled check_947ea75fd192_27 e :=
  met_iff check_947ea75fd192_27 e
example : tests check_947ea75fd192_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十三条（节选）　县级以上人民代表大会常务委员会会议审议撤销规范性文件的议案时，制定机关应当派人到会听取意见，
派员职责核对
-/
def check_947ea75fd192_33 : Rule := ⟨"县级以上人民代表大会常务委员会会议审议撤销规范性文件的议案时，制定机关", .delegation, "派人", "到会听取意见"⟩
theorem rule_947ea75fd192_33 (e : Evidence) :
    review check_947ea75fd192_33 e = .met ↔ fulfilled check_947ea75fd192_33 e :=
  met_iff check_947ea75fd192_33 e
example : tests check_947ea75fd192_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第五条（节选）　哲学社会科学机构之间应当加强交流合作、资源共享，
加强工作力度核对
-/
def check_c6ceb3512dff_5 : Rule := ⟨"哲学社会科学机构之间", .strengthen, "加强", "交流合作、资源共享"⟩
theorem rule_c6ceb3512dff_5 (e : Evidence) :
    review check_c6ceb3512dff_5 e = .met ↔ fulfilled check_c6ceb3512dff_5 e :=
  met_iff check_c6ceb3512dff_5 e
example : tests check_c6ceb3512dff_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第八条（节选）　对省人民代表大会及其常务委员会在计划审查监督中作出的决议、决定和提出的审议意见等，常务委员会应当加强跟踪监督，
加强工作力度核对
-/
def check_d0deee9a156b_8 : Rule := ⟨"对省人民代表大会及其常务委员会在计划审查监督中作出的决议、决定和提出的审议意见等，常务委员会", .strengthen, "加强", "跟踪监督"⟩
theorem rule_d0deee9a156b_8 (e : Evidence) :
    review check_d0deee9a156b_8 e = .met ↔ fulfilled check_d0deee9a156b_8 e :=
  met_iff check_d0deee9a156b_8 e
example : tests check_d0deee9a156b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第九条（节选）　各级人民政府及其有关部门、村（居）民委员会、新闻媒体、学校等，应当加强土壤污染防治宣传和教育，
加强工作力度核对
-/
def check_81c1a6dd6b79_9 : Rule := ⟨"各级人民政府及其有关部门、村（居）民委员会、新闻媒体、学校等，", .strengthen, "加强", "土壤污染防治宣传和教育"⟩
theorem rule_81c1a6dd6b79_9 (e : Evidence) :
    review check_81c1a6dd6b79_9 e = .met ↔ fulfilled check_81c1a6dd6b79_9 e :=
  met_iff check_81c1a6dd6b79_9 e
example : tests check_81c1a6dd6b79_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第十条（节选）　县级以上人民政府及其有关部门编制国民经济和社会发展规划、国土空间规划和开发区、工业园区规划以及重大建设项目布局，应当组织开展规划水资源论证，
组织开展职责核对
-/
def check_128de23a49b2_10 : Rule := ⟨"县级以上人民政府及其有关部门编制国民经济和社会发展规划、国土空间规划和开发区、工业园区规划以及重大建设项目布局，", .combined, "组织开展", "规划水资源论证"⟩
theorem rule_128de23a49b2_10 (e : Evidence) :
    review check_128de23a49b2_10 e = .met ↔ fulfilled check_128de23a49b2_10 e :=
  met_iff check_128de23a49b2_10 e
example : tests check_128de23a49b2_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_acb76ce5812d_29 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_acb76ce5812d_29 (e : Evidence) :
    review check_acb76ce5812d_29 e = .met ↔ fulfilled check_acb76ce5812d_29 e :=
  met_iff check_acb76ce5812d_29 e
example : tests check_acb76ce5812d_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十三条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_acb76ce5812d_43 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_acb76ce5812d_43 (e : Evidence) :
    review check_acb76ce5812d_43 e = .met ↔ fulfilled check_acb76ce5812d_43 e :=
  met_iff check_acb76ce5812d_43 e
example : tests check_acb76ce5812d_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十二条（节选）　县级以上人民政府及其有关部门编制国土空间规划和相关规划，应当统筹生活垃圾转运、集中处置等设施、场所建设需求，
统筹职责核对
-/
def check_8b9a2175b1ed_12 : Rule := ⟨"县级以上人民政府及其有关部门编制国土空间规划和相关规划，", .coordination, "统筹", "生活垃圾转运、集中处置等设施、场所建设需求"⟩
theorem rule_8b9a2175b1ed_12 (e : Evidence) :
    review check_8b9a2175b1ed_12 e = .met ↔ fulfilled check_8b9a2175b1ed_12 e :=
  met_iff check_8b9a2175b1ed_12 e
example : tests check_8b9a2175b1ed_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十条（节选）　上级人民政府及其城乡规划主管部门，应当加强对下级人民政府及其城乡规划主管部门城乡规划编制、审批、实施、修改的监督检查和指导，
加强工作力度核对
-/
def check_0713ee63705a_70 : Rule := ⟨"上级人民政府及其城乡规划主管部门，", .strengthen, "加强", "对下级人民政府及其城乡规划主管部门城乡规划编制、审批、实施、修改的监督检查和指导"⟩
theorem rule_0713ee63705a_70 (e : Evidence) :
    review check_0713ee63705a_70 e = .met ↔ fulfilled check_0713ee63705a_70 e :=
  met_iff check_0713ee63705a_70 e
example : tests check_0713ee63705a_70 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第九条（节选）　机关、社会团体、学校、新闻媒体、基层群众性自治组织等，应当加强大气环境保护宣传和教育，
加强工作力度核对
-/
def check_72943cdb3206_9 : Rule := ⟨"机关、社会团体、学校、新闻媒体、基层群众性自治组织等，", .strengthen, "加强", "大气环境保护宣传和教育"⟩
theorem rule_72943cdb3206_9 (e : Evidence) :
    review check_72943cdb3206_9 e = .met ↔ fulfilled check_72943cdb3206_9 e :=
  met_iff check_72943cdb3206_9 e
example : tests check_72943cdb3206_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第四条（节选）　大运河沿线村民委员会、居民委员会应当协助各级人民政府及其有关部门做好大运河文化遗产保护利用工作。
协助职责核对
-/
def check_c9a2d7f9d701_4 : Rule := ⟨"大运河沿线村民委员会、居民委员会", .assistance, "协助", "各级人民政府及其有关部门做好大运河文化遗产保护利用工作"⟩
theorem rule_c9a2d7f9d701_4 (e : Evidence) :
    review check_c9a2d7f9d701_4 e = .met ↔ fulfilled check_c9a2d7f9d701_4 e :=
  met_iff check_c9a2d7f9d701_4 e
example : tests check_c9a2d7f9d701_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三条（节选）　全社会应当加强男女平等基本国策的宣传教育，
加强工作力度核对
-/
def check_efb3addc320f_3 : Rule := ⟨"全社会", .strengthen, "加强", "男女平等基本国策的宣传教育"⟩
theorem rule_efb3addc320f_3 (e : Evidence) :
    review check_efb3addc320f_3 e = .met ↔ fulfilled check_efb3addc320f_3 e :=
  met_iff check_efb3addc320f_3 e
example : tests check_efb3addc320f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十一条（节选）　学校安全事故发生后，负责处置事故的人民政府和有关部门应当组织调查事故原因，
组织职责核对
-/
def check_e731cc5329d4_61 : Rule := ⟨"学校安全事故发生后，负责处置事故的人民政府和有关部门", .coordination, "组织", "调查事故原因"⟩
theorem rule_e731cc5329d4_61 (e : Evidence) :
    review check_e731cc5329d4_61 e = .met ↔ fulfilled check_e731cc5329d4_61 e :=
  met_iff check_e731cc5329d4_61 e
example : tests check_e731cc5329d4_61 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第五条（节选）　生产经营单位是安全生产的责任主体，应当加大对安全生产资金、物资、技术、人员的投入保障力度，
加强工作力度核对
-/
def check_16c5d607e5bb_5 : Rule := ⟨"生产经营单位是安全生产的责任主体，", .strengthen, "加大", "对安全生产资金、物资、技术、人员的投入保障力度"⟩
theorem rule_16c5d607e5bb_5 (e : Evidence) :
    review check_16c5d607e5bb_5 e = .met ↔ fulfilled check_16c5d607e5bb_5 e :=
  met_iff check_16c5d607e5bb_5 e
example : tests check_16c5d607e5bb_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第六十条（节选）　乡镇人民政府、街道办事处和村民委员会、居民委员会应当协助县级人民政府宗教事务部门完善宗教基础信息数据库，
协助职责核对
-/
def check_111af4b3a8ea_60 : Rule := ⟨"乡镇人民政府、街道办事处和村民委员会、居民委员会", .assistance, "协助", "县级人民政府宗教事务部门完善宗教基础信息数据库"⟩
theorem rule_111af4b3a8ea_60 (e : Evidence) :
    review check_111af4b3a8ea_60 e = .met ↔ fulfilled check_111af4b3a8ea_60 e :=
  met_iff check_111af4b3a8ea_60 e
example : tests check_111af4b3a8ea_60 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第三十五条（节选）　县级以上人民政府教育行政部门应当推进教师聘任制，
推进职责核对
-/
def check_f9114d1f9da8_35 : Rule := ⟨"县级以上人民政府教育行政部门", .promotion, "推进", "教师聘任制"⟩
theorem rule_f9114d1f9da8_35 (e : Evidence) :
    review check_f9114d1f9da8_35 e = .met ↔ fulfilled check_f9114d1f9da8_35 e :=
  met_iff check_f9114d1f9da8_35 e
example : tests check_f9114d1f9da8_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十一条（节选）　重点督办工作应当加强统筹协调，
加强工作力度核对
-/
def check_ba99343dfed8_21 : Rule := ⟨"重点督办工作", .strengthen, "加强", "统筹协调"⟩
theorem rule_ba99343dfed8_21 (e : Evidence) :
    review check_ba99343dfed8_21 e = .met ↔ fulfilled check_ba99343dfed8_21 e :=
  met_iff check_ba99343dfed8_21 e
example : tests check_ba99343dfed8_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第九条（节选）　乡级农业技术推广机构负责人的任免和农业技术推广人员的调动，应当征求县级农业技术推广行政部门的意见。
征求职责核对
-/
def check_f2771b2e03d4_9 : Rule := ⟨"乡级农业技术推广机构负责人的任免和农业技术推广人员的调动，", .procedure, "征求", "县级农业技术推广行政部门的意见"⟩
theorem rule_f2771b2e03d4_9 (e : Evidence) :
    review check_f2771b2e03d4_9 e = .met ↔ fulfilled check_f2771b2e03d4_9 e :=
  met_iff check_f2771b2e03d4_9 e
example : tests check_f2771b2e03d4_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四条（节选）　工会应当加强数智化建设，
加强工作力度核对
-/
def check_a3679e52960b_4 : Rule := ⟨"工会", .strengthen, "加强", "数智化建设"⟩
theorem rule_a3679e52960b_4 (e : Evidence) :
    review check_a3679e52960b_4 e = .met ↔ fulfilled check_a3679e52960b_4 e :=
  met_iff check_a3679e52960b_4 e
example : tests check_a3679e52960b_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十七条（节选）　工会应当协助人民政府拓宽就业门路，
协助职责核对
-/
def check_a3679e52960b_27 : Rule := ⟨"工会", .assistance, "协助", "人民政府拓宽就业门路"⟩
theorem rule_a3679e52960b_27 (e : Evidence) :
    review check_a3679e52960b_27 e = .met ↔ fulfilled check_a3679e52960b_27 e :=
  met_iff check_a3679e52960b_27 e
example : tests check_a3679e52960b_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十八条（节选）　所有人有能力承担修缮义务而拒不承担的，所有地县级以上人民政府应当组织抢救修缮，
组织职责核对
-/
def check_b2b559d2d279_18 : Rule := ⟨"所有人有能力承担修缮义务而拒不承担的，所有地县级以上人民政府", .coordination, "组织", "抢救修缮"⟩
theorem rule_b2b559d2d279_18 (e : Evidence) :
    review check_b2b559d2d279_18 e = .met ↔ fulfilled check_b2b559d2d279_18 e :=
  met_iff check_b2b559d2d279_18 e
example : tests check_b2b559d2d279_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第四条（节选）　村民委员会应当协助乡、民族乡、镇的人民政府开展工作。
协助职责核对
-/
def check_63a381afcc3f_4 : Rule := ⟨"村民委员会", .assistance, "协助", "乡、民族乡、镇的人民政府开展工作"⟩
theorem rule_63a381afcc3f_4 (e : Evidence) :
    review check_63a381afcc3f_4 e = .met ↔ fulfilled check_63a381afcc3f_4 e :=
  met_iff check_63a381afcc3f_4 e
example : tests check_63a381afcc3f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十条（节选）　居（村）民委员会应当协助乡、镇人民政府、街道办事处做好购买居家养老服务项目的相关工作；
协助职责核对
-/
def check_4a5cec0e75f6_10 : Rule := ⟨"居（村）民委员会", .assistance, "协助", "乡、镇人民政府、街道办事处做好购买居家养老服务项目的相关工作"⟩
theorem rule_4a5cec0e75f6_10 (e : Evidence) :
    review check_4a5cec0e75f6_10 e = .met ↔ fulfilled check_4a5cec0e75f6_10 e :=
  met_iff check_4a5cec0e75f6_10 e
example : tests check_4a5cec0e75f6_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十二条（节选）　城市养老服务设施应当统筹规划发展，
统筹职责核对
-/
def check_4a5cec0e75f6_12 : Rule := ⟨"城市养老服务设施", .coordination, "统筹", "规划发展"⟩
theorem rule_4a5cec0e75f6_12 (e : Evidence) :
    review check_4a5cec0e75f6_12 e = .met ↔ fulfilled check_4a5cec0e75f6_12 e :=
  met_iff check_4a5cec0e75f6_12 e
example : tests check_4a5cec0e75f6_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十三条（节选）　散居少数民族人口较多地方的人民政府，应当组织少数民族特需商品的供应。
组织职责核对
-/
def check_3a2385d78f22_33 : Rule := ⟨"散居少数民族人口较多地方的人民政府，", .coordination, "组织", "少数民族特需商品的供应"⟩
theorem rule_3a2385d78f22_33 (e : Evidence) :
    review check_3a2385d78f22_33 e = .met ↔ fulfilled check_3a2385d78f22_33 e :=
  met_iff check_3a2385d78f22_33 e
example : tests check_3a2385d78f22_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第五十一条（节选）　县级以上人民政府及其地方金融监督管理部门、所在地国家金融管理部门派出机构应当推动发展数字金融。
推动职责核对
-/
def check_85c95cf21135_51 : Rule := ⟨"县级以上人民政府及其地方金融监督管理部门、所在地国家金融管理部门派出机构", .promotion, "推动", "发展数字金融"⟩
theorem rule_85c95cf21135_51 (e : Evidence) :
    review check_85c95cf21135_51 e = .met ↔ fulfilled check_85c95cf21135_51 e :=
  met_iff check_85c95cf21135_51 e
example : tests check_85c95cf21135_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第六十一条（节选）　省人民政府及其发展改革、商务、交通运输、邮政管理、市场监督管理等部门应当推动完善京津冀物流对接合作长效机制，
推动职责核对
-/
def check_85c95cf21135_61 : Rule := ⟨"省人民政府及其发展改革、商务、交通运输、邮政管理、市场监督管理等部门", .promotion, "推动", "完善京津冀物流对接合作长效机制"⟩
theorem rule_85c95cf21135_61 (e : Evidence) :
    review check_85c95cf21135_61 e = .met ↔ fulfilled check_85c95cf21135_61 e :=
  met_iff check_85c95cf21135_61 e
example : tests check_85c95cf21135_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第十三条（节选）　编制新能源发展相关规划，应当征求有关单位、专家和公众的意见，
征求职责核对
-/
def check_d5f07b27a876_13 : Rule := ⟨"编制新能源发展相关规划，", .procedure, "征求", "有关单位、专家和公众的意见"⟩
theorem rule_d5f07b27a876_13 (e : Evidence) :
    review check_d5f07b27a876_13 e = .met ↔ fulfilled check_d5f07b27a876_13 e :=
  met_iff check_d5f07b27a876_13 e
example : tests check_d5f07b27a876_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十四条（节选）　发表未曾公开发表的重要谈话，应当征求有关部门和谈话人的意见。
征求职责核对
-/
def check_8a75f6250797_24 : Rule := ⟨"发表未曾公开发表的重要谈话，", .procedure, "征求", "有关部门和谈话人的意见"⟩
theorem rule_8a75f6250797_24 (e : Evidence) :
    review check_8a75f6250797_24 e = .met ↔ fulfilled check_8a75f6250797_24 e :=
  met_iff check_8a75f6250797_24 e
example : tests check_8a75f6250797_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十五条（节选）　地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会，应当加强对村民委员会换届选举工作的监督检查，
加强工作力度核对
-/
def check_861609c9625e_45 : Rule := ⟨"地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会，", .strengthen, "加强", "对村民委员会换届选举工作的监督检查"⟩
theorem rule_861609c9625e_45 (e : Evidence) :
    review check_861609c9625e_45 e = .met ↔ fulfilled check_861609c9625e_45 e :=
  met_iff check_861609c9625e_45 e
example : tests check_861609c9625e_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第七条（节选）　有关行业协会商会应当加强行业自律，
加强工作力度核对
-/
def check_f6a8a87281b7_7 : Rule := ⟨"有关行业协会商会", .strengthen, "加强", "行业自律"⟩
theorem rule_f6a8a87281b7_7 (e : Evidence) :
    review check_f6a8a87281b7_7 e = .met ↔ fulfilled check_f6a8a87281b7_7 e :=
  met_iff check_f6a8a87281b7_7 e
example : tests check_f6a8a87281b7_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十三条（节选）　县级以上人民政府气象主管机构应当组织对可能引起气候恶化的大气成分进行监测，
组织职责核对
-/
def check_bae668b900a5_13 : Rule := ⟨"县级以上人民政府气象主管机构", .coordination, "组织", "对可能引起气候恶化的大气成分进行监测"⟩
theorem rule_bae668b900a5_13 (e : Evidence) :
    review check_bae668b900a5_13 e = .met ↔ fulfilled check_bae668b900a5_13 e :=
  met_iff check_bae668b900a5_13 e
example : tests check_bae668b900a5_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十六条（节选）　县级以上气象主管机构和自然资源、生态环境、林业和草原等有关部门应当组织相关单位加强温室气体浓度监测与动态跟踪，
组织职责核对
-/
def check_e597296f2b7a_36 : Rule := ⟨"县级以上气象主管机构和自然资源、生态环境、林业和草原等有关部门", .coordination, "组织", "相关单位加强温室气体浓度监测与动态跟踪"⟩
theorem rule_e597296f2b7a_36 (e : Evidence) :
    review check_e597296f2b7a_36 e = .met ↔ fulfilled check_e597296f2b7a_36 e :=
  met_iff check_e597296f2b7a_36 e
example : tests check_e597296f2b7a_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三十五条（节选）　气象灾害应急预案启动后，县级以上人民政府气象主管机构应当组织所属的气象台站对气象灾害进行跟踪监测，
组织职责核对
-/
def check_4f4e48859405_35 : Rule := ⟨"气象灾害应急预案启动后，县级以上人民政府气象主管机构", .coordination, "组织", "所属的气象台站对气象灾害进行跟踪监测"⟩
theorem rule_4f4e48859405_35 (e : Evidence) :
    review check_4f4e48859405_35 e = .met ↔ fulfilled check_4f4e48859405_35 e :=
  met_iff check_4f4e48859405_35 e
example : tests check_4f4e48859405_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十八条（节选）　建设项目审批部门审批在水利工程管理范围内的建设项目时，如果改变建设项目的性质、规模、地点，应当征求水行政主管部门的意见。
征求职责核对
-/
def check_7c2b09fcee1e_18 : Rule := ⟨"建设项目审批部门审批在水利工程管理范围内的建设项目时，如果改变建设项目的性质、规模、地点，", .procedure, "征求", "水行政主管部门的意见"⟩
theorem rule_7c2b09fcee1e_18 (e : Evidence) :
    review check_7c2b09fcee1e_18 e = .met ↔ fulfilled check_7c2b09fcee1e_18 e :=
  met_iff check_7c2b09fcee1e_18 e
example : tests check_7c2b09fcee1e_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十一条（节选）　永定河流域蓄滞洪区所在地县级以上人民政府应当组织有关部门编制蓄滞洪区运用预案，
组织职责核对
-/
def check_6f3c9167d9fc_21 : Rule := ⟨"永定河流域蓄滞洪区所在地县级以上人民政府", .coordination, "组织", "有关部门编制蓄滞洪区运用预案"⟩
theorem rule_6f3c9167d9fc_21 (e : Evidence) :
    review check_6f3c9167d9fc_21 e = .met ↔ fulfilled check_6f3c9167d9fc_21 e :=
  met_iff check_6f3c9167d9fc_21 e
example : tests check_6f3c9167d9fc_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十二条（节选）　永定河流域内山洪可能诱发山体滑坡、崩塌和泥石流的地区以及其他山洪多发地区的县级以上人民政府，应当组织自然资源、水行政和其他有关部门对山体滑坡、崩塌和泥石流隐患进行全面调查，
组织职责核对
-/
def check_6f3c9167d9fc_22 : Rule := ⟨"永定河流域内山洪可能诱发山体滑坡、崩塌和泥石流的地区以及其他山洪多发地区的县级以上人民政府，", .coordination, "组织", "自然资源、水行政和其他有关部门对山体滑坡、崩塌和泥石流隐患进行全面调查"⟩
theorem rule_6f3c9167d9fc_22 (e : Evidence) :
    review check_6f3c9167d9fc_22 e = .met ↔ fulfilled check_6f3c9167d9fc_22 e :=
  met_iff check_6f3c9167d9fc_22 e
example : tests check_6f3c9167d9fc_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十二条（节选）　行业协会、商会等应当加强对会员的法治宣传教育，
加强工作力度核对
-/
def check_413d8c4abd9b_22 : Rule := ⟨"行业协会、商会等", .strengthen, "加强", "对会员的法治宣传教育"⟩
theorem rule_413d8c4abd9b_22 (e : Evidence) :
    review check_413d8c4abd9b_22 e = .met ↔ fulfilled check_413d8c4abd9b_22 e :=
  met_iff check_413d8c4abd9b_22 e
example : tests check_413d8c4abd9b_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十三条（节选）　使用财政资金的测绘项目和涉及测绘的使用财政资金的其他项目，发展改革、财政等有关部门在批准立项、安排项目预算前，应当征求自然资源主管部门的意见；
征求职责核对
-/
def check_cd176c1254da_23 : Rule := ⟨"使用财政资金的测绘项目和涉及测绘的使用财政资金的其他项目，发展改革、财政等有关部门在批准立项、安排项目预算前，", .procedure, "征求", "自然资源主管部门的意见"⟩
theorem rule_cd176c1254da_23 (e : Evidence) :
    review check_cd176c1254da_23 e = .met ↔ fulfilled check_cd176c1254da_23 e :=
  met_iff check_cd176c1254da_23 e
example : tests check_cd176c1254da_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十六条（节选）　有关行政部门在举行供水、供电、供热、供气、有线电视、收费公路、公共交通等涉及消费者权益的听证会时，应当邀请消费者权益保护委员会参加，
邀请职责核对
-/
def check_e832468b6ebf_46 : Rule := ⟨"有关行政部门在举行供水、供电、供热、供气、有线电视、收费公路、公共交通等涉及消费者权益的听证会时，", .procedure, "邀请", "消费者权益保护委员会参加"⟩
theorem rule_e832468b6ebf_46 (e : Evidence) :
    review check_e832468b6ebf_46 e = .met ↔ fulfilled check_e832468b6ebf_46 e :=
  met_iff check_e832468b6ebf_46 e
example : tests check_e832468b6ebf_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十八条（节选）　根据扑救火灾的紧急需要，有关人民政府应当组织人员、调集所需物资支援灭火。
组织职责核对
-/
def check_7f6d626aee9b_58 : Rule := ⟨"根据扑救火灾的紧急需要，有关人民政府", .coordination, "组织", "人员、调集所需物资支援灭火"⟩
theorem rule_7f6d626aee9b_58 (e : Evidence) :
    review check_7f6d626aee9b_58 e = .met ↔ fulfilled check_7f6d626aee9b_58 e :=
  met_iff check_7f6d626aee9b_58 e
example : tests check_7f6d626aee9b_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三条（节选）　渔业船舶管理工作应当统筹发展和安全，
统筹职责核对
-/
def check_aadfa7586b43_3 : Rule := ⟨"渔业船舶管理工作", .coordination, "统筹", "发展和安全"⟩
theorem rule_aadfa7586b43_3 (e : Evidence) :
    review check_aadfa7586b43_3 e = .met ↔ fulfilled check_aadfa7586b43_3 e :=
  met_iff check_aadfa7586b43_3 e
example : tests check_aadfa7586b43_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第六条（节选）　县级以上人民政府应当鼓励各类资本投资远洋捕捞业，
鼓励职责核对
-/
def check_aadfa7586b43_6 : Rule := ⟨"县级以上人民政府", .promotion, "鼓励", "各类资本投资远洋捕捞业"⟩
theorem rule_aadfa7586b43_6 (e : Evidence) :
    review check_aadfa7586b43_6 e = .met ↔ fulfilled check_aadfa7586b43_6 e :=
  met_iff check_aadfa7586b43_6 e
example : tests check_aadfa7586b43_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十条（节选）　涉及海上交通安全的，还应当征求当地海事管理机构的意见。
征求职责核对
-/
def check_eec7fa385f1c_30 : Rule := ⟨"涉及海上交通安全的，还", .procedure, "征求", "当地海事管理机构的意见"⟩
theorem rule_eec7fa385f1c_30 (e : Evidence) :
    review check_eec7fa385f1c_30 e = .met ↔ fulfilled check_eec7fa385f1c_30 e :=
  met_iff check_eec7fa385f1c_30 e
example : tests check_eec7fa385f1c_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十八条（节选）　开展生态旅游应当统筹湿地公园内的基础设施和公共服务设施建设，
统筹职责核对
-/
def check_a1e3bca57542_38 : Rule := ⟨"开展生态旅游", .coordination, "统筹", "湿地公园内的基础设施和公共服务设施建设"⟩
theorem rule_a1e3bca57542_38 (e : Evidence) :
    review check_a1e3bca57542_38 e = .met ↔ fulfilled check_a1e3bca57542_38 e :=
  met_iff check_a1e3bca57542_38 e
example : tests check_a1e3bca57542_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第四十九条（节选）　对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门应当会同有关部门约谈该地区人民政府的主要负责人。
会同职责核对
-/
def check_a1e3bca57542_49 : Rule := ⟨"对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门", .coordination, "会同有关部门", "约谈该地区人民政府的主要负责人"⟩
theorem rule_a1e3bca57542_49 (e : Evidence) :
    review check_a1e3bca57542_49 e = .met ↔ fulfilled check_a1e3bca57542_49 e :=
  met_iff check_a1e3bca57542_49 e
example : tests check_a1e3bca57542_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第五十五条（节选）　省人民政府发展改革、商务部门应当会同统计等部门科学设置商贸物流统计指标和统计方法，
会同职责核对
-/
def check_6271251644c5_55 : Rule := ⟨"省人民政府发展改革、商务部门", .coordination, "会同", "统计等部门科学设置商贸物流统计指标和统计方法"⟩
theorem rule_6271251644c5_55 (e : Evidence) :
    review check_6271251644c5_55 e = .met ↔ fulfilled check_6271251644c5_55 e :=
  met_iff check_6271251644c5_55 e
example : tests check_6271251644c5_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十五条（节选）　各级工会、共青团、妇联应当组织职工、青年、妇女参加技术培训、技术推广等多种形式的群众性科普活动。
组织职责核对
-/
def check_a84fe293e96d_15 : Rule := ⟨"各级工会、共青团、妇联", .coordination, "组织", "职工、青年、妇女参加技术培训、技术推广等多种形式的群众性科普活动"⟩
theorem rule_a84fe293e96d_15 (e : Evidence) :
    review check_a84fe293e96d_15 e = .met ↔ fulfilled check_a84fe293e96d_15 e :=
  met_iff check_a84fe293e96d_15 e
example : tests check_a84fe293e96d_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十条（节选）　国家工作人员特别是各级领导者，应当加强对现代科技知识和科学思想、科学方法的学习，
加强工作力度核对
-/
def check_a84fe293e96d_20 : Rule := ⟨"国家工作人员特别是各级领导者，", .strengthen, "加强", "对现代科技知识和科学思想、科学方法的学习"⟩
theorem rule_a84fe293e96d_20 (e : Evidence) :
    review check_a84fe293e96d_20 e = .met ↔ fulfilled check_a84fe293e96d_20 e :=
  met_iff check_a84fe293e96d_20 e
example : tests check_a84fe293e96d_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三十条（节选）　新闻媒体应当加强对终身教育的宣传，
加强工作力度核对
-/
def check_1b439d67e303_30 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对终身教育的宣传"⟩
theorem rule_1b439d67e303_30 (e : Evidence) :
    review check_1b439d67e303_30 e = .met ↔ fulfilled check_1b439d67e303_30 e :=
  met_iff check_1b439d67e303_30 e
example : tests check_1b439d67e303_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十六条（节选）　老年人患病住院期间，子女所在单位应当支持其护理照料老年人，
支持职责核对
-/
def check_278e2a2c3dd0_26 : Rule := ⟨"老年人患病住院期间，子女所在单位", .assistance, "支持", "其护理照料老年人"⟩
theorem rule_278e2a2c3dd0_26 (e : Evidence) :
    review check_278e2a2c3dd0_26 e = .met ↔ fulfilled check_278e2a2c3dd0_26 e :=
  met_iff check_278e2a2c3dd0_26 e
example : tests check_278e2a2c3dd0_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第七条（节选）　报刊、广播、电视、互联网等新闻媒体应当加强节约用水公益宣传和舆论监督，
加强工作力度核对
-/
def check_353a25516855_7 : Rule := ⟨"报刊、广播、电视、互联网等新闻媒体", .strengthen, "加强", "节约用水公益宣传和舆论监督"⟩
theorem rule_353a25516855_7 (e : Evidence) :
    review check_353a25516855_7 e = .met ↔ fulfilled check_353a25516855_7 e :=
  met_iff check_353a25516855_7 e
example : tests check_353a25516855_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第十五条（节选）　用水效率未达标的行政区域，相关设区的市、县（市、区）人民政府应当组织采取措施达标。
组织职责核对
-/
def check_353a25516855_15 : Rule := ⟨"用水效率未达标的行政区域，相关设区的市、县（市、区）人民政府", .coordination, "组织", "采取措施达标"⟩
theorem rule_353a25516855_15 (e : Evidence) :
    review check_353a25516855_15 e = .met ↔ fulfilled check_353a25516855_15 e :=
  met_iff check_353a25516855_15 e
example : tests check_353a25516855_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第十九条（节选）　省、设区的市人民政府节能主管部门和有关部门应当推动节能管理信息化建设，
推动职责核对
-/
def check_4c37fd95da13_19 : Rule := ⟨"省、设区的市人民政府节能主管部门和有关部门", .promotion, "推动", "节能管理信息化建设"⟩
theorem rule_4c37fd95da13_19 (e : Evidence) :
    review check_4c37fd95da13_19 e = .met ↔ fulfilled check_4c37fd95da13_19 e :=
  met_iff check_4c37fd95da13_19 e
example : tests check_4c37fd95da13_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第六十四条（节选）　退役军人服务中心、服务站点应当加强政策咨询、帮扶援助、沟通联系、学习交流等平台建设，
加强工作力度核对
-/
def check_9542cafb405c_64 : Rule := ⟨"退役军人服务中心、服务站点", .strengthen, "加强", "政策咨询、帮扶援助、沟通联系、学习交流等平台建设"⟩
theorem rule_9542cafb405c_64 (e : Evidence) :
    review check_9542cafb405c_64 e = .met ↔ fulfilled check_9542cafb405c_64 e :=
  met_iff check_9542cafb405c_64 e
example : tests check_9542cafb405c_64 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第四十八条（节选）　省人民政府交通运输主管部门制定道路运输相关政策，应当统筹考虑与北京市、天津市道路运输的协调，
统筹职责核对
-/
def check_58bf283e4050_48 : Rule := ⟨"省人民政府交通运输主管部门制定道路运输相关政策，", .coordination, "统筹", "考虑与北京市、天津市道路运输的协调"⟩
theorem rule_58bf283e4050_48 (e : Evidence) :
    review check_58bf283e4050_48 e = .met ↔ fulfilled check_58bf283e4050_48 e :=
  met_iff check_58bf283e4050_48 e
example : tests check_58bf283e4050_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十六条（节选）　稽察特派员办公室应当加强同财政、审计、建设等有关行政部门以及金融机构的联系，
加强工作力度核对
-/
def check_a0af615bae36_16 : Rule := ⟨"稽察特派员办公室", .strengthen, "加强", "同财政、审计、建设等有关行政部门以及金融机构的联系"⟩
theorem rule_a0af615bae36_16 (e : Evidence) :
    review check_a0af615bae36_16 e = .met ↔ fulfilled check_a0af615bae36_16 e :=
  met_iff check_a0af615bae36_16 e
example : tests check_a0af615bae36_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十一条（节选）　首次承担防汛避险人员转移工作任务的人员，必须参加相关法律法规和履职能力培训。
参加职责核对
-/
def check_959df57371de_11 : Rule := ⟨"首次承担防汛避险人员转移工作任务的人员，", .procedure, "参加", "相关法律法规和履职能力培训"⟩
theorem rule_959df57371de_11 (e : Evidence) :
    review check_959df57371de_11 e = .met ↔ fulfilled check_959df57371de_11 e :=
  met_iff check_959df57371de_11 e
example : tests check_959df57371de_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十九条（节选）　学校对有不良行为的未成年学生，应当加强管理教育，
加强工作力度核对
-/
def check_b7359f663cf3_29 : Rule := ⟨"学校对有不良行为的未成年学生，", .strengthen, "加强", "管理教育"⟩
theorem rule_b7359f663cf3_29 (e : Evidence) :
    review check_b7359f663cf3_29 e = .met ↔ fulfilled check_b7359f663cf3_29 e :=
  met_iff check_b7359f663cf3_29 e
example : tests check_b7359f663cf3_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十九条（节选）　县级人民政府市场监督管理部门、城市管理部门、政务服务管理部门、乡镇人民政府和街道办事处应当推动完善审管衔接、联动处置机制，
推动职责核对
-/
def check_aa22771d1c87_39 : Rule := ⟨"县级人民政府市场监督管理部门、城市管理部门、政务服务管理部门、乡镇人民政府和街道办事处", .promotion, "推动", "完善审管衔接、联动处置机制"⟩
theorem rule_aa22771d1c87_39 (e : Evidence) :
    review check_aa22771d1c87_39 e = .met ↔ fulfilled check_aa22771d1c87_39 e :=
  met_iff check_aa22771d1c87_39 e
example : tests check_aa22771d1c87_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十六条（节选）　雄安新区应当加强城市设计，
加强工作力度核对
-/
def check_c3cbbfd622d8_16 : Rule := ⟨"雄安新区", .strengthen, "加强", "城市设计"⟩
theorem rule_c3cbbfd622d8_16 (e : Evidence) :
    review check_c3cbbfd622d8_16 e = .met ↔ fulfilled check_c3cbbfd622d8_16 e :=
  met_iff check_c3cbbfd622d8_16 e
example : tests check_c3cbbfd622d8_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十四条（节选）　雄安新区应当推动金融基础设施在雄安新区布局，
推动职责核对
-/
def check_c3cbbfd622d8_24 : Rule := ⟨"雄安新区", .promotion, "推动", "金融基础设施在雄安新区布局"⟩
theorem rule_c3cbbfd622d8_24 (e : Evidence) :
    review check_c3cbbfd622d8_24 e = .met ↔ fulfilled check_c3cbbfd622d8_24 e :=
  met_iff check_c3cbbfd622d8_24 e
example : tests check_c3cbbfd622d8_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十三条（节选）　雄安新区应当推进农村集体产权制度改革，
推进职责核对
-/
def check_c3cbbfd622d8_33 : Rule := ⟨"雄安新区", .promotion, "推进", "农村集体产权制度改革"⟩
theorem rule_c3cbbfd622d8_33 (e : Evidence) :
    review check_c3cbbfd622d8_33 e = .met ↔ fulfilled check_c3cbbfd622d8_33 e :=
  met_iff check_c3cbbfd622d8_33 e
example : tests check_c3cbbfd622d8_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十二条（节选）　雄安新区应当支持符合条件的投资者设立境外股权投资基金，
支持职责核对
-/
def check_c3cbbfd622d8_42 : Rule := ⟨"雄安新区", .assistance, "支持", "符合条件的投资者设立境外股权投资基金"⟩
theorem rule_c3cbbfd622d8_42 (e : Evidence) :
    review check_c3cbbfd622d8_42 e = .met ↔ fulfilled check_c3cbbfd622d8_42 e :=
  met_iff check_c3cbbfd622d8_42 e
example : tests check_c3cbbfd622d8_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十九条（节选）　雄安新区应当加强白洋淀生态环境治理和保护，
加强工作力度核对
-/
def check_c3cbbfd622d8_49 : Rule := ⟨"雄安新区", .strengthen, "加强", "白洋淀生态环境治理和保护"⟩
theorem rule_c3cbbfd622d8_49 (e : Evidence) :
    review check_c3cbbfd622d8_49 e = .met ↔ fulfilled check_c3cbbfd622d8_49 e :=
  met_iff check_c3cbbfd622d8_49 e
example : tests check_c3cbbfd622d8_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十七条（节选）　雄安新区应当推进现代教育体系建设，
推进职责核对
-/
def check_c3cbbfd622d8_57 : Rule := ⟨"雄安新区", .promotion, "推进", "现代教育体系建设"⟩
theorem rule_c3cbbfd622d8_57 (e : Evidence) :
    review check_c3cbbfd622d8_57 e = .met ↔ fulfilled check_c3cbbfd622d8_57 e :=
  met_iff check_c3cbbfd622d8_57 e
example : tests check_c3cbbfd622d8_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十三条（节选）　雄安新区应当加强区域交流合作，
加强工作力度核对
-/
def check_c3cbbfd622d8_63 : Rule := ⟨"雄安新区", .strengthen, "加强", "区域交流合作"⟩
theorem rule_c3cbbfd622d8_63 (e : Evidence) :
    review check_c3cbbfd622d8_63 e = .met ↔ fulfilled check_c3cbbfd622d8_63 e :=
  met_iff check_c3cbbfd622d8_63 e
example : tests check_c3cbbfd622d8_63 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十八条（节选）　雄安新区应当加强军地共建共用重大科研基地和基础设施建设，
加强工作力度核对
-/
def check_c3cbbfd622d8_68 : Rule := ⟨"雄安新区", .strengthen, "加强", "军地共建共用重大科研基地和基础设施建设"⟩
theorem rule_c3cbbfd622d8_68 (e : Evidence) :
    review check_c3cbbfd622d8_68 e = .met ↔ fulfilled check_c3cbbfd622d8_68 e :=
  met_iff check_c3cbbfd622d8_68 e
example : tests check_c3cbbfd622d8_68 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十九条（节选）　雄安新区应当加强各领域政策措施之间的统筹协调和综合配套，
加强工作力度核对
-/
def check_c3cbbfd622d8_69 : Rule := ⟨"雄安新区", .strengthen, "加强", "各领域政策措施之间的统筹协调和综合配套"⟩
theorem rule_c3cbbfd622d8_69 (e : Evidence) :
    review check_c3cbbfd622d8_69 e = .met ↔ fulfilled check_c3cbbfd622d8_69 e :=
  met_iff check_c3cbbfd622d8_69 e
example : tests check_c3cbbfd622d8_69 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十二条（节选）　雄安新区应当加大知识产权保护力度，
加强工作力度核对
-/
def check_c3cbbfd622d8_72 : Rule := ⟨"雄安新区", .strengthen, "加大", "知识产权保护力度"⟩
theorem rule_c3cbbfd622d8_72 (e : Evidence) :
    review check_c3cbbfd622d8_72 e = .met ↔ fulfilled check_c3cbbfd622d8_72 e :=
  met_iff check_c3cbbfd622d8_72 e
example : tests check_c3cbbfd622d8_72 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十五条（节选）　雄安新区应当加强社会矛盾纠纷多元预防调处化解工作，
加强工作力度核对
-/
def check_c3cbbfd622d8_75 : Rule := ⟨"雄安新区", .strengthen, "加强", "社会矛盾纠纷多元预防调处化解工作"⟩
theorem rule_c3cbbfd622d8_75 (e : Evidence) :
    review check_c3cbbfd622d8_75 e = .met ↔ fulfilled check_c3cbbfd622d8_75 e :=
  met_iff check_c3cbbfd622d8_75 e
example : tests check_c3cbbfd622d8_75 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十七条（节选）　雄安新区应当加强公共法律服务体系建设，
加强工作力度核对
-/
def check_c3cbbfd622d8_77 : Rule := ⟨"雄安新区", .strengthen, "加强", "公共法律服务体系建设"⟩
theorem rule_c3cbbfd622d8_77 (e : Evidence) :
    review check_c3cbbfd622d8_77 e = .met ↔ fulfilled check_c3cbbfd622d8_77 e :=
  met_iff check_c3cbbfd622d8_77 e
example : tests check_c3cbbfd622d8_77 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十条（节选）　报刊、广播电视、网站等媒体和其他有关单位应当配合做好宣传教育工作。
配合职责核对
-/
def check_0c61d0d66c1f_10 : Rule := ⟨"报刊、广播电视、网站等媒体和其他有关单位", .assistance, "配合", "做好宣传教育工作"⟩
theorem rule_0c61d0d66c1f_10 (e : Evidence) :
    review check_0c61d0d66c1f_10 e = .met ↔ fulfilled check_0c61d0d66c1f_10 e :=
  met_iff check_0c61d0d66c1f_10 e
example : tests check_0c61d0d66c1f_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第四条（节选）　白洋淀生态环境治理和保护应当统筹山水林田草淀城系统治理，
统筹职责核对
-/
def check_907bf1a50a3d_4 : Rule := ⟨"白洋淀生态环境治理和保护", .coordination, "统筹", "山水林田草淀城系统治理"⟩
theorem rule_907bf1a50a3d_4 (e : Evidence) :
    review check_907bf1a50a3d_4 e = .met ↔ fulfilled check_907bf1a50a3d_4 e :=
  met_iff check_907bf1a50a3d_4 e
example : tests check_907bf1a50a3d_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第四十九条（节选）　白洋淀流域各级人民政府应当组织有关部门提前做好受威胁群众转移安置以及重要设施的保护工作，
组织职责核对
-/
def check_907bf1a50a3d_49 : Rule := ⟨"白洋淀流域各级人民政府", .coordination, "组织", "有关部门提前做好受威胁群众转移安置以及重要设施的保护工作"⟩
theorem rule_907bf1a50a3d_49 (e : Evidence) :
    review check_907bf1a50a3d_49 e = .met ↔ fulfilled check_907bf1a50a3d_49 e :=
  met_iff check_907bf1a50a3d_49 e
example : tests check_907bf1a50a3d_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
