import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三十二条（节选）　对经济社会发展有重大影响且与专利相关的项目，有关部门应当会同专利管理部门对项目所涉及的与技术相关的专利状况进行分析、评议，
会同办理
-/
def check_c490ba76abd3_32 : Rule := ⟨.joint, "对经济社会发展有重大影响且与专利相关的项目，有关部门", "会同专利管理部门", "对项目所涉及的与技术相关的专利状况进行分析、评议"⟩
theorem rule_c490ba76abd3_32 (e : Evidence) :
    review check_c490ba76abd3_32 e = .complete ↔ fulfilled check_c490ba76abd3_32 e :=
  complete_iff check_c490ba76abd3_32 e
example : tests check_c490ba76abd3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十八条（节选）　市、区县（自治县）中医药主管部门应当会同有关部门建立完善名中医评选、激励机制，
会同办理
-/
def check_d630eb2dfddc_38 : Rule := ⟨.joint, "市、区县（自治县）中医药主管部门", "会同有关部门", "建立完善名中医评选、激励机制"⟩
theorem rule_d630eb2dfddc_38 (e : Evidence) :
    review check_d630eb2dfddc_38 e = .complete ↔ fulfilled check_d630eb2dfddc_38 e :=
  complete_iff check_d630eb2dfddc_38 e
example : tests check_d630eb2dfddc_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十五条（节选）　市中医药主管部门、市药品监督管理部门应当会同市市场监督管理部门建立中医药标准化工作机制，
会同办理
-/
def check_d630eb2dfddc_55 : Rule := ⟨.joint, "市中医药主管部门、市药品监督管理部门", "会同市市场监督管理部门", "建立中医药标准化工作机制"⟩
theorem rule_d630eb2dfddc_55 (e : Evidence) :
    review check_d630eb2dfddc_55 e = .complete ↔ fulfilled check_d630eb2dfddc_55 e :=
  complete_iff check_d630eb2dfddc_55 e
example : tests check_d630eb2dfddc_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十条（节选）　市教育行政部门应当会同有关部门根据国家规定的办学标准和教育教学的需要，
会同办理
-/
def check_309203bf7c3a_20 : Rule := ⟨.joint, "市教育行政部门", "会同有关部门", "根据国家规定的办学标准和教育教学的需要"⟩
theorem rule_309203bf7c3a_20 (e : Evidence) :
    review check_309203bf7c3a_20 e = .complete ↔ fulfilled check_309203bf7c3a_20 e :=
  complete_iff check_309203bf7c3a_20 e
example : tests check_309203bf7c3a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十五条（节选）　区县（自治县）、乡镇人民政府应当每年向上一级人民政府报告巩固拓展脱贫攻坚成果、乡村振兴促进工作情况。
逐年办理
-/
def check_50f12768379e_65 : Rule := ⟨.period, "区县（自治县）、乡镇人民政府", "每年", "向上一级人民政府报告巩固拓展脱贫攻坚成果、乡村振兴促进工作情况"⟩
theorem rule_50f12768379e_65 (e : Evidence) :
    review check_50f12768379e_65 e = .complete ↔ fulfilled check_50f12768379e_65 e :=
  complete_iff check_50f12768379e_65 e
example : tests check_50f12768379e_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第二十一条（节选）　夫妻一方户籍地或者现居住地的乡镇人民政府、街道办事处或者村民委员会、居民委员会应当按照国家和本市规定办理生育登记。
依指定依据办理
-/
def check_300e74380f35_21 : Rule := ⟨.basis, "夫妻一方户籍地或者现居住地的乡镇人民政府、街道办事处或者村民委员会、居民委员会", "按照国家和本市规定", "办理生育登记"⟩
theorem rule_300e74380f35_21 (e : Evidence) :
    review check_300e74380f35_21 e = .complete ↔ fulfilled check_300e74380f35_21 e :=
  complete_iff check_300e74380f35_21 e
example : tests check_300e74380f35_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十一条（节选）　对办理时效有特定要求的代表建议、批评和意见，承办单位应当及时办理并答复代表。
及时办理
-/
def check_4dde4c1cf394_21 : Rule := ⟨.time, "对办理时效有特定要求的代表建议、批评和意见，承办单位", "及时", "办理并答复代表"⟩
theorem rule_4dde4c1cf394_21 (e : Evidence) :
    review check_4dde4c1cf394_21 e = .complete ↔ fulfilled check_4dde4c1cf394_21 e :=
  complete_iff check_4dde4c1cf394_21 e
example : tests check_4dde4c1cf394_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十九条（节选）　市人大常委会人代工委应当及时汇总代表建议、批评和意见答复函回执、承诺事项落实情况回执，
及时办理
-/
def check_4dde4c1cf394_29 : Rule := ⟨.time, "市人大常委会人代工委", "及时", "汇总代表建议、批评和意见答复函回执、承诺事项落实情况回执"⟩
theorem rule_4dde4c1cf394_29 (e : Evidence) :
    review check_4dde4c1cf394_29 e = .complete ↔ fulfilled check_4dde4c1cf394_29 e :=
  complete_iff check_4dde4c1cf394_29 e
example : tests check_4dde4c1cf394_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0
原文节选
第六条（节选）　本规定施行前市人民政府制定的规章设定的罚款与本规定不相符的，应当根据本规定予以修订，
依指定依据办理
-/
def check_376c74884b1c_6 : Rule := ⟨.basis, "本规定施行前市人民政府制定的规章设定的罚款与本规定不相符的，", "根据本规定", "予以修订"⟩
theorem rule_376c74884b1c_6 (e : Evidence) :
    review check_376c74884b1c_6 e = .complete ↔ fulfilled check_376c74884b1c_6 e :=
  complete_iff check_376c74884b1c_6 e
example : tests check_376c74884b1c_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十三条（节选）　市人大常委会关于重大事项的决议、决定，应当及时向社会公布。
及时办理
-/
def check_2fd623423ffc_13 : Rule := ⟨.time, "市人大常委会关于重大事项的决议、决定，", "及时", "向社会公布"⟩
theorem rule_2fd623423ffc_13 (e : Evidence) :
    review check_2fd623423ffc_13 e = .complete ↔ fulfilled check_2fd623423ffc_13 e :=
  complete_iff check_2fd623423ffc_13 e
example : tests check_2fd623423ffc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十七条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_e4757f3902c2_17 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_e4757f3902c2_17 (e : Evidence) :
    review check_e4757f3902c2_17 e = .complete ↔ fulfilled check_e4757f3902c2_17 e :=
  complete_iff check_e4757f3902c2_17 e
example : tests check_e4757f3902c2_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十二条（节选）　质询案办理结束，应当及时公布结果。
及时办理
-/
def check_e4757f3902c2_42 : Rule := ⟨.time, "质询案办理结束，", "及时", "公布结果"⟩
theorem rule_e4757f3902c2_42 (e : Evidence) :
    review check_e4757f3902c2_42 e = .complete ↔ fulfilled check_e4757f3902c2_42 e :=
  complete_iff check_e4757f3902c2_42 e
example : tests check_e4757f3902c2_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十七条（节选）　常委会通过的决议、决定和地方性法规等，应当及时在《重庆市人民代表大会常务委员会公报》、重庆人大网和《重庆日报》上公布。
及时办理
-/
def check_e4757f3902c2_47 : Rule := ⟨.time, "常委会通过的决议、决定和地方性法规等，", "及时", "在《重庆市人民代表大会常务委员会公报》、重庆人大网和《重庆日报》上公布"⟩
theorem rule_e4757f3902c2_47 (e : Evidence) :
    review check_e4757f3902c2_47 e = .complete ↔ fulfilled check_e4757f3902c2_47 e :=
  complete_iff check_e4757f3902c2_47 e
example : tests check_e4757f3902c2_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十一条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_d51fe30272d4_41 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_d51fe30272d4_41 (e : Evidence) :
    review check_d51fe30272d4_41 e = .complete ↔ fulfilled check_d51fe30272d4_41 e :=
  complete_iff check_d51fe30272d4_41 e
example : tests check_d51fe30272d4_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十二条（节选）　市公共资源交易监督管理部门应当会同有关部门加强公共资源交易监管和指导，
会同办理
-/
def check_f5a18c8da102_12 : Rule := ⟨.joint, "市公共资源交易监督管理部门", "会同有关部门", "加强公共资源交易监管和指导"⟩
theorem rule_f5a18c8da102_12 (e : Evidence) :
    review check_f5a18c8da102_12 e = .complete ↔ fulfilled check_f5a18c8da102_12 e :=
  complete_iff check_f5a18c8da102_12 e
example : tests check_f5a18c8da102_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十五条（节选）　行政许可事项依法实行清单管理制度，市人民政府应当及时向社会公布清单并实行动态调整，
及时办理
-/
def check_f5a18c8da102_45 : Rule := ⟨.time, "行政许可事项依法实行清单管理制度，市人民政府", "及时", "向社会公布清单并实行动态调整"⟩
theorem rule_f5a18c8da102_45 (e : Evidence) :
    review check_f5a18c8da102_45 e = .complete ↔ fulfilled check_f5a18c8da102_45 e :=
  complete_iff check_f5a18c8da102_45 e
example : tests check_f5a18c8da102_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第三十五条（节选）　重要用电人和对供电可靠性有特殊要求的用电人，应当根据有关规定配备多路电源、自备电源或采取非电性质应急保安措施。
依指定依据办理
-/
def check_9b38fdc929af_35 : Rule := ⟨.basis, "重要用电人和对供电可靠性有特殊要求的用电人，", "根据有关规定", "配备多路电源、自备电源或采取非电性质应急保安措施"⟩
theorem rule_9b38fdc929af_35 (e : Evidence) :
    review check_9b38fdc929af_35 e = .complete ↔ fulfilled check_9b38fdc929af_35 e :=
  complete_iff check_9b38fdc929af_35 e
example : tests check_9b38fdc929af_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十一条（节选）　供电企业应当按照国家和本市规定履行电力普遍服务义务。
依指定依据办理
-/
def check_9b38fdc929af_41 : Rule := ⟨.basis, "供电企业", "按照国家和本市规定", "履行电力普遍服务义务"⟩
theorem rule_9b38fdc929af_41 (e : Evidence) :
    review check_9b38fdc929af_41 e = .complete ↔ fulfilled check_9b38fdc929af_41 e :=
  complete_iff check_9b38fdc929af_41 e
