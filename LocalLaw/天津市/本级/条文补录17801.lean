import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十五条（节选）　乡、民族乡、镇人民代表大会设主席一人，并可以设副主席一人至二人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_97138df545c7_15 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会设主席一人，并", "本分句依上下文确定的适用主体", "", "设副主席一人至二人", .choice⟩
theorem rule_97138df545c7_15 (e : Evidence) :
    review check_97138df545c7_15 e = outcome check_97138df545c7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_97138df545c7_15.context = .yes ∧ e.party check_97138df545c7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97138df545c7_15.action = .yes ∧ qualification check_97138df545c7_15 e = .yes :=
  review_iff check_97138df545c7_15 e
example : tests check_97138df545c7_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第九条（节选）　代表建议、批评和意见，应当以书面形式提出，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6d1388a5ca37_9 : Rule :=
  ⟨"代表建议、批评和意见，", "本分句依上下文确定的适用主体", "", "以书面形式提出", .duty⟩
theorem rule_6d1388a5ca37_9 (e : Evidence) :
    review check_6d1388a5ca37_9 e = outcome check_6d1388a5ca37_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d1388a5ca37_9.context = .yes ∧ e.party check_6d1388a5ca37_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d1388a5ca37_9.action = .yes ∧ qualification check_6d1388a5ca37_9 e = .yes :=
  review_iff check_6d1388a5ca37_9 e
example : tests check_6d1388a5ca37_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十五条（节选）　主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均不得超过应选名额。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_afc2181346ad_45 : Rule :=
  ⟨"主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均", "本分句依上下文确定的适用主体", "", "超过应选名额", .ban⟩
theorem rule_afc2181346ad_45 (e : Evidence) :
    review check_afc2181346ad_45 e = outcome check_afc2181346ad_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_afc2181346ad_45.context = .yes ∧ e.party check_afc2181346ad_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afc2181346ad_45.action = .yes ∧ qualification check_afc2181346ad_45 e = .yes :=
  review_iff check_afc2181346ad_45 e
example : tests check_afc2181346ad_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十三条（节选）　前款事项经双方协商一致，可以作为企业规章制度，并向全体职工公布。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_47fa301e08d2_23 : Rule :=
  ⟨"前款事项经双方协商一致，", "本分句依上下文确定的适用主体", "", "作为企业规章制度，并向全体职工公布", .choice⟩
theorem rule_47fa301e08d2_23 (e : Evidence) :
    review check_47fa301e08d2_23 e = outcome check_47fa301e08d2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fa301e08d2_23.context = .yes ∧ e.party check_47fa301e08d2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fa301e08d2_23.action = .yes ∧ qualification check_47fa301e08d2_23 e = .yes :=
  review_iff check_47fa301e08d2_23 e
example : tests check_47fa301e08d2_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十九条（节选）　使用临时电源的用户不得将临时电源转让给其他用户，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1932c9dd51bc_29 : Rule :=
  ⟨"使用临时电源的用户", "本分句依上下文确定的适用主体", "", "将临时电源转让给其他用户", .ban⟩
theorem rule_1932c9dd51bc_29 (e : Evidence) :
    review check_1932c9dd51bc_29 e = outcome check_1932c9dd51bc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1932c9dd51bc_29.context = .yes ∧ e.party check_1932c9dd51bc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1932c9dd51bc_29.action = .yes ∧ qualification check_1932c9dd51bc_29 e = .yes :=
  review_iff check_1932c9dd51bc_29 e
example : tests check_1932c9dd51bc_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十九条（节选）　对违反听证会会场纪律的人员，主持人应当予以制止；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e57897d929e7_19 : Rule :=
  ⟨"对违反听证会会场纪律的人员，主持人", "本分句依上下文确定的适用主体", "", "予以制止", .duty⟩
theorem rule_e57897d929e7_19 (e : Evidence) :
    review check_e57897d929e7_19 e = outcome check_e57897d929e7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e57897d929e7_19.context = .yes ∧ e.party check_e57897d929e7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e57897d929e7_19.action = .yes ∧ qualification check_e57897d929e7_19 e = .yes :=
  review_iff check_e57897d929e7_19 e
example : tests check_e57897d929e7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十七条（节选）　出版单位出版涉及民族、宗教内容但不属于专项选题范围、也不属于宗教内部使用的图书报刊，应当依照国家民族宗教政策严格审读，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b45572ad6059_17 : Rule :=
  ⟨"出版单位出版涉及民族、宗教内容但不属于专项选题范围、也不属于宗教内部使用的图书报刊，", "本分句依上下文确定的适用主体", "", "依照国家民族宗教政策严格审读", .duty⟩
