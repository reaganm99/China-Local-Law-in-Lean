import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十四条（节选）　片区管理机构和省人民政府有关部门应当及时主动提供信息，
及时办理
-/
def check_655c23a0381a_54 : Rule := ⟨.time, "片区管理机构和省人民政府有关部门", "及时", "主动提供信息"⟩
theorem rule_655c23a0381a_54 (e : Evidence) :
    review check_655c23a0381a_54 e = .complete ↔ fulfilled check_655c23a0381a_54 e :=
  complete_iff check_655c23a0381a_54 e
example : tests check_655c23a0381a_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十一条（节选）　省、市、县人民政府林业和草原、应急管理部门,塞罕坝机械林场以及周边区域森林草原的管理机构、乡（镇）人民政府发现火情或者接到火情报告后,应当立即组织扑救,同时上报。
立即办理
-/
def check_53829ec33b70_51 : Rule := ⟨.time, "省、市、县人民政府林业和草原、应急管理部门,塞罕坝机械林场以及周边区域森林草原的管理机构、乡（镇）人民政府发现火情或者接到火情报告后,", "立即", "组织扑救,同时上报"⟩
theorem rule_53829ec33b70_51 (e : Evidence) :
    review check_53829ec33b70_51 e = .complete ↔ fulfilled check_53829ec33b70_51 e :=
  complete_iff check_53829ec33b70_51 e
example : tests check_53829ec33b70_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十二条（节选）　发生森林草原火灾,火灾发生地的塞罕坝机械林场以及周边区域森林草原管理机构、乡（镇）人民政府应当立即启动相应森林草原火灾应急预案,先行扑救,并立即报告省、市、县人民政府森林草原防灭火指挥机构。
立即办理
-/
def check_53829ec33b70_52 : Rule := ⟨.time, "发生森林草原火灾,火灾发生地的塞罕坝机械林场以及周边区域森林草原管理机构、乡（镇）人民政府", "立即", "启动相应森林草原火灾应急预案,先行扑救,并立即报告省、市、县人民政府森林草原防灭火指挥机构"⟩
theorem rule_53829ec33b70_52 (e : Evidence) :
    review check_53829ec33b70_52 e = .complete ↔ fulfilled check_53829ec33b70_52 e :=
  complete_iff check_53829ec33b70_52 e
example : tests check_53829ec33b70_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十七条（节选）　展会举办中发现参展者专利侵权、假冒专利行为的，展会举办者应当及时采取措施予以制止。
及时办理
-/
def check_d0d27f7af7c3_37 : Rule := ⟨.time, "展会举办中发现参展者专利侵权、假冒专利行为的，展会举办者", "及时", "采取措施予以制止"⟩
theorem rule_d0d27f7af7c3_37 (e : Evidence) :
    review check_d0d27f7af7c3_37 e = .complete ↔ fulfilled check_d0d27f7af7c3_37 e :=
  complete_iff check_d0d27f7af7c3_37 e
example : tests check_d0d27f7af7c3_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十一条（节选）　在乡镇人民代表大会闭会期间，执行机关应当立即书面报告乡镇人民代表大会主席团，
立即办理
-/
def check_adb475454362_31 : Rule := ⟨.time, "在乡镇人民代表大会闭会期间，执行机关", "立即", "书面报告乡镇人民代表大会主席团"⟩
theorem rule_adb475454362_31 (e : Evidence) :
    review check_adb475454362_31 e = .complete ↔ fulfilled check_adb475454362_31 e :=
  complete_iff check_adb475454362_31 e
example : tests check_adb475454362_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十五条（节选）　个人求职应当如实提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况。
如实提供
-/
def check_5e84e09d7002_35 : Rule := ⟨.truthful, "个人求职", "如实", "提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况"⟩
theorem rule_5e84e09d7002_35 (e : Evidence) :
    review check_5e84e09d7002_35 e = .complete ↔ fulfilled check_5e84e09d7002_35 e :=
  complete_iff check_5e84e09d7002_35 e
example : tests check_5e84e09d7002_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十八条（节选）　公告及名单应当及时在常务委员会公报上刊载。
及时办理
-/
def check_ed6cacded8fd_28 : Rule := ⟨.time, "公告及名单", "及时", "在常务委员会公报上刊载"⟩
theorem rule_ed6cacded8fd_28 (e : Evidence) :
    review check_ed6cacded8fd_28 e = .complete ↔ fulfilled check_ed6cacded8fd_28 e :=
  complete_iff check_ed6cacded8fd_28 e
example : tests check_ed6cacded8fd_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十七条（节选）　县级以上人民政府有关部门、行业协会等应当及时总结、推广厉行节约、反对餐饮浪费的好经验、好做法，
及时办理
-/
def check_18b160e79133_27 : Rule := ⟨.time, "县级以上人民政府有关部门、行业协会等", "及时", "总结、推广厉行节约、反对餐饮浪费的好经验、好做法"⟩
theorem rule_18b160e79133_27 (e : Evidence) :
    review check_18b160e79133_27 e = .complete ↔ fulfilled check_18b160e79133_27 e :=
  complete_iff check_18b160e79133_27 e
example : tests check_18b160e79133_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第四条（节选）　省人大代表依法联名提出的法规案，符合列入立法规划或者立法计划条件的，应当及时列入立法规划或者立法计划。
及时办理
-/
def check_1d20e7b2c661_4 : Rule := ⟨.time, "省人大代表依法联名提出的法规案，符合列入立法规划或者立法计划条件的，", "及时", "列入立法规划或者立法计划"⟩
theorem rule_1d20e7b2c661_4 (e : Evidence) :
    review check_1d20e7b2c661_4 e = .complete ↔ fulfilled check_1d20e7b2c661_4 e :=
  complete_iff check_1d20e7b2c661_4 e
example : tests check_1d20e7b2c661_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十四条（节选）　涉及重大体制和政策调整的重大事项议题、决议决定草案及讨论中的重要分歧意见，应当及时向省委请示报告。
及时办理
-/
def check_f9c78d68042c_14 : Rule := ⟨.time, "涉及重大体制和政策调整的重大事项议题、决议决定草案及讨论中的重要分歧意见，", "及时", "向省委请示报告"⟩
theorem rule_f9c78d68042c_14 (e : Evidence) :
    review check_f9c78d68042c_14 e = .complete ↔ fulfilled check_f9c78d68042c_14 e :=
  complete_iff check_f9c78d68042c_14 e
example : tests check_f9c78d68042c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第八条（节选）　常务委员会会议闭会以后，应当及时召开主任会议，
及时办理
-/
def check_f3694bfb8133_8 : Rule := ⟨.time, "常务委员会会议闭会以后，", "及时", "召开主任会议"⟩
theorem rule_f3694bfb8133_8 (e : Evidence) :
    review check_f3694bfb8133_8 e = .complete ↔ fulfilled check_f3694bfb8133_8 e :=
  complete_iff check_f3694bfb8133_8 e
example : tests check_f3694bfb8133_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十二条（节选）　有关的专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_e331197abdc3_32 : Rule := ⟨.time, "有关的专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_e331197abdc3_32 (e : Evidence) :
    review check_e331197abdc3_32 e = .complete ↔ fulfilled check_e331197abdc3_32 e :=
  complete_iff check_e331197abdc3_32 e
example : tests check_e331197abdc3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十一条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_e331197abdc3_41 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_e331197abdc3_41 (e : Evidence) :
    review check_e331197abdc3_41 e = .complete ↔ fulfilled check_e331197abdc3_41 e :=
  complete_iff check_e331197abdc3_41 e
example : tests check_e331197abdc3_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十八条（节选）　省人民代表大会通过的地方性法规、决议、决定，发布的公告等，应当及时在省人民代表大会常务委员会公报、河北日报、河北人大网以及河北广播电视台刊载和播出。
及时办理
-/
def check_e331197abdc3_68 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定，发布的公告等，", "及时", "在省人民代表大会常务委员会公报、河北日报、河北人大网以及河北广播电视台刊载和播出"⟩
theorem rule_e331197abdc3_68 (e : Evidence) :
    review check_e331197abdc3_68 e = .complete ↔ fulfilled check_e331197abdc3_68 e :=
  complete_iff check_e331197abdc3_68 e
example : tests check_e331197abdc3_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第四十八条（节选）　地方总工会应当定期对企业实行民主管理情况进行监督。
周期办理
-/
def check_0137303619b7_48 : Rule := ⟨.period, "地方总工会", "定期", "对企业实行民主管理情况进行监督"⟩
theorem rule_0137303619b7_48 (e : Evidence) :
    review check_0137303619b7_48 e = .complete ↔ fulfilled check_0137303619b7_48 e :=
  complete_iff check_0137303619b7_48 e
example : tests check_0137303619b7_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十四条（节选）　省总工会应当会同有关部门建立健全吸引省外高技能人才来河北参赛机制，
会同办理
-/
def check_a2bb8f6914d8_14 : Rule := ⟨.joint, "省总工会", "会同有关部门", "建立健全吸引省外高技能人才来河北参赛机制"⟩
theorem rule_a2bb8f6914d8_14 (e : Evidence) :
    review check_a2bb8f6914d8_14 e = .complete ↔ fulfilled check_a2bb8f6914d8_14 e :=
  complete_iff check_a2bb8f6914d8_14 e
example : tests check_a2bb8f6914d8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十七条（节选）　企业在协商会议开始十个工作日前，应当如实向职工方协商代表提供企业经营状况和相关财务报表等与协商议题相关的资料和说明。
如实提供
-/
def check_2e375e61cdda_27 : Rule := ⟨.truthful, "企业在协商会议开始十个工作日前，", "如实", "向职工方协商代表提供企业经营状况和相关财务报表等与协商议题相关的资料和说明"⟩
theorem rule_2e375e61cdda_27 (e : Evidence) :
    review check_2e375e61cdda_27 e = .complete ↔ fulfilled check_2e375e61cdda_27 e :=
  complete_iff check_2e375e61cdda_27 e
example : tests check_2e375e61cdda_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十二条（节选）　县级以上地方总工会、产业工会、行业工会应当定期对企业集体协商和集体合同履行情况进行监督，
周期办理
-/
def check_2e375e61cdda_42 : Rule := ⟨.period, "县级以上地方总工会、产业工会、行业工会", "定期", "对企业集体协商和集体合同履行情况进行监督"⟩
theorem rule_2e375e61cdda_42 (e : Evidence) :
    review check_2e375e61cdda_42 e = .complete ↔ fulfilled check_2e375e61cdda_42 e :=
  complete_iff check_2e375e61cdda_42 e