example : tests check_9b38fdc929af_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十七条（节选）　人民代表大会常务委员会信访工作机构对收到的重要信访事项，应当依照法律、法规或者相关规定进行督办。
依指定依据办理
-/
def check_1c2cf33144fc_27 : Rule := ⟨.basis, "人民代表大会常务委员会信访工作机构对收到的重要信访事项，", "依照法律、法规或者相关规定", "进行督办"⟩
theorem rule_1c2cf33144fc_27 (e : Evidence) :
    review check_1c2cf33144fc_27 e = .complete ↔ fulfilled check_1c2cf33144fc_27 e :=
  complete_iff check_1c2cf33144fc_27 e
example : tests check_1c2cf33144fc_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第三十条（节选）　情况重大、紧急的，应当及时提出建议，
及时办理
-/
def check_1c2cf33144fc_30 : Rule := ⟨.time, "情况重大、紧急的，", "及时", "提出建议"⟩
theorem rule_1c2cf33144fc_30 (e : Evidence) :
    review check_1c2cf33144fc_30 e = .complete ↔ fulfilled check_1c2cf33144fc_30 e :=
  complete_iff check_1c2cf33144fc_30 e
example : tests check_1c2cf33144fc_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十七条（节选）　停车场的管理者或者信息服务企业应当按照相关法律法规规定履行数据安全保护义务，
依指定依据办理
-/
def check_6771ebc2688f_27 : Rule := ⟨.basis, "停车场的管理者或者信息服务企业", "按照相关法律法规规定", "履行数据安全保护义务"⟩
theorem rule_6771ebc2688f_27 (e : Evidence) :
    review check_6771ebc2688f_27 e = .complete ↔ fulfilled check_6771ebc2688f_27 e :=
  complete_iff check_6771ebc2688f_27 e
example : tests check_6771ebc2688f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三十七条（节选）　临时停车场经营期间出现重大安全隐患或者土地开工建设等情况的，应当立即停止经营，
立即办理
-/
def check_6771ebc2688f_37 : Rule := ⟨.time, "临时停车场经营期间出现重大安全隐患或者土地开工建设等情况的，", "立即", "停止经营"⟩
theorem rule_6771ebc2688f_37 (e : Evidence) :
    review check_6771ebc2688f_37 e = .complete ↔ fulfilled check_6771ebc2688f_37 e :=
  complete_iff check_6771ebc2688f_37 e
example : tests check_6771ebc2688f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三十九条（节选）　重大节假日、重大赛事和活动结束后应当立即自行撤除，
立即办理
-/
def check_6771ebc2688f_39 : Rule := ⟨.time, "重大节假日、重大赛事和活动结束后", "立即", "自行撤除"⟩
theorem rule_6771ebc2688f_39 (e : Evidence) :
    review check_6771ebc2688f_39 e = .complete ↔ fulfilled check_6771ebc2688f_39 e :=
  complete_iff check_6771ebc2688f_39 e
example : tests check_6771ebc2688f_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十一条（节选）　市人民政府应当每年举办全民健身运动会，
逐年办理
-/
def check_324ff434fc20_11 : Rule := ⟨.period, "市人民政府", "每年", "举办全民健身运动会"⟩
theorem rule_324ff434fc20_11 (e : Evidence) :
    review check_324ff434fc20_11 e = .complete ↔ fulfilled check_324ff434fc20_11 e :=
  complete_iff check_324ff434fc20_11 e
example : tests check_324ff434fc20_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十二条（节选）　体育主管部门应当定期发布科学健身指南，
周期办理
-/
def check_324ff434fc20_32 : Rule := ⟨.period, "体育主管部门", "定期", "发布科学健身指南"⟩
theorem rule_324ff434fc20_32 (e : Evidence) :
    review check_324ff434fc20_32 e = .complete ↔ fulfilled check_324ff434fc20_32 e :=
  complete_iff check_324ff434fc20_32 e
example : tests check_324ff434fc20_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十八条（节选）　由于交通管制、城市建设、重大社会活动、公共突发事件等影响公共汽车线路正常运营的，道路运输管理机构和经营企业应当及时向社会公告相关线路的变更、暂停情况，
及时办理
-/
def check_e8bbcef12b25_38 : Rule := ⟨.time, "由于交通管制、城市建设、重大社会活动、公共突发事件等影响公共汽车线路正常运营的，道路运输管理机构和经营企业", "及时", "向社会公告相关线路的变更、暂停情况"⟩
theorem rule_e8bbcef12b25_38 (e : Evidence) :
    review check_e8bbcef12b25_38 e = .complete ↔ fulfilled check_e8bbcef12b25_38 e :=
  complete_iff check_e8bbcef12b25_38 e
example : tests check_e8bbcef12b25_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十二条（节选）　发现公路损毁、有影响交通安全的障碍物或者设施未正常使用的，应当及时设置警示标志，
及时办理
-/
def check_bd6e978d743a_12 : Rule := ⟨.time, "发现公路损毁、有影响交通安全的障碍物或者设施未正常使用的，", "及时", "设置警示标志"⟩
theorem rule_bd6e978d743a_12 (e : Evidence) :
    review check_bd6e978d743a_12 e = .complete ↔ fulfilled check_bd6e978d743a_12 e :=
  complete_iff check_bd6e978d743a_12 e
example : tests check_bd6e978d743a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十二条（节选）　公路管理机构应当及时依法处理。
及时办理
-/
def check_bd6e978d743a_32 : Rule := ⟨.time, "公路管理机构", "及时", "依法处理"⟩
theorem rule_bd6e978d743a_32 (e : Evidence) :
    review check_bd6e978d743a_32 e = .complete ↔ fulfilled check_bd6e978d743a_32 e :=
  complete_iff check_bd6e978d743a_32 e
example : tests check_bd6e978d743a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十二条（节选）　市公路管理机构应当及时派员到场，
及时办理
-/
def check_bd6e978d743a_42 : Rule := ⟨.time, "市公路管理机构", "及时", "派员到场"⟩
theorem rule_bd6e978d743a_42 (e : Evidence) :
    review check_bd6e978d743a_42 e = .complete ↔ fulfilled check_bd6e978d743a_42 e :=
  complete_iff check_bd6e978d743a_42 e
example : tests check_bd6e978d743a_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十六条（节选）　公路管理机构、高速公路经营企业应当定期对公路、公路附属设施等进行检查、监控，
周期办理
-/
def check_bd6e978d743a_46 : Rule := ⟨.period, "公路管理机构、高速公路经营企业", "定期", "对公路、公路附属设施等进行检查、监控"⟩
theorem rule_bd6e978d743a_46 (e : Evidence) :
    review check_bd6e978d743a_46 e = .complete ↔ fulfilled check_bd6e978d743a_46 e :=
  complete_iff check_bd6e978d743a_46 e
example : tests check_bd6e978d743a_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十二条（节选）　维修质量不合格的，维修者应当免费重新修理；
免费办理
-/
def check_546193f402a3_22 : Rule := ⟨.free, "维修质量不合格的，维修者", "免费", "重新修理"⟩
theorem rule_546193f402a3_22 (e : Evidence) :
    review check_546193f402a3_22 e = .complete ↔ fulfilled check_546193f402a3_22 e :=
  complete_iff check_546193f402a3_22 e
example : tests check_546193f402a3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十条（节选）　确认为农村集体经济组织所有的资产，相关部门应当及时移交资产，
及时办理
-/
def check_10fd189dace9_10 : Rule := ⟨.time, "确认为农村集体经济组织所有的资产，相关部门", "及时", "移交资产"⟩
theorem rule_10fd189dace9_10 (e : Evidence) :
    review check_10fd189dace9_10 e = .complete ↔ fulfilled check_10fd189dace9_10 e :=
  complete_iff check_10fd189dace9_10 e
example : tests check_10fd189dace9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第十六条（节选）　设置政府举办的医疗机构，申请人应当按照机构编制管理规定办理相关手续。
依指定依据办理
-/
def check_7f757487f8e1_16 : Rule := ⟨.basis, "设置政府举办的医疗机构，申请人", "按照机构编制管理规定", "办理相关手续"⟩
theorem rule_7f757487f8e1_16 (e : Evidence) :
    review check_7f757487f8e1_16 e = .complete ↔ fulfilled check_7f757487f8e1_16 e :=
  complete_iff check_7f757487f8e1_16 e
example : tests check_7f757487f8e1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二十二条（节选）　诊所应当按照国家规定向所在地的区县（自治县）卫生健康主管部门备案。
依指定依据办理
-/
def check_7f757487f8e1_22 : Rule := ⟨.basis, "诊所", "按照国家规定", "向所在地的区县（自治县）卫生健康主管部门备案"⟩
theorem rule_7f757487f8e1_22 (e : Evidence) :
    review check_7f757487f8e1_22 e = .complete ↔ fulfilled check_7f757487f8e1_22 e :=
  complete_iff check_7f757487f8e1_22 e
example : tests check_7f757487f8e1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十七条（节选）　区县（自治县）人民政府应当定期对本行政区域内的历史文化资源开展普查工作；
周期办理
-/
def check_ddf2fb5a196c_17 : Rule := ⟨.period, "区县（自治县）人民政府", "定期", "对本行政区域内的历史文化资源开展普查工作"⟩
theorem rule_ddf2fb5a196c_17 (e : Evidence) :
    review check_ddf2fb5a196c_17 e = .complete ↔ fulfilled check_ddf2fb5a196c_17 e :=
  complete_iff check_ddf2fb5a196c_17 e
example : tests check_ddf2fb5a196c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十八条（节选）　监督检查部门调查涉嫌不正当竞争行为，被调查的经营者、利害关系人以及其他有关组织、个人应当如实提供有关资料或者情况，
如实提供
-/
def check_1e0c451093a7_18 : Rule := ⟨.truthful, "监督检查部门调查涉嫌不正当竞争行为，被调查的经营者、利害关系人以及其他有关组织、个人", "如实", "提供有关资料或者情况"⟩
theorem rule_1e0c451093a7_18 (e : Evidence) :
    review check_1e0c451093a7_18 e = .complete ↔ fulfilled check_1e0c451093a7_18 e :=
  complete_iff check_1e0c451093a7_18 e