theorem rule_b45572ad6059_17 (e : Evidence) :
    review check_b45572ad6059_17 e = outcome check_b45572ad6059_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b45572ad6059_17.context = .yes ∧ e.party check_b45572ad6059_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b45572ad6059_17.action = .yes ∧ qualification check_b45572ad6059_17 e = .yes :=
  review_iff check_b45572ad6059_17 e
example : tests check_b45572ad6059_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十四条（节选）　为社会公共利益需要修建的管线等市政基础设施按照规划需要穿越相关用地的，土地权属人应当予以支持，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2f1437f4504_54 : Rule :=
  ⟨"为社会公共利益需要修建的管线等市政基础设施按照规划需要穿越相关用地的，土地权属人", "本分句依上下文确定的适用主体", "", "予以支持", .duty⟩
theorem rule_c2f1437f4504_54 (e : Evidence) :
    review check_c2f1437f4504_54 e = outcome check_c2f1437f4504_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2f1437f4504_54.context = .yes ∧ e.party check_c2f1437f4504_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2f1437f4504_54.action = .yes ∧ qualification check_c2f1437f4504_54 e = .yes :=
  review_iff check_c2f1437f4504_54 e
example : tests check_c2f1437f4504_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第二十三条（节选）　因施工作业需要向城镇排水设施排水的，排水许可证的有效期，由城镇排水主管部门根据排水状况确定，但不得超过施工期限。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4973dc53ebc4_23 : Rule :=
  ⟨"因施工作业需要向城镇排水设施排水的，排水许可证的有效期，由城镇排水主管部门根据排水状况确定，但", "本分句依上下文确定的适用主体", "", "超过施工期限", .ban⟩
theorem rule_4973dc53ebc4_23 (e : Evidence) :
    review check_4973dc53ebc4_23 e = outcome check_4973dc53ebc4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4973dc53ebc4_23.context = .yes ∧ e.party check_4973dc53ebc4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4973dc53ebc4_23.action = .yes ∧ qualification check_4973dc53ebc4_23 e = .yes :=
  review_iff check_4973dc53ebc4_23 e
example : tests check_4973dc53ebc4_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第五条（节选）　建设项目必须节约使用土地，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b05ff8383ac8_5 : Rule :=
  ⟨"本条适用范围与共同条件", "建设项目", "", "节约使用土地", .duty⟩
theorem rule_b05ff8383ac8_5 (e : Evidence) :
    review check_b05ff8383ac8_5 e = outcome check_b05ff8383ac8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b05ff8383ac8_5.context = .yes ∧ e.party check_b05ff8383ac8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b05ff8383ac8_5.action = .yes ∧ qualification check_b05ff8383ac8_5 e = .yes :=
  review_iff check_b05ff8383ac8_5 e
example : tests check_b05ff8383ac8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十九条（节选）　生产经营单位委托其他有专业资质的单位进行前款规定的危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产职责。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7628bfb9f148_29 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行前款规定的危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产职责", .duty⟩
theorem rule_7628bfb9f148_29 (e : Evidence) :
    review check_7628bfb9f148_29 e = outcome check_7628bfb9f148_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7628bfb9f148_29.context = .yes ∧ e.party check_7628bfb9f148_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7628bfb9f148_29.action = .yes ∧ qualification check_7628bfb9f148_29 e = .yes :=
  review_iff check_7628bfb9f148_29 e
example : tests check_7628bfb9f148_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十五条（节选）　学校不得违反国家规定收取费用，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5d0d9d206bc_25 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "违反国家规定收取费用", .ban⟩
theorem rule_a5d0d9d206bc_25 (e : Evidence) :
    review check_a5d0d9d206bc_25 e = outcome check_a5d0d9d206bc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d0d9d206bc_25.context = .yes ∧ e.party check_a5d0d9d206bc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d0d9d206bc_25.action = .yes ∧ qualification check_a5d0d9d206bc_25 e = .yes :=
  review_iff check_a5d0d9d206bc_25 e
example : tests check_a5d0d9d206bc_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十一条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_05ecc0f8c64e_21 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_05ecc0f8c64e_21 (e : Evidence) :
    review check_05ecc0f8c64e_21 e = outcome check_05ecc0f8c64e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ecc0f8c64e_21.context = .yes ∧ e.party check_05ecc0f8c64e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ecc0f8c64e_21.action = .yes ∧ qualification check_05ecc0f8c64e_21 e = .yes :=
  review_iff check_05ecc0f8c64e_21 e
example : tests check_05ecc0f8c64e_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十二条（节选）　对违反前款规定的，台湾同胞投资者有权拒绝并向有关主管部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b8fd15e81d3_12 : Rule :=
  ⟨"对违反前款规定的，台湾同胞投资者", "本分句依上下文确定的适用主体", "", "拒绝并向有关主管部门举报", .right⟩