example : tests check_2e375e61cdda_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十三条（节选）　集体协商双方首席代表应当每年至少向职工代表大会或者职工大会报告一次集体合同的履行情况。
逐年办理
-/
def check_2e375e61cdda_43 : Rule := ⟨.period, "集体协商双方首席代表", "每年", "至少向职工代表大会或者职工大会报告一次集体合同的履行情况"⟩
theorem rule_2e375e61cdda_43 (e : Evidence) :
    review check_2e375e61cdda_43 e = .complete ↔ fulfilled check_2e375e61cdda_43 e :=
  complete_iff check_2e375e61cdda_43 e
example : tests check_2e375e61cdda_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第十二条（节选）　省人民政府发展改革部门应当会同有关部门建立市场准入效能评估体系，
会同办理
-/
def check_3fa898fd068d_12 : Rule := ⟨.joint, "省人民政府发展改革部门", "会同有关部门", "建立市场准入效能评估体系"⟩
theorem rule_3fa898fd068d_12 (e : Evidence) :
    review check_3fa898fd068d_12 e = .complete ↔ fulfilled check_3fa898fd068d_12 e :=
  complete_iff check_3fa898fd068d_12 e
example : tests check_3fa898fd068d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第三十六条（节选）　供水、供电、供气、通信等公用企业事业单位应当向社会公开收费范围、收费标准、服务标准和服务时限等，
社会公开
-/
def check_3fa898fd068d_36 : Rule := ⟨.publicNotice, "供水、供电、供气、通信等公用企业事业单位", "向社会", "公开收费范围、收费标准、服务标准和服务时限等"⟩
theorem rule_3fa898fd068d_36 (e : Evidence) :
    review check_3fa898fd068d_36 e = .complete ↔ fulfilled check_3fa898fd068d_36 e :=
  complete_iff check_3fa898fd068d_36 e
example : tests check_3fa898fd068d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十条（节选）　加盖行政审批专用印章的行政审批结果需要本省行政区域外相关部门认可的,行政审批部门应当及时协调解决。
及时办理
-/
def check_cf896130120c_20 : Rule := ⟨.time, "加盖行政审批专用印章的行政审批结果需要本省行政区域外相关部门认可的,行政审批部门", "及时", "协调解决"⟩
theorem rule_cf896130120c_20 (e : Evidence) :
    review check_cf896130120c_20 e = .complete ↔ fulfilled check_cf896130120c_20 e :=
  complete_iff check_cf896130120c_20 e
example : tests check_cf896130120c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十七条（节选）　行业主管部门在事中事后监督管理过程中认为行政许可需要被变更、撤回、撤销的,应当及时向行政审批部门提供相关行政执法信息、材料和处理建议。
及时办理
-/
def check_cf896130120c_47 : Rule := ⟨.time, "行业主管部门在事中事后监督管理过程中认为行政许可需要被变更、撤回、撤销的,", "及时", "向行政审批部门提供相关行政执法信息、材料和处理建议"⟩
theorem rule_cf896130120c_47 (e : Evidence) :
    review check_cf896130120c_47 e = .complete ↔ fulfilled check_cf896130120c_47 e :=
  complete_iff check_cf896130120c_47 e
example : tests check_cf896130120c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十二条（节选）　省人民政府政务服务管理机构、行政审批部门应当会同有关部门建立特约监督员制度,聘请人大代表、政协委员、企业和群众代表等担任特约监督员,对行政审批工作进行监督,定期听取意见建议。
会同办理
-/
def check_cf896130120c_52 : Rule := ⟨.joint, "省人民政府政务服务管理机构、行政审批部门", "会同有关部门", "建立特约监督员制度,聘请人大代表、政协委员、企业和群众代表等担任特约监督员,对行政审批工作进行监督,定期听取意见建议"⟩
theorem rule_cf896130120c_52 (e : Evidence) :
    review check_cf896130120c_52 e = .complete ↔ fulfilled check_cf896130120c_52 e :=
  complete_iff check_cf896130120c_52 e
example : tests check_cf896130120c_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第二十二条（节选）　施工中造成供热设施损坏的，应当及时通知供热企业修复，
及时办理
-/
def check_cd7fc4f3f073_22 : Rule := ⟨.time, "施工中造成供热设施损坏的，", "及时", "通知供热企业修复"⟩
theorem rule_cd7fc4f3f073_22 (e : Evidence) :
    review check_cd7fc4f3f073_22 e = .complete ↔ fulfilled check_cd7fc4f3f073_22 e :=
  complete_iff check_cd7fc4f3f073_22 e
example : tests check_cd7fc4f3f073_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第八条（节选）　设区的市、县级人民政府住房城乡建设主管部门应当会同城乡规划等有关部门组织编制绿色建筑专项规划，
会同办理
-/
def check_a3771ea957b4_8 : Rule := ⟨.joint, "设区的市、县级人民政府住房城乡建设主管部门", "会同城乡规划等有关部门", "组织编制绿色建筑专项规划"⟩
theorem rule_a3771ea957b4_8 (e : Evidence) :
    review check_a3771ea957b4_8 e = .complete ↔ fulfilled check_a3771ea957b4_8 e :=
  complete_iff check_a3771ea957b4_8 e
example : tests check_a3771ea957b4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第三条（节选）　本省各级检察机关、行政监察机关和对被举报单位、被举报人有管辖权的国家机关和单位应当及时办理公民的举报。
及时办理
-/
def check_d731baccf2d4_3 : Rule := ⟨.time, "本省各级检察机关、行政监察机关和对被举报单位、被举报人有管辖权的国家机关和单位", "及时", "办理公民的举报"⟩
theorem rule_d731baccf2d4_3 (e : Evidence) :
    review check_d731baccf2d4_3 e = .complete ↔ fulfilled check_d731baccf2d4_3 e :=
  complete_iff check_d731baccf2d4_3 e
example : tests check_d731baccf2d4_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十四条（节选）　受理举报机关对举报有功者应当依照国家有关规定给予奖励。
依指定依据办理
-/
def check_d731baccf2d4_14 : Rule := ⟨.basis, "受理举报机关对举报有功者", "依照国家有关规定", "给予奖励"⟩
theorem rule_d731baccf2d4_14 (e : Evidence) :
    review check_d731baccf2d4_14 e = .complete ↔ fulfilled check_d731baccf2d4_14 e :=
  complete_iff check_d731baccf2d4_14 e
example : tests check_d731baccf2d4_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十四条（节选）　县级以上网信部门应当会同有关部门加强网络安全信息收集、分析和通报工作，
会同办理
-/
def check_c9b994ca9f88_44 : Rule := ⟨.joint, "县级以上网信部门", "会同有关部门", "加强网络安全信息收集、分析和通报工作"⟩
theorem rule_c9b994ca9f88_44 (e : Evidence) :
    review check_c9b994ca9f88_44 e = .complete ↔ fulfilled check_c9b994ca9f88_44 e :=
  complete_iff check_c9b994ca9f88_44 e
example : tests check_c9b994ca9f88_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第九条（节选）　先进制造业发展相关规划编制部门应当定期组织开展规划实施情况评估。
周期办理
-/
def check_094226f769fc_9 : Rule := ⟨.period, "先进制造业发展相关规划编制部门", "定期", "组织开展规划实施情况评估"⟩
theorem rule_094226f769fc_9 (e : Evidence) :
    review check_094226f769fc_9 e = .complete ↔ fulfilled check_094226f769fc_9 e :=
  complete_iff check_094226f769fc_9 e
example : tests check_094226f769fc_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十条（节选）　对危及人身财产安全的其他农业机械，应当依照国家有关规定定期免费进行实地安全技术检验。
依指定依据办理
-/
def check_f7dd40b06231_30 : Rule := ⟨.basis, "对危及人身财产安全的其他农业机械，", "依照国家有关规定", "定期免费进行实地安全技术检验"⟩
theorem rule_f7dd40b06231_30 (e : Evidence) :
    review check_f7dd40b06231_30 e = .complete ↔ fulfilled check_f7dd40b06231_30 e :=
  complete_iff check_f7dd40b06231_30 e
example : tests check_f7dd40b06231_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四十条（节选）　农民合作社从事种植、养殖及农产品初加工、仓储、冷藏等用水用电，应当按照有关规定执行农业生产用水、用电价格标准。
依指定依据办理
-/
def check_93c79d4d222c_40 : Rule := ⟨.basis, "农民合作社从事种植、养殖及农产品初加工、仓储、冷藏等用水用电，", "按照有关规定", "执行农业生产用水、用电价格标准"⟩
theorem rule_93c79d4d222c_40 (e : Evidence) :
    review check_93c79d4d222c_40 e = .complete ↔ fulfilled check_93c79d4d222c_40 e :=
  complete_iff check_93c79d4d222c_40 e
example : tests check_93c79d4d222c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十三条（节选）　动物饲养场、动物屠宰加工场所、动物和动物产品无害化处理场所应当按照国家和本省有关规定开展动物疫病检测。
依指定依据办理
-/
def check_91cccdceef71_13 : Rule := ⟨.basis, "动物饲养场、动物屠宰加工场所、动物和动物产品无害化处理场所", "按照国家和本省有关规定", "开展动物疫病检测"⟩
theorem rule_91cccdceef71_13 (e : Evidence) :
    review check_91cccdceef71_13 e = .complete ↔ fulfilled check_91cccdceef71_13 e :=
  complete_iff check_91cccdceef71_13 e
example : tests check_91cccdceef71_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十四条（节选）　饲养种用、乳用动物的单位和个人应当定期开展布鲁氏菌病、结核病等人畜共患病检测。
周期办理
-/
def check_91cccdceef71_24 : Rule := ⟨.period, "饲养种用、乳用动物的单位和个人", "定期", "开展布鲁氏菌病、结核病等人畜共患病检测"⟩
theorem rule_91cccdceef71_24 (e : Evidence) :
    review check_91cccdceef71_24 e = .complete ↔ fulfilled check_91cccdceef71_24 e :=
  complete_iff check_91cccdceef71_24 e