example : tests check_1e0c451093a7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第十三条（节选）　涉密人员未经审批出境的，所在单位发现后应当立即向国家安全机关报告，
立即办理
-/
def check_60242b3cbdaf_13 : Rule := ⟨.time, "涉密人员未经审批出境的，所在单位发现后", "立即", "向国家安全机关报告"⟩
theorem rule_60242b3cbdaf_13 (e : Evidence) :
    review check_60242b3cbdaf_13 e = .complete ↔ fulfilled check_60242b3cbdaf_13 e :=
  complete_iff check_60242b3cbdaf_13 e
example : tests check_60242b3cbdaf_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第十五条（节选）　发现通过网络窃取国家秘密、泄露国家秘密、搜集情报、干扰破坏关键信息基础设施等行为的，网络运营者应当立即停止传输，
立即办理
-/
def check_60242b3cbdaf_15 : Rule := ⟨.time, "发现通过网络窃取国家秘密、泄露国家秘密、搜集情报、干扰破坏关键信息基础设施等行为的，网络运营者", "立即", "停止传输"⟩
theorem rule_60242b3cbdaf_15 (e : Evidence) :
    review check_60242b3cbdaf_15 e = .complete ↔ fulfilled check_60242b3cbdaf_15 e :=
  complete_iff check_60242b3cbdaf_15 e
example : tests check_60242b3cbdaf_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十一条（节选）　司法鉴定机构收到人民法院出庭作证通知书后，应当及时通知并支持司法鉴定人出庭作证，
及时办理
-/
def check_7ec003e486ca_41 : Rule := ⟨.time, "司法鉴定机构收到人民法院出庭作证通知书后，", "及时", "通知并支持司法鉴定人出庭作证"⟩
theorem rule_7ec003e486ca_41 (e : Evidence) :
    review check_7ec003e486ca_41 e = .complete ↔ fulfilled check_7ec003e486ca_41 e :=
  complete_iff check_7ec003e486ca_41 e
example : tests check_7ec003e486ca_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十二条（节选）　办案机关、人民调解组织、仲裁机构、公证机构等鉴定意见书使用单位，发现司法鉴定机构、司法鉴定人有违法违规行为的，应当及时通报司法行政部门。
及时办理
-/
def check_7ec003e486ca_42 : Rule := ⟨.time, "办案机关、人民调解组织、仲裁机构、公证机构等鉴定意见书使用单位，发现司法鉴定机构、司法鉴定人有违法违规行为的，", "及时", "通报司法行政部门"⟩
theorem rule_7ec003e486ca_42 (e : Evidence) :
    review check_7ec003e486ca_42 e = .complete ↔ fulfilled check_7ec003e486ca_42 e :=
  complete_iff check_7ec003e486ca_42 e
example : tests check_7ec003e486ca_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十一条（节选）　提请人大常委会审议的撤销职务案，提名人必须书面报告人大常委会，
书面方式
-/
def check_d247b3f1c772_31 : Rule := ⟨.written, "提请人大常委会审议的撤销职务案，提名人", "书面", "报告人大常委会"⟩
theorem rule_d247b3f1c772_31 (e : Evidence) :
    review check_d247b3f1c772_31 e = .complete ↔ fulfilled check_d247b3f1c772_31 e :=
  complete_iff check_d247b3f1c772_31 e
example : tests check_d247b3f1c772_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十六条（节选）　以电子信息形式为载体的考试，应当按照国家有关电子信息保密规定实施严格的保密防范措施。
依指定依据办理
-/
def check_dcc49163d979_36 : Rule := ⟨.basis, "以电子信息形式为载体的考试，", "按照国家有关电子信息保密规定", "实施严格的保密防范措施"⟩
theorem rule_dcc49163d979_36 (e : Evidence) :
    review check_dcc49163d979_36 e = .complete ↔ fulfilled check_dcc49163d979_36 e :=
  complete_iff check_dcc49163d979_36 e
example : tests check_dcc49163d979_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第四十条（节选）　发生国家教育考试信息泄密和试卷被窃、损毁、涂改等重大事件，教育考试机构应当及时报告上级教育行政部门和上级教育考试机构。
及时办理
-/
def check_dcc49163d979_40 : Rule := ⟨.time, "发生国家教育考试信息泄密和试卷被窃、损毁、涂改等重大事件，教育考试机构", "及时", "报告上级教育行政部门和上级教育考试机构"⟩
theorem rule_dcc49163d979_40 (e : Evidence) :
    review check_dcc49163d979_40 e = .complete ↔ fulfilled check_dcc49163d979_40 e :=
  complete_iff check_dcc49163d979_40 e
example : tests check_dcc49163d979_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第九条（节选）　接到举报的有关人民政府、区县（自治县）房屋征收部门和其他有关部门对举报应当及时核实、处理。
及时办理
-/
def check_5ece454ddfa6_9 : Rule := ⟨.time, "接到举报的有关人民政府、区县（自治县）房屋征收部门和其他有关部门对举报", "及时", "核实、处理"⟩
theorem rule_5ece454ddfa6_9 (e : Evidence) :
    review check_5ece454ddfa6_9 e = .complete ↔ fulfilled check_5ece454ddfa6_9 e :=
  complete_iff check_5ece454ddfa6_9 e
example : tests check_5ece454ddfa6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第十八条（节选）　国防动员潜力统计调查工作人员应当如实收集、报送统计调查资料，
如实提供
-/
def check_b2f111a027c4_18 : Rule := ⟨.truthful, "国防动员潜力统计调查工作人员", "如实", "收集、报送统计调查资料"⟩
theorem rule_b2f111a027c4_18 (e : Evidence) :
    review check_b2f111a027c4_18 e = .complete ↔ fulfilled check_b2f111a027c4_18 e :=
  complete_iff check_b2f111a027c4_18 e
example : tests check_b2f111a027c4_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十五条（节选）　土地房屋征收范围确定后，征收部门应当书面通知登记机构暂停办理相关登记，
书面方式
-/
def check_093e81c0475a_75 : Rule := ⟨.written, "土地房屋征收范围确定后，征收部门", "书面", "通知登记机构暂停办理相关登记"⟩
theorem rule_093e81c0475a_75 (e : Evidence) :
    review check_093e81c0475a_75 e = .complete ↔ fulfilled check_093e81c0475a_75 e :=
  complete_iff check_093e81c0475a_75 e
example : tests check_093e81c0475a_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十九条（节选）　市、区县（自治县）人民政府应当按照国家规定安排建设用地指标，
依指定依据办理
-/
def check_22e4e7aa1373_59 : Rule := ⟨.basis, "市、区县（自治县）人民政府", "按照国家规定", "安排建设用地指标"⟩
theorem rule_22e4e7aa1373_59 (e : Evidence) :
    review check_22e4e7aa1373_59 e = .complete ↔ fulfilled check_22e4e7aa1373_59 e :=
  complete_iff check_22e4e7aa1373_59 e
example : tests check_22e4e7aa1373_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十七条（节选）　市人民代表大会专门委员会之间对法规草案的重要问题意见不一致的，主任会议应当及时听取情况汇报，
及时办理
-/
def check_6e1533977beb_47 : Rule := ⟨.time, "市人民代表大会专门委员会之间对法规草案的重要问题意见不一致的，主任会议", "及时", "听取情况汇报"⟩
theorem rule_6e1533977beb_47 (e : Evidence) :
    review check_6e1533977beb_47 e = .complete ↔ fulfilled check_6e1533977beb_47 e :=
  complete_iff check_6e1533977beb_47 e
example : tests check_6e1533977beb_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会通过的法规分别由市人民代表大会主席团或者市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等应当及时在市人民代表大会常务委员会公报、《重庆日报》和重庆人大网上刊载。
及时办理
-/
def check_6e1533977beb_58 : Rule := ⟨.time, "市人民代表大会及其常务委员会通过的法规分别由市人民代表大会主席团或者市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等", "及时", "在市人民代表大会常务委员会公报、《重庆日报》和重庆人大网上刊载"⟩
theorem rule_6e1533977beb_58 (e : Evidence) :
    review check_6e1533977beb_58 e = .complete ↔ fulfilled check_6e1533977beb_58 e :=
  complete_iff check_6e1533977beb_58 e
example : tests check_6e1533977beb_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十九条（节选）　自治条例和单行条例报经批准后，由自治县人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等应当及时在自治县人民代表大会常务委员会公报和自治县公众信息网上刊载。
及时办理
-/
def check_6e1533977beb_59 : Rule := ⟨.time, "自治条例和单行条例报经批准后，由自治县人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等", "及时", "在自治县人民代表大会常务委员会公报和自治县公众信息网上刊载"⟩
theorem rule_6e1533977beb_59 (e : Evidence) :
    review check_6e1533977beb_59 e = .complete ↔ fulfilled check_6e1533977beb_59 e :=
  complete_iff check_6e1533977beb_59 e
example : tests check_6e1533977beb_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第十条（节选）　设立地方金融组织，应当按照法律、行政法规和国家有关规定确定的条件、程序，
依指定依据办理
-/
def check_c676c9272f7e_10 : Rule := ⟨.basis, "设立地方金融组织，", "按照法律、行政法规和国家有关规定", "确定的条件、程序"⟩
theorem rule_c676c9272f7e_10 (e : Evidence) :
    review check_c676c9272f7e_10 e = .complete ↔ fulfilled check_c676c9272f7e_10 e :=
  complete_iff check_c676c9272f7e_10 e
example : tests check_c676c9272f7e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十四条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，区县（自治县）人民政府应当及时划定为地质灾害危险区，
及时办理
-/
def check_f7dc296989df_24 : Rule := ⟨.time, "对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，区县（自治县）人民政府", "及时", "划定为地质灾害危险区"⟩
theorem rule_f7dc296989df_24 (e : Evidence) :
    review check_f7dc296989df_24 e = .complete ↔ fulfilled check_f7dc296989df_24 e :=
  complete_iff check_f7dc296989df_24 e