theorem rule_4b8fd15e81d3_12 (e : Evidence) :
    review check_4b8fd15e81d3_12 e = outcome check_4b8fd15e81d3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8fd15e81d3_12.context = .yes ∧ e.party check_4b8fd15e81d3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8fd15e81d3_12.action = .yes ∧ qualification check_4b8fd15e81d3_12 e = .yes :=
  review_iff check_4b8fd15e81d3_12 e
example : tests check_4b8fd15e81d3_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十七条（节选）　通过审定的农作物品种和林木良种，可以在品种审定公告确定的适宜种植区域内推广，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cde4d7109e23_17 : Rule :=
  ⟨"通过审定的农作物品种和林木良种，", "本分句依上下文确定的适用主体", "", "在品种审定公告确定的适宜种植区域内推广", .choice⟩
theorem rule_cde4d7109e23_17 (e : Evidence) :
    review check_cde4d7109e23_17 e = outcome check_cde4d7109e23_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde4d7109e23_17.context = .yes ∧ e.party check_cde4d7109e23_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde4d7109e23_17.action = .yes ∧ qualification check_cde4d7109e23_17 e = .yes :=
  review_iff check_cde4d7109e23_17 e
example : tests check_cde4d7109e23_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第九条（节选）　对于前款规定的药品，卫生健康和医保部门应当按照国家和本市有关规定，适当放宽基层医疗卫生机构用药目录。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6fb6a990c229_9 : Rule :=
  ⟨"对于前款规定的药品", "卫生健康和医保部门", "", "按照国家和本市有关规定，适当放宽基层医疗卫生机构用药目录", .duty⟩
theorem rule_6fb6a990c229_9 (e : Evidence) :
    review check_6fb6a990c229_9 e = outcome check_6fb6a990c229_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fb6a990c229_9.context = .yes ∧ e.party check_6fb6a990c229_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fb6a990c229_9.action = .yes ∧ qualification check_6fb6a990c229_9 e = .yes :=
  review_iff check_6fb6a990c229_9 e
example : tests check_6fb6a990c229_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十五条（节选）　建设工程合同的主要内容，应当包括工程内容、承包范围、建设工期、中间交工工程的开工和竣工时间、工程质量、工程造价、技术资料交付时间、材料和设备供应责任、拨款和结算、竣工验收、质量保修范围和质量保证期、双方相互协助的义务、违约责任、履约担保、争议解决方式等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11269947277d_25 : Rule :=
  ⟨"建设工程合同的主要内容，", "本分句依上下文确定的适用主体", "", "包括工程内容、承包范围、建设工期、中间交工工程的开工和竣工时间、工程质量、工程造价、技术资料交付时间、材料和设备供应责任、拨款和结算、竣工验收、质量保修范围和质量保证期、双方相互协助的义务、违约责任、履约担保、争议解决方式等", .duty⟩
theorem rule_11269947277d_25 (e : Evidence) :
    review check_11269947277d_25 e = outcome check_11269947277d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_11269947277d_25.context = .yes ∧ e.party check_11269947277d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11269947277d_25.action = .yes ∧ qualification check_11269947277d_25 e = .yes :=
  review_iff check_11269947277d_25 e
example : tests check_11269947277d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十六条（节选）　志愿者、志愿服务组织开展志愿服务活动，不得向志愿服务对象收取服务费用，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b53dc4842997_26 : Rule :=
  ⟨"志愿者、志愿服务组织开展志愿服务活动，", "本分句依上下文确定的适用主体", "", "向志愿服务对象收取服务费用", .ban⟩
theorem rule_b53dc4842997_26 (e : Evidence) :
    review check_b53dc4842997_26 e = outcome check_b53dc4842997_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b53dc4842997_26.context = .yes ∧ e.party check_b53dc4842997_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b53dc4842997_26.action = .yes ∧ qualification check_b53dc4842997_26 e = .yes :=
  review_iff check_b53dc4842997_26 e
example : tests check_b53dc4842997_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四条（节选）　对确需支持的经营性项目，主要采取资本金注入方式，也可以适当采取投资补助、贷款贴息等方式。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b1a2fea0e82d_4 : Rule :=
  ⟨"对确需支持的经营性项目，主要采取资本金注入方式，也", "本分句依上下文确定的适用主体", "", "适当采取投资补助、贷款贴息等方式", .choice⟩
theorem rule_b1a2fea0e82d_4 (e : Evidence) :
    review check_b1a2fea0e82d_4 e = outcome check_b1a2fea0e82d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1a2fea0e82d_4.context = .yes ∧ e.party check_b1a2fea0e82d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1a2fea0e82d_4.action = .yes ∧ qualification check_b1a2fea0e82d_4 e = .yes :=
  review_iff check_b1a2fea0e82d_4 e