example : tests check_91cccdceef71_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第十四条（节选）　对患者就诊疗行为提出的疑问，应当及时予以核实、自查，
及时办理
-/
def check_fe38963de0b1_14 : Rule := ⟨.time, "对患者就诊疗行为提出的疑问，", "及时", "予以核实、自查"⟩
theorem rule_fe38963de0b1_14 (e : Evidence) :
    review check_fe38963de0b1_14 e = .complete ↔ fulfilled check_fe38963de0b1_14 e :=
  complete_iff check_fe38963de0b1_14 e
example : tests check_fe38963de0b1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十条（节选）　发生突发性事件，造成或者可能造成配套工程水污染事故，责任单位或者个人应当及时报告配套工程运行机构，
及时办理
-/
def check_2d3df403292f_40 : Rule := ⟨.time, "发生突发性事件，造成或者可能造成配套工程水污染事故，责任单位或者个人", "及时", "报告配套工程运行机构"⟩
theorem rule_2d3df403292f_40 (e : Evidence) :
    review check_2d3df403292f_40 e = .complete ↔ fulfilled check_2d3df403292f_40 e :=
  complete_iff check_2d3df403292f_40 e
example : tests check_2d3df403292f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十六条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_8cc259167bfe_46 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_8cc259167bfe_46 (e : Evidence) :
    review check_8cc259167bfe_46 e = .complete ↔ fulfilled check_8cc259167bfe_46 e :=
  complete_iff check_8cc259167bfe_46 e
example : tests check_8cc259167bfe_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十六条（节选）　选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理或由县级人大常委会责成有关机关调查处理；
及时办理
-/
def check_8cc259167bfe_56 : Rule := ⟨.time, "选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理或由县级人大常委会责成有关机关调查处理"⟩
theorem rule_8cc259167bfe_56 (e : Evidence) :
    review check_8cc259167bfe_56 e = .complete ↔ fulfilled check_8cc259167bfe_56 e :=
  complete_iff check_8cc259167bfe_56 e
example : tests check_8cc259167bfe_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三十二条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人应当如实提供有关资料或者情况，
如实提供
-/
def check_6cd6b81ec9d7_32 : Rule := ⟨.truthful, "监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人", "如实", "提供有关资料或者情况"⟩
theorem rule_6cd6b81ec9d7_32 (e : Evidence) :
    review check_6cd6b81ec9d7_32 e = .complete ↔ fulfilled check_6cd6b81ec9d7_32 e :=
  complete_iff check_6cd6b81ec9d7_32 e
example : tests check_6cd6b81ec9d7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十一条（节选）　人民法院作出人身安全保护令后，应当及时以书面形式送达申请人、被申请人、公安机关，
及时办理
-/
def check_5afa12e380ba_31 : Rule := ⟨.time, "人民法院作出人身安全保护令后，", "及时", "以书面形式送达申请人、被申请人、公安机关"⟩
theorem rule_5afa12e380ba_31 (e : Evidence) :
    review check_5afa12e380ba_31 e = .complete ↔ fulfilled check_5afa12e380ba_31 e :=
  complete_iff check_5afa12e380ba_31 e
example : tests check_5afa12e380ba_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十二条（节选）　协助执行单位应当及时核实、登记申请人和被申请人信息，
及时办理
-/
def check_5afa12e380ba_32 : Rule := ⟨.time, "协助执行单位", "及时", "核实、登记申请人和被申请人信息"⟩
theorem rule_5afa12e380ba_32 (e : Evidence) :
    review check_5afa12e380ba_32 e = .complete ↔ fulfilled check_5afa12e380ba_32 e :=
  complete_iff check_5afa12e380ba_32 e
example : tests check_5afa12e380ba_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十四条（节选）　相关部门和单位应当及时将受害人安置到临时庇护场所或者提供应急庇护救助服务。
及时办理
-/
def check_5afa12e380ba_34 : Rule := ⟨.time, "相关部门和单位", "及时", "将受害人安置到临时庇护场所或者提供应急庇护救助服务"⟩
theorem rule_5afa12e380ba_34 (e : Evidence) :
    review check_5afa12e380ba_34 e = .complete ↔ fulfilled check_5afa12e380ba_34 e :=
  complete_iff check_5afa12e380ba_34 e
example : tests check_5afa12e380ba_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第十一条（节选）　省、设区的市人民政府发展改革部门应当会同有关部门组织编制本行政区域的循环经济发展规划，
会同办理
-/
def check_7403c2f65118_11 : Rule := ⟨.joint, "省、设区的市人民政府发展改革部门", "会同有关部门", "组织编制本行政区域的循环经济发展规划"⟩
theorem rule_7403c2f65118_11 (e : Evidence) :
    review check_7403c2f65118_11 e = .complete ↔ fulfilled check_7403c2f65118_11 e :=
  complete_iff check_7403c2f65118_11 e
example : tests check_7403c2f65118_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十八条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_7403c2f65118_28 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_7403c2f65118_28 (e : Evidence) :
    review check_7403c2f65118_28 e = .complete ↔ fulfilled check_7403c2f65118_28 e :=
  complete_iff check_7403c2f65118_28 e
example : tests check_7403c2f65118_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十四条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
及时办理
-/
def check_947ea75fd192_34 : Rule := ⟨.time, "规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关", "及时", "修改或者废止"⟩
theorem rule_947ea75fd192_34 (e : Evidence) :
    review check_947ea75fd192_34 e = .complete ↔ fulfilled check_947ea75fd192_34 e :=
  complete_iff check_947ea75fd192_34 e
example : tests check_947ea75fd192_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十八条（节选）　申请注册、续展商品条码，应当按照国家有关规定缴纳费用。
依指定依据办理
-/
def check_a64179e8574b_18 : Rule := ⟨.basis, "申请注册、续展商品条码，", "按照国家有关规定", "缴纳费用"⟩
theorem rule_a64179e8574b_18 (e : Evidence) :
    review check_a64179e8574b_18 e = .complete ↔ fulfilled check_a64179e8574b_18 e :=
  complete_iff check_a64179e8574b_18 e
example : tests check_a64179e8574b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十四条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_9283ed4b6456_44 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_9283ed4b6456_44 (e : Evidence) :
    review check_9283ed4b6456_44 e = .complete ↔ fulfilled check_9283ed4b6456_44 e :=
  complete_iff check_9283ed4b6456_44 e
example : tests check_9283ed4b6456_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十九条（节选）　产生危险废物的单位，应当按照国家有关规定制定危险废物管理计划；
依指定依据办理
-/
def check_9283ed4b6456_49 : Rule := ⟨.basis, "产生危险废物的单位，", "按照国家有关规定", "制定危险废物管理计划"⟩
theorem rule_9283ed4b6456_49 (e : Evidence) :
    review check_9283ed4b6456_49 e = .complete ↔ fulfilled check_9283ed4b6456_49 e :=
  complete_iff check_9283ed4b6456_49 e
example : tests check_9283ed4b6456_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第八条（节选）　省人大常委会通过的法规、决议、决定以及印发的《河北省人大常委会公报》等资料，应当及时发给代表。
及时办理
-/
def check_595d2e57a812_8 : Rule := ⟨.time, "省人大常委会通过的法规、决议、决定以及印发的《河北省人大常委会公报》等资料，", "及时", "发给代表"⟩
theorem rule_595d2e57a812_8 (e : Evidence) :
    review check_595d2e57a812_8 e = .complete ↔ fulfilled check_595d2e57a812_8 e :=
  complete_iff check_595d2e57a812_8 e
example : tests check_595d2e57a812_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十三条（节选）　发生突发事件造成或者可能造成土壤污染的，各级人民政府及其有关部门、相关企业事业单位以及其他生产经营者应当立即采取相关应急措施，
立即办理
-/
def check_81c1a6dd6b79_43 : Rule := ⟨.time, "发生突发事件造成或者可能造成土壤污染的，各级人民政府及其有关部门、相关企业事业单位以及其他生产经营者", "立即", "采取相关应急措施"⟩
theorem rule_81c1a6dd6b79_43 (e : Evidence) :
    review check_81c1a6dd6b79_43 e = .complete ↔ fulfilled check_81c1a6dd6b79_43 e :=
  complete_iff check_81c1a6dd6b79_43 e
example : tests check_81c1a6dd6b79_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十五条（节选）　省人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门按照土壤污染程度和相关标准，
会同办理
-/
def check_81c1a6dd6b79_45 : Rule := ⟨.joint, "省人民政府农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门", "按照土壤污染程度和相关标准"⟩
theorem rule_81c1a6dd6b79_45 (e : Evidence) :
    review check_81c1a6dd6b79_45 e = .complete ↔ fulfilled check_81c1a6dd6b79_45 e :=
  complete_iff check_81c1a6dd6b79_45 e
example : tests check_81c1a6dd6b79_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十七条（节选）　对经调查表明污染物含量超过土壤污染风险管控标准的地块，农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门组织进行土壤污染风险评估，
会同办理
-/
def check_81c1a6dd6b79_47 : Rule := ⟨.joint, "对经调查表明污染物含量超过土壤污染风险管控标准的地块，农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门", "组织进行土壤污染风险评估"⟩
theorem rule_81c1a6dd6b79_47 (e : Evidence) :
    review check_81c1a6dd6b79_47 e = .complete ↔ fulfilled check_81c1a6dd6b79_47 e :=
  complete_iff check_81c1a6dd6b79_47 e
example : tests check_81c1a6dd6b79_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门应当会同农业农村、林业草原等主管部门制定防治污染方案，
会同办理
-/
def check_81c1a6dd6b79_50 : Rule := ⟨.joint, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门", "会同农业农村、林业草原等主管部门", "制定防治污染方案"⟩
theorem rule_81c1a6dd6b79_50 (e : Evidence) :
    review check_81c1a6dd6b79_50 e = .complete ↔ fulfilled check_81c1a6dd6b79_50 e :=
  complete_iff check_81c1a6dd6b79_50 e
example : tests check_81c1a6dd6b79_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十六条（节选）　对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照国家有关规定进行土壤污染风险评估，
依指定依据办理
-/
def check_81c1a6dd6b79_56 : Rule := ⟨.basis, "对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照国家有关规定", "进行土壤污染风险评估"⟩
theorem rule_81c1a6dd6b79_56 (e : Evidence) :
    review check_81c1a6dd6b79_56 e = .complete ↔ fulfilled check_81c1a6dd6b79_56 e :=
  complete_iff check_81c1a6dd6b79_56 e