example : tests check_f7dc296989df_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十六条（节选）　地质灾害险情已经消除或者得到有效控制的，区县（自治县）人民政府应当及时撤销原划定的地质灾害危险区，
及时办理
-/
def check_f7dc296989df_26 : Rule := ⟨.time, "地质灾害险情已经消除或者得到有效控制的，区县（自治县）人民政府", "及时", "撤销原划定的地质灾害危险区"⟩
theorem rule_f7dc296989df_26 (e : Evidence) :
    review check_f7dc296989df_26 e = .complete ↔ fulfilled check_f7dc296989df_26 e :=
  complete_iff check_f7dc296989df_26 e
example : tests check_f7dc296989df_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十八条（节选）　编制地质灾害易发区内的国土空间规划及在地质灾害易发区内进行工程建设，应当按照国家和本市有关规定进行地质灾害危险性评估。
依指定依据办理
-/
def check_f7dc296989df_28 : Rule := ⟨.basis, "编制地质灾害易发区内的国土空间规划及在地质灾害易发区内进行工程建设，", "按照国家和本市有关规定", "进行地质灾害危险性评估"⟩
theorem rule_f7dc296989df_28 (e : Evidence) :
    review check_f7dc296989df_28 e = .complete ↔ fulfilled check_f7dc296989df_28 e :=
  complete_iff check_f7dc296989df_28 e
example : tests check_f7dc296989df_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十六条（节选）　有关地方人民政府应当及时将灾情或者险情及其发展趋势等信息报告上级人民政府。
及时办理
-/
def check_f7dc296989df_36 : Rule := ⟨.time, "有关地方人民政府", "及时", "将灾情或者险情及其发展趋势等信息报告上级人民政府"⟩
theorem rule_f7dc296989df_36 (e : Evidence) :
    review check_f7dc296989df_36 e = .complete ↔ fulfilled check_f7dc296989df_36 e :=
  complete_iff check_f7dc296989df_36 e
example : tests check_f7dc296989df_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十二条（节选）　规划自然资源主管部门应当按照国家有关规定加强监督管理。
依指定依据办理
-/
def check_f7dc296989df_42 : Rule := ⟨.basis, "规划自然资源主管部门", "按照国家有关规定", "加强监督管理"⟩
theorem rule_f7dc296989df_42 (e : Evidence) :
    review check_f7dc296989df_42 e = .complete ↔ fulfilled check_f7dc296989df_42 e :=
  complete_iff check_f7dc296989df_42 e
example : tests check_f7dc296989df_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十六条（节选）　国家机关、企业事业单位和其他组织应当如实提供最低生活保障所需的相关证明材料。
如实提供
-/
def check_5d91112b9b8a_16 : Rule := ⟨.truthful, "国家机关、企业事业单位和其他组织", "如实", "提供最低生活保障所需的相关证明材料"⟩
theorem rule_5d91112b9b8a_16 (e : Evidence) :
    review check_5d91112b9b8a_16 e = .complete ↔ fulfilled check_5d91112b9b8a_16 e :=
  complete_iff check_5d91112b9b8a_16 e
example : tests check_5d91112b9b8a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十四条（节选）　对被举报的采用虚报、隐瞒、伪造等手段骗取最低生活保障金以及拒绝、阻碍居民依法获得最低生活保障等行为应当及时进行查处。
及时办理
-/
def check_5d91112b9b8a_34 : Rule := ⟨.time, "对被举报的采用虚报、隐瞒、伪造等手段骗取最低生活保障金以及拒绝、阻碍居民依法获得最低生活保障等行为", "及时", "进行查处"⟩
theorem rule_5d91112b9b8a_34 (e : Evidence) :
    review check_5d91112b9b8a_34 e = .complete ↔ fulfilled check_5d91112b9b8a_34 e :=
  complete_iff check_5d91112b9b8a_34 e
example : tests check_5d91112b9b8a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十一条（节选）　城乡规划主管部门或者其他有关部门应当及时受理并查处。
及时办理
-/
def check_be7bfb6ca5d0_11 : Rule := ⟨.time, "城乡规划主管部门或者其他有关部门", "及时", "受理并查处"⟩
theorem rule_be7bfb6ca5d0_11 (e : Evidence) :
    review check_be7bfb6ca5d0_11 e = .complete ↔ fulfilled check_be7bfb6ca5d0_11 e :=
  complete_iff check_be7bfb6ca5d0_11 e
example : tests check_be7bfb6ca5d0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第三十一条（节选）　价格主管部门制定或者调整供水价格，应当按照价格听证的有关规定开展听证，
依指定依据办理
-/
def check_53c41b5a7915_31 : Rule := ⟨.basis, "价格主管部门制定或者调整供水价格，", "按照价格听证的有关规定", "开展听证"⟩
theorem rule_53c41b5a7915_31 (e : Evidence) :
    review check_53c41b5a7915_31 e = .complete ↔ fulfilled check_53c41b5a7915_31 e :=
  complete_iff check_53c41b5a7915_31 e
example : tests check_53c41b5a7915_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十四条（节选）　城市园林绿化养护管理责任单位和树权单位，应当定期对树木进行修枝整形，
周期办理
-/
def check_11d468cecb90_44 : Rule := ⟨.period, "城市园林绿化养护管理责任单位和树权单位，", "定期", "对树木进行修枝整形"⟩
theorem rule_11d468cecb90_44 (e : Evidence) :
    review check_11d468cecb90_44 e = .complete ↔ fulfilled check_11d468cecb90_44 e :=
  complete_iff check_11d468cecb90_44 e
example : tests check_11d468cecb90_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第二十条（节选）　房地产开发企业应当依照法律、法规的规定对其开发建设的房地产开发项目质量安全负责。
依指定依据办理
-/
def check_3f74a22250d8_20 : Rule := ⟨.basis, "房地产开发企业", "依照法律、法规的规定", "对其开发建设的房地产开发项目质量安全负责"⟩
theorem rule_3f74a22250d8_20 (e : Evidence) :
    review check_3f74a22250d8_20 e = .complete ↔ fulfilled check_3f74a22250d8_20 e :=
  complete_iff check_3f74a22250d8_20 e
example : tests check_3f74a22250d8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第二十二条（节选）　相关专业经营服务单位应当按照国家和本市的规定对基本生活配套设施进行验收。
依指定依据办理
-/
def check_3f74a22250d8_22 : Rule := ⟨.basis, "相关专业经营服务单位", "按照国家和本市的规定", "对基本生活配套设施进行验收"⟩
theorem rule_3f74a22250d8_22 (e : Evidence) :
    review check_3f74a22250d8_22 e = .complete ↔ fulfilled check_3f74a22250d8_22 e :=
  complete_iff check_3f74a22250d8_22 e
example : tests check_3f74a22250d8_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第十五条（节选）　城市管线依附于城市道路建设的，道路建设单位应当会同管线建设单位按照管线建设工程和道路设计综合图，
会同办理
-/
def check_7b5d1b11c9b6_15 : Rule := ⟨.joint, "城市管线依附于城市道路建设的，道路建设单位", "会同管线建设单位", "按照管线建设工程和道路设计综合图"⟩
theorem rule_7b5d1b11c9b6_15 (e : Evidence) :
    review check_7b5d1b11c9b6_15 e = .complete ↔ fulfilled check_7b5d1b11c9b6_15 e :=
  complete_iff check_7b5d1b11c9b6_15 e
example : tests check_7b5d1b11c9b6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十四条（节选）　预购商品房再转让的，预购人应当书面告知预售人，
书面方式
-/
def check_5ac1555f3637_24 : Rule := ⟨.written, "预购商品房再转让的，预购人", "书面", "告知预售人"⟩
theorem rule_5ac1555f3637_24 (e : Evidence) :
    review check_5ac1555f3637_24 e = .complete ↔ fulfilled check_5ac1555f3637_24 e :=
  complete_iff check_5ac1555f3637_24 e
example : tests check_5ac1555f3637_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十九条（节选）　抵押权存续期间，抵押房地产需要被征收的，抵押人应当及时通知抵押权人，
及时办理
-/
def check_5ac1555f3637_29 : Rule := ⟨.time, "抵押权存续期间，抵押房地产需要被征收的，抵押人", "及时", "通知抵押权人"⟩
theorem rule_5ac1555f3637_29 (e : Evidence) :
    review check_5ac1555f3637_29 e = .complete ↔ fulfilled check_5ac1555f3637_29 e :=
  complete_iff check_5ac1555f3637_29 e
example : tests check_5ac1555f3637_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十五条（节选）　经房地产经纪机构居间或者代理的房屋买卖，应当按照有关规定实行网上签约。
依指定依据办理
-/
def check_5ac1555f3637_45 : Rule := ⟨.basis, "经房地产经纪机构居间或者代理的房屋买卖，", "按照有关规定", "实行网上签约"⟩
theorem rule_5ac1555f3637_45 (e : Evidence) :
    review check_5ac1555f3637_45 e = .complete ↔ fulfilled check_5ac1555f3637_45 e :=
  complete_iff check_5ac1555f3637_45 e
example : tests check_5ac1555f3637_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十五条（节选）　基层法律服务工作者、基层法律服务所应当按照有关规定履行法律援助义务，
依指定依据办理
-/
def check_6ddbca4bca15_25 : Rule := ⟨.basis, "基层法律服务工作者、基层法律服务所", "按照有关规定", "履行法律援助义务"⟩
theorem rule_6ddbca4bca15_25 (e : Evidence) :
    review check_6ddbca4bca15_25 e = .complete ↔ fulfilled check_6ddbca4bca15_25 e :=
  complete_iff check_6ddbca4bca15_25 e
example : tests check_6ddbca4bca15_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十条（节选）　未达到国家大气环境质量标准的，市、区县（自治县）人民政府应当及时编制限期达标规划并向社会公开，
及时办理
-/
def check_01c5111672d9_10 : Rule := ⟨.time, "未达到国家大气环境质量标准的，市、区县（自治县）人民政府", "及时", "编制限期达标规划并向社会公开"⟩
theorem rule_01c5111672d9_10 (e : Evidence) :
    review check_01c5111672d9_10 e = .complete ↔ fulfilled check_01c5111672d9_10 e :=
  complete_iff check_01c5111672d9_10 e
example : tests check_01c5111672d9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十五条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照有关规定执行排污许可制度，
依指定依据办理
-/
def check_01c5111672d9_15 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照有关规定", "执行排污许可制度"⟩
theorem rule_01c5111672d9_15 (e : Evidence) :
    review check_01c5111672d9_15 e = .complete ↔ fulfilled check_01c5111672d9_15 e :=
  complete_iff check_01c5111672d9_15 e
