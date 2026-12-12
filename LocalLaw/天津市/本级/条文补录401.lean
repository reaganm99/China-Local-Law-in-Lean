import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十一条（节选）　申请共有不动产登记的，应当由全体共有人共同申请。
条件义务
-/
def check_33d26e8efb13_11 : Clause := .duty "申请共有不动产登记的" "" "由全体共有人共同申请"
theorem rule_33d26e8efb13_11 (f : Key → Fact) :
    evaluate check_33d26e8efb13_11 f = .opposed ↔ Opposed check_33d26e8efb13_11 f :=
  opposed_iff _ _
example : probes check_33d26e8efb13_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十三条（节选）　设定、变更、转让、消灭不动产抵押权的，双方当事人应当共同申请不动产抵押权的首次登记、变更登记、转移登记和注销登记。
条件义务
-/
def check_33d26e8efb13_53 : Clause := .duty "设定、变更、转让、消灭不动产抵押权的" "双方当事人" "共同申请不动产抵押权的首次登记、变更登记、转移登记和注销登记"
theorem rule_33d26e8efb13_53 (f : Key → Fact) :
    evaluate check_33d26e8efb13_53 f = .opposed ↔ Opposed check_33d26e8efb13_53 f :=
  opposed_iff _ _
example : probes check_33d26e8efb13_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十五条（节选）　同一不动产上设立多个抵押权的，不动产登记机构应当按照受理时间的先后顺序依次办理抵押权登记。
条件义务
-/
def check_33d26e8efb13_55 : Clause := .duty "同一不动产上设立多个抵押权的" "不动产登记机构" "按照受理时间的先后顺序依次办理抵押权登记"
theorem rule_33d26e8efb13_55 (f : Key → Fact) :
    evaluate check_33d26e8efb13_55 f = .opposed ↔ Opposed check_33d26e8efb13_55 f :=
  opposed_iff _ _
example : probes check_33d26e8efb13_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十八条（节选）　不动产权利人、利害关系人依法申请查询、复制不动产登记资料的，应当向不动产登记机构提出申请。
条件义务
-/
def check_33d26e8efb13_68 : Clause := .duty "不动产权利人、利害关系人依法申请查询、复制不动产登记资料的" "" "向不动产登记机构提出申请"
theorem rule_33d26e8efb13_68 (f : Key → Fact) :
    evaluate check_33d26e8efb13_68 f = .opposed ↔ Opposed check_33d26e8efb13_68 f :=
  opposed_iff _ _
example : probes check_33d26e8efb13_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十四条（节选）　其他医疗机构提供中医药服务的，应当合理配备中医药专业技术人员。
条件义务
-/
def check_fe8bfe3d2452_14 : Clause := .duty "其他医疗机构提供中医药服务的" "" "合理配备中医药专业技术人员"
theorem rule_fe8bfe3d2452_14 (f : Key → Fact) :
    evaluate check_fe8bfe3d2452_14 f = .opposed ↔ Opposed check_fe8bfe3d2452_14 f :=
  opposed_iff _ _
example : probes check_fe8bfe3d2452_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十五条（节选）　在医疗活动中采用现代科学技术方法的，应当有利于保持和发挥中医药特色和优势。
条件义务
-/
def check_fe8bfe3d2452_15 : Clause := .duty "在医疗活动中采用现代科学技术方法的" "" "有利于保持和发挥中医药特色和优势"
theorem rule_fe8bfe3d2452_15 (f : Key → Fact) :
    evaluate check_fe8bfe3d2452_15 f = .opposed ↔ Opposed check_fe8bfe3d2452_15 f :=
  opposed_iff _ _
example : probes check_fe8bfe3d2452_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十四条（节选）　市和区药监部门应当加强对中药材、中药饮片质量的监测，并定期公布质量监测结果。
并列义务
-/
def check_fe8bfe3d2452_54 : Clause := .both "市和区药监部门" "加强对中药材、中药饮片质量的监测" "定期公布质量监测结果"
theorem rule_fe8bfe3d2452_54 (f : Key → Fact) :
    evaluate check_fe8bfe3d2452_54 f = .opposed ↔ Opposed check_fe8bfe3d2452_54 f :=
  opposed_iff _ _
example : probes check_fe8bfe3d2452_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十五条（节选）　各单位应当按期向所在地区、县人民政府义务植树主管部门报送义务植树登记卡，并接受对义务植树完成情况的考核。
并列义务
-/
def check_89eb8488d368_15 : Clause := .both "各单位" "按期向所在地区、县人民政府义务植树主管部门报送义务植树登记卡" "接受对义务植树完成情况的考核"
theorem rule_89eb8488d368_15 (f : Key → Fact) :
    evaluate check_89eb8488d368_15 f = .opposed ↔ Opposed check_89eb8488d368_15 f :=
  opposed_iff _ _
example : probes check_89eb8488d368_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第二十一条（节选）　不能完成义务植树主管部门下达的植树、种花、种草和其他绿化劳动任务的，应当按照规定缴纳绿化费。
条件义务
-/
def check_89eb8488d368_21 : Clause := .duty "不能完成义务植树主管部门下达的植树、种花、种草和其他绿化劳动任务的" "" "按照规定缴纳绿化费"
theorem rule_89eb8488d368_21 (f : Key → Fact) :
    evaluate check_89eb8488d368_21 f = .opposed ↔ Opposed check_89eb8488d368_21 f :=
  opposed_iff _ _
example : probes check_89eb8488d368_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十七条（节选）　因特殊原因不能出席会议的，应当在会议举行前向本级人民代表大会主席团书面请假。
条件义务
-/
def check_97138df545c7_17 : Clause := .duty "因特殊原因不能出席会议的" "" "在会议举行前向本级人民代表大会主席团书面请假"
theorem rule_97138df545c7_17 (f : Key → Fact) :
    evaluate check_97138df545c7_17 f = .opposed ↔ Opposed check_97138df545c7_17 f :=
  opposed_iff _ _
example : probes check_97138df545c7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十一条（节选）　民政部门应当免除捐献者的丧葬费用，并为丧葬事宜提供便利条件。
并列义务
-/
def check_d49b3a6daff5_21 : Clause := .both "民政部门" "免除捐献者的丧葬费用" "为丧葬事宜提供便利条件"
theorem rule_d49b3a6daff5_21 (f : Key → Fact) :
    evaluate check_d49b3a6daff5_21 f = .opposed ↔ Opposed check_d49b3a6daff5_21 f :=
  opposed_iff _ _
example : probes check_d49b3a6daff5_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第八条（节选）　两名以上代表联名提出建议、批评和意见的，领衔代表应当向参加联名的代表介绍建议、批评和意见的内容。
条件义务
-/
def check_6d1388a5ca37_8 : Clause := .duty "两名以上代表联名提出建议、批评和意见的" "领衔代表" "向参加联名的代表介绍建议、批评和意见的内容"
theorem rule_6d1388a5ca37_8 (f : Key → Fact) :
    evaluate check_6d1388a5ca37_8 f = .opposed ↔ Opposed check_6d1388a5ca37_8 f :=
  opposed_iff _ _
example : probes check_6d1388a5ca37_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十七条（节选）　对涉及面广、处理难度大的，应当在分办时明确专人负责协调。
条件义务
-/
def check_6d1388a5ca37_17 : Clause := .duty "对涉及面广、处理难度大的" "" "在分办时明确专人负责协调"
theorem rule_6d1388a5ca37_17 (f : Key → Fact) :
    evaluate check_6d1388a5ca37_17 f = .opposed ↔ Opposed check_6d1388a5ca37_17 f :=
  opposed_iff _ _
example : probes check_6d1388a5ca37_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十一条（节选）　代表建议、批评和意见由两个以上机关、组织分别承办的，承办机关、组织应当分别答复代表。
条件义务
-/
def check_6d1388a5ca37_21 : Clause := .duty "代表建议、批评和意见由两个以上机关、组织分别承办的" "承办机关、组织" "分别答复代表"
theorem rule_6d1388a5ca37_21 (f : Key → Fact) :
    evaluate check_6d1388a5ca37_21 f = .opposed ↔ Opposed check_6d1388a5ca37_21 f :=
  opposed_iff _ _
example : probes check_6d1388a5ca37_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第九条（节选）　市人大常委会任命的人员因其所在机构经批准变更名称的，应当依照本办法的规定任命相关人员的职务。
条件义务
-/
def check_989fe93b7488_9 : Clause := .duty "市人大常委会任命的人员因其所在机构经批准变更名称的" "" "依照本办法的规定任命相关人员的职务"
theorem rule_989fe93b7488_9 (f : Key → Fact) :
    evaluate check_989fe93b7488_9 f = .opposed ↔ Opposed check_989fe93b7488_9 f :=
  opposed_iff _ _
example : probes check_989fe93b7488_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十七条（节选）　提请任命职务的，应当附送拟任命人员的个人情况材料。
条件义务
-/
def check_989fe93b7488_17 : Clause := .duty "提请任命职务的" "" "附送拟任命人员的个人情况材料"
theorem rule_989fe93b7488_17 (f : Key → Fact) :
    evaluate check_989fe93b7488_17 f = .opposed ↔ Opposed check_989fe93b7488_17 f :=
  opposed_iff _ _