example : tests check_81c1a6dd6b79_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十条（节选）　中、高等院校应当按照国家和省有关规定承担职工教育的学历教育任务。
依指定依据办理
-/
def check_5979f53dbc01_10 : Rule := ⟨.basis, "中、高等院校", "按照国家和省有关规定", "承担职工教育的学历教育任务"⟩
theorem rule_5979f53dbc01_10 (e : Evidence) :
    review check_5979f53dbc01_10 e = .complete ↔ fulfilled check_5979f53dbc01_10 e :=
  complete_iff check_5979f53dbc01_10 e
example : tests check_5979f53dbc01_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第七条（节选）　对在保护、节约和管理地下水工作中取得突出成绩的单位和个人，县级以上人民政府应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_128de23a49b2_7 : Rule := ⟨.basis, "对在保护、节约和管理地下水工作中取得突出成绩的单位和个人，县级以上人民政府", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_128de23a49b2_7 (e : Evidence) :
    review check_128de23a49b2_7 e = .complete ↔ fulfilled check_128de23a49b2_7 e :=
  complete_iff check_128de23a49b2_7 e
example : tests check_128de23a49b2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十九条（节选）　省人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报、河北人大网和《河北日报》刊载。
及时办理
-/
def check_acb76ce5812d_79 : Rule := ⟨.time, "省人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在省人民代表大会常务委员会公报、河北人大网和《河北日报》刊载"⟩
theorem rule_acb76ce5812d_79 (e : Evidence) :
    review check_acb76ce5812d_79 e = .complete ↔ fulfilled check_acb76ce5812d_79 e :=
  complete_iff check_acb76ce5812d_79 e
example : tests check_acb76ce5812d_79 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十七条（节选）　对设区的市的地方性法规，自治条例、单行条例和规章，制定机关应当及时进行清理。
及时办理
-/
def check_acb76ce5812d_87 : Rule := ⟨.time, "对设区的市的地方性法规，自治条例、单行条例和规章，制定机关", "及时", "进行清理"⟩
theorem rule_acb76ce5812d_87 (e : Evidence) :
    review check_acb76ce5812d_87 e = .complete ↔ fulfilled check_acb76ce5812d_87 e :=
  complete_iff check_acb76ce5812d_87 e
example : tests check_acb76ce5812d_87 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十一条（节选）　省人民代表大会各专门委员会、常务委员会工作机构应当会同有关部门加强法规解读宣传和立法工作宣传，
会同办理
-/
def check_acb76ce5812d_91 : Rule := ⟨.joint, "省人民代表大会各专门委员会、常务委员会工作机构", "会同有关部门", "加强法规解读宣传和立法工作宣传"⟩
theorem rule_acb76ce5812d_91 (e : Evidence) :
    review check_acb76ce5812d_91 e = .complete ↔ fulfilled check_acb76ce5812d_91 e :=
  complete_iff check_acb76ce5812d_91 e
example : tests check_acb76ce5812d_91 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十五条（节选）　各地方铁路道口和人行过道应当按照国家和本省有关规定设置或者拓宽。
依指定依据办理
-/
def check_7f664a7cd69b_35 : Rule := ⟨.basis, "各地方铁路道口和人行过道", "按照国家和本省有关规定", "设置或者拓宽"⟩
theorem rule_7f664a7cd69b_35 (e : Evidence) :
    review check_7f664a7cd69b_35 e = .complete ↔ fulfilled check_7f664a7cd69b_35 e :=
  complete_iff check_7f664a7cd69b_35 e
example : tests check_7f664a7cd69b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十二条（节选）　基础性、公益性的地质勘查资料应当按照国家有关规定公开提供全社会利用。
依指定依据办理
-/
def check_edd9a7f1d50c_32 : Rule := ⟨.basis, "基础性、公益性的地质勘查资料", "按照国家有关规定", "公开提供全社会利用"⟩
theorem rule_edd9a7f1d50c_32 (e : Evidence) :
    review check_edd9a7f1d50c_32 e = .complete ↔ fulfilled check_edd9a7f1d50c_32 e :=
  complete_iff check_edd9a7f1d50c_32 e
example : tests check_edd9a7f1d50c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十四条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_8b9a2175b1ed_24 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_8b9a2175b1ed_24 (e : Evidence) :
    review check_8b9a2175b1ed_24 e = .complete ↔ fulfilled check_8b9a2175b1ed_24 e :=
  complete_iff check_8b9a2175b1ed_24 e
example : tests check_8b9a2175b1ed_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十三条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位，应当按照国家有关规定申请取得许可证。
依指定依据办理
-/
def check_8b9a2175b1ed_33 : Rule := ⟨.basis, "从事收集、贮存、利用、处置危险废物经营活动的单位，", "按照国家有关规定", "申请取得许可证"⟩
theorem rule_8b9a2175b1ed_33 (e : Evidence) :
    review check_8b9a2175b1ed_33 e = .complete ↔ fulfilled check_8b9a2175b1ed_33 e :=
  complete_iff check_8b9a2175b1ed_33 e
example : tests check_8b9a2175b1ed_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十五条（节选）　城市、县人民政府城乡规划主管部门应当及时将违法建设行政处罚决定及其执行情况，
及时办理
-/
def check_0713ee63705a_75 : Rule := ⟨.time, "城市、县人民政府城乡规划主管部门", "及时", "将违法建设行政处罚决定及其执行情况"⟩
theorem rule_0713ee63705a_75 (e : Evidence) :
    review check_0713ee63705a_75 e = .complete ↔ fulfilled check_0713ee63705a_75 e :=
  complete_iff check_0713ee63705a_75 e
example : tests check_0713ee63705a_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十三条（节选）　所在地人民政府城乡规划主管部门应当及时抄告城市地下管网综合管理部门和城建档案管理部门。
及时办理
-/
def check_18369956bb4f_13 : Rule := ⟨.time, "所在地人民政府城乡规划主管部门", "及时", "抄告城市地下管网综合管理部门和城建档案管理部门"⟩
theorem rule_18369956bb4f_13 (e : Evidence) :
    review check_18369956bb4f_13 e = .complete ↔ fulfilled check_18369956bb4f_13 e :=
  complete_iff check_18369956bb4f_13 e
example : tests check_18369956bb4f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十七条（节选）　设区的市、县（市）人民政府城市地下管线行业主管部门及其权属单位应当定期开展城市地下管线的隐患排查，
周期办理
-/
def check_18369956bb4f_37 : Rule := ⟨.period, "设区的市、县（市）人民政府城市地下管线行业主管部门及其权属单位", "定期", "开展城市地下管线的隐患排查"⟩
theorem rule_18369956bb4f_37 (e : Evidence) :
    review check_18369956bb4f_37 e = .complete ↔ fulfilled check_18369956bb4f_37 e :=
  complete_iff check_18369956bb4f_37 e
example : tests check_18369956bb4f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第四十条（节选）　城市地下管线出现故障、险情等突发事件时，所在地人民政府城市地下管线行业主管部门和权属单位，应当按照国家有关规定向本级人民政府报告。
依指定依据办理
-/
def check_18369956bb4f_40 : Rule := ⟨.basis, "城市地下管线出现故障、险情等突发事件时，所在地人民政府城市地下管线行业主管部门和权属单位，", "按照国家有关规定", "向本级人民政府报告"⟩
theorem rule_18369956bb4f_40 (e : Evidence) :
    review check_18369956bb4f_40 e = .complete ↔ fulfilled check_18369956bb4f_40 e :=
  complete_iff check_18369956bb4f_40 e
example : tests check_18369956bb4f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第四十二条（节选）　设区的市、县（市）人民政府应当定期组织城市地下管线行业主管部门进行城市地下管线专项普查，
周期办理
-/
def check_18369956bb4f_42 : Rule := ⟨.period, "设区的市、县（市）人民政府", "定期", "组织城市地下管线行业主管部门进行城市地下管线专项普查"⟩
theorem rule_18369956bb4f_42 (e : Evidence) :
    review check_18369956bb4f_42 e = .complete ↔ fulfilled check_18369956bb4f_42 e :=
  complete_iff check_18369956bb4f_42 e
example : tests check_18369956bb4f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第四十三条（节选）　省人民政府住房城乡建设主管部门应当会同有关部门制定城市地下管网信息数据的相关技术标准和信息共享目录清单。
会同办理
-/
def check_18369956bb4f_43 : Rule := ⟨.joint, "省人民政府住房城乡建设主管部门", "会同有关部门", "制定城市地下管网信息数据的相关技术标准和信息共享目录清单"⟩
theorem rule_18369956bb4f_43 (e : Evidence) :
    review check_18369956bb4f_43 e = .complete ↔ fulfilled check_18369956bb4f_43 e :=
  complete_iff check_18369956bb4f_43 e
example : tests check_18369956bb4f_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三十二条（节选）　产生城市生活垃圾的单位和个人应当依照有关规定缴纳城市生活垃圾处理费。
依指定依据办理
-/
def check_204ded70c591_32 : Rule := ⟨.basis, "产生城市生活垃圾的单位和个人", "依照有关规定", "缴纳城市生活垃圾处理费"⟩
theorem rule_204ded70c591_32 (e : Evidence) :
    review check_204ded70c591_32 e = .complete ↔ fulfilled check_204ded70c591_32 e :=
  complete_iff check_204ded70c591_32 e
example : tests check_204ded70c591_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十三条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照省人民政府规定的标准向县级以上土地行政主管部门缴纳耕地开垦费，
依指定依据办理
-/
def check_701435618c7e_13 : Rule := ⟨.basis, "没有条件开垦或者开垦的耕地不符合要求的，", "按照省人民政府规定的标准", "向县级以上土地行政主管部门缴纳耕地开垦费"⟩
theorem rule_701435618c7e_13 (e : Evidence) :
    review check_701435618c7e_13 e = .complete ↔ fulfilled check_701435618c7e_13 e :=
  complete_iff check_701435618c7e_13 e