example : tests check_01c5111672d9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十六条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照有关规定设置大气污染物监测点位和采样平台，
依指定依据办理
-/
def check_01c5111672d9_16 : Rule := ⟨.basis, "实行排污许可管理的企业事业单位和其他生产经营者，", "按照有关规定", "设置大气污染物监测点位和采样平台"⟩
theorem rule_01c5111672d9_16 (e : Evidence) :
    review check_01c5111672d9_16 e = .complete ↔ fulfilled check_01c5111672d9_16 e :=
  complete_iff check_01c5111672d9_16 e
example : tests check_01c5111672d9_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十二条（节选）　市发展改革部门应当会同有关部门确定本市燃煤消耗总量控制目标，
会同办理
-/
def check_01c5111672d9_32 : Rule := ⟨.joint, "市发展改革部门", "会同有关部门", "确定本市燃煤消耗总量控制目标"⟩
theorem rule_01c5111672d9_32 (e : Evidence) :
    review check_01c5111672d9_32 e = .complete ↔ fulfilled check_01c5111672d9_32 e :=
  complete_iff check_01c5111672d9_32 e
example : tests check_01c5111672d9_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第三十七条（节选）　价格主管部门应当会同天然气管理部门实施天然气价格改革，
会同办理
-/
def check_bb459f0b56b4_37 : Rule := ⟨.joint, "价格主管部门", "会同天然气管理部门", "实施天然气价格改革"⟩
theorem rule_bb459f0b56b4_37 (e : Evidence) :
    review check_bb459f0b56b4_37 e = .complete ↔ fulfilled check_bb459f0b56b4_37 e :=
  complete_iff check_bb459f0b56b4_37 e
example : tests check_bb459f0b56b4_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第二十一条（节选）　危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位应当按照国家有关规定配备注册安全工程师从事安全生产管理工作。
依指定依据办理
-/
def check_a76a38920ba6_21 : Rule := ⟨.basis, "危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位", "按照国家有关规定", "配备注册安全工程师从事安全生产管理工作"⟩
theorem rule_a76a38920ba6_21 (e : Evidence) :
    review check_a76a38920ba6_21 e = .complete ↔ fulfilled check_a76a38920ba6_21 e :=
  complete_iff check_a76a38920ba6_21 e
example : tests check_a76a38920ba6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十二条（节选）　负有安全生产监督管理职责的部门收到报告、举报应当及时组织核查并依法处理，
及时办理
-/
def check_a76a38920ba6_52 : Rule := ⟨.time, "负有安全生产监督管理职责的部门收到报告、举报", "及时", "组织核查并依法处理"⟩
theorem rule_a76a38920ba6_52 (e : Evidence) :
    review check_a76a38920ba6_52 e = .complete ↔ fulfilled check_a76a38920ba6_52 e :=
  complete_iff check_a76a38920ba6_52 e
example : tests check_a76a38920ba6_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十二条（节选）　代表迁出或者调离本行政区域，应当及时书面告知原选区或者原选举单位，
及时办理
-/
def check_a75e051f3c19_42 : Rule := ⟨.time, "代表迁出或者调离本行政区域，", "及时", "书面告知原选区或者原选举单位"⟩
theorem rule_a75e051f3c19_42 (e : Evidence) :
    review check_a75e051f3c19_42 e = .complete ↔ fulfilled check_a75e051f3c19_42 e :=
  complete_iff check_a75e051f3c19_42 e
example : tests check_a75e051f3c19_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十四条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_a75e051f3c19_44 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_a75e051f3c19_44 (e : Evidence) :
    review check_a75e051f3c19_44 e = .complete ↔ fulfilled check_a75e051f3c19_44 e :=
  complete_iff check_a75e051f3c19_44 e
example : tests check_a75e051f3c19_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十五条（节选）　乡、民族乡、镇的人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即书面报告乡、民族乡、镇的人民代表大会；
立即办理
-/
def check_a75e051f3c19_45 : Rule := ⟨.time, "乡、民族乡、镇的人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "书面报告乡、民族乡、镇的人民代表大会"⟩
theorem rule_a75e051f3c19_45 (e : Evidence) :
    review check_a75e051f3c19_45 e = .complete ↔ fulfilled check_a75e051f3c19_45 e :=
  complete_iff check_a75e051f3c19_45 e
example : tests check_a75e051f3c19_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十条（节选）　选举委员会应当及时公布选举工作机构人员名单、选区划分、选民名单、代表名额、选举日期、代表候选人名单、当选代表名单等选举信息。
及时办理
-/
def check_2a1150c521ab_10 : Rule := ⟨.time, "选举委员会", "及时", "公布选举工作机构人员名单、选区划分、选民名单、代表名额、选举日期、代表候选人名单、当选代表名单等选举信息"⟩
theorem rule_2a1150c521ab_10 (e : Evidence) :
    review check_2a1150c521ab_10 e = .complete ↔ fulfilled check_2a1150c521ab_10 e :=
  complete_iff check_2a1150c521ab_10 e
example : tests check_2a1150c521ab_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六十四条（节选）　主持选举的机构发现违反选举法和本细则规定的破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_2a1150c521ab_64 : Rule := ⟨.time, "主持选举的机构发现违反选举法和本细则规定的破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_2a1150c521ab_64 (e : Evidence) :
    review check_2a1150c521ab_64 e = .complete ↔ fulfilled check_2a1150c521ab_64 e :=
  complete_iff check_2a1150c521ab_64 e
example : tests check_2a1150c521ab_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第二十四条（节选）　市、区县（自治县）文化主管部门应当定期组织开展公众文化需求征询，
周期办理
-/
def check_e5e70d0fa486_24 : Rule := ⟨.period, "市、区县（自治县）文化主管部门", "定期", "组织开展公众文化需求征询"⟩
theorem rule_e5e70d0fa486_24 (e : Evidence) :
    review check_e5e70d0fa486_24 e = .complete ↔ fulfilled check_e5e70d0fa486_24 e :=
  complete_iff check_e5e70d0fa486_24 e
example : tests check_e5e70d0fa486_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十九条（节选）　市文化主管部门应当会同有关部门根据国家购买公共服务的规定，
会同办理
-/
def check_e5e70d0fa486_39 : Rule := ⟨.joint, "市文化主管部门", "会同有关部门", "根据国家购买公共服务的规定"⟩
theorem rule_e5e70d0fa486_39 (e : Evidence) :
    review check_e5e70d0fa486_39 e = .complete ↔ fulfilled check_e5e70d0fa486_39 e :=
  complete_iff check_e5e70d0fa486_39 e
example : tests check_e5e70d0fa486_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十条（节选）　市、区县（自治县）文化主管部门应当会同有关部门建立和完善文化志愿者招募注册、服务记录、教育培训和激励保障等机制，
会同办理
-/
def check_e5e70d0fa486_40 : Rule := ⟨.joint, "市、区县（自治县）文化主管部门", "会同有关部门", "建立和完善文化志愿者招募注册、服务记录、教育培训和激励保障等机制"⟩
theorem rule_e5e70d0fa486_40 (e : Evidence) :
    review check_e5e70d0fa486_40 e = .complete ↔ fulfilled check_e5e70d0fa486_40 e :=
  complete_iff check_e5e70d0fa486_40 e
example : tests check_e5e70d0fa486_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十三条（节选）　市、区县（自治县）文化主管部门应当会同有关部门制定公共文化服务人员培训计划，
会同办理
-/
def check_e5e70d0fa486_43 : Rule := ⟨.joint, "市、区县（自治县）文化主管部门", "会同有关部门", "制定公共文化服务人员培训计划"⟩
theorem rule_e5e70d0fa486_43 (e : Evidence) :
    review check_e5e70d0fa486_43 e = .complete ↔ fulfilled check_e5e70d0fa486_43 e :=
  complete_iff check_e5e70d0fa486_43 e
example : tests check_e5e70d0fa486_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十八条（节选）　人民政府应当每年向本级人大常委会报告国有资产管理情况、政府债务管理情况，
逐年办理
-/
def check_5da8a2c44507_28 : Rule := ⟨.period, "人民政府", "每年", "向本级人大常委会报告国有资产管理情况、政府债务管理情况"⟩
theorem rule_5da8a2c44507_28 (e : Evidence) :
    review check_5da8a2c44507_28 e = .complete ↔ fulfilled check_5da8a2c44507_28 e :=
  complete_iff check_5da8a2c44507_28 e
example : tests check_5da8a2c44507_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十七条（节选）　人大常委会办公厅（室）应当及时将有关专题调研报告和汇总的有关方面意见发送人大常委会组成人员。
及时办理
-/
def check_5da8a2c44507_47 : Rule := ⟨.time, "人大常委会办公厅（室）", "及时", "将有关专题调研报告和汇总的有关方面意见发送人大常委会组成人员"⟩
theorem rule_5da8a2c44507_47 (e : Evidence) :
    review check_5da8a2c44507_47 e = .complete ↔ fulfilled check_5da8a2c44507_47 e :=
  complete_iff check_5da8a2c44507_47 e
example : tests check_5da8a2c44507_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十八条（节选）　专题询问中提出的意见交由有关国家机关研究处理，有关国家机关应当及时向人大常委会提交研究处理情况报告。
及时办理
-/
def check_5da8a2c44507_48 : Rule := ⟨.time, "专题询问中提出的意见交由有关国家机关研究处理，有关国家机关", "及时", "向人大常委会提交研究处理情况报告"⟩
theorem rule_5da8a2c44507_48 (e : Evidence) :
    review check_5da8a2c44507_48 e = .complete ↔ fulfilled check_5da8a2c44507_48 e :=
  complete_iff check_5da8a2c44507_48 e
example : tests check_5da8a2c44507_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十条（节选）　人大有关专门委员会应当及时将质询案的审议情况和受质询机关的答复情况向主任会议报告。
及时办理
-/
def check_5da8a2c44507_50 : Rule := ⟨.time, "人大有关专门委员会", "及时", "将质询案的审议情况和受质询机关的答复情况向主任会议报告"⟩
theorem rule_5da8a2c44507_50 (e : Evidence) :
    review check_5da8a2c44507_50 e = .complete ↔ fulfilled check_5da8a2c44507_50 e :=
  complete_iff check_5da8a2c44507_50 e