example : probes check_989fe93b7488_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十二条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。
条件义务
-/
def check_0c36f6d1d318_32 : Clause := .duty "制定机关同意对规范性文件予以修改或者废止的" "" "提出书面处理计划"
theorem rule_0c36f6d1d318_32 (f : Key → Fact) :
    evaluate check_0c36f6d1d318_32 f = .opposed ↔ Opposed check_0c36f6d1d318_32 f :=
  opposed_iff _ _
example : probes check_0c36f6d1d318_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十条（节选）　对移送的规范性文件开展审查的，法制工作委员会应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_0c36f6d1d318_40 : Clause := .duty "对移送的规范性文件开展审查的" "法制工作委员会" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_0c36f6d1d318_40 (f : Key → Fact) :
    evaluate check_0c36f6d1d318_40 f = .opposed ↔ Opposed check_0c36f6d1d318_40 f :=
  opposed_iff _ _
example : probes check_0c36f6d1d318_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十六条（节选）　未按规定报告执行、办理情况的，市人大常委会应当要求其限期报告。
条件义务
-/
def check_d4c2df3fc5cd_16 : Clause := .duty "未按规定报告执行、办理情况的" "市人大常委会" "要求其限期报告"
theorem rule_d4c2df3fc5cd_16 (f : Key → Fact) :
    evaluate check_d4c2df3fc5cd_16 f = .opposed ↔ Opposed check_d4c2df3fc5cd_16 f :=
  opposed_iff _ _
example : probes check_d4c2df3fc5cd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十二条（节选）　列席会议的人员因病或者其他特殊原因不能列席的，应当向秘书处书面请假。
条件义务
-/
def check_afc2181346ad_22 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席的" "" "向秘书处书面请假"
theorem rule_afc2181346ad_22 (f : Key → Fact) :
    evaluate check_afc2181346ad_22 f = .opposed ↔ Opposed check_afc2181346ad_22 f :=
  opposed_iff _ _
example : probes check_afc2181346ad_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_afc2181346ad_60 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_afc2181346ad_60 (f : Key → Fact) :
    evaluate check_afc2181346ad_60 f = .opposed ↔ Opposed check_afc2181346ad_60 f :=
  opposed_iff _ _
example : probes check_afc2181346ad_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十三条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_afc2181346ad_63 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_afc2181346ad_63 (f : Key → Fact) :
    evaluate check_afc2181346ad_63 f = .opposed ↔ Opposed check_afc2181346ad_63 f :=
  opposed_iff _ _
example : probes check_afc2181346ad_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第七条（节选）　企业女职工人数达到本企业总人数三分之一以上的，应当至少有一名女职工协商代表。
条件义务
-/
def check_47fa301e08d2_7 : Clause := .duty "企业女职工人数达到本企业总人数三分之一以上的" "" "至少有一名女职工协商代表"
theorem rule_47fa301e08d2_7 (f : Key → Fact) :
    evaluate check_47fa301e08d2_7 f = .opposed ↔ Opposed check_47fa301e08d2_7 f :=
  opposed_iff _ _
example : probes check_47fa301e08d2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十三条（节选）　职工代表因参加职工代表大会、职工民主管理会议占用工作时间的，企业应当正常支付劳动报酬。
条件义务
-/
def check_4b0d181c5d4e_13 : Clause := .duty "职工代表因参加职工代表大会、职工民主管理会议占用工作时间的" "企业" "正常支付劳动报酬"
theorem rule_4b0d181c5d4e_13 (f : Key → Fact) :
    evaluate check_4b0d181c5d4e_13 f = .opposed ↔ Opposed check_4b0d181c5d4e_13 f :=
  opposed_iff _ _
example : probes check_4b0d181c5d4e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十七条（节选）　申请人书面承诺达到规定条件的，有关部门应当依据书面（含电子文本）承诺先行办理行政许可等相关事项。
条件义务
-/
def check_f1fa9058ea0b_17 : Clause := .duty "申请人书面承诺达到规定条件的" "有关部门" "依据书面（含电子文本）承诺先行办理行政许可等相关事项"
theorem rule_f1fa9058ea0b_17 (f : Key → Fact) :
    evaluate check_f1fa9058ea0b_17 f = .opposed ↔ Opposed check_f1fa9058ea0b_17 f :=
  opposed_iff _ _
example : probes check_f1fa9058ea0b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十条（节选）　市人民政府有关部门应当规范、细化行政处罚自由裁量权标准，并予以公示。
并列义务
-/
def check_f1fa9058ea0b_40 : Clause := .both "市人民政府有关部门" "规范、细化行政处罚自由裁量权标准" "予以公示"
theorem rule_f1fa9058ea0b_40 (f : Key → Fact) :
    evaluate check_f1fa9058ea0b_40 f = .opposed ↔ Opposed check_f1fa9058ea0b_40 f :=
  opposed_iff _ _
example : probes check_f1fa9058ea0b_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十一条（节选）　多个部门对同一市场主体检查的，本级人民政府应当明确由一个部门组织实施联合检查。
条件义务
-/
def check_f1fa9058ea0b_41 : Clause := .duty "多个部门对同一市场主体检查的" "本级人民政府" "明确由一个部门组织实施联合检查"
theorem rule_f1fa9058ea0b_41 (f : Key → Fact) :
    evaluate check_f1fa9058ea0b_41 f = .opposed ↔ Opposed check_f1fa9058ea0b_41 f :=
  opposed_iff _ _
example : probes check_f1fa9058ea0b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第四条（节选）　既有房屋无供热设施的，应当按照供热规划和计划实施补建。
条件义务
-/
def check_0ce0f903c0b2_4 : Clause := .duty "既有房屋无供热设施的" "" "按照供热规划和计划实施补建"
theorem rule_0ce0f903c0b2_4 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_4 f = .opposed ↔ Opposed check_0ce0f903c0b2_4 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第九条（节选）　新建、改建、扩建、补建专项供热工程以及其他建设项目涉及供热工程的，应当符合供热专项规划的要求。
条件义务
-/
def check_0ce0f903c0b2_9 : Clause := .duty "新建、改建、扩建、补建专项供热工程以及其他建设项目涉及供热工程的" "" "符合供热专项规划的要求"
theorem rule_0ce0f903c0b2_9 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_9 f = .opposed ↔ Opposed check_0ce0f903c0b2_9 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_0ce0f903c0b2_14 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_0ce0f903c0b2_14 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_14 f = .opposed ↔ Opposed check_0ce0f903c0b2_14 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十五条（节选）　因实施单户分环改造给用热户装饰装修造成损坏的，供热单位应当予以修复。
条件义务
-/
def check_0ce0f903c0b2_15 : Clause := .duty "因实施单户分环改造给用热户装饰装修造成损坏的" "供热单位" "予以修复"
theorem rule_0ce0f903c0b2_15 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_15 f = .opposed ↔ Opposed check_0ce0f903c0b2_15 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十二条（节选）　因供热单位原因连续停热超过24小时的，供热单位应当按日退还相应的供热采暖费。
条件义务
-/
def check_0ce0f903c0b2_22 : Clause := .duty "因供热单位原因连续停热超过24小时的" "供热单位" "按日退还相应的供热采暖费"
theorem rule_0ce0f903c0b2_22 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_22 f = .opposed ↔ Opposed check_0ce0f903c0b2_22 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十四条（节选）　在共用供热设施保护范围内进行施工的，施工单位应当与供热单位商定保护措施。
条件义务
-/
def check_0ce0f903c0b2_34 : Clause := .duty "在共用供热设施保护范围内进行施工的" "施工单位" "与供热单位商定保护措施"
theorem rule_0ce0f903c0b2_34 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_34 f = .opposed ↔ Opposed check_0ce0f903c0b2_34 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十一条（节选）　依法与供电企业签订供用电合同的用户需要将合同中约定的其权利和义务转让的，应当到供电企业办理供用电合同变更手续。
条件义务
-/
def check_1932c9dd51bc_31 : Clause := .duty "依法与供电企业签订供用电合同的用户需要将合同中约定的其权利和义务转让的" "" "到供电企业办理供用电合同变更手续"
theorem rule_1932c9dd51bc_31 (f : Key → Fact) :
    evaluate check_1932c9dd51bc_31 f = .opposed ↔ Opposed check_1932c9dd51bc_31 f :=
  opposed_iff _ _
example : probes check_1932c9dd51bc_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十六条（节选）　市和区县人民政府及其有关部门应当引导中小企业进入各类工业园区、经济技术开发区、高新技术产业园区等功能区和商务楼宇、商品交易市场等产业集中区，并为其聚集发展提供服务。
并列义务
-/
def check_fd08311c2ccb_16 : Clause := .both "市和区县人民政府及其有关部门" "引导中小企业进入各类工业园区、经济技术开发区、高新技术产业园区等功能区和商务楼宇、商品交易市场等产业集中区" "为其聚集发展提供服务"
theorem rule_fd08311c2ccb_16 (f : Key → Fact) :
    evaluate check_fd08311c2ccb_16 f = .opposed ↔ Opposed check_fd08311c2ccb_16 f :=
  opposed_iff _ _