example : tests check_701435618c7e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十条（节选）　发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，应当及时发布准确的信息予以澄清，
及时办理
-/
def check_e8c1c5396bf2_10 : Rule := ⟨.time, "发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，", "及时", "发布准确的信息予以澄清"⟩
theorem rule_e8c1c5396bf2_10 (e : Evidence) :
    review check_e8c1c5396bf2_10 e = .complete ↔ fulfilled check_e8c1c5396bf2_10 e :=
  complete_iff check_e8c1c5396bf2_10 e
example : tests check_e8c1c5396bf2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第二十三条（节选）　在施工过程中，发现码头、沉船等历史文化遗存的，应当立即停止施工并报告所在地文物主管部门，
立即办理
-/
def check_c9a2d7f9d701_23 : Rule := ⟨.time, "在施工过程中，发现码头、沉船等历史文化遗存的，", "立即", "停止施工并报告所在地文物主管部门"⟩
theorem rule_c9a2d7f9d701_23 (e : Evidence) :
    review check_c9a2d7f9d701_23 e = .complete ↔ fulfilled check_c9a2d7f9d701_23 e :=
  complete_iff check_c9a2d7f9d701_23 e
example : tests check_c9a2d7f9d701_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第八条（节选）　新闻媒体应当及时宣传和客观报道见义勇为先进事迹，
及时办理
-/
def check_98777e5c8912_8 : Rule := ⟨.time, "新闻媒体", "及时", "宣传和客观报道见义勇为先进事迹"⟩
theorem rule_98777e5c8912_8 (e : Evidence) :
    review check_98777e5c8912_8 e = .complete ↔ fulfilled check_98777e5c8912_8 e :=
  complete_iff check_98777e5c8912_8 e
example : tests check_98777e5c8912_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十六条（节选）　家庭暴力庇护场所应当及时接受公安机关、妇女联合会等部门护送或者主动寻求庇护救助的受害妇女。
及时办理
-/
def check_efb3addc320f_36 : Rule := ⟨.time, "家庭暴力庇护场所", "及时", "接受公安机关、妇女联合会等部门护送或者主动寻求庇护救助的受害妇女"⟩
theorem rule_efb3addc320f_36 (e : Evidence) :
    review check_efb3addc320f_36 e = .complete ↔ fulfilled check_efb3addc320f_36 e :=
  complete_iff check_efb3addc320f_36 e
example : tests check_efb3addc320f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第二十四条（节选）　民办幼儿园和民办中小学校的举办者应当按照学校安全防范有关规定配备专职保安员。
依指定依据办理
-/
def check_e731cc5329d4_24 : Rule := ⟨.basis, "民办幼儿园和民办中小学校的举办者", "按照学校安全防范有关规定", "配备专职保安员"⟩
theorem rule_e731cc5329d4_24 (e : Evidence) :
    review check_e731cc5329d4_24 e = .complete ↔ fulfilled check_e731cc5329d4_24 e :=
  complete_iff check_e731cc5329d4_24 e
example : tests check_e731cc5329d4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十九条（节选）　对伤害、敲诈、勒索学生和教职工等违法行为，公安机关应当及时依法处理。
及时办理
-/
def check_e731cc5329d4_49 : Rule := ⟨.time, "对伤害、敲诈、勒索学生和教职工等违法行为，公安机关", "及时", "依法处理"⟩
theorem rule_e731cc5329d4_49 (e : Evidence) :
    review check_e731cc5329d4_49 e = .complete ↔ fulfilled check_e731cc5329d4_49 e :=
  complete_iff check_e731cc5329d4_49 e
example : tests check_e731cc5329d4_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十二条（节选）　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位应当每年开展一次风险因素全面辨识。
逐年办理
-/
def check_16c5d607e5bb_32 : Rule := ⟨.period, "矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位", "每年", "开展一次风险因素全面辨识"⟩
theorem rule_16c5d607e5bb_32 (e : Evidence) :
    review check_16c5d607e5bb_32 e = .complete ↔ fulfilled check_16c5d607e5bb_32 e :=
  complete_iff check_16c5d607e5bb_32 e
example : tests check_16c5d607e5bb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第五十二条（节选）　对存在重大事故隐患的，还应当及时报告当地街道办事处或者乡镇人民政府和负有安全生产监督管理职责的部门。
及时办理
-/
def check_16c5d607e5bb_52 : Rule := ⟨.time, "对存在重大事故隐患的，还", "及时", "报告当地街道办事处或者乡镇人民政府和负有安全生产监督管理职责的部门"⟩
theorem rule_16c5d607e5bb_52 (e : Evidence) :
    review check_16c5d607e5bb_52 e = .complete ↔ fulfilled check_16c5d607e5bb_52 e :=
  complete_iff check_16c5d607e5bb_52 e
example : tests check_16c5d607e5bb_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十一条（节选）　信教公民代表应当定期向乡镇人民政府、街道办事处报告宗教临时活动地点活动开展和财务管理情况。
周期办理
-/
def check_111af4b3a8ea_31 : Rule := ⟨.period, "信教公民代表", "定期", "向乡镇人民政府、街道办事处报告宗教临时活动地点活动开展和财务管理情况"⟩
theorem rule_111af4b3a8ea_31 (e : Evidence) :
    review check_111af4b3a8ea_31 e = .complete ↔ fulfilled check_111af4b3a8ea_31 e :=
  complete_iff check_111af4b3a8ea_31 e
example : tests check_111af4b3a8ea_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十五条（节选）　省宗教事务部门应当会同网信、工业和信息化、公安、国家安全等部门建立互联网宗教信息服务管理协调机制。
会同办理
-/
def check_111af4b3a8ea_45 : Rule := ⟨.joint, "省宗教事务部门", "会同网信、工业和信息化、公安、国家安全等部门", "建立互联网宗教信息服务管理协调机制"⟩
theorem rule_111af4b3a8ea_45 (e : Evidence) :
    review check_111af4b3a8ea_45 e = .complete ↔ fulfilled check_111af4b3a8ea_45 e :=
  complete_iff check_111af4b3a8ea_45 e
example : tests check_111af4b3a8ea_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十一条（节选）　学生因户籍变更或其他原因经教育行政部门认定需要转学的，转出和转入的学校应当及时予以办理有关手续，
及时办理
-/
def check_f9114d1f9da8_11 : Rule := ⟨.time, "学生因户籍变更或其他原因经教育行政部门认定需要转学的，转出和转入的学校", "及时", "予以办理有关手续"⟩
theorem rule_f9114d1f9da8_11 (e : Evidence) :
    review check_f9114d1f9da8_11 e = .complete ↔ fulfilled check_f9114d1f9da8_11 e :=
  complete_iff check_f9114d1f9da8_11 e
example : tests check_f9114d1f9da8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第五条（节选）　县级以上人民政府有关部门对人民防空设施建设应当按照国家和省人民政府的有关规定给予优惠。
依指定依据办理
-/
def check_028a31227bda_5 : Rule := ⟨.basis, "县级以上人民政府有关部门对人民防空设施建设", "按照国家和省人民政府的有关规定", "给予优惠"⟩
theorem rule_028a31227bda_5 (e : Evidence) :
    review check_028a31227bda_5 e = .complete ↔ fulfilled check_028a31227bda_5 e :=
  complete_iff check_028a31227bda_5 e
example : tests check_028a31227bda_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十八条（节选）　县级以上的各级人民代表大会常务委员会和乡镇的人民代表大会主席团，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级和受委托向上一级人民代表大会代表通报工作情况，
及时办理
-/
def check_ba99343dfed8_38 : Rule := ⟨.time, "县级以上的各级人民代表大会常务委员会和乡镇的人民代表大会主席团，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级和受委托向上一级人民代表大会代表通报工作情况"⟩
theorem rule_ba99343dfed8_38 (e : Evidence) :
    review check_ba99343dfed8_38 e = .complete ↔ fulfilled check_ba99343dfed8_38 e :=
  complete_iff check_ba99343dfed8_38 e
example : tests check_ba99343dfed8_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十二条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会书面报告。
立即办理
-/
def check_ba99343dfed8_42 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会书面报告"⟩
theorem rule_ba99343dfed8_42 (e : Evidence) :
    review check_ba99343dfed8_42 e = .complete ↔ fulfilled check_ba99343dfed8_42 e :=
  complete_iff check_ba99343dfed8_42 e
example : tests check_ba99343dfed8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第九条（节选）　视察或者专题调研结束后，应当及时形成视察报告或者调研报告，
及时办理
-/
def check_8d5e0ad5b425_9 : Rule := ⟨.time, "视察或者专题调研结束后，", "及时", "形成视察报告或者调研报告"⟩
theorem rule_8d5e0ad5b425_9 (e : Evidence) :
    review check_8d5e0ad5b425_9 e = .complete ↔ fulfilled check_8d5e0ad5b425_9 e :=
  complete_iff check_8d5e0ad5b425_9 e
example : tests check_8d5e0ad5b425_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十一条（节选）　人民政府、人民法院、人民检察院负责人应当当场口头答复询问。
当场办理
-/
def check_8d5e0ad5b425_51 : Rule := ⟨.time, "人民政府、人民法院、人民检察院负责人", "当场", "口头答复询问"⟩
theorem rule_8d5e0ad5b425_51 (e : Evidence) :
    review check_8d5e0ad5b425_51 e = .complete ↔ fulfilled check_8d5e0ad5b425_51 e :=
  complete_iff check_8d5e0ad5b425_51 e
example : tests check_8d5e0ad5b425_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第三十四条（节选）　登记失业人员应当定期向公共就业服务机构报告就业、失业状况，
周期办理
-/
def check_72cbf271705b_34 : Rule := ⟨.period, "登记失业人员", "定期", "向公共就业服务机构报告就业、失业状况"⟩
theorem rule_72cbf271705b_34 (e : Evidence) :
    review check_72cbf271705b_34 e = .complete ↔ fulfilled check_72cbf271705b_34 e :=
  complete_iff check_72cbf271705b_34 e
example : tests check_72cbf271705b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十七条（节选）　遇有危及文物保护单位安全的重大险情时，文物保护单位的所有人或者管理人、使用人应当及时采取保护措施，
及时办理
-/
def check_b2b559d2d279_27 : Rule := ⟨.time, "遇有危及文物保护单位安全的重大险情时，文物保护单位的所有人或者管理人、使用人", "及时", "采取保护措施"⟩
theorem rule_b2b559d2d279_27 (e : Evidence) :
    review check_b2b559d2d279_27 e = .complete ↔ fulfilled check_b2b559d2d279_27 e :=
  complete_iff check_b2b559d2d279_27 e