example : tests check_5da8a2c44507_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十条（节选）　人大常委会应当向社会公布就撤职案所作出的决定。
社会公开
-/
def check_5da8a2c44507_70 : Rule := ⟨.publicNotice, "人大常委会", "向社会", "公布就撤职案所作出的决定"⟩
theorem rule_5da8a2c44507_70 (e : Evidence) :
    review check_5da8a2c44507_70 e = .complete ↔ fulfilled check_5da8a2c44507_70 e :=
  complete_iff check_5da8a2c44507_70 e
example : tests check_5da8a2c44507_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十一条（节选）　人大有关专门委员会或者常委会有关工作机构，应当定期对公民、法人和其他组织关于涉法涉诉的申诉、控告、检举进行归纳分析，
周期办理
-/
def check_5da8a2c44507_81 : Rule := ⟨.period, "人大有关专门委员会或者常委会有关工作机构，", "定期", "对公民、法人和其他组织关于涉法涉诉的申诉、控告、检举进行归纳分析"⟩
theorem rule_5da8a2c44507_81 (e : Evidence) :
    review check_5da8a2c44507_81 e = .complete ↔ fulfilled check_5da8a2c44507_81 e :=
  complete_iff check_5da8a2c44507_81 e
example : tests check_5da8a2c44507_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十一条（节选）　归侨、侨眷职工出境探亲，所在工作单位应当按照有关规定给予探亲假或事假，
依指定依据办理
-/
def check_9c2f813d52fd_21 : Rule := ⟨.basis, "归侨、侨眷职工出境探亲，所在工作单位", "按照有关规定", "给予探亲假或事假"⟩
theorem rule_9c2f813d52fd_21 (e : Evidence) :
    review check_9c2f813d52fd_21 e = .complete ↔ fulfilled check_9c2f813d52fd_21 e :=
  complete_iff check_9c2f813d52fd_21 e
example : tests check_9c2f813d52fd_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十六条（节选）　各级各类学校应当定期组织教师进行健康检查，
周期办理
-/
def check_24fccb016346_16 : Rule := ⟨.period, "各级各类学校", "定期", "组织教师进行健康检查"⟩
theorem rule_24fccb016346_16 (e : Evidence) :
    review check_24fccb016346_16 e = .complete ↔ fulfilled check_24fccb016346_16 e :=
  complete_iff check_24fccb016346_16 e
example : tests check_24fccb016346_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十八条（节选）　市、区县（自治县）水行政主管部门应当定期组织开展生产建设项目水土保持监督检查。
周期办理
-/
def check_8216a44c56b8_38 : Rule := ⟨.period, "市、区县（自治县）水行政主管部门", "定期", "组织开展生产建设项目水土保持监督检查"⟩
theorem rule_8216a44c56b8_38 (e : Evidence) :
    review check_8216a44c56b8_38 e = .complete ↔ fulfilled check_8216a44c56b8_38 e :=
  complete_iff check_8216a44c56b8_38 e
example : tests check_8216a44c56b8_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十六条（节选）　误捕时必须立即无条件放生。
立即办理
-/
def check_d8770e9b5b00_16 : Rule := ⟨.time, "误捕时", "立即", "无条件放生"⟩
theorem rule_d8770e9b5b00_16 (e : Evidence) :
    review check_d8770e9b5b00_16 e = .complete ↔ fulfilled check_d8770e9b5b00_16 e :=
  complete_iff check_d8770e9b5b00_16 e
example : tests check_d8770e9b5b00_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十二条（节选）　红十字会应当及时聘请依法设立的独立第三方机构，
及时办理
-/
def check_19c49ad7ff09_22 : Rule := ⟨.time, "红十字会", "及时", "聘请依法设立的独立第三方机构"⟩
theorem rule_19c49ad7ff09_22 (e : Evidence) :
    review check_19c49ad7ff09_22 e = .complete ↔ fulfilled check_19c49ad7ff09_22 e :=
  complete_iff check_19c49ad7ff09_22 e
example : tests check_19c49ad7ff09_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十条（节选）　市教育部门应当会同有关部门建立健全职业教育与普通教育相互融通、协调发展的工作机制，
会同办理
-/
def check_7886f47ea6fe_10 : Rule := ⟨.joint, "市教育部门", "会同有关部门", "建立健全职业教育与普通教育相互融通、协调发展的工作机制"⟩
theorem rule_7886f47ea6fe_10 (e : Evidence) :
    review check_7886f47ea6fe_10 e = .complete ↔ fulfilled check_7886f47ea6fe_10 e :=
  complete_iff check_7886f47ea6fe_10 e
example : tests check_7886f47ea6fe_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十一条（节选）　教育、人力资源社会保障等部门应当定期组织开展职业教育质量评价。
周期办理
-/
def check_7886f47ea6fe_21 : Rule := ⟨.period, "教育、人力资源社会保障等部门", "定期", "组织开展职业教育质量评价"⟩
theorem rule_7886f47ea6fe_21 (e : Evidence) :
    review check_7886f47ea6fe_21 e = .complete ↔ fulfilled check_7886f47ea6fe_21 e :=
  complete_iff check_7886f47ea6fe_21 e
example : tests check_7886f47ea6fe_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十五条（节选）　已经搬迁并得到补偿和安置的，应当及时办理补偿销号手续，
及时办理
-/
def check_540e00300e52_35 : Rule := ⟨.time, "已经搬迁并得到补偿和安置的，", "及时", "办理补偿销号手续"⟩
theorem rule_540e00300e52_35 (e : Evidence) :
    review check_540e00300e52_35 e = .complete ↔ fulfilled check_540e00300e52_35 e :=
  complete_iff check_540e00300e52_35 e
example : tests check_540e00300e52_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四条（节选）　市、区县（自治县）人民政府应当每年向本级人民代表大会常务委员会提出审计工作报告。
逐年办理
-/
def check_81c1be8200d1_4 : Rule := ⟨.period, "市、区县（自治县）人民政府", "每年", "向本级人民代表大会常务委员会提出审计工作报告"⟩
theorem rule_81c1be8200d1_4 (e : Evidence) :
    review check_81c1be8200d1_4 e = .complete ↔ fulfilled check_81c1be8200d1_4 e :=
  complete_iff check_81c1be8200d1_4 e
example : tests check_81c1be8200d1_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十九条（节选）　审计机关履行审计监督职责，发现经济社会运行中财政、金融、民生、国有资产、能源、资源和生态环境等方面存在风险隐患的，应当及时向本级人民政府报告或者向有关主管机关、单位通报。
及时办理
-/
def check_81c1be8200d1_19 : Rule := ⟨.time, "审计机关履行审计监督职责，发现经济社会运行中财政、金融、民生、国有资产、能源、资源和生态环境等方面存在风险隐患的，", "及时", "向本级人民政府报告或者向有关主管机关、单位通报"⟩
theorem rule_81c1be8200d1_19 (e : Evidence) :
    review check_81c1be8200d1_19 e = .complete ↔ fulfilled check_81c1be8200d1_19 e :=
  complete_iff check_81c1be8200d1_19 e
example : tests check_81c1be8200d1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第十二条（节选）　宣誓的具体事项规定，应当依照有关法律、法规的规定报送备案。
依指定依据办理
-/
def check_72b4d846507d_12 : Rule := ⟨.basis, "宣誓的具体事项规定，", "依照有关法律、法规的规定", "报送备案"⟩
theorem rule_72b4d846507d_12 (e : Evidence) :
    review check_72b4d846507d_12 e = .complete ↔ fulfilled check_72b4d846507d_12 e :=
  complete_iff check_72b4d846507d_12 e
example : tests check_72b4d846507d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第三十二条（节选）　居民选举委员会确认选举有效后，应当当场公布选举结果，
当场办理
-/
def check_5dc78122069b_32 : Rule := ⟨.time, "居民选举委员会确认选举有效后，", "当场", "公布选举结果"⟩
theorem rule_5dc78122069b_32 (e : Evidence) :
    review check_5dc78122069b_32 e = .complete ↔ fulfilled check_5dc78122069b_32 e :=
  complete_iff check_5dc78122069b_32 e
example : tests check_5dc78122069b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十二条（节选）　单位违反劳动法律、法规，给劳动者造成经济损失的，应当按照有关规定支付赔偿金和补偿金。
依指定依据办理
-/
def check_bbaa37f8d789_22 : Rule := ⟨.basis, "单位违反劳动法律、法规，给劳动者造成经济损失的，", "按照有关规定", "支付赔偿金和补偿金"⟩
theorem rule_bbaa37f8d789_22 (e : Evidence) :
    review check_bbaa37f8d789_22 e = .complete ↔ fulfilled check_bbaa37f8d789_22 e :=
  complete_iff check_bbaa37f8d789_22 e
example : tests check_bbaa37f8d789_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十五条（节选）　单位和个人应当按照有关规定缴纳垃圾处置费。
依指定依据办理
-/
def check_2d3be3925d68_55 : Rule := ⟨.basis, "单位和个人", "按照有关规定", "缴纳垃圾处置费"⟩
theorem rule_2d3be3925d68_55 (e : Evidence) :
    review check_2d3be3925d68_55 e = .complete ↔ fulfilled check_2d3be3925d68_55 e :=
  complete_iff check_2d3be3925d68_55 e
example : tests check_2d3be3925d68_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十六条（节选）　未及时清掏或者因清掏、维护不当，造成粪便外溢污染环境卫生的，市容环境卫生主管部门应当及时组织环境卫生专业单位清掏疏通。
及时办理
-/
def check_2d3be3925d68_56 : Rule := ⟨.time, "未及时清掏或者因清掏、维护不当，造成粪便外溢污染环境卫生的，市容环境卫生主管部门", "及时", "组织环境卫生专业单位清掏疏通"⟩
theorem rule_2d3be3925d68_56 (e : Evidence) :
    review check_2d3be3925d68_56 e = .complete ↔ fulfilled check_2d3be3925d68_56 e :=
  complete_iff check_2d3be3925d68_56 e