example : probes check_fd08311c2ccb_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十四条（节选）　中小企业发展促进部门应当收集、汇总国家和本市有关中小企业发展的产业政策、扶持措施、行业动态、办事程序、专项资金等方面信息，并集中在中小企业信息网站上发布。
并列义务
-/
def check_fd08311c2ccb_44 : Clause := .both "中小企业发展促进部门" "收集、汇总国家和本市有关中小企业发展的产业政策、扶持措施、行业动态、办事程序、专项资金等方面信息" "集中在中小企业信息网站上发布"
theorem rule_fd08311c2ccb_44 (f : Key → Fact) :
    evaluate check_fd08311c2ccb_44 f = .opposed ↔ Opposed check_fd08311c2ccb_44 f :=
  opposed_iff _ _
example : probes check_fd08311c2ccb_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十七条（节选）　相关企业和个人应当配合公安部门的调查和处理，并按照要求提供相关证据材料。
并列义务
-/
def check_2deb94a4c7e5_37 : Clause := .both "相关企业和个人" "配合公安部门的调查和处理" "按照要求提供相关证据材料"
theorem rule_2deb94a4c7e5_37 (f : Key → Fact) :
    evaluate check_2deb94a4c7e5_37 f = .opposed ↔ Opposed check_2deb94a4c7e5_37 f :=
  opposed_iff _ _
example : probes check_2deb94a4c7e5_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十三条（节选）　从事技术交易的，应当按照《中华人民共和国民法典》的相关规定订立技术合同。
条件义务
-/
def check_6fa23c517bf7_43 : Clause := .duty "从事技术交易的" "" "按照《中华人民共和国民法典》的相关规定订立技术合同"
theorem rule_6fa23c517bf7_43 (f : Key → Fact) :
    evaluate check_6fa23c517bf7_43 f = .opposed ↔ Opposed check_6fa23c517bf7_43 f :=
  opposed_iff _ _
example : probes check_6fa23c517bf7_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十一条（节选）　既有居住社区的健身设施未达到现行规划要求或者配套标准的，应当结合城镇老旧小区改造统筹建设。
条件义务
-/
def check_ccea61a72eec_31 : Clause := .duty "既有居住社区的健身设施未达到现行规划要求或者配套标准的" "" "结合城镇老旧小区改造统筹建设"
theorem rule_ccea61a72eec_31 (f : Key → Fact) :
    evaluate check_ccea61a72eec_31 f = .opposed ↔ Opposed check_ccea61a72eec_31 f :=
  opposed_iff _ _
example : probes check_ccea61a72eec_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十六条（节选）　市和区人民政府应当定期组织有关部门评估全民健身实施计划落实情况，并将评估情况向社会公开。
并列义务
-/
def check_ccea61a72eec_36 : Clause := .both "市和区人民政府" "定期组织有关部门评估全民健身实施计划落实情况" "将评估情况向社会公开"
theorem rule_ccea61a72eec_36 (f : Key → Fact) :
    evaluate check_ccea61a72eec_36 f = .opposed ↔ Opposed check_ccea61a72eec_36 f :=
  opposed_iff _ _
example : probes check_ccea61a72eec_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十五条（节选）　因确有需要对全民阅读设施进行拆除的，应当择地重建并且不低于原有标准。
条件义务
-/
def check_9bfd96fc31c7_25 : Clause := .duty "因确有需要对全民阅读设施进行拆除的" "" "择地重建并且不低于原有标准"
theorem rule_9bfd96fc31c7_25 (f : Key → Fact) :
    evaluate check_9bfd96fc31c7_25 f = .opposed ↔ Opposed check_9bfd96fc31c7_25 f :=
  opposed_iff _ _
example : probes check_9bfd96fc31c7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第十三条（节选）　在车站站区内经营商业、旅店业、饮食业、文化娱乐业以及其他服务性行业的，应当遵守有关治安防范和消防安全管理规定。
条件义务
-/
def check_3e00f0a7cfa9_13 : Clause := .duty "在车站站区内经营商业、旅店业、饮食业、文化娱乐业以及其他服务性行业的" "" "遵守有关治安防范和消防安全管理规定"
theorem rule_3e00f0a7cfa9_13 (f : Key → Fact) :
    evaluate check_3e00f0a7cfa9_13 f = .opposed ↔ Opposed check_3e00f0a7cfa9_13 f :=
  opposed_iff _ _
example : probes check_3e00f0a7cfa9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十六条（节选）　公共文化设施开放收取费用的，应当按照国家有关规定对未成年人、老年人、现役军人、残疾人和低收入居民等免费或者优惠开放。
条件义务
-/
def check_41fc1e2ce7db_26 : Clause := .duty "公共文化设施开放收取费用的" "" "按照国家有关规定对未成年人、老年人、现役军人、残疾人和低收入居民等免费或者优惠开放"
theorem rule_41fc1e2ce7db_26 (f : Key → Fact) :
    evaluate check_41fc1e2ce7db_26 f = .opposed ↔ Opposed check_41fc1e2ce7db_26 f :=
  opposed_iff _ _
example : probes check_41fc1e2ce7db_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十八条（节选）　公共文化设施因维修等原因需要临时停止开放的，应当及时向社会公告。
条件义务
-/
def check_41fc1e2ce7db_28 : Clause := .duty "公共文化设施因维修等原因需要临时停止开放的" "" "及时向社会公告"
theorem rule_41fc1e2ce7db_28 (f : Key → Fact) :
    evaluate check_41fc1e2ce7db_28 f = .opposed ↔ Opposed check_41fc1e2ce7db_28 f :=
  opposed_iff _ _
example : probes check_41fc1e2ce7db_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第三十六条（节选）　消防救援机构在消防监督检查中发现公共消防设施不符合消防安全要求的，应当由应急管理部门书面报告本级人民政府。
条件义务
-/
def check_dfe24e93943f_36 : Clause := .duty "消防救援机构在消防监督检查中发现公共消防设施不符合消防安全要求的" "" "由应急管理部门书面报告本级人民政府"
theorem rule_dfe24e93943f_36 (f : Key → Fact) :
    evaluate check_dfe24e93943f_36 f = .opposed ↔ Opposed check_dfe24e93943f_36 f :=
  opposed_iff _ _
example : probes check_dfe24e93943f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十五条（节选）　在文物保护单位的建设控制地带内建设公共电信基础设施的，应当按照有关法律法规规定执行。
条件义务
-/
def check_ee90328799ee_15 : Clause := .duty "在文物保护单位的建设控制地带内建设公共电信基础设施的" "" "按照有关法律法规规定执行"
theorem rule_ee90328799ee_15 (f : Key → Fact) :
    evaluate check_ee90328799ee_15 f = .opposed ↔ Opposed check_ee90328799ee_15 f :=
  opposed_iff _ _
example : probes check_ee90328799ee_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第二十四条（节选）　依法需要办理审批手续的，应当在二十四小时内提出补办审批手续申请。
条件义务
-/
def check_ee90328799ee_24 : Clause := .duty "依法需要办理审批手续的" "" "在二十四小时内提出补办审批手续申请"
theorem rule_ee90328799ee_24 (f : Key → Fact) :
    evaluate check_ee90328799ee_24 f = .opposed ↔ Opposed check_ee90328799ee_24 f :=
  opposed_iff _ _
example : probes check_ee90328799ee_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十条（节选）　因特殊原因确需改变的，应当按照法律规定的程序修改规划。
条件义务
-/
def check_f36e820925ef_10 : Clause := .duty "因特殊原因确需改变的" "" "按照法律规定的程序修改规划"
theorem rule_f36e820925ef_10 (f : Key → Fact) :
    evaluate check_f36e820925ef_10 f = .opposed ↔ Opposed check_f36e820925ef_10 f :=
  opposed_iff _ _
example : probes check_f36e820925ef_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十条（节选）　专用公路需要与公路相连接的，应当依法办理相关手续。
条件义务
-/
def check_14204e7dde11_10 : Clause := .duty "专用公路需要与公路相连接的" "" "依法办理相关手续"
theorem rule_14204e7dde11_10 (f : Key → Fact) :
    evaluate check_14204e7dde11_10 f = .opposed ↔ Opposed check_14204e7dde11_10 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十六条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_14204e7dde11_16 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_14204e7dde11_16 (f : Key → Fact) :
    evaluate check_14204e7dde11_16 f = .opposed ↔ Opposed check_14204e7dde11_16 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十八条（节选）　根据城乡规划需要拆除、废弃公路的，承接单位应当到公路管理部门办理交接手续。