example : tests check_b2b559d2d279_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第二十二条（节选）　在新一届村民委员会产生后，村民会议或者村民代表会议应当及时推选产生新一届村务监督机构的成员。
及时办理
-/
def check_63a381afcc3f_22 : Rule := ⟨.time, "在新一届村民委员会产生后，村民会议或者村民代表会议", "及时", "推选产生新一届村务监督机构的成员"⟩
theorem rule_63a381afcc3f_22 (e : Evidence) :
    review check_63a381afcc3f_22 e = .complete ↔ fulfilled check_63a381afcc3f_22 e :=
  complete_iff check_63a381afcc3f_22 e
example : tests check_63a381afcc3f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六条（节选）　残疾人工作委员会组成部门应当每年向残疾人工作委员会报告工作。
逐年办理
-/
def check_cfdf99c13294_6 : Rule := ⟨.period, "残疾人工作委员会组成部门", "每年", "向残疾人工作委员会报告工作"⟩
theorem rule_cfdf99c13294_6 (e : Evidence) :
    review check_cfdf99c13294_6 e = .complete ↔ fulfilled check_cfdf99c13294_6 e :=
  complete_iff check_cfdf99c13294_6 e
example : tests check_cfdf99c13294_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十条（节选）　水功能区的水生态环境监测结果应当按照有关规定向社会公开。
依指定依据办理
-/
def check_68cbbe0d7045_20 : Rule := ⟨.basis, "水功能区的水生态环境监测结果", "按照有关规定", "向社会公开"⟩
theorem rule_68cbbe0d7045_20 (e : Evidence) :
    review check_68cbbe0d7045_20 e = .complete ↔ fulfilled check_68cbbe0d7045_20 e :=
  complete_iff check_68cbbe0d7045_20 e
example : tests check_68cbbe0d7045_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十五条（节选）　发生可能引起群体性事件、涉及公众利益等重大水事纠纷时，纠纷各方所在地的水行政主管部门应当及时报告本级人民政府及有关部门，
及时办理
-/
def check_68cbbe0d7045_55 : Rule := ⟨.time, "发生可能引起群体性事件、涉及公众利益等重大水事纠纷时，纠纷各方所在地的水行政主管部门", "及时", "报告本级人民政府及有关部门"⟩
theorem rule_68cbbe0d7045_55 (e : Evidence) :
    review check_68cbbe0d7045_55 e = .complete ↔ fulfilled check_68cbbe0d7045_55 e :=
  complete_iff check_68cbbe0d7045_55 e
example : tests check_68cbbe0d7045_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十九条（节选）　公安机关交通管理部门在城市道路上施划停车泊位，应当书面征求城市道路主管部门意见，
书面方式
-/
def check_50416c5d08e1_19 : Rule := ⟨.written, "公安机关交通管理部门在城市道路上施划停车泊位，", "书面", "征求城市道路主管部门意见"⟩
theorem rule_50416c5d08e1_19 (e : Evidence) :
    review check_50416c5d08e1_19 e = .complete ↔ fulfilled check_50416c5d08e1_19 e :=
  complete_iff check_50416c5d08e1_19 e
example : tests check_50416c5d08e1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十条（节选）　对公路营运载客汽车、危险剧毒化学品、易燃易爆品运输车和校车等涉及公共安全、容易造成重大伤亡事故的车辆驾驶人，驾驶人所在地公安机关交通管理部门应当每年组织其进行为期两日的道路交通安全法律、法规和相关知识的学习。
逐年办理
-/
def check_50416c5d08e1_50 : Rule := ⟨.period, "对公路营运载客汽车、危险剧毒化学品、易燃易爆品运输车和校车等涉及公共安全、容易造成重大伤亡事故的车辆驾驶人，驾驶人所在地公安机关交通管理部门", "每年", "组织其进行为期两日的道路交通安全法律、法规和相关知识的学习"⟩
theorem rule_50416c5d08e1_50 (e : Evidence) :
    review check_50416c5d08e1_50 e = .complete ↔ fulfilled check_50416c5d08e1_50 e :=
  complete_iff check_50416c5d08e1_50 e
example : tests check_50416c5d08e1_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十五条（节选）　刑事案件提起公诉后，人民检察院对案卷材料有调整或者补充的，应当及时告知辩护律师。
及时办理
-/
def check_bc4e25ffa328_25 : Rule := ⟨.time, "刑事案件提起公诉后，人民检察院对案卷材料有调整或者补充的，", "及时", "告知辩护律师"⟩
theorem rule_bc4e25ffa328_25 (e : Evidence) :
    review check_bc4e25ffa328_25 e = .complete ↔ fulfilled check_bc4e25ffa328_25 e :=
  complete_iff check_bc4e25ffa328_25 e
example : tests check_bc4e25ffa328_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十六条（节选）　人民法院、仲裁机构应当及时向律师送达判决书、裁定书、调解书、仲裁文书等法律文书。
及时办理
-/
def check_bc4e25ffa328_26 : Rule := ⟨.time, "人民法院、仲裁机构", "及时", "向律师送达判决书、裁定书、调解书、仲裁文书等法律文书"⟩
theorem rule_bc4e25ffa328_26 (e : Evidence) :
    review check_bc4e25ffa328_26 e = .complete ↔ fulfilled check_bc4e25ffa328_26 e :=
  complete_iff check_bc4e25ffa328_26 e
example : tests check_bc4e25ffa328_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十九条（节选）　律师应当按照国家规定履行法律援助义务，
依指定依据办理
-/
def check_bc4e25ffa328_39 : Rule := ⟨.basis, "律师", "按照国家规定", "履行法律援助义务"⟩
theorem rule_bc4e25ffa328_39 (e : Evidence) :
    review check_bc4e25ffa328_39 e = .complete ↔ fulfilled check_bc4e25ffa328_39 e :=
  complete_iff check_bc4e25ffa328_39 e
example : tests check_bc4e25ffa328_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十四条（节选）　制作、发布与技术和技术信息有关的广告，应当如实反映该项技术或者技术信息的性能和经济效益。
如实提供
-/
def check_e3ca36c8df5f_14 : Rule := ⟨.truthful, "制作、发布与技术和技术信息有关的广告，", "如实", "反映该项技术或者技术信息的性能和经济效益"⟩
theorem rule_e3ca36c8df5f_14 (e : Evidence) :
    review check_e3ca36c8df5f_14 e = .complete ↔ fulfilled check_e3ca36c8df5f_14 e :=
  complete_iff check_e3ca36c8df5f_14 e
example : tests check_e3ca36c8df5f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十七条（节选）　省公共数据主管部门应当会同公共管理服务机构制定统一的公共数据分类规则、分类标准和分类管理要求，
会同办理
-/
def check_85c95cf21135_17 : Rule := ⟨.joint, "省公共数据主管部门", "会同公共管理服务机构", "制定统一的公共数据分类规则、分类标准和分类管理要求"⟩
theorem rule_85c95cf21135_17 (e : Evidence) :
    review check_85c95cf21135_17 e = .complete ↔ fulfilled check_85c95cf21135_17 e :=
  complete_iff check_85c95cf21135_17 e
example : tests check_85c95cf21135_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十六条（节选）　县级以上人民政府及有关部门、精神文明建设委员会及其办事机构，应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，
周期办理
-/
def check_011995cd4a72_26 : Rule := ⟨.period, "县级以上人民政府及有关部门、精神文明建设委员会及其办事机构，", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_011995cd4a72_26 (e : Evidence) :
    review check_011995cd4a72_26 e = .complete ↔ fulfilled check_011995cd4a72_26 e :=
  complete_iff check_011995cd4a72_26 e
example : tests check_011995cd4a72_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十九条（节选）　属于违法行为的，应当及时予以制止，
及时办理
-/
def check_011995cd4a72_29 : Rule := ⟨.time, "属于违法行为的，", "及时", "予以制止"⟩
theorem rule_011995cd4a72_29 (e : Evidence) :
    review check_011995cd4a72_29 e = .complete ↔ fulfilled check_011995cd4a72_29 e :=
  complete_iff check_011995cd4a72_29 e
example : tests check_011995cd4a72_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十四条（节选）　在用机动车所有人或者使用人应当按照国家和本省规定对机动车进行定期排放检验，
依指定依据办理
-/
def check_a72f1bb9e6b2_24 : Rule := ⟨.basis, "在用机动车所有人或者使用人", "按照国家和本省规定", "对机动车进行定期排放检验"⟩
theorem rule_a72f1bb9e6b2_24 (e : Evidence) :
    review check_a72f1bb9e6b2_24 e = .complete ↔ fulfilled check_a72f1bb9e6b2_24 e :=
  complete_iff check_a72f1bb9e6b2_24 e
example : tests check_a72f1bb9e6b2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第十二条（节选）　有关人民政府及其主管部门应当及时调查核实，
及时办理
-/
def check_d9248bd9d7f8_12 : Rule := ⟨.time, "有关人民政府及其主管部门", "及时", "调查核实"⟩
theorem rule_d9248bd9d7f8_12 (e : Evidence) :
    review check_d9248bd9d7f8_12 e = .complete ↔ fulfilled check_d9248bd9d7f8_12 e :=
  complete_iff check_d9248bd9d7f8_12 e
example : tests check_d9248bd9d7f8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四条（节选）　乡级人民政府负责本行政区域内的村镇规划建设管理工作，并应当根据国家规定建立村镇规划建设管理机构或者配备专职管理人员。
依指定依据办理
-/
def check_b963c3a0416f_4 : Rule := ⟨.basis, "乡级人民政府负责本行政区域内的村镇规划建设管理工作，并", "根据国家规定", "建立村镇规划建设管理机构或者配备专职管理人员"⟩
theorem rule_b963c3a0416f_4 (e : Evidence) :
    review check_b963c3a0416f_4 e = .complete ↔ fulfilled check_b963c3a0416f_4 e :=
  complete_iff check_b963c3a0416f_4 e