example : tests check_2d3be3925d68_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第八条（节选）　市政设施建设应当按照国家和本市的有关规定实行招标投标制度。
依指定依据办理
-/
def check_c13323a40263_8 : Rule := ⟨.basis, "市政设施建设", "按照国家和本市的有关规定", "实行招标投标制度"⟩
theorem rule_c13323a40263_8 (e : Evidence) :
    review check_c13323a40263_8 e = .complete ↔ fulfilled check_c13323a40263_8 e :=
  complete_iff check_c13323a40263_8 e
example : tests check_c13323a40263_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十条（节选）　涉及市政设施安全的建设项目，规划自然资源部门在规划方案审查环节应当书面征求城市管理主管部门的意见。
书面方式
-/
def check_c13323a40263_10 : Rule := ⟨.written, "涉及市政设施安全的建设项目，规划自然资源部门在规划方案审查环节", "书面", "征求城市管理主管部门的意见"⟩
theorem rule_c13323a40263_10 (e : Evidence) :
    review check_c13323a40263_10 e = .complete ↔ fulfilled check_c13323a40263_10 e :=
  complete_iff check_c13323a40263_10 e
example : tests check_c13323a40263_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十一条（节选）　市政设施建设工程应当按照国家有关规定进行竣工验收，
依指定依据办理
-/
def check_c13323a40263_11 : Rule := ⟨.basis, "市政设施建设工程", "按照国家有关规定", "进行竣工验收"⟩
theorem rule_c13323a40263_11 (e : Evidence) :
    review check_c13323a40263_11 e = .complete ↔ fulfilled check_c13323a40263_11 e :=
  complete_iff check_c13323a40263_11 e
example : tests check_c13323a40263_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十七条（节选）　因紧急抢修供水、供气、供电、通信、轨道交通等设施需要挖掘城市道路设施不能事先办理审批手续的，应当立即通知城市管理主管部门，
立即办理
-/
def check_c13323a40263_27 : Rule := ⟨.time, "因紧急抢修供水、供气、供电、通信、轨道交通等设施需要挖掘城市道路设施不能事先办理审批手续的，", "立即", "通知城市管理主管部门"⟩
theorem rule_c13323a40263_27 (e : Evidence) :
    review check_c13323a40263_27 e = .complete ↔ fulfilled check_c13323a40263_27 e :=
  complete_iff check_c13323a40263_27 e
example : tests check_c13323a40263_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十条（节选）　被提示的地区、部门和单位应当立即开展风险隐患防控、化解和处置工作，
立即办理
-/
def check_0efdf1de99bd_20 : Rule := ⟨.time, "被提示的地区、部门和单位", "立即", "开展风险隐患防控、化解和处置工作"⟩
theorem rule_0efdf1de99bd_20 (e : Evidence) :
    review check_0efdf1de99bd_20 e = .complete ↔ fulfilled check_0efdf1de99bd_20 e :=
  complete_iff check_0efdf1de99bd_20 e
example : tests check_0efdf1de99bd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十二条（节选）　安全稳定重大案（事）件、事故处置结束后，相关责任单位应当及时查明突发事件的发生经过和原因，
及时办理
-/
def check_0efdf1de99bd_22 : Rule := ⟨.time, "安全稳定重大案（事）件、事故处置结束后，相关责任单位", "及时", "查明突发事件的发生经过和原因"⟩
theorem rule_0efdf1de99bd_22 (e : Evidence) :
    review check_0efdf1de99bd_22 e = .complete ↔ fulfilled check_0efdf1de99bd_22 e :=
  complete_iff check_0efdf1de99bd_22 e
example : tests check_0efdf1de99bd_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十八条（节选）　发现涉电信网络诈骗线索，应当及时向公安机关报告。
及时办理
-/
def check_0efdf1de99bd_28 : Rule := ⟨.time, "发现涉电信网络诈骗线索，", "及时", "向公安机关报告"⟩
theorem rule_0efdf1de99bd_28 (e : Evidence) :
    review check_0efdf1de99bd_28 e = .complete ↔ fulfilled check_0efdf1de99bd_28 e :=
  complete_iff check_0efdf1de99bd_28 e
example : tests check_0efdf1de99bd_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十一条（节选）　卫生健康部门应当会同有关部门加强心理健康促进和精神障碍预防能力建设，
会同办理
-/
def check_0efdf1de99bd_31 : Rule := ⟨.joint, "卫生健康部门", "会同有关部门", "加强心理健康促进和精神障碍预防能力建设"⟩
theorem rule_0efdf1de99bd_31 (e : Evidence) :
    review check_0efdf1de99bd_31 e = .complete ↔ fulfilled check_0efdf1de99bd_31 e :=
  complete_iff check_0efdf1de99bd_31 e
example : tests check_0efdf1de99bd_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十四条（节选）　在本市从事建筑活动的企业、事业单位，应当按照国家有关规定向市住房城乡建设主管部门报送信息。
依指定依据办理
-/
def check_9502480e74c6_14 : Rule := ⟨.basis, "在本市从事建筑活动的企业、事业单位，", "按照国家有关规定", "向市住房城乡建设主管部门报送信息"⟩
theorem rule_9502480e74c6_14 (e : Evidence) :
    review check_9502480e74c6_14 e = .complete ↔ fulfilled check_9502480e74c6_14 e :=
  complete_iff check_9502480e74c6_14 e
example : tests check_9502480e74c6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十三条（节选）　建筑施工生产发生安全事故，建筑企业应当及时采取减少人身伤亡和事故损失的措施，
及时办理
-/
def check_9502480e74c6_53 : Rule := ⟨.time, "建筑施工生产发生安全事故，建筑企业", "及时", "采取减少人身伤亡和事故损失的措施"⟩
theorem rule_9502480e74c6_53 (e : Evidence) :
    review check_9502480e74c6_53 e = .complete ↔ fulfilled check_9502480e74c6_53 e :=
  complete_iff check_9502480e74c6_53 e
example : tests check_9502480e74c6_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第九条（节选）　市住房城乡建设主管部门应当会同有关部门建立建筑节能技术性能认定公告制度，
会同办理
-/
def check_16d9b2888cc0_9 : Rule := ⟨.joint, "市住房城乡建设主管部门", "会同有关部门", "建立建筑节能技术性能认定公告制度"⟩
theorem rule_16d9b2888cc0_9 (e : Evidence) :
    review check_16d9b2888cc0_9 e = .complete ↔ fulfilled check_16d9b2888cc0_9 e :=
  complete_iff check_16d9b2888cc0_9 e
example : tests check_16d9b2888cc0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十三条（节选）　初步设计阶段应当按照国家有关规定编制建筑节能设计专篇和项目热工计算书，
依指定依据办理
-/
def check_16d9b2888cc0_13 : Rule := ⟨.basis, "初步设计阶段", "按照国家有关规定", "编制建筑节能设计专篇和项目热工计算书"⟩
theorem rule_16d9b2888cc0_13 (e : Evidence) :
    review check_16d9b2888cc0_13 e = .complete ↔ fulfilled check_16d9b2888cc0_13 e :=
  complete_iff check_16d9b2888cc0_13 e
example : tests check_16d9b2888cc0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十五条（节选）　市住房城乡建设主管部门应当会同有关部门依照国家要求和本市建筑节能专项规划，
会同办理
-/
def check_16d9b2888cc0_25 : Rule := ⟨.joint, "市住房城乡建设主管部门", "会同有关部门", "依照国家要求和本市建筑节能专项规划"⟩
theorem rule_16d9b2888cc0_25 (e : Evidence) :
    review check_16d9b2888cc0_25 e = .complete ↔ fulfilled check_16d9b2888cc0_25 e :=
  complete_iff check_16d9b2888cc0_25 e
example : tests check_16d9b2888cc0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十条（节选）　招标人和中标人应当依照相关规定签订书面合同，
依指定依据办理
-/
def check_52e643524797_50 : Rule := ⟨.basis, "招标人和中标人", "依照相关规定", "签订书面合同"⟩
theorem rule_52e643524797_50 (e : Evidence) :
    review check_52e643524797_50 e = .complete ↔ fulfilled check_52e643524797_50 e :=
  complete_iff check_52e643524797_50 e
example : tests check_52e643524797_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三十八条（节选）　教育督导机构在实施督导过程中，发现被督导单位违反教育法律、法规规定的，应当及时移送教育、人力资源社会保障等部门依法处理。
及时办理
-/
def check_c2f43f6bf354_38 : Rule := ⟨.time, "教育督导机构在实施督导过程中，发现被督导单位违反教育法律、法规规定的，", "及时", "移送教育、人力资源社会保障等部门依法处理"⟩
theorem rule_c2f43f6bf354_38 (e : Evidence) :
    review check_c2f43f6bf354_38 e = .complete ↔ fulfilled check_c2f43f6bf354_38 e :=
  complete_iff check_c2f43f6bf354_38 e
example : tests check_c2f43f6bf354_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十一条（节选）　少数民族职工参加本民族重大节日活动，所在单位应当按照国家有关规定给予假期。
依指定依据办理
-/
def check_e64bb3ae9cd4_31 : Rule := ⟨.basis, "少数民族职工参加本民族重大节日活动，所在单位", "按照国家有关规定", "给予假期"⟩
theorem rule_e64bb3ae9cd4_31 (e : Evidence) :
    review check_e64bb3ae9cd4_31 e = .complete ↔ fulfilled check_e64bb3ae9cd4_31 e :=
  complete_iff check_e64bb3ae9cd4_31 e
example : tests check_e64bb3ae9cd4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十八条（节选）　经济信息部门应当会同有关部门根据本地实际，
会同办理
-/
def check_99ba332f51f2_18 : Rule := ⟨.joint, "经济信息部门", "会同有关部门", "根据本地实际"⟩
theorem rule_99ba332f51f2_18 (e : Evidence) :
    review check_99ba332f51f2_18 e = .complete ↔ fulfilled check_99ba332f51f2_18 e :=
  complete_iff check_99ba332f51f2_18 e
example : tests check_99ba332f51f2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十九条（节选）　经济信息部门应当会同有关部门推进软件产业发展，
会同办理
-/
def check_99ba332f51f2_19 : Rule := ⟨.joint, "经济信息部门", "会同有关部门", "推进软件产业发展"⟩
theorem rule_99ba332f51f2_19 (e : Evidence) :
    review check_99ba332f51f2_19 e = .complete ↔ fulfilled check_99ba332f51f2_19 e :=
  complete_iff check_99ba332f51f2_19 e