条件义务
-/
def check_14204e7dde11_18 : Clause := .duty "根据城乡规划需要拆除、废弃公路的" "承接单位" "到公路管理部门办理交接手续"
theorem rule_14204e7dde11_18 (f : Key → Fact) :
    evaluate check_14204e7dde11_18 f = .opposed ↔ Opposed check_14204e7dde11_18 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十五条（节选）　发生公路突发事件影响通行的，公路养护责任单位应当及时修复公路、恢复通行。
条件义务
-/
def check_14204e7dde11_25 : Clause := .duty "发生公路突发事件影响通行的" "公路养护责任单位" "及时修复公路、恢复通行"
theorem rule_14204e7dde11_25 (f : Key → Fact) :
    evaluate check_14204e7dde11_25 f = .opposed ↔ Opposed check_14204e7dde11_25 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十七条（节选）　公路管理部门发现管线井及井盖影响公路通行安全的，应当通知相关产权单位及时处理。
条件义务
-/
def check_14204e7dde11_27 : Clause := .duty "公路管理部门发现管线井及井盖影响公路通行安全的" "" "通知相关产权单位及时处理"
theorem rule_14204e7dde11_27 (f : Key → Fact) :
    evaluate check_14204e7dde11_27 f = .opposed ↔ Opposed check_14204e7dde11_27 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十三条（节选）　超限运输对公路及其附属设施造成损坏的，应当按照损坏程度给予相应的经济补偿。
条件义务
-/
def check_14204e7dde11_33 : Clause := .duty "超限运输对公路及其附属设施造成损坏的" "" "按照损坏程度给予相应的经济补偿"
theorem rule_14204e7dde11_33 (f : Key → Fact) :
    evaluate check_14204e7dde11_33 f = .opposed ↔ Opposed check_14204e7dde11_33 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十五条（节选）　经许可占用、挖掘公路的，建设单位应当按照不低于该段公路原有的技术标准予以修复或者给予相应的经济补偿。
条件义务
-/
def check_14204e7dde11_35 : Clause := .duty "经许可占用、挖掘公路的" "建设单位" "按照不低于该段公路原有的技术标准予以修复或者给予相应的经济补偿"
theorem rule_14204e7dde11_35 (f : Key → Fact) :
    evaluate check_14204e7dde11_35 f = .opposed ↔ Opposed check_14204e7dde11_35 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第五条（节选）　市和有农业的区、县人民政府应当将农民教育培训经费列入年度财政预算，并随着经济社会发展逐年增加。
并列义务
-/
def check_4cf63227d35b_5 : Clause := .both "市和有农业的区、县人民政府" "将农民教育培训经费列入年度财政预算" "随着经济社会发展逐年增加"
theorem rule_4cf63227d35b_5 (f : Key → Fact) :
    evaluate check_4cf63227d35b_5 f = .opposed ↔ Opposed check_4cf63227d35b_5 f :=
  opposed_iff _ _
example : probes check_4cf63227d35b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市制定规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87
原文节选
第四条（节选）　本规定公布前市人民政府制定的规章中关于罚款的规定与本规定不符合的，应当依照本规定在1997年12月31日前修订完毕。
条件义务
-/
def check_5f993e8cfc3b_4 : Clause := .duty "本规定公布前市人民政府制定的规章中关于罚款的规定与本规定不符合的" "" "依照本规定在1997年12月31日前修订完毕"
theorem rule_5f993e8cfc3b_4 (f : Key → Fact) :
    evaluate check_5f993e8cfc3b_4 f = .opposed ↔ Opposed check_5f993e8cfc3b_4 f :=
  opposed_iff _ _
example : probes check_5f993e8cfc3b_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第二十四条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_1be1187dbca8_24 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_1be1187dbca8_24 (f : Key → Fact) :
    evaluate check_1be1187dbca8_24 f = .opposed ↔ Opposed check_1be1187dbca8_24 f :=
  opposed_iff _ _
example : probes check_1be1187dbca8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第二十五条（节选）　动物疫病预防控制机构初步认为属于可疑动物疫病的，应当及时报本级动物防疫主管部门进行动物疫情认定。
条件义务
-/
def check_1be1187dbca8_25 : Clause := .duty "动物疫病预防控制机构初步认为属于可疑动物疫病的" "" "及时报本级动物防疫主管部门进行动物疫情认定"
theorem rule_1be1187dbca8_25 (f : Key → Fact) :
    evaluate check_1be1187dbca8_25 f = .opposed ↔ Opposed check_1be1187dbca8_25 f :=
  opposed_iff _ _
example : probes check_1be1187dbca8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第八条（节选）　选举委员会的组成人员为代表候选人的，应当向区人民代表大会常务委员会辞去选举委员会的职务。
条件义务
-/
def check_6c08b68ed8d9_8 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "向区人民代表大会常务委员会辞去选举委员会的职务"
theorem rule_6c08b68ed8d9_8 (f : Key → Fact) :
    evaluate check_6c08b68ed8d9_8 f = .opposed ↔ Opposed check_6c08b68ed8d9_8 f :=
  opposed_iff _ _
example : probes check_6c08b68ed8d9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十二条（节选）　华侨在本市因购买房屋等取得不动产权利的，不动产登记机构应当依法登记发证。
条件义务
-/
def check_afcb3a1cbe7d_12 : Clause := .duty "华侨在本市因购买房屋等取得不动产权利的" "不动产登记机构" "依法登记发证"
theorem rule_afcb3a1cbe7d_12 (f : Key → Fact) :
    evaluate check_afcb3a1cbe7d_12 f = .opposed ↔ Opposed check_afcb3a1cbe7d_12 f :=
  opposed_iff _ _
example : probes check_afcb3a1cbe7d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十三条（节选）　华侨在本市的私有房屋、华侨投资设立的企业和华侨投资开发用地因公共利益需要被征收、征用的，应当按照国家和本市有关规定给予合理补偿和妥善安置。
条件义务
-/
def check_afcb3a1cbe7d_13 : Clause := .duty "华侨在本市的私有房屋、华侨投资设立的企业和华侨投资开发用地因公共利益需要被征收、征用的" "" "按照国家和本市有关规定给予合理补偿和妥善安置"
theorem rule_afcb3a1cbe7d_13 (f : Key → Fact) :
    evaluate check_afcb3a1cbe7d_13 f = .opposed ↔ Opposed check_afcb3a1cbe7d_13 f :=
  opposed_iff _ _
example : probes check_afcb3a1cbe7d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十七条（节选）　华侨学生在本市报考联合招收华侨、港澳台地区学生的普通高等学校的，教育、公安等部门应当按照国家和本市有关规定予以办理。
条件义务
-/
def check_afcb3a1cbe7d_17 : Clause := .duty "华侨学生在本市报考联合招收华侨、港澳台地区学生的普通高等学校的" "教育、公安等部门" "按照国家和本市有关规定予以办理"
theorem rule_afcb3a1cbe7d_17 (f : Key → Fact) :
    evaluate check_afcb3a1cbe7d_17 f = .opposed ↔ Opposed check_afcb3a1cbe7d_17 f :=
  opposed_iff _ _
example : probes check_afcb3a1cbe7d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十一条（节选）　市司法行政部门决定受理申请的，应当按照法定的时限和程序完成审核工作。
条件义务
-/
def check_ee98dc9bc782_11 : Clause := .duty "市司法行政部门决定受理申请的" "" "按照法定的时限和程序完成审核工作"
theorem rule_ee98dc9bc782_11 (f : Key → Fact) :
    evaluate check_ee98dc9bc782_11 f = .opposed ↔ Opposed check_ee98dc9bc782_11 f :=
  opposed_iff _ _
example : probes check_ee98dc9bc782_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十六条（节选）　未取得商品房销售许可证的，不得以任何形式销售商品房。
条件禁止
-/
def check_9e9379235293_16 : Clause := .ban "未取得商品房销售许可证的" "" "以任何形式销售商品房"
theorem rule_9e9379235293_16 (f : Key → Fact) :
    evaluate check_9e9379235293_16 f = .opposed ↔ Opposed check_9e9379235293_16 f :=
  opposed_iff _ _
example : probes check_9e9379235293_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十条（节选）　委托代理销售商品房的，应当明示代理销售机构。
条件义务
-/
def check_9e9379235293_30 : Clause := .duty "委托代理销售商品房的" "" "明示代理销售机构"
theorem rule_9e9379235293_30 (f : Key → Fact) :
    evaluate check_9e9379235293_30 f = .opposed ↔ Opposed check_9e9379235293_30 f :=
  opposed_iff _ _
example : probes check_9e9379235293_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十七条（节选）　下级人民政府做出处理决定涉及改变上级人民政府确权决定的，应当报经上级人民政府批准。
条件义务
-/
def check_a4b35057b5bb_17 : Clause := .duty "下级人民政府做出处理决定涉及改变上级人民政府确权决定的" "" "报经上级人民政府批准"
theorem rule_a4b35057b5bb_17 (f : Key → Fact) :
    evaluate check_a4b35057b5bb_17 f = .opposed ↔ Opposed check_a4b35057b5bb_17 f :=
  opposed_iff _ _