example : tests check_b963c3a0416f_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十七条（节选）　临时用地使用期满后，应当及时拆除临时建筑物，
及时办理
-/
def check_b963c3a0416f_17 : Rule := ⟨.time, "临时用地使用期满后，", "及时", "拆除临时建筑物"⟩
theorem rule_b963c3a0416f_17 (e : Evidence) :
    review check_b963c3a0416f_17 e = .complete ↔ fulfilled check_b963c3a0416f_17 e :=
  complete_iff check_b963c3a0416f_17 e
example : tests check_b963c3a0416f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十八条（节选）　村镇建设项目竣工后，施工单位或者个体工匠应当及时拆除临时建筑，
及时办理
-/
def check_b963c3a0416f_28 : Rule := ⟨.time, "村镇建设项目竣工后，施工单位或者个体工匠", "及时", "拆除临时建筑"⟩
theorem rule_b963c3a0416f_28 (e : Evidence) :
    review check_b963c3a0416f_28 e = .complete ↔ fulfilled check_b963c3a0416f_28 e :=
  complete_iff check_b963c3a0416f_28 e
example : tests check_b963c3a0416f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第九条（节选）　村集体经济组织或者村民委员会应当每年编制财务计划。
逐年办理
-/
def check_59bcded3f42a_9 : Rule := ⟨.period, "村集体经济组织或者村民委员会", "每年", "编制财务计划"⟩
theorem rule_59bcded3f42a_9 (e : Evidence) :
    review check_59bcded3f42a_9 e = .complete ↔ fulfilled check_59bcded3f42a_9 e :=
  complete_iff check_59bcded3f42a_9 e
example : tests check_59bcded3f42a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十九条（节选）　村集体经济组织或者村民委员会的财会人员，应当依照法律、法规的规定进行会计核算，
依指定依据办理
-/
def check_59bcded3f42a_29 : Rule := ⟨.basis, "村集体经济组织或者村民委员会的财会人员，", "依照法律、法规的规定", "进行会计核算"⟩
theorem rule_59bcded3f42a_29 (e : Evidence) :
    review check_59bcded3f42a_29 e = .complete ↔ fulfilled check_59bcded3f42a_29 e :=
  complete_iff check_59bcded3f42a_29 e
example : tests check_59bcded3f42a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十二条（节选）　村集体经济组织或者村民委员会应当按照国家有关规定建立健全会计帐目和财务会计档案管理制度，
依指定依据办理
-/
def check_59bcded3f42a_32 : Rule := ⟨.basis, "村集体经济组织或者村民委员会", "按照国家有关规定", "建立健全会计帐目和财务会计档案管理制度"⟩
theorem rule_59bcded3f42a_32 (e : Evidence) :
    review check_59bcded3f42a_32 e = .complete ↔ fulfilled check_59bcded3f42a_32 e :=
  complete_iff check_59bcded3f42a_32 e
example : tests check_59bcded3f42a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第十九条（节选）　内设机构或者工作职能发生重大变化时，应当及时调整归档范围和档案保管期限，
及时办理
-/
def check_eba6ccc7c2d7_19 : Rule := ⟨.time, "内设机构或者工作职能发生重大变化时，", "及时", "调整归档范围和档案保管期限"⟩
theorem rule_eba6ccc7c2d7_19 (e : Evidence) :
    review check_eba6ccc7c2d7_19 e = .complete ↔ fulfilled check_eba6ccc7c2d7_19 e :=
  complete_iff check_eba6ccc7c2d7_19 e
example : tests check_eba6ccc7c2d7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定加强民生、政务、经济、文化、人事等各类专业档案的管理。
依指定依据办理
-/
def check_eba6ccc7c2d7_20 : Rule := ⟨.basis, "机关、团体、企业事业单位和其他组织", "按照国家有关规定", "加强民生、政务、经济、文化、人事等各类专业档案的管理"⟩
theorem rule_eba6ccc7c2d7_20 (e : Evidence) :
    review check_eba6ccc7c2d7_20 e = .complete ↔ fulfilled check_eba6ccc7c2d7_20 e :=
  complete_iff check_eba6ccc7c2d7_20 e
example : tests check_eba6ccc7c2d7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十六条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_eba6ccc7c2d7_26 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_eba6ccc7c2d7_26 (e : Evidence) :
    review check_eba6ccc7c2d7_26 e = .complete ↔ fulfilled check_eba6ccc7c2d7_26 e :=
  complete_iff check_eba6ccc7c2d7_26 e
example : tests check_eba6ccc7c2d7_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第七条（节选）　实施装饰装修工程的单位、个人应当按照与装修人的约定或者签订的合同和有关法律、法规的规定承担相应责任。
依指定依据办理
-/
def check_a922e41480ae_7 : Rule := ⟨.basis, "实施装饰装修工程的单位、个人", "按照与装修人的约定或者签订的合同和有关法律、法规的规定", "承担相应责任"⟩
theorem rule_a922e41480ae_7 (e : Evidence) :
    review check_a922e41480ae_7 e = .complete ↔ fulfilled check_a922e41480ae_7 e :=
  complete_iff check_a922e41480ae_7 e
example : tests check_a922e41480ae_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第十七条（节选）　县级以上人民政府及其有关部门审批民用机场净空保护区域内的建设项目，应当书面征求地区民用航空管理机构的意见。
书面方式
-/
def check_31b9e74b77e8_17 : Rule := ⟨.written, "县级以上人民政府及其有关部门审批民用机场净空保护区域内的建设项目，", "书面", "征求地区民用航空管理机构的意见"⟩
theorem rule_31b9e74b77e8_17 (e : Evidence) :
    review check_31b9e74b77e8_17 e = .complete ↔ fulfilled check_31b9e74b77e8_17 e :=
  complete_iff check_31b9e74b77e8_17 e
example : tests check_31b9e74b77e8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十一条（节选）　无法消除的，应当立即通报并配合机场所在地无线电管理机构排查干扰源，
立即办理
-/
def check_31b9e74b77e8_21 : Rule := ⟨.time, "无法消除的，", "立即", "通报并配合机场所在地无线电管理机构排查干扰源"⟩
theorem rule_31b9e74b77e8_21 (e : Evidence) :
    review check_31b9e74b77e8_21 e = .complete ↔ fulfilled check_31b9e74b77e8_21 e :=
  complete_iff check_31b9e74b77e8_21 e
example : tests check_31b9e74b77e8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十三条（节选）　商务部门应当会同有关部门建立健全涉外法律服务机制，
会同办理
-/
def check_f6a8a87281b7_53 : Rule := ⟨.joint, "商务部门", "会同有关部门", "建立健全涉外法律服务机制"⟩
theorem rule_f6a8a87281b7_53 (e : Evidence) :
    review check_f6a8a87281b7_53 e = .complete ↔ fulfilled check_f6a8a87281b7_53 e :=
  complete_iff check_f6a8a87281b7_53 e
example : tests check_f6a8a87281b7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十七条（节选）　省、设区的市人民政府气象主管机构应当定期分析本行政区域的气候资源变化和分布状况，
周期办理
-/
def check_bae668b900a5_17 : Rule := ⟨.period, "省、设区的市人民政府气象主管机构", "定期", "分析本行政区域的气候资源变化和分布状况"⟩
theorem rule_bae668b900a5_17 (e : Evidence) :
    review check_bae668b900a5_17 e = .complete ↔ fulfilled check_bae668b900a5_17 e :=
  complete_iff check_bae668b900a5_17 e
example : tests check_bae668b900a5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三十二条（节选）　如遇不可抗力不能履行供用水合同，应当及时通知对方，
及时办理
-/
def check_7c2b09fcee1e_32 : Rule := ⟨.time, "如遇不可抗力不能履行供用水合同，", "及时", "通知对方"⟩
theorem rule_7c2b09fcee1e_32 (e : Evidence) :
    review check_7c2b09fcee1e_32 e = .complete ↔ fulfilled check_7c2b09fcee1e_32 e :=
  complete_iff check_7c2b09fcee1e_32 e
example : tests check_7c2b09fcee1e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三十五条（节选）　在水利工程管理范围内从事生产经营活动，必须按照工程管理权限报经水行政主管部门批准，
依指定依据办理
-/
def check_7c2b09fcee1e_35 : Rule := ⟨.basis, "在水利工程管理范围内从事生产经营活动，", "按照工程管理权限", "报经水行政主管部门批准"⟩
theorem rule_7c2b09fcee1e_35 (e : Evidence) :
    review check_7c2b09fcee1e_35 e = .complete ↔ fulfilled check_7c2b09fcee1e_35 e :=
  complete_iff check_7c2b09fcee1e_35 e
example : tests check_7c2b09fcee1e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四条（节选）　各级人民政府对本行政区域的水生态环境质量负责，并应当及时采取措施持续改善水生态。
及时办理
-/
def check_2fc163dd2369_4 : Rule := ⟨.time, "各级人民政府对本行政区域的水生态环境质量负责，并", "及时", "采取措施持续改善水生态"⟩
theorem rule_2fc163dd2369_4 (e : Evidence) :
    review check_2fc163dd2369_4 e = .complete ↔ fulfilled check_2fc163dd2369_4 e :=
  complete_iff check_2fc163dd2369_4 e
example : tests check_2fc163dd2369_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四十条（节选）　水环境受到污染，可能影响公众健康和水环境安全时，县级以上人民政府应当立即发布预警信息，
立即办理
-/
def check_2fc163dd2369_40 : Rule := ⟨.time, "水环境受到污染，可能影响公众健康和水环境安全时，县级以上人民政府", "立即", "发布预警信息"⟩
theorem rule_2fc163dd2369_40 (e : Evidence) :
    review check_2fc163dd2369_40 e = .complete ↔ fulfilled check_2fc163dd2369_40 e :=
  complete_iff check_2fc163dd2369_40 e
example : tests check_2fc163dd2369_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四十一条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，应当立即启动本单位的应急方案，
立即办理
-/
def check_2fc163dd2369_41 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，", "立即", "启动本单位的应急方案"⟩
theorem rule_2fc163dd2369_41 (e : Evidence) :
    review check_2fc163dd2369_41 e = .complete ↔ fulfilled check_2fc163dd2369_41 e :=
  complete_iff check_2fc163dd2369_41 e