example : tests check_99ba332f51f2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十八条（节选）　市统计部门应当会同有关部门建立健全数字经济运行监测统计体系，
会同办理
-/
def check_99ba332f51f2_48 : Rule := ⟨.joint, "市统计部门", "会同有关部门", "建立健全数字经济运行监测统计体系"⟩
theorem rule_99ba332f51f2_48 (e : Evidence) :
    review check_99ba332f51f2_48 e = .complete ↔ fulfilled check_99ba332f51f2_48 e :=
  complete_iff check_99ba332f51f2_48 e
example : tests check_99ba332f51f2_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十条（节选）　接到投诉、举报的部门应当及时依法处理，
及时办理
-/
def check_6bd4072b5580_10 : Rule := ⟨.time, "接到投诉、举报的部门", "及时", "依法处理"⟩
theorem rule_6bd4072b5580_10 (e : Evidence) :
    review check_6bd4072b5580_10 e = .complete ↔ fulfilled check_6bd4072b5580_10 e :=
  complete_iff check_6bd4072b5580_10 e
example : tests check_6bd4072b5580_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十七条（节选）　可能引起重要数据具体目录发生变化的，应当及时向市行业主管部门报告，
及时办理
-/
def check_6bd4072b5580_17 : Rule := ⟨.time, "可能引起重要数据具体目录发生变化的，", "及时", "向市行业主管部门报告"⟩
theorem rule_6bd4072b5580_17 (e : Evidence) :
    review check_6bd4072b5580_17 e = .complete ↔ fulfilled check_6bd4072b5580_17 e :=
  complete_iff check_6bd4072b5580_17 e
example : tests check_6bd4072b5580_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十八条（节选）　国家机关、人民团体发现可能直接危害国家安全、经济运行、社会稳定、公共健康和安全，以及直接影响政治安全的重大或者特别重大的数据安全事件，应当及时通知数据处理者，
及时办理
-/
def check_6bd4072b5580_38 : Rule := ⟨.time, "国家机关、人民团体发现可能直接危害国家安全、经济运行、社会稳定、公共健康和安全，以及直接影响政治安全的重大或者特别重大的数据安全事件，", "及时", "通知数据处理者"⟩
theorem rule_6bd4072b5580_38 (e : Evidence) :
    review check_6bd4072b5580_38 e = .complete ↔ fulfilled check_6bd4072b5580_38 e :=
  complete_iff check_6bd4072b5580_38 e
example : tests check_6bd4072b5580_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十九条（节选）　国家机关、人民团体在数据安全风险监测和应急处置中发现涉及国家秘密的，应当按照有关规定报送本级保密行政管理部门和协调机制，
依指定依据办理
-/
def check_6bd4072b5580_39 : Rule := ⟨.basis, "国家机关、人民团体在数据安全风险监测和应急处置中发现涉及国家秘密的，", "按照有关规定", "报送本级保密行政管理部门和协调机制"⟩
theorem rule_6bd4072b5580_39 (e : Evidence) :
    review check_6bd4072b5580_39 e = .complete ↔ fulfilled check_6bd4072b5580_39 e :=
  complete_iff check_6bd4072b5580_39 e
example : tests check_6bd4072b5580_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十五条（节选）　相关部门、组织应当向社会公布受理投诉、举报的方式和途径。
社会公开
-/
def check_5d1e7e210deb_35 : Rule := ⟨.publicNotice, "相关部门、组织", "向社会", "公布受理投诉、举报的方式和途径"⟩
theorem rule_5d1e7e210deb_35 (e : Evidence) :
    review check_5d1e7e210deb_35 e = .complete ↔ fulfilled check_5d1e7e210deb_35 e :=
  complete_iff check_5d1e7e210deb_35 e
example : tests check_5d1e7e210deb_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十九条（节选）　人民法院、人民检察院、人民政府相关部门和仲裁机构等应当定期公布典型案例，
周期办理
-/
def check_5d1e7e210deb_49 : Rule := ⟨.period, "人民法院、人民检察院、人民政府相关部门和仲裁机构等", "定期", "公布典型案例"⟩
theorem rule_5d1e7e210deb_49 (e : Evidence) :
    review check_5d1e7e210deb_49 e = .complete ↔ fulfilled check_5d1e7e210deb_49 e :=
  complete_iff check_5d1e7e210deb_49 e
example : tests check_5d1e7e210deb_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十一条（节选）　对境内外景区发生的自然灾害、流行性疾病或者其他可能危及旅游者人身财产安全的情况，旅游主管部门应当及时向旅游经营者和旅游者发布警示信息。
及时办理
-/
def check_f9de6045d20c_11 : Rule := ⟨.time, "对境内外景区发生的自然灾害、流行性疾病或者其他可能危及旅游者人身财产安全的情况，旅游主管部门", "及时", "向旅游经营者和旅游者发布警示信息"⟩
theorem rule_f9de6045d20c_11 (e : Evidence) :
    review check_f9de6045d20c_11 e = .complete ↔ fulfilled check_f9de6045d20c_11 e :=
  complete_iff check_f9de6045d20c_11 e
example : tests check_f9de6045d20c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十一条（节选）　突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员应当立即采取必要的救助和处置措施，
立即办理
-/
def check_f9de6045d20c_61 : Rule := ⟨.time, "突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员", "立即", "采取必要的救助和处置措施"⟩
theorem rule_f9de6045d20c_61 (e : Evidence) :
    review check_f9de6045d20c_61 e = .complete ↔ fulfilled check_f9de6045d20c_61 e :=
  complete_iff check_f9de6045d20c_61 e
example : tests check_f9de6045d20c_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十七条（节选）　市交通运输部门应当会同市经济信息、公安、城市管理等部门组织专家论证，
会同办理
-/
def check_9b47cd5a9146_27 : Rule := ⟨.joint, "市交通运输部门", "会同市经济信息、公安、城市管理等部门", "组织专家论证"⟩
theorem rule_9b47cd5a9146_27 (e : Evidence) :
    review check_9b47cd5a9146_27 e = .complete ↔ fulfilled check_9b47cd5a9146_27 e :=
  complete_iff check_9b47cd5a9146_27 e
example : tests check_9b47cd5a9146_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十七条（节选）　智能网联汽车相关企业在开展道路测试、示范应用、示范运营期间，应当按照相关规定配备安全员，
依指定依据办理
-/
def check_9b47cd5a9146_37 : Rule := ⟨.basis, "智能网联汽车相关企业在开展道路测试、示范应用、示范运营期间，", "按照相关规定", "配备安全员"⟩
theorem rule_9b47cd5a9146_37 (e : Evidence) :
    review check_9b47cd5a9146_37 e = .complete ↔ fulfilled check_9b47cd5a9146_37 e :=
  complete_iff check_9b47cd5a9146_37 e
example : tests check_9b47cd5a9146_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第三十四条（节选）　村民选举委员会确认选举有效后，应当当场公布选举结果，
当场办理
-/
def check_8932e57a0540_34 : Rule := ⟨.time, "村民选举委员会确认选举有效后，", "当场", "公布选举结果"⟩
theorem rule_8932e57a0540_34 (e : Evidence) :
    review check_8932e57a0540_34 e = .complete ↔ fulfilled check_8932e57a0540_34 e :=
  complete_iff check_8932e57a0540_34 e
example : tests check_8932e57a0540_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十一条（节选）　已建的规模化供水工程水质未达到国家生活饮用水卫生标准的，应当及时更新改造，
及时办理
-/
def check_c4c5ea623b58_31 : Rule := ⟨.time, "已建的规模化供水工程水质未达到国家生活饮用水卫生标准的，", "及时", "更新改造"⟩
theorem rule_c4c5ea623b58_31 (e : Evidence) :
    review check_c4c5ea623b58_31 e = .complete ↔ fulfilled check_c4c5ea623b58_31 e :=
  complete_iff check_c4c5ea623b58_31 e
example : tests check_c4c5ea623b58_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十三条（节选）　检测结果应当及时告知供水单位。
及时办理
-/
def check_c4c5ea623b58_33 : Rule := ⟨.time, "检测结果", "及时", "告知供水单位"⟩
theorem rule_c4c5ea623b58_33 (e : Evidence) :
    review check_c4c5ea623b58_33 e = .complete ↔ fulfilled check_c4c5ea623b58_33 e :=
  complete_iff check_c4c5ea623b58_33 e
example : tests check_c4c5ea623b58_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十六条（节选）　规模化供水发生供水突发事件时，供水单位应当立即采取处置措施，
立即办理
-/
def check_c4c5ea623b58_46 : Rule := ⟨.time, "规模化供水发生供水突发事件时，供水单位", "立即", "采取处置措施"⟩
theorem rule_c4c5ea623b58_46 (e : Evidence) :
    review check_c4c5ea623b58_46 e = .complete ↔ fulfilled check_c4c5ea623b58_46 e :=
  complete_iff check_c4c5ea623b58_46 e
example : tests check_c4c5ea623b58_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第四条（节选）　地处洪涝、地震、滑坡等自然灾害易发地区的村镇，乡（镇）人民政府应当会同国土、水利、地震、环保等行政部门按照国家和本市的有关规定，
会同办理
-/
def check_1130839cb8ba_4 : Rule := ⟨.joint, "地处洪涝、地震、滑坡等自然灾害易发地区的村镇，乡（镇）人民政府", "会同国土、水利、地震、环保等行政部门", "按照国家和本市的有关规定"⟩
theorem rule_1130839cb8ba_4 (e : Evidence) :
    review check_1130839cb8ba_4 e = .complete ↔ fulfilled check_1130839cb8ba_4 e :=
  complete_iff check_1130839cb8ba_4 e
example : tests check_1130839cb8ba_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十九条（节选）　地方国家档案馆以及其他档案保管单位应当按照国家有关规定定期对保管的红色档案进行整理，
依指定依据办理
-/
def check_c2fc4ef72123_29 : Rule := ⟨.basis, "地方国家档案馆以及其他档案保管单位", "按照国家有关规定", "定期对保管的红色档案进行整理"⟩
theorem rule_c2fc4ef72123_29 (e : Evidence) :
    review check_c2fc4ef72123_29 e = .complete ↔ fulfilled check_c2fc4ef72123_29 e :=
  complete_iff check_c2fc4ef72123_29 e
example : tests check_c2fc4ef72123_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