example : probes check_a4b35057b5bb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十一条（节选）　乡镇人民政府应当将永久基本农田的位置、范围向社会公告，并设立保护标志。
并列义务
-/
def check_a4b35057b5bb_21 : Clause := .both "乡镇人民政府" "将永久基本农田的位置、范围向社会公告" "设立保护标志"
theorem rule_a4b35057b5bb_21 (f : Key → Fact) :
    evaluate check_a4b35057b5bb_21 f = .opposed ↔ Opposed check_a4b35057b5bb_21 f :=
  opposed_iff _ _
example : probes check_a4b35057b5bb_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十二条（节选）　按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的，应当优先使用难以长期稳定利用的耕地。
条件义务
-/
def check_a4b35057b5bb_22 : Clause := .duty "按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的" "" "优先使用难以长期稳定利用的耕地"
theorem rule_a4b35057b5bb_22 (f : Key → Fact) :
    evaluate check_a4b35057b5bb_22 f = .opposed ↔ Opposed check_a4b35057b5bb_22 f :=
  opposed_iff _ _
example : probes check_a4b35057b5bb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十九条（节选）　企业事业单位拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_3edf90c2581f_19 : Clause := .duty "企业事业单位拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_3edf90c2581f_19 (f : Key → Fact) :
    evaluate check_3edf90c2581f_19 f = .opposed ↔ Opposed check_3edf90c2581f_19 f :=
  opposed_iff _ _
example : probes check_3edf90c2581f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十一条（节选）　转运的污染土壤属于危险废物的，修复施工单位应当依照法律法规和相关标准的要求进行处置。
条件义务
-/
def check_3edf90c2581f_31 : Clause := .duty "转运的污染土壤属于危险废物的" "修复施工单位" "依照法律法规和相关标准的要求进行处置"
theorem rule_3edf90c2581f_31 (f : Key → Fact) :
    evaluate check_3edf90c2581f_31 f = .opposed ↔ Opposed check_3edf90c2581f_31 f :=
  opposed_iff _ _
example : probes check_3edf90c2581f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十三条（节选）　相关企业事业单位应当及时通报可能受到危害的单位和居民，并向所在区生态环境主管部门和有关部门报告。
并列义务
-/
def check_3edf90c2581f_53 : Clause := .both "相关企业事业单位" "及时通报可能受到危害的单位和居民" "向所在区生态环境主管部门和有关部门报告"
theorem rule_3edf90c2581f_53 (f : Key → Fact) :
    evaluate check_3edf90c2581f_53 f = .opposed ↔ Opposed check_3edf90c2581f_53 f :=
  opposed_iff _ _
example : probes check_3edf90c2581f_53 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十四条（节选）　经批准的地下空间规划需要修改的，应当按照原审批程序审批。
条件义务
-/
def check_d03b7849f840_14 : Clause := .duty "经批准的地下空间规划需要修改的" "" "按照原审批程序审批"
theorem rule_d03b7849f840_14 (f : Key → Fact) :
    evaluate check_d03b7849f840_14 f = .opposed ↔ Opposed check_d03b7849f840_14 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十七条（节选）　地下建设项目施工需要使用界外土地的，应当向城乡规划主管部门申请办理临时用地规划审批手续。
条件义务
-/
def check_d03b7849f840_27 : Clause := .duty "地下建设项目施工需要使用界外土地的" "" "向城乡规划主管部门申请办理临时用地规划审批手续"
theorem rule_d03b7849f840_27 (f : Key → Fact) :
    evaluate check_d03b7849f840_27 f = .opposed ↔ Opposed check_d03b7849f840_27 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十九条（节选）　新建、扩建、改建各类地下建设项目的，应当向城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_d03b7849f840_29 : Clause := .duty "新建、扩建、改建各类地下建设项目的" "" "向城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_d03b7849f840_29 (f : Key → Fact) :
    evaluate check_d03b7849f840_29 f = .opposed ↔ Opposed check_d03b7849f840_29 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十二条（节选）　新建地下建设项目对已建成的项目或者城市规划确定的建设项目的结构、安全和建设可能产生影响的，建设单位应当委托具有相应资质的单位进行鉴定。
条件义务
-/
def check_d03b7849f840_32 : Clause := .duty "新建地下建设项目对已建成的项目或者城市规划确定的建设项目的结构、安全和建设可能产生影响的" "建设单位" "委托具有相应资质的单位进行鉴定"
theorem rule_d03b7849f840_32 (f : Key → Fact) :
    evaluate check_d03b7849f840_32 f = .opposed ↔ Opposed check_d03b7849f840_32 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十三条（节选）　地下建设项目涉及连通工程的，建设单位应当履行地下连通义务。
条件义务
-/
def check_d03b7849f840_43 : Clause := .duty "地下建设项目涉及连通工程的" "建设单位" "履行地下连通义务"
theorem rule_d03b7849f840_43 (f : Key → Fact) :
    evaluate check_d03b7849f840_43 f = .opposed ↔ Opposed check_d03b7849f840_43 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十四条（节选）　地下建设项目竣工以及地下建筑物、构筑物或者其他设施报废的，建设单位或者管理单位应当向城乡规划主管部门汇交信息数据、图纸、资料。
条件义务
-/
def check_d03b7849f840_44 : Clause := .duty "地下建设项目竣工以及地下建筑物、构筑物或者其他设施报废的" "建设单位或者管理单位" "向城乡规划主管部门汇交信息数据、图纸、资料"
theorem rule_d03b7849f840_44 (f : Key → Fact) :
    evaluate check_d03b7849f840_44 f = .opposed ↔ Opposed check_d03b7849f840_44 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十八条（节选）　地下建设项目施工造成相邻地上、地下建筑物或者构筑物损毁的，当事人应当依法承担相应责任。
条件义务
-/
def check_d03b7849f840_48 : Clause := .duty "地下建设项目施工造成相邻地上、地下建筑物或者构筑物损毁的" "当事人" "依法承担相应责任"
theorem rule_d03b7849f840_48 (f : Key → Fact) :
    evaluate check_d03b7849f840_48 f = .opposed ↔ Opposed check_d03b7849f840_48 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第八条（节选）　地名主管部门应当将历史地名保护列入同级地名规划，并与历史文化名城、历史文化街区等保护规划相衔接。
并列义务
-/
def check_1deeda4d6617_8 : Clause := .both "地名主管部门" "将历史地名保护列入同级地名规划" "与历史文化名城、历史文化街区等保护规划相衔接"
theorem rule_1deeda4d6617_8 (f : Key → Fact) :
    evaluate check_1deeda4d6617_8 f = .opposed ↔ Opposed check_1deeda4d6617_8 f :=
  opposed_iff _ _
example : probes check_1deeda4d6617_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十三条（节选）　决定不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2f5eb3d9452c_23 : Clause := .duty "决定不提请常务委员会会议审议的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2f5eb3d9452c_23 (f : Key → Fact) :
    evaluate check_2f5eb3d9452c_23 f = .opposed ↔ Opposed check_2f5eb3d9452c_23 f :=
  opposed_iff _ _
example : probes check_2f5eb3d9452c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十条（节选）　对有关专门委员会的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_2f5eb3d9452c_30 : Clause := .duty "对有关专门委员会的重要意见没有采纳的" "" "予以反馈"
theorem rule_2f5eb3d9452c_30 (f : Key → Fact) :
    evaluate check_2f5eb3d9452c_30 f = .opposed ↔ Opposed check_2f5eb3d9452c_30 f :=
  opposed_iff _ _
example : probes check_2f5eb3d9452c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_2f5eb3d9452c_63 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_2f5eb3d9452c_63 (f : Key → Fact) :
    evaluate check_2f5eb3d9452c_63 f = .opposed ↔ Opposed check_2f5eb3d9452c_63 f :=
  opposed_iff _ _
example : probes check_2f5eb3d9452c_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第三十二条（节选）　需要其他部门配合的，相关部门应当予以配合。
条件义务
-/
def check_c6df7d35eabf_32 : Clause := .duty "需要其他部门配合的" "相关部门" "予以配合"
theorem rule_c6df7d35eabf_32 (f : Key → Fact) :
    evaluate check_c6df7d35eabf_32 f = .opposed ↔ Opposed check_c6df7d35eabf_32 f :=
  opposed_iff _ _
example : probes check_c6df7d35eabf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四条（节选）　市和区人民政府应当向同级人民代表大会常务委员会报告城乡规划的制定和实施情况，并接受监督。
并列义务
-/
def check_c2f1437f4504_4 : Clause := .both "市和区人民政府" "向同级人民代表大会常务委员会报告城乡规划的制定和实施情况" "接受监督"
theorem rule_c2f1437f4504_4 (f : Key → Fact) :
    evaluate check_c2f1437f4504_4 f = .opposed ↔ Opposed check_c2f1437f4504_4 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十一条（节选）　控制性详细规划修改涉及总体规划强制性内容修改的，应当先修改总体规划。