example : tests check_2fc163dd2369_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四十三条（节选）　突发水污染事故应急处置工作结束后，所在地县级以上人民政府应当立即组织有关部门开展突发水污染事故调查，
立即办理
-/
def check_2fc163dd2369_43 : Rule := ⟨.time, "突发水污染事故应急处置工作结束后，所在地县级以上人民政府", "立即", "组织有关部门开展突发水污染事故调查"⟩
theorem rule_2fc163dd2369_43 (e : Evidence) :
    review check_2fc163dd2369_43 e = .complete ↔ fulfilled check_2fc163dd2369_43 e :=
  complete_iff check_2fc163dd2369_43 e
example : tests check_2fc163dd2369_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十六条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，应当及时报告生态环境主管部门，
及时办理
-/
def check_2fc163dd2369_56 : Rule := ⟨.time, "实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，", "及时", "报告生态环境主管部门"⟩
theorem rule_2fc163dd2369_56 (e : Evidence) :
    review check_2fc163dd2369_56 e = .complete ↔ fulfilled check_2fc163dd2369_56 e :=
  complete_iff check_2fc163dd2369_56 e
example : tests check_2fc163dd2369_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十七条（节选）　永定河流域县级以上人民政府及其文化和旅游部门应当会同其他有关部门完善永定河文旅融合发展支持政策和措施，
会同办理
-/
def check_6f3c9167d9fc_47 : Rule := ⟨.joint, "永定河流域县级以上人民政府及其文化和旅游部门", "会同其他有关部门", "完善永定河文旅融合发展支持政策和措施"⟩
theorem rule_6f3c9167d9fc_47 (e : Evidence) :
    review check_6f3c9167d9fc_47 e = .complete ↔ fulfilled check_6f3c9167d9fc_47 e :=
  complete_iff check_6f3c9167d9fc_47 e
example : tests check_6f3c9167d9fc_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十四条（节选）　发生突发水污染事件时，应当及时启动应对处置预案，
及时办理
-/
def check_6f3c9167d9fc_54 : Rule := ⟨.time, "发生突发水污染事件时，", "及时", "启动应对处置预案"⟩
theorem rule_6f3c9167d9fc_54 (e : Evidence) :
    review check_6f3c9167d9fc_54 e = .complete ↔ fulfilled check_6f3c9167d9fc_54 e :=
  complete_iff check_6f3c9167d9fc_54 e
example : tests check_6f3c9167d9fc_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十四条（节选）　单位和个人使用海域，应当依照国务院有关规定缴纳海域使用金。
依指定依据办理
-/
def check_67c069c82dd8_24 : Rule := ⟨.basis, "单位和个人使用海域，", "依照国务院有关规定", "缴纳海域使用金"⟩
theorem rule_67c069c82dd8_24 (e : Evidence) :
    review check_67c069c82dd8_24 e = .complete ↔ fulfilled check_67c069c82dd8_24 e :=
  complete_iff check_67c069c82dd8_24 e
example : tests check_67c069c82dd8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十五条（节选）　经营者提供存在质量瑕疵的商品或者服务，应当如实说明瑕疵情况及不良后果。
如实提供
-/
def check_e832468b6ebf_15 : Rule := ⟨.truthful, "经营者提供存在质量瑕疵的商品或者服务，", "如实", "说明瑕疵情况及不良后果"⟩
theorem rule_e832468b6ebf_15 (e : Evidence) :
    review check_e832468b6ebf_15 e = .complete ↔ fulfilled check_e832468b6ebf_15 e :=
  complete_iff check_e832468b6ebf_15 e
example : tests check_e832468b6ebf_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十八条（节选）　消费者购买商品或者接受服务时，人身、财产安全可能发生危险或者受到不法侵害，经营者应当及时警示并给予救助。
及时办理
-/
def check_e832468b6ebf_18 : Rule := ⟨.time, "消费者购买商品或者接受服务时，人身、财产安全可能发生危险或者受到不法侵害，经营者", "及时", "警示并给予救助"⟩
theorem rule_e832468b6ebf_18 (e : Evidence) :
    review check_e832468b6ebf_18 e = .complete ↔ fulfilled check_e832468b6ebf_18 e :=
  complete_iff check_e832468b6ebf_18 e
example : tests check_e832468b6ebf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第八条（节选）　对在消防工作中有突出贡献或者显著成绩的单位和个人，应当按照国家和本省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_7f6d626aee9b_8 : Rule := ⟨.basis, "对在消防工作中有突出贡献或者显著成绩的单位和个人，", "按照国家和本省有关规定", "给予表彰、奖励"⟩
theorem rule_7f6d626aee9b_8 (e : Evidence) :
    review check_7f6d626aee9b_8 e = .complete ↔ fulfilled check_7f6d626aee9b_8 e :=
  complete_iff check_7f6d626aee9b_8 e
example : tests check_7f6d626aee9b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十条（节选）　依法确定的消防安全重点单位应当按照法律法规以及国家和本省有关规定落实消防安全职责。
依指定依据办理
-/
def check_7f6d626aee9b_20 : Rule := ⟨.basis, "依法确定的消防安全重点单位", "按照法律法规以及国家和本省有关规定", "落实消防安全职责"⟩
theorem rule_7f6d626aee9b_20 (e : Evidence) :
    review check_7f6d626aee9b_20 e = .complete ↔ fulfilled check_7f6d626aee9b_20 e :=
  complete_iff check_7f6d626aee9b_20 e
example : tests check_7f6d626aee9b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十四条（节选）　人员密集场所、易燃易爆危险场所、博物馆和文物保护单位、可燃物资仓库的电气设备、避雷设施和导除静电设施，应当定期进行电气防火检测。
周期办理
-/
def check_7f6d626aee9b_44 : Rule := ⟨.period, "人员密集场所、易燃易爆危险场所、博物馆和文物保护单位、可燃物资仓库的电气设备、避雷设施和导除静电设施，", "定期", "进行电气防火检测"⟩
theorem rule_7f6d626aee9b_44 (e : Evidence) :
    review check_7f6d626aee9b_44 e = .complete ↔ fulfilled check_7f6d626aee9b_44 e :=
  complete_iff check_7f6d626aee9b_44 e
example : tests check_7f6d626aee9b_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十五条（节选）　对因参加火灾扑救或者应急救援受伤、致残或者死亡的人员，应当依照国家和本省有关规定给予医疗、抚恤。
依指定依据办理
-/
def check_7f6d626aee9b_55 : Rule := ⟨.basis, "对因参加火灾扑救或者应急救援受伤、致残或者死亡的人员，", "依照国家和本省有关规定", "给予医疗、抚恤"⟩
theorem rule_7f6d626aee9b_55 (e : Evidence) :
    review check_7f6d626aee9b_55 e = .complete ↔ fulfilled check_7f6d626aee9b_55 e :=
  complete_iff check_7f6d626aee9b_55 e
example : tests check_7f6d626aee9b_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十七条（节选）　住房和城乡建设主管部门、消防救援机构应当向社会公布举报、投诉电话和电子邮箱，
社会公开
-/
def check_7f6d626aee9b_67 : Rule := ⟨.publicNotice, "住房和城乡建设主管部门、消防救援机构", "向社会", "公布举报、投诉电话和电子邮箱"⟩
theorem rule_7f6d626aee9b_67 (e : Evidence) :
    review check_7f6d626aee9b_67 e = .complete ↔ fulfilled check_7f6d626aee9b_67 e :=
  complete_iff check_7f6d626aee9b_67 e
example : tests check_7f6d626aee9b_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十八条（节选）　渔业水域遭受突发性污染时，县级以上人民政府渔业行政主管部门应当及时发布水产品安全状况信息，
及时办理
-/
def check_02a90266dee8_48 : Rule := ⟨.time, "渔业水域遭受突发性污染时，县级以上人民政府渔业行政主管部门", "及时", "发布水产品安全状况信息"⟩
theorem rule_02a90266dee8_48 (e : Evidence) :
    review check_02a90266dee8_48 e = .complete ↔ fulfilled check_02a90266dee8_48 e :=
  complete_iff check_02a90266dee8_48 e
example : tests check_02a90266dee8_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十八条（节选）　营运中的渔业船舶的所有者或者经营者应当按照国家规定的时间向渔业船舶检验机构申报营运检验。
依指定依据办理
-/
def check_aadfa7586b43_18 : Rule := ⟨.basis, "营运中的渔业船舶的所有者或者经营者", "按照国家规定的时间", "向渔业船舶检验机构申报营运检验"⟩
theorem rule_aadfa7586b43_18 (e : Evidence) :
    review check_aadfa7586b43_18 e = .complete ↔ fulfilled check_aadfa7586b43_18 e :=
  complete_iff check_aadfa7586b43_18 e
example : tests check_aadfa7586b43_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十九条（节选）　渔业船舶的所有者、经营者以及船长应当及时了解气象和海况信息，
及时办理
-/
def check_aadfa7586b43_29 : Rule := ⟨.time, "渔业船舶的所有者、经营者以及船长", "及时", "了解气象和海况信息"⟩
theorem rule_aadfa7586b43_29 (e : Evidence) :
    review check_aadfa7586b43_29 e = .complete ↔ fulfilled check_aadfa7586b43_29 e :=
  complete_iff check_aadfa7586b43_29 e
example : tests check_aadfa7586b43_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五十四条（节选）　渔业船舶与非渔业船舶发生交通事故的，还应当及时向海事管理机构报告，
及时办理
-/
def check_aadfa7586b43_54 : Rule := ⟨.time, "渔业船舶与非渔业船舶发生交通事故的，还", "及时", "向海事管理机构报告"⟩
theorem rule_aadfa7586b43_54 (e : Evidence) :
    review check_aadfa7586b43_54 e = .complete ↔ fulfilled check_aadfa7586b43_54 e :=
  complete_iff check_aadfa7586b43_54 e
example : tests check_aadfa7586b43_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第二十三条（节选）　危险货物港口建设项目应当按照国家有关规定进行安全条件审查，
依指定依据办理
-/
def check_eec7fa385f1c_23 : Rule := ⟨.basis, "危险货物港口建设项目", "按照国家有关规定", "进行安全条件审查"⟩
theorem rule_eec7fa385f1c_23 (e : Evidence) :
    review check_eec7fa385f1c_23 e = .complete ↔ fulfilled check_eec7fa385f1c_23 e :=
  complete_iff check_eec7fa385f1c_23 e
example : tests check_eec7fa385f1c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