example : tests check_b1a2fea0e82d_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第九条（节选）　因开展前款活动给农业、林业生产经营组织或者个人造成损失的，应当依法给予补偿。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ecb1b01eda90_9 : Rule :=
  ⟨"因开展前款活动给农业、林业生产经营组织或者个人造成损失的，", "本分句依上下文确定的适用主体", "依法", "给予补偿", .duty⟩
theorem rule_ecb1b01eda90_9 (e : Evidence) :
    review check_ecb1b01eda90_9 e = outcome check_ecb1b01eda90_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb1b01eda90_9.context = .yes ∧ e.party check_ecb1b01eda90_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb1b01eda90_9.action = .yes ∧ qualification check_ecb1b01eda90_9 e = .yes :=
  review_iff check_ecb1b01eda90_9 e
example : tests check_ecb1b01eda90_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十八条（节选）　殡葬服务单位对骨灰的存放、保管应当尽职尽责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64835e543afa_28 : Rule :=
  ⟨"殡葬服务单位对骨灰的存放、保管", "本分句依上下文确定的适用主体", "", "尽职尽责", .duty⟩
theorem rule_64835e543afa_28 (e : Evidence) :
    review check_64835e543afa_28 e = outcome check_64835e543afa_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_64835e543afa_28.context = .yes ∧ e.party check_64835e543afa_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64835e543afa_28.action = .yes ∧ qualification check_64835e543afa_28 e = .yes :=
  review_iff check_64835e543afa_28 e
example : tests check_64835e543afa_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十七条（节选）　安全管理人员和作业人员有权对本单位违法使用特种设备的行为向特种设备安全监督管理部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d171608ee244_27 : Rule :=
  ⟨"本条适用范围与共同条件", "安全管理人员和作业人员", "", "对本单位违法使用特种设备的行为向特种设备安全监督管理部门举报", .right⟩
theorem rule_d171608ee244_27 (e : Evidence) :
    review check_d171608ee244_27 e = outcome check_d171608ee244_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d171608ee244_27.context = .yes ∧ e.party check_d171608ee244_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d171608ee244_27.action = .yes ∧ qualification check_d171608ee244_27 e = .yes :=
  review_iff check_d171608ee244_27 e
example : tests check_d171608ee244_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第二十一条（节选）　电力设施所有人、管理人对危害电力设施的行为，有权予以制止，要求恢复原状、排除妨害、赔偿损失，并向有关部门报告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42d4e63e4bc2_21 : Rule :=
  ⟨"电力设施所有人、管理人对危害电力设施的行为，", "本分句依上下文确定的适用主体", "", "予以制止，要求恢复原状、排除妨害、赔偿损失，并向有关部门报告", .right⟩
theorem rule_42d4e63e4bc2_21 (e : Evidence) :
    review check_42d4e63e4bc2_21 e = outcome check_42d4e63e4bc2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_42d4e63e4bc2_21.context = .yes ∧ e.party check_42d4e63e4bc2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42d4e63e4bc2_21.action = .yes ∧ qualification check_42d4e63e4bc2_21 e = .yes :=
  review_iff check_42d4e63e4bc2_21 e
example : tests check_42d4e63e4bc2_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十八条（节选）　村民为生活自用，在区地质矿产主管部门指定的范围内，可以采挖少量只能用作普通建筑材料的砂、石、粘土，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9fb3963a707_18 : Rule :=
  ⟨"村民为生活自用，在区地质矿产主管部门指定的范围内，", "本分句依上下文确定的适用主体", "", "采挖少量只能用作普通建筑材料的砂、石、粘土", .choice⟩
theorem rule_f9fb3963a707_18 (e : Evidence) :
    review check_f9fb3963a707_18 e = outcome check_f9fb3963a707_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fb3963a707_18.context = .yes ∧ e.party check_f9fb3963a707_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fb3963a707_18.action = .yes ∧ qualification check_f9fb3963a707_18 e = .yes :=
  review_iff check_f9fb3963a707_18 e
example : tests check_f9fb3963a707_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十条（节选）　班线客运车辆应当按照许可的起讫地、日发班次下限和备案的途经路线运行，在起讫地客运站点和中途停靠地客运站点上下旅客，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b31ded5f9ff3_20 : Rule :=
  ⟨"班线客运车辆", "本分句依上下文确定的适用主体", "", "按照许可的起讫地、日发班次下限和备案的途经路线运行，在起讫地客运站点和中途停靠地客运站点上下旅客", .duty⟩
theorem rule_b31ded5f9ff3_20 (e : Evidence) :
    review check_b31ded5f9ff3_20 e = outcome check_b31ded5f9ff3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31ded5f9ff3_20.context = .yes ∧ e.party check_b31ded5f9ff3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31ded5f9ff3_20.action = .yes ∧ qualification check_b31ded5f9ff3_20 e = .yes :=
  review_iff check_b31ded5f9ff3_20 e
example : tests check_b31ded5f9ff3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