条件义务
-/
def check_c2f1437f4504_31 : Clause := .duty "控制性详细规划修改涉及总体规划强制性内容修改的" "" "先修改总体规划"
theorem rule_c2f1437f4504_31 (f : Key → Fact) :
    evaluate check_c2f1437f4504_31 f = .opposed ↔ Opposed check_c2f1437f4504_31 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十二条（节选）　因经济和社会发展需要修改其他各类城乡规划的，应当按照原审批程序审批。
条件义务
-/
def check_c2f1437f4504_32 : Clause := .duty "因经济和社会发展需要修改其他各类城乡规划的" "" "按照原审批程序审批"
theorem rule_c2f1437f4504_32 (f : Key → Fact) :
    evaluate check_c2f1437f4504_32 f = .opposed ↔ Opposed check_c2f1437f4504_32 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十九条（节选）　确需改变的，应当依照城乡规划修改程序修改规划。
条件义务
-/
def check_c2f1437f4504_39 : Clause := .duty "确需改变的" "" "依照城乡规划修改程序修改规划"
theorem rule_c2f1437f4504_39 (f : Key → Fact) :
    evaluate check_c2f1437f4504_39 f = .opposed ↔ Opposed check_c2f1437f4504_39 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十八条（节选）　未取得建设用地规划许可证的，不得批准用地和供地。
条件禁止
-/
def check_c2f1437f4504_48 : Clause := .ban "未取得建设用地规划许可证的" "" "批准用地和供地"
theorem rule_c2f1437f4504_48 (f : Key → Fact) :
    evaluate check_c2f1437f4504_48 f = .opposed ↔ Opposed check_c2f1437f4504_48 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十六条（节选）　建设单位或者个人需要变更已批准的建设工程规划许可证内容的，应当报原审批部门审批。
条件义务
-/
def check_c2f1437f4504_56 : Clause := .duty "建设单位或者个人需要变更已批准的建设工程规划许可证内容的" "" "报原审批部门审批"
theorem rule_c2f1437f4504_56 (f : Key → Fact) :
    evaluate check_c2f1437f4504_56 f = .opposed ↔ Opposed check_c2f1437f4504_56 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第六十条（节选）　建设单位或者个人需要变更乡村建设规划许可内容的，应当经原审批部门审批。
条件义务
-/
def check_c2f1437f4504_60 : Clause := .duty "建设单位或者个人需要变更乡村建设规划许可内容的" "" "经原审批部门审批"
theorem rule_c2f1437f4504_60 (f : Key → Fact) :
    evaluate check_c2f1437f4504_60 f = .opposed ↔ Opposed check_c2f1437f4504_60 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十四条（节选）　违法建设单位或者个人以及施工单位接到停止施工的通知后拒不停止施工的，供电、供水企业不得向违法建设提供违法施工用电、用水。
条件禁止
-/
def check_c2f1437f4504_84 : Clause := .ban "违法建设单位或者个人以及施工单位接到停止施工的通知后拒不停止施工的" "供电、供水企业" "向违法建设提供违法施工用电、用水"
theorem rule_c2f1437f4504_84 (f : Key → Fact) :
    evaluate check_c2f1437f4504_84 f = .opposed ↔ Opposed check_c2f1437f4504_84 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_84 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_bbd99c4fbf77_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_bbd99c4fbf77_13 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_13 f = .opposed ↔ Opposed check_bbd99c4fbf77_13 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十条（节选）　需要调整城市供水价格的，有关部门应当组织听证。
条件义务
-/
def check_bbd99c4fbf77_20 : Clause := .duty "需要调整城市供水价格的" "有关部门" "组织听证"
theorem rule_bbd99c4fbf77_20 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_20 f = .opposed ↔ Opposed check_bbd99c4fbf77_20 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十一条（节选）　供水企业进行工程施工、设备维修需要降压的，应当提前向供水管理部门报告。
条件义务
-/
def check_bbd99c4fbf77_21 : Clause := .duty "供水企业进行工程施工、设备维修需要降压的" "" "提前向供水管理部门报告"
theorem rule_bbd99c4fbf77_21 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_21 f = .opposed ↔ Opposed check_bbd99c4fbf77_21 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十五条（节选）　需要试验用户内部消防防险设施的，应当通知供水企业启封。
条件义务
-/
def check_bbd99c4fbf77_35 : Clause := .duty "需要试验用户内部消防防险设施的" "" "通知供水企业启封"
theorem rule_bbd99c4fbf77_35 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_35 f = .opposed ↔ Opposed check_bbd99c4fbf77_35 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十四条（节选）　片区策划方案确需修改的，应当履行原批准程序。
条件义务
-/
def check_b8083ba54a43_14 : Clause := .duty "片区策划方案确需修改的" "" "履行原批准程序"
theorem rule_b8083ba54a43_14 (f : Key → Fact) :
    evaluate check_b8083ba54a43_14 f = .opposed ↔ Opposed check_b8083ba54a43_14 f :=
  opposed_iff _ _
example : probes check_b8083ba54a43_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十三条（节选）　涉及存量资产盘活、城市历史文化保护传承、生态系统修复和道路交通等内容的，区人民政府应当征求市发展改革、财政、规划资源、住房城乡建设、文化和旅游、生态环境、公安等部门的意见。
条件义务
-/
def check_b8083ba54a43_23 : Clause := .duty "涉及存量资产盘活、城市历史文化保护传承、生态系统修复和道路交通等内容的" "区人民政府" "征求市发展改革、财政、规划资源、住房城乡建设、文化和旅游、生态环境、公安等部门的意见"
theorem rule_b8083ba54a43_23 (f : Key → Fact) :
    evaluate check_b8083ba54a43_23 f = .opposed ↔ Opposed check_b8083ba54a43_23 f :=
  opposed_iff _ _
example : probes check_b8083ba54a43_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十六条（节选）　特殊建设工程符合规定情形的，应当依法依规开展特殊消防设计专家评审。
条件义务
-/
def check_b8083ba54a43_36 : Clause := .duty "特殊建设工程符合规定情形的" "" "依法依规开展特殊消防设计专家评审"
theorem rule_b8083ba54a43_36 (f : Key → Fact) :
    evaluate check_b8083ba54a43_36 f = .opposed ↔ Opposed check_b8083ba54a43_36 f :=
  opposed_iff _ _
example : probes check_b8083ba54a43_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十四条（节选）　经许可占用的，申请人应当交纳占路费和占路损坏修复保证金。
条件义务
-/
def check_8bb03f697d33_24 : Clause := .duty "经许可占用的" "申请人" "交纳占路费和占路损坏修复保证金"
theorem rule_8bb03f697d33_24 (f : Key → Fact) :
    evaluate check_8bb03f697d33_24 f = .opposed ↔ Opposed check_8bb03f697d33_24 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十八条（节选）　经许可挖掘的，申请人应当交纳城市道路挖掘修复费。
条件义务
-/
def check_8bb03f697d33_28 : Clause := .duty "经许可挖掘的" "申请人" "交纳城市道路挖掘修复费"
theorem rule_8bb03f697d33_28 (f : Key → Fact) :
    evaluate check_8bb03f697d33_28 f = .opposed ↔ Opposed check_8bb03f697d33_28 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三十条（节选）　需要移动位置、扩大面积、延长时间的，应当办理变更手续。
条件义务
-/
def check_8bb03f697d33_30 : Clause := .duty "需要移动位置、扩大面积、延长时间的" "" "办理变更手续"
theorem rule_8bb03f697d33_30 (f : Key → Fact) :
    evaluate check_8bb03f697d33_30 f = .opposed ↔ Opposed check_8bb03f697d33_30 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第二十一条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的，应当向城镇排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证）。
条件义务
-/
def check_4973dc53ebc4_21 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的" "" "向城镇排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证）"
theorem rule_4973dc53ebc4_21 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_21 f = .opposed ↔ Opposed check_4973dc53ebc4_21 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十一条（节选）　无法拆除的，应当采取封填、灌浆等安全处置措施。
条件义务
-/
def check_4973dc53ebc4_51 : Clause := .duty "无法拆除的" "" "采取封填、灌浆等安全处置措施"
theorem rule_4973dc53ebc4_51 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_51 f = .opposed ↔ Opposed check_4973dc53ebc4_51 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第十条（节选）　企业、科研机构、高等学校需要通过上述手段进行细胞采集的，应当委托相应的医疗机构进行。
条件义务
-/
def check_1b004e01d568_10 : Clause := .duty "企业、科研机构、高等学校需要通过上述手段进行细胞采集的" "" "委托相应的医疗机构进行"
theorem rule_1b004e01d568_10 (f : Key → Fact) :
    evaluate check_1b004e01d568_10 f = .opposed ↔ Opposed check_1b004e01d568_10 f :=
  opposed_iff _ _
example : probes check_1b004e01d568_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二十八条（节选）　经批准在基本农田保护区内耕地上兴建国家和本市重点项目的，必须遵守国家有关建设项目环境保护管理的规定。
条件义务
-/
def check_b05ff8383ac8_28 : Clause := .duty "经批准在基本农田保护区内耕地上兴建国家和本市重点项目的" "" "遵守国家有关建设项目环境保护管理的规定"
theorem rule_b05ff8383ac8_28 (f : Key → Fact) :
    evaluate check_b05ff8383ac8_28 f = .opposed ↔ Opposed check_b05ff8383ac8_28 f :=
  opposed_iff _ _
example : probes check_b05ff8383ac8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十六条（节选）　市人民政府应当制定重污染天气应急预案，并向社会公布。
并列义务
-/
def check_9a0d228dba15_66 : Clause := .both "市人民政府" "制定重污染天气应急预案" "向社会公布"
theorem rule_9a0d228dba15_66 (f : Key → Fact) :
    evaluate check_9a0d228dba15_66 f = .opposed ↔ Opposed check_9a0d228dba15_66 f :=
  opposed_iff _ _
example : probes check_9a0d228dba15_66 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十三条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_a245b9d067f2_23 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_a245b9d067f2_23 (f : Key → Fact) :
    evaluate check_a245b9d067f2_23 f = .opposed ↔ Opposed check_a245b9d067f2_23 f :=
  opposed_iff _ _
example : probes check_a245b9d067f2_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
条件义务
-/
def check_7628bfb9f148_20 : Clause := .duty "从业人员在一百人以下的" "" "配备专职或者兼职的安全生产管理人员"
theorem rule_7628bfb9f148_20 (f : Key → Fact) :
    evaluate check_7628bfb9f148_20 f = .opposed ↔ Opposed check_7628bfb9f148_20 f :=
  opposed_iff _ _
example : probes check_7628bfb9f148_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十三条（节选）　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的，应当按照国家有关规定报国家宗教事务部门审批。
条件义务
-/
def check_8b3b780d39d7_23 : Clause := .duty "宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的" "" "按照国家有关规定报国家宗教事务部门审批"
theorem rule_8b3b780d39d7_23 (f : Key → Fact) :
    evaluate check_8b3b780d39d7_23 f = .opposed ↔ Opposed check_8b3b780d39d7_23 f :=
  opposed_iff _ _
example : probes check_8b3b780d39d7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十七条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_8b3b780d39d7_27 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_8b3b780d39d7_27 (f : Key → Fact) :
    evaluate check_8b3b780d39d7_27 f = .opposed ↔ Opposed check_8b3b780d39d7_27 f :=
  opposed_iff _ _
example : probes check_8b3b780d39d7_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十四条（节选）　不动产物权变更、转移的，应当及时办理变更、转移登记。
条件义务
-/
def check_8b3b780d39d7_44 : Clause := .duty "不动产物权变更、转移的" "" "及时办理变更、转移登记"
theorem rule_8b3b780d39d7_44 (f : Key → Fact) :
    evaluate check_8b3b780d39d7_44 f = .opposed ↔ Opposed check_8b3b780d39d7_44 f :=
  opposed_iff _ _
example : probes check_8b3b780d39d7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十三条（节选）　外国人拟在寺观教堂举行集体宗教活动的，应当由召集人向市宗教团体提出申请。
条件义务
-/
def check_8b3b780d39d7_53 : Clause := .duty "外国人拟在寺观教堂举行集体宗教活动的" "" "由召集人向市宗教团体提出申请"
theorem rule_8b3b780d39d7_53 (f : Key → Fact) :
    evaluate check_8b3b780d39d7_53 f = .opposed ↔ Opposed check_8b3b780d39d7_53 f :=
  opposed_iff _ _
example : probes check_8b3b780d39d7_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十四条（节选）　外国人申请拟在临时地点进行集体宗教活动的，应当由召集人向所在地的区宗教事务部门提出申请。
条件义务
-/
def check_8b3b780d39d7_54 : Clause := .duty "外国人申请拟在临时地点进行集体宗教活动的" "" "由召集人向所在地的区宗教事务部门提出申请"
theorem rule_8b3b780d39d7_54 (f : Key → Fact) :
    evaluate check_8b3b780d39d7_54 f = .opposed ↔ Opposed check_8b3b780d39d7_54 f :=
  opposed_iff _ _
example : probes check_8b3b780d39d7_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十八条（节选）　学校发现校舍存在安全隐患的，应当采取应急措施并向所属教育行政部门报告。
条件义务
-/
def check_a5d0d9d206bc_18 : Clause := .duty "学校发现校舍存在安全隐患的" "" "采取应急措施并向所属教育行政部门报告"
theorem rule_a5d0d9d206bc_18 (f : Key → Fact) :
    evaluate check_a5d0d9d206bc_18 f = .opposed ↔ Opposed check_a5d0d9d206bc_18 f :=
  opposed_iff _ _
example : probes check_a5d0d9d206bc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十九条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读，并为其学习、康复、生活提供帮助。
并列义务
-/
def check_a5d0d9d206bc_19 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾适龄儿童、少年随班就读" "为其学习、康复、生活提供帮助"
theorem rule_a5d0d9d206bc_19 (f : Key → Fact) :
    evaluate check_a5d0d9d206bc_19 f = .opposed ↔ Opposed check_a5d0d9d206bc_19 f :=
  opposed_iff _ _
example : probes check_a5d0d9d206bc_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第九条（节选）　市和区人民政府应当制定防空袭预案和实施保障计划，并组织必要的综合演练。
并列义务
-/
def check_c64f659481e4_9 : Clause := .both "市和区人民政府" "制定防空袭预案和实施保障计划" "组织必要的综合演练"
theorem rule_c64f659481e4_9 (f : Key → Fact) :
    evaluate check_c64f659481e4_9 f = .opposed ↔ Opposed check_c64f659481e4_9 f :=
  opposed_iff _ _
example : probes check_c64f659481e4_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十条（节选）　申请改造人民防空工程的，应当报送改造申请书、改造设计方案和相关设计图纸。
条件义务
-/
def check_c64f659481e4_20 : Clause := .duty "申请改造人民防空工程的" "" "报送改造申请书、改造设计方案和相关设计图纸"
theorem rule_c64f659481e4_20 (f : Key → Fact) :
    evaluate check_c64f659481e4_20 f = .opposed ↔ Opposed check_c64f659481e4_20 f :=
  opposed_iff _ _
example : probes check_c64f659481e4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十一条（节选）　代表因健康等特殊原因不能出席会议的，应当向大会秘书处或者乡、民族乡、镇的人民代表大会主席团书面请假并经批准。
条件义务
-/
def check_05ecc0f8c64e_11 : Clause := .duty "代表因健康等特殊原因不能出席会议的" "" "向大会秘书处或者乡、民族乡、镇的人民代表大会主席团书面请假并经批准"
theorem rule_05ecc0f8c64e_11 (f : Key → Fact) :
    evaluate check_05ecc0f8c64e_11 f = .opposed ↔ Opposed check_05ecc0f8c64e_11 f :=
  opposed_iff _ _
example : probes check_05ecc0f8c64e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十六条（节选）　代表的工作单位、职务、联系方式等发生变化的，应当及时告知本级人民代表大会常务委员会代表工作委员会或者乡、民族乡、镇的人民代表大会主席或者副主席。
条件义务
-/
def check_05ecc0f8c64e_46 : Clause := .duty "代表的工作单位、职务、联系方式等发生变化的" "" "及时告知本级人民代表大会常务委员会代表工作委员会或者乡、民族乡、镇的人民代表大会主席或者副主席"
theorem rule_05ecc0f8c64e_46 (f : Key → Fact) :
    evaluate check_05ecc0f8c64e_46 f = .opposed ↔ Opposed check_05ecc0f8c64e_46 f :=
  opposed_iff _ _
example : probes check_05ecc0f8c64e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十六条（节选）　市人民代表大会代表被暂时停止执行代表职务或者在任期内恢复执行代表职务的，市人民代表大会常务委员会应当通知代表本人、代表的原选举单位及其所在的代表小组。
条件义务
-/
def check_05ecc0f8c64e_56 : Clause := .duty "市人民代表大会代表被暂时停止执行代表职务或者在任期内恢复执行代表职务的" "市人民代表大会常务委员会" "通知代表本人、代表的原选举单位及其所在的代表小组"
theorem rule_05ecc0f8c64e_56 (f : Key → Fact) :
    evaluate check_05ecc0f8c64e_56 f = .opposed ↔ Opposed check_05ecc0f8c64e_56 f :=
  opposed_iff _ _
example : probes check_05ecc0f8c64e_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十八条（节选）　接受其辞职的，应当予以公告。
条件义务
-/
def check_05ecc0f8c64e_58 : Clause := .duty "接受其辞职的" "" "予以公告"
theorem rule_05ecc0f8c64e_58 (f : Key → Fact) :
    evaluate check_05ecc0f8c64e_58 f = .opposed ↔ Opposed check_05ecc0f8c64e_58 f :=
  opposed_iff _ _
example : probes check_05ecc0f8c64e_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十五条（节选）　农业新品种、新技术需要进行审定、登记、评价的，应当依照法律、法规规定的条件和程序进行。
条件义务
-/
def check_dbe5e9489fa4_25 : Clause := .duty "农业新品种、新技术需要进行审定、登记、评价的" "" "依照法律、法规规定的条件和程序进行"
theorem rule_dbe5e9489fa4_25 (f : Key → Fact) :
    evaluate check_dbe5e9489fa4_25 f = .opposed ↔ Opposed check_dbe5e9489fa4_25 f :=
  opposed_iff _ _
example : probes check_dbe5e9489fa4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十三条（节选）　企业、事业单位、社会组织应当研究处理，并给予书面答复。
并列义务
-/
def check_e3ecc4fc9aeb_33 : Clause := .both "企业、事业单位、社会组织" "研究处理" "给予书面答复"
theorem rule_e3ecc4fc9aeb_33 (f : Key → Fact) :
    evaluate check_e3ecc4fc9aeb_33 f = .opposed ↔ Opposed check_e3ecc4fc9aeb_33 f :=
  opposed_iff _ _
example : probes check_e3ecc4fc9aeb_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十六条（节选）　在国家或者集体所有的土地上承包造林的，应当签订合同。
条件义务
-/
def check_2e2c415bb730_16 : Clause := .duty "在国家或者集体所有的土地上承包造林的" "" "签订合同"
theorem rule_2e2c415bb730_16 (f : Key → Fact) :
    evaluate check_2e2c415bb730_16 f = .opposed ↔ Opposed check_2e2c415bb730_16 f :=
  opposed_iff _ _
example : probes check_2e2c415bb730_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第九条（节选）　准备结婚的男女双方进行婚前医学检查的，应当到婚检机构进行检查。
条件义务
-/
def check_2f6c88a4c174_9 : Clause := .duty "准备结婚的男女双方进行婚前医学检查的" "" "到婚检机构进行检查"
theorem rule_2f6c88a4c174_9 (f : Key → Fact) :
    evaluate check_2f6c88a4c174_9 f = .opposed ↔ Opposed check_2f6c88a4c174_9 f :=
  opposed_iff _ _
example : probes check_2f6c88a4c174_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十七条（节选）　医疗保健机构对已接受医学检查的，应当出具诊断证明。
条件义务
-/
def check_2f6c88a4c174_17 : Clause := .duty "医疗保健机构对已接受医学检查的" "" "出具诊断证明"
theorem rule_2f6c88a4c174_17 (f : Key → Fact) :
    evaluate check_2f6c88a4c174_17 f = .opposed ↔ Opposed check_2f6c88a4c174_17 f :=
  opposed_iff _ _
example : probes check_2f6c88a4c174_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十一条（节选）　医学上确需鉴定的，必须由市卫生计生行政部门指定的医疗保健机构按照国务院卫生计生行政部门的规定进行鉴定。
条件义务
-/
def check_2f6c88a4c174_21 : Clause := .duty "医学上确需鉴定的" "" "由市卫生计生行政部门指定的医疗保健机构按照国务院卫生计生行政部门的规定进行鉴定"
theorem rule_2f6c88a4c174_21 (f : Key → Fact) :
    evaluate check_2f6c88a4c174_21 f = .opposed ↔ Opposed check_2f6c88a4c174_21 f :=
  opposed_iff _ _
example : probes check_2f6c88a4c174_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第二十一条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_7f837aac0764_21 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_7f837aac0764_21 (f : Key → Fact) :
    evaluate check_7f837aac0764_21 f = .opposed ↔ Opposed check_7f837aac0764_21 f :=
  opposed_iff _ _
example : probes check_7f837aac0764_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第二十四条（节选）　不具备监测条件和能力的，应当按照国家规定委托具备相应水土保持监测资质的机构进行监测。
条件义务
-/
def check_7f837aac0764_24 : Clause := .duty "不具备监测条件和能力的" "" "按照国家规定委托具备相应水土保持监测资质的机构进行监测"
theorem rule_7f837aac0764_24 (f : Key → Fact) :
    evaluate check_7f837aac0764_24 f = .opposed ↔ Opposed check_7f837aac0764_24 f :=
  opposed_iff _ _
example : probes check_7f837aac0764_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十五条（节选）　排水口门管理单位应当按照核定的污染物排放量控制指标进行管理，并服从水行政主管部门的统一调度。
并列义务
-/
def check_47bcc89184c6_15 : Clause := .both "排水口门管理单位" "按照核定的污染物排放量控制指标进行管理" "服从水行政主管部门的统一调度"
theorem rule_47bcc89184c6_15 (f : Key → Fact) :
    evaluate check_47bcc89184c6_15 f = .opposed ↔ Opposed check_47bcc89184c6_15 f :=
  opposed_iff _ _
example : probes check_47bcc89184c6_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十八条（节选）　决定批准的，应当同时签发取水申请批准文件。
条件义务
-/
def check_47bcc89184c6_18 : Clause := .duty "决定批准的" "" "同时签发取水申请批准文件"
theorem rule_47bcc89184c6_18 (f : Key → Fact) :
    evaluate check_47bcc89184c6_18 f = .opposed ↔ Opposed check_47bcc89184c6_18 f :=
  opposed_iff _ _
example : probes check_47bcc89184c6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三十四条（节选）　造成工程设施损坏的，应当承担赔偿责任。
条件义务
-/
def check_47bcc89184c6_34 : Clause := .duty "造成工程设施损坏的" "" "承担赔偿责任"
theorem rule_47bcc89184c6_34 (f : Key → Fact) :
    evaluate check_47bcc89184c6_34 f = .opposed ↔ Opposed check_47bcc89184c6_34 f :=
  opposed_iff _ _
example : probes check_47bcc89184c6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十一条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_630fae7820ff_11 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_630fae7820ff_11 (f : Key → Fact) :
    evaluate check_630fae7820ff_11 f = .opposed ↔ Opposed check_630fae7820ff_11 f :=
  opposed_iff _ _
example : probes check_630fae7820ff_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十四条（节选）　参加人已经集合的，应当负责立即解散。
条件义务
-/
def check_630fae7820ff_14 : Clause := .duty "参加人已经集合的" "" "负责立即解散"
theorem rule_630fae7820ff_14 (f : Key → Fact) :
    evaluate check_630fae7820ff_14 f = .opposed ↔ Opposed check_630fae7820ff_14 f :=
  opposed_iff _ _
example : probes check_630fae7820ff_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十六条（节选）　有关金融机构应当予以协助，并提供相关证明材料。
并列义务
-/
def check_6a4c89ac941f_16 : Clause := .both "有关金融机构" "予以协助" "提供相关证明材料"
theorem rule_6a4c89ac941f_16 (f : Key → Fact) :
    evaluate check_6a4c89ac941f_16 f = .opposed ↔ Opposed check_6a4c89ac941f_16 f :=
  opposed_iff _ _
example : probes check_6a4c89ac941f_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十七条（节选）　上述部门在行政执法中需要审计机关协助查证的，审计机关应当予以协助。
条件义务
-/
def check_6a4c89ac941f_17 : Clause := .duty "上述部门在行政执法中需要审计机关协助查证的" "审计机关" "予以协助"
theorem rule_6a4c89ac941f_17 (f : Key → Fact) :
    evaluate check_6a4c89ac941f_17 f = .opposed ↔ Opposed check_6a4c89ac941f_17 f :=
  opposed_iff _ _
example : probes check_6a4c89ac941f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十九条（节选）　从事客运公共交通线路运营的，应当取得线路经营权。
条件义务
-/
def check_1c2db3962bd1_19 : Clause := .duty "从事客运公共交通线路运营的" "" "取得线路经营权"
theorem rule_1c2db3962bd1_19 (f : Key → Fact) :
    evaluate check_1c2db3962bd1_19 f = .opposed ↔ Opposed check_1c2db3962bd1_19 f :=
  opposed_iff _ _
example : probes check_1c2db3962bd1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第七条（节选）　对符合规定的，交通运输管理部门应当在法定期限内核发客运出租汽车经营资格证、客运出租汽车车辆运营证。
条件义务
-/
def check_1dfc1a041c05_7 : Clause := .duty "对符合规定的" "交通运输管理部门" "在法定期限内核发客运出租汽车经营资格证、客运出租汽车车辆运营证"
theorem rule_1dfc1a041c05_7 (f : Key → Fact) :
    evaluate check_1dfc1a041c05_7 f = .opposed ↔ Opposed check_1dfc1a041c05_7 f :=
  opposed_iff _ _
example : probes check_1dfc1a041c05_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十条（节选）　客运出租汽车经营者歇业、停业或者停止部分客运出租汽车车辆运营的，应当到交通运输管理部门办理歇业、停业手续。
条件义务
-/
def check_1dfc1a041c05_10 : Clause := .duty "客运出租汽车经营者歇业、停业或者停止部分客运出租汽车车辆运营的" "" "到交通运输管理部门办理歇业、停业手续"
theorem rule_1dfc1a041c05_10 (f : Key → Fact) :
    evaluate check_1dfc1a041c05_10 f = .opposed ↔ Opposed check_1dfc1a041c05_10 f :=
  opposed_iff _ _
example : probes check_1dfc1a041c05_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
