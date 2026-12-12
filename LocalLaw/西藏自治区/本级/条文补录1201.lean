import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十八条（节选）　个人求职，应当如实向用人单位或者人力资源服务机构提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况。
如实提供
-/
def check_be873c80843f_28 : Rule := ⟨.truthful, "个人求职，", "如实", "向用人单位或者人力资源服务机构提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况"⟩
theorem rule_be873c80843f_28 (e : Evidence) :
    review check_be873c80843f_28 e = .complete ↔ fulfilled check_be873c80843f_28 e :=
  complete_iff check_be873c80843f_28 e
example : tests check_be873c80843f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十二条（节选）　自治区人民代表大会常务委员会通过的关于重大事项的决议、决定，应当及时予以公布。
及时办理
-/
def check_b64dcdc4c1c4_12 : Rule := ⟨.time, "自治区人民代表大会常务委员会通过的关于重大事项的决议、决定，", "及时", "予以公布"⟩
theorem rule_b64dcdc4c1c4_12 (e : Evidence) :
    review check_b64dcdc4c1c4_12 e = .complete ↔ fulfilled check_b64dcdc4c1c4_12 e :=
  complete_iff check_b64dcdc4c1c4_12 e
example : tests check_b64dcdc4c1c4_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十三条（节选）　被任命人员就职时应当依照法律规定公开进行宪法宣誓。
依指定依据办理
-/
def check_fa0928595963_23 : Rule := ⟨.basis, "被任命人员就职时", "依照法律规定", "公开进行宪法宣誓"⟩
theorem rule_fa0928595963_23 (e : Evidence) :
    review check_fa0928595963_23 e = .complete ↔ fulfilled check_fa0928595963_23 e :=
  complete_iff check_fa0928595963_23 e
example : tests check_fa0928595963_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十六条（节选）　常务委员会组织的执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_fa0928595963_26 : Rule := ⟨.time, "常务委员会组织的执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_fa0928595963_26 (e : Evidence) :
    review check_fa0928595963_26 e = .complete ↔ fulfilled check_fa0928595963_26 e :=
  complete_iff check_fa0928595963_26 e
example : tests check_fa0928595963_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十八条（节选）　有关的专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_e0f536742ce6_28 : Rule := ⟨.time, "有关的专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_e0f536742ce6_28 (e : Evidence) :
    review check_e0f536742ce6_28 e = .complete ↔ fulfilled check_e0f536742ce6_28 e :=
  complete_iff check_e0f536742ce6_28 e
example : tests check_e0f536742ce6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十八条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_e0f536742ce6_38 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_e0f536742ce6_38 (e : Evidence) :
    review check_e0f536742ce6_38 e = .complete ↔ fulfilled check_e0f536742ce6_38 e :=
  complete_iff check_e0f536742ce6_38 e
example : tests check_e0f536742ce6_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_e0f536742ce6_40 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_e0f536742ce6_40 (e : Evidence) :
    review check_e0f536742ce6_40 e = .complete ↔ fulfilled check_e0f536742ce6_40 e :=
  complete_iff check_e0f536742ce6_40 e
example : tests check_e0f536742ce6_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第六十一条（节选）　自治区人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，应当及时以国家通用语言文字在西藏日报、西藏人大网等媒体上公布，
及时办理
-/
def check_e0f536742ce6_61 : Rule := ⟨.time, "自治区人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，", "及时", "以国家通用语言文字在西藏日报、西藏人大网等媒体上公布"⟩
theorem rule_e0f536742ce6_61 (e : Evidence) :
    review check_e0f536742ce6_61 e = .complete ↔ fulfilled check_e0f536742ce6_61 e :=
  complete_iff check_e0f536742ce6_61 e
example : tests check_e0f536742ce6_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第五十二条（节选）　人民调解员因从事调解工作致伤致残，生活发生困难的，当地人民政府应当按照有关规定提供必要的医疗、生活救助。
依指定依据办理
-/
def check_396b79cd5006_52 : Rule := ⟨.basis, "人民调解员因从事调解工作致伤致残，生活发生困难的，当地人民政府", "按照有关规定", "提供必要的医疗、生活救助"⟩
theorem rule_396b79cd5006_52 (e : Evidence) :
    review check_396b79cd5006_52 e = .complete ↔ fulfilled check_396b79cd5006_52 e :=
  complete_iff check_396b79cd5006_52 e
example : tests check_396b79cd5006_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十六条（节选）　各级人民政府采购主体和大型企业应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_f0133d5db50e_16 : Rule := ⟨.time, "各级人民政府采购主体和大型企业", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_f0133d5db50e_16 (e : Evidence) :
    review check_f0133d5db50e_16 e = .complete ↔ fulfilled check_f0133d5db50e_16 e :=
  complete_iff check_f0133d5db50e_16 e
example : tests check_f0133d5db50e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十一条（节选）　制定与中小企业生产经营活动密切相关的规章以及行政规范性文件，应当按照国务院的规定进行公平竞争审查，
依指定依据办理
-/
def check_f0133d5db50e_41 : Rule := ⟨.basis, "制定与中小企业生产经营活动密切相关的规章以及行政规范性文件，", "按照国务院的规定", "进行公平竞争审查"⟩
theorem rule_f0133d5db50e_41 (e : Evidence) :
    review check_f0133d5db50e_41 e = .complete ↔ fulfilled check_f0133d5db50e_41 e :=
  complete_iff check_f0133d5db50e_41 e
example : tests check_f0133d5db50e_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十三条（节选）　公路建设项目应当按照国家规定进行环境影响评价，
依指定依据办理
-/
def check_e82a8b2dd0b1_13 : Rule := ⟨.basis, "公路建设项目", "按照国家规定", "进行环境影响评价"⟩
theorem rule_e82a8b2dd0b1_13 (e : Evidence) :
    review check_e82a8b2dd0b1_13 e = .complete ↔ fulfilled check_e82a8b2dd0b1_13 e :=
  complete_iff check_e82a8b2dd0b1_13 e
example : tests check_e82a8b2dd0b1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十四条（节选）　公路建设资金应当按照有关法律、法规规定进行筹集、使用，
依指定依据办理
-/
def check_e82a8b2dd0b1_14 : Rule := ⟨.basis, "公路建设资金", "按照有关法律、法规规定", "进行筹集、使用"⟩
theorem rule_e82a8b2dd0b1_14 (e : Evidence) :
    review check_e82a8b2dd0b1_14 e = .complete ↔ fulfilled check_e82a8b2dd0b1_14 e :=
  complete_iff check_e82a8b2dd0b1_14 e
example : tests check_e82a8b2dd0b1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十一条（节选）　县级以上人民政府交通主管部门及其公路工程质量监督机构对检查中发现的问题，应当及时书面通知相关单位。
及时办理
-/
def check_e82a8b2dd0b1_31 : Rule := ⟨.time, "县级以上人民政府交通主管部门及其公路工程质量监督机构对检查中发现的问题，", "及时", "书面通知相关单位"⟩
theorem rule_e82a8b2dd0b1_31 (e : Evidence) :
    review check_e82a8b2dd0b1_31 e = .complete ↔ fulfilled check_e82a8b2dd0b1_31 e :=
  complete_iff check_e82a8b2dd0b1_31 e
example : tests check_e82a8b2dd0b1_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十三条（节选）　从区外引进的种用、乳用动物到达输入地后，货主应当按照国务院农业农村主管部门的规定对引进的种用、乳用动物进行隔离观察。
依指定依据办理
-/
def check_9996afb87eda_23 : Rule := ⟨.basis, "从区外引进的种用、乳用动物到达输入地后，货主", "按照国务院农业农村主管部门的规定", "对引进的种用、乳用动物进行隔离观察"⟩
theorem rule_9996afb87eda_23 (e : Evidence) :
    review check_9996afb87eda_23 e = .complete ↔ fulfilled check_9996afb87eda_23 e :=
  complete_iff check_9996afb87eda_23 e
example : tests check_9996afb87eda_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第三十一条（节选）　对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，以及依法实施强制免疫造成动物应激死亡的，县级以上人民政府应当按照国家有关规定给予补偿。
依指定依据办理
-/
def check_9996afb87eda_31 : Rule := ⟨.basis, "对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，以及依法实施强制免疫造成动物应激死亡的，县级以上人民政府", "按照国家有关规定", "给予补偿"⟩
theorem rule_9996afb87eda_31 (e : Evidence) :
    review check_9996afb87eda_31 e = .complete ↔ fulfilled check_9996afb87eda_31 e :=
  complete_iff check_9996afb87eda_31 e
example : tests check_9996afb87eda_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十三条（节选）　产生、收集厨余垃圾的单位和其他生产经营者应当及时收集厨余垃圾，
及时办理
-/
def check_8ec04bb8721f_23 : Rule := ⟨.time, "产生、收集厨余垃圾的单位和其他生产经营者", "及时", "收集厨余垃圾"⟩
theorem rule_8ec04bb8721f_23 (e : Evidence) :
    review check_8ec04bb8721f_23 e = .complete ↔ fulfilled check_8ec04bb8721f_23 e :=
  complete_iff check_8ec04bb8721f_23 e
example : tests check_8ec04bb8721f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十条（节选）　未达到国家大气环境质量标准的地（市）行署（人民政府）、县级人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_1c5e40ec8ca9_10 : Rule := ⟨.time, "未达到国家大气环境质量标准的地（市）行署（人民政府）、县级人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_1c5e40ec8ca9_10 (e : Evidence) :
    review check_1c5e40ec8ca9_10 e = .complete ↔ fulfilled check_1c5e40ec8ca9_10 e :=
  complete_iff check_1c5e40ec8ca9_10 e
example : tests check_1c5e40ec8ca9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十四条（节选）　自治区人民政府生态环境主管部门应当会同本级气象主管机构开展大气污染气象研究，
会同办理
-/
def check_1c5e40ec8ca9_14 : Rule := ⟨.joint, "自治区人民政府生态环境主管部门", "会同本级气象主管机构", "开展大气污染气象研究"⟩
theorem rule_1c5e40ec8ca9_14 (e : Evidence) :
    review check_1c5e40ec8ca9_14 e = .complete ↔ fulfilled check_1c5e40ec8ca9_14 e :=
  complete_iff check_1c5e40ec8ca9_14 e
example : tests check_1c5e40ec8ca9_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十五条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家有关规定设置大气污染物排放口，
依指定依据办理
-/
def check_1c5e40ec8ca9_15 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照国家有关规定", "设置大气污染物排放口"⟩
theorem rule_1c5e40ec8ca9_15 (e : Evidence) :
    review check_1c5e40ec8ca9_15 e = .complete ↔ fulfilled check_1c5e40ec8ca9_15 e :=
  complete_iff check_1c5e40ec8ca9_15 e
example : tests check_1c5e40ec8ca9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十六条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，应当按照国家有关规定进行安全评价。
依指定依据办理
-/
def check_c565314c7ae0_26 : Rule := ⟨.basis, "矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，", "按照国家有关规定", "进行安全评价"⟩
theorem rule_c565314c7ae0_26 (e : Evidence) :
    review check_c565314c7ae0_26 e = .complete ↔ fulfilled check_c565314c7ae0_26 e :=
  complete_iff check_c565314c7ae0_26 e
example : tests check_c565314c7ae0_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十九条（节选）　宗教团体、宗教院校、宗教活动场所应当每年向宗教事务部门报告财务收支情况和接受、使用捐赠的情况，
逐年办理
-/
def check_72b689561d53_49 : Rule := ⟨.period, "宗教团体、宗教院校、宗教活动场所", "每年", "向宗教事务部门报告财务收支情况和接受、使用捐赠的情况"⟩
theorem rule_72b689561d53_49 (e : Evidence) :
    review check_72b689561d53_49 e = .complete ↔ fulfilled check_72b689561d53_49 e :=
  complete_iff check_72b689561d53_49 e
example : tests check_72b689561d53_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十五条（节选）　代表进行视察、专题调研活动时，有关机关、组织负责人应当如实介绍情况、提供有关材料，
如实提供
-/
def check_0dd80e945d31_15 : Rule := ⟨.truthful, "代表进行视察、专题调研活动时，有关机关、组织负责人", "如实", "介绍情况、提供有关材料"⟩
theorem rule_0dd80e945d31_15 (e : Evidence) :
    review check_0dd80e945d31_15 e = .complete ↔ fulfilled check_0dd80e945d31_15 e :=
  complete_iff check_0dd80e945d31_15 e
example : tests check_0dd80e945d31_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十九条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_0dd80e945d31_19 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_0dd80e945d31_19 (e : Evidence) :
    review check_0dd80e945d31_19 e = .complete ↔ fulfilled check_0dd80e945d31_19 e :=
  complete_iff check_0dd80e945d31_19 e
example : tests check_0dd80e945d31_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十六条（节选）　代表补选的结果，应当当场予以宣布。
当场办理
-/
def check_758e72528b0c_66 : Rule := ⟨.time, "代表补选的结果，", "当场", "予以宣布"⟩
theorem rule_758e72528b0c_66 (e : Evidence) :
    review check_758e72528b0c_66 e = .complete ↔ fulfilled check_758e72528b0c_66 e :=
  complete_iff check_758e72528b0c_66 e
example : tests check_758e72528b0c_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十九条（节选）　主持选举的机构发现有破坏选举的行为或者收到破坏选举行为的举报，应当及时依法调查处理，
及时办理
-/
def check_758e72528b0c_69 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_758e72528b0c_69 (e : Evidence) :
    review check_758e72528b0c_69 e = .complete ↔ fulfilled check_758e72528b0c_69 e :=
  complete_iff check_758e72528b0c_69 e
example : tests check_758e72528b0c_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十三条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_f88e84215aea_33 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_f88e84215aea_33 (e : Evidence) :
    review check_f88e84215aea_33 e = .complete ↔ fulfilled check_f88e84215aea_33 e :=
  complete_iff check_f88e84215aea_33 e
example : tests check_f88e84215aea_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十五条（节选）　新开垦和整治的耕地应当按照国家和自治区有关规定进行验收。
依指定依据办理
-/
def check_b0e19c782bc7_15 : Rule := ⟨.basis, "新开垦和整治的耕地", "按照国家和自治区有关规定", "进行验收"⟩
theorem rule_b0e19c782bc7_15 (e : Evidence) :
    review check_b0e19c782bc7_15 e = .complete ↔ fulfilled check_b0e19c782bc7_15 e :=
  complete_iff check_b0e19c782bc7_15 e
example : tests check_b0e19c782bc7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十二条（节选）　公安机关接到家庭暴力报案后，应当及时出警制止家庭暴力，
及时办理
-/
def check_c06d4353a3e2_42 : Rule := ⟨.time, "公安机关接到家庭暴力报案后，", "及时", "出警制止家庭暴力"⟩
theorem rule_c06d4353a3e2_42 (e : Evidence) :
    review check_c06d4353a3e2_42 e = .complete ↔ fulfilled check_c06d4353a3e2_42 e :=
  complete_iff check_c06d4353a3e2_42 e
example : tests check_c06d4353a3e2_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第六十九条（节选）　对举报的内容，应当及时调查核实并依法处理。
及时办理
-/
def check_c2c340bb3ca0_69 : Rule := ⟨.time, "对举报的内容，", "及时", "调查核实并依法处理"⟩
theorem rule_c2c340bb3ca0_69 (e : Evidence) :
    review check_c2c340bb3ca0_69 e = .complete ↔ fulfilled check_c2c340bb3ca0_69 e :=
  complete_iff check_c2c340bb3ca0_69 e
example : tests check_c2c340bb3ca0_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十八条（节选）　企业、事业单位、社会组织发生停工、怠工等事件，所在单位工会组织应当及时向上级工会组织报告。
及时办理
-/
def check_6b3e1c481ee2_28 : Rule := ⟨.time, "企业、事业单位、社会组织发生停工、怠工等事件，所在单位工会组织", "及时", "向上级工会组织报告"⟩
theorem rule_6b3e1c481ee2_28 (e : Evidence) :
    review check_6b3e1c481ee2_28 e = .complete ↔ fulfilled check_6b3e1c481ee2_28 e :=
  complete_iff check_6b3e1c481ee2_28 e
example : tests check_6b3e1c481ee2_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第八条（节选）　国家机关、基层群众性自治组织、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等部门报告。
立即办理
-/
def check_4bf38e4a815f_8 : Rule := ⟨.time, "国家机关、基层群众性自治组织、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等部门报告"⟩
theorem rule_4bf38e4a815f_8 (e : Evidence) :
    review check_4bf38e4a815f_8 e = .complete ↔ fulfilled check_4bf38e4a815f_8 e :=
  complete_iff check_4bf38e4a815f_8 e
example : tests check_4bf38e4a815f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十六条（节选）　未成年人的父母或者其他监护人发现未成年人身心健康受到侵害、疑似受到侵害或者其他合法权益受到侵犯，心理、行为异常的，应当及时了解情况并采取保护措施；
及时办理
-/
def check_4bf38e4a815f_16 : Rule := ⟨.time, "未成年人的父母或者其他监护人发现未成年人身心健康受到侵害、疑似受到侵害或者其他合法权益受到侵犯，心理、行为异常的，", "及时", "了解情况并采取保护措施"⟩
theorem rule_4bf38e4a815f_16 (e : Evidence) :
    review check_4bf38e4a815f_16 e = .complete ↔ fulfilled check_4bf38e4a815f_16 e :=
  complete_iff check_4bf38e4a815f_16 e
example : tests check_4bf38e4a815f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位及其他组织应当及时对国家和社会具有保存价值的文字、图表、声像等不同形式的历史记录（以下简称文件材料）进行收集和移交。
及时办理
-/
def check_2baa97a9bbce_23 : Rule := ⟨.time, "国家机关、社会团体、企业事业单位及其他组织", "及时", "对国家和社会具有保存价值的文字、图表、声像等不同形式的历史记录（以下简称文件材料）进行收集和移交"⟩
theorem rule_2baa97a9bbce_23 (e : Evidence) :
    review check_2baa97a9bbce_23 e = .complete ↔ fulfilled check_2baa97a9bbce_23 e :=
  complete_iff check_2baa97a9bbce_23 e
example : tests check_2baa97a9bbce_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十四条（节选）　各级各类档案馆应当及时抢救和保护历史档案。
及时办理
-/
def check_2baa97a9bbce_34 : Rule := ⟨.time, "各级各类档案馆", "及时", "抢救和保护历史档案"⟩
theorem rule_2baa97a9bbce_34 (e : Evidence) :
    review check_2baa97a9bbce_34 e = .complete ↔ fulfilled check_2baa97a9bbce_34 e :=
  complete_iff check_2baa97a9bbce_34 e
example : tests check_2baa97a9bbce_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十九条（节选）　对违反本办法规定行为的举报，应当及时受理并依法处理。
及时办理
-/
def check_2baa97a9bbce_49 : Rule := ⟨.time, "对违反本办法规定行为的举报，", "及时", "受理并依法处理"⟩
theorem rule_2baa97a9bbce_49 (e : Evidence) :
    review check_2baa97a9bbce_49 e = .complete ↔ fulfilled check_2baa97a9bbce_49 e :=
  complete_iff check_2baa97a9bbce_49 e
example : tests check_2baa97a9bbce_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十八条（节选）　国家投资或者以国家投资为主的造林绿化项目，应当按照国家规定使用林木良种。
依指定依据办理
-/
def check_e48b5233847f_28 : Rule := ⟨.basis, "国家投资或者以国家投资为主的造林绿化项目，", "按照国家规定", "使用林木良种"⟩
theorem rule_e48b5233847f_28 (e : Evidence) :
    review check_e48b5233847f_28 e = .complete ↔ fulfilled check_e48b5233847f_28 e :=
  complete_iff check_e48b5233847f_28 e
example : tests check_e48b5233847f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十一条（节选）　自治区人民政府水行政主管部门应当定期组织全区水土流失调查并公告调查结果，
周期办理
-/
def check_e236ca883642_11 : Rule := ⟨.period, "自治区人民政府水行政主管部门", "定期", "组织全区水土流失调查并公告调查结果"⟩
theorem rule_e236ca883642_11 (e : Evidence) :
    review check_e236ca883642_11 e = .complete ↔ fulfilled check_e236ca883642_11 e :=
  complete_iff check_e236ca883642_11 e
example : tests check_e236ca883642_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十八条（节选）　监测情况应当定期报送本项目水土保持方案的审批部门，
周期办理
-/
def check_e236ca883642_38 : Rule := ⟨.period, "监测情况", "定期", "报送本项目水土保持方案的审批部门"⟩
theorem rule_e236ca883642_38 (e : Evidence) :
    review check_e236ca883642_38 e = .complete ↔ fulfilled check_e236ca883642_38 e :=
  complete_iff check_e236ca883642_38 e
example : tests check_e236ca883642_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十六条（节选）　获得取水许可的单位和个人应当按照国家和自治区人民政府的有关规定缴纳水资源税。
依指定依据办理
-/
def check_2a384ddce6c1_26 : Rule := ⟨.basis, "获得取水许可的单位和个人", "按照国家和自治区人民政府的有关规定", "缴纳水资源税"⟩
theorem rule_2a384ddce6c1_26 (e : Evidence) :
    review check_2a384ddce6c1_26 e = .complete ↔ fulfilled check_2a384ddce6c1_26 e :=
  complete_iff check_2a384ddce6c1_26 e
example : tests check_2a384ddce6c1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十四条（节选）　卫生计生行政部门应当会同有关部门建立团体献血应急名库，
会同办理
-/
def check_942944ab0fa6_14 : Rule := ⟨.joint, "卫生计生行政部门", "会同有关部门", "建立团体献血应急名库"⟩
theorem rule_942944ab0fa6_14 (e : Evidence) :
    review check_942944ab0fa6_14 e = .complete ↔ fulfilled check_942944ab0fa6_14 e :=
  complete_iff check_942944ab0fa6_14 e
example : tests check_942944ab0fa6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十三条（节选）　医疗机构应当定期向血站申报临床用血计划，
周期办理
-/
def check_942944ab0fa6_23 : Rule := ⟨.period, "医疗机构", "定期", "向血站申报临床用血计划"⟩
theorem rule_942944ab0fa6_23 (e : Evidence) :
    review check_942944ab0fa6_23 e = .complete ↔ fulfilled check_942944ab0fa6_23 e :=
  complete_iff check_942944ab0fa6_23 e
example : tests check_942944ab0fa6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十一条（节选）　发生矿山事故，事故现场人员必须立即报告矿长或主管领导，
立即办理
-/
def check_6dd67b2d6b66_41 : Rule := ⟨.time, "发生矿山事故，事故现场人员", "立即", "报告矿长或主管领导"⟩
theorem rule_6dd67b2d6b66_41 (e : Evidence) :
    review check_6dd67b2d6b66_41 e = .complete ↔ fulfilled check_6dd67b2d6b66_41 e :=
  complete_iff check_6dd67b2d6b66_41 e
example : tests check_6dd67b2d6b66_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十条（节选）　矿山企业对矿山事故中伤亡的职工，必须按照有关规定给予抚恤或者补偿。
依指定依据办理
-/
def check_6dd67b2d6b66_50 : Rule := ⟨.basis, "矿山企业对矿山事故中伤亡的职工，", "按照有关规定", "给予抚恤或者补偿"⟩
theorem rule_6dd67b2d6b66_50 (e : Evidence) :
    review check_6dd67b2d6b66_50 e = .complete ↔ fulfilled check_6dd67b2d6b66_50 e :=
  complete_iff check_6dd67b2d6b66_50 e
example : tests check_6dd67b2d6b66_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十三条（节选）　因环境变化、自然灾害等情况致使种质资源受到威胁的应当及时组织抢救性收集、保护。
及时办理
-/
def check_ff32757226c4_13 : Rule := ⟨.time, "因环境变化、自然灾害等情况致使种质资源受到威胁的", "及时", "组织抢救性收集、保护"⟩
theorem rule_ff32757226c4_13 (e : Evidence) :
    review check_ff32757226c4_13 e = .complete ↔ fulfilled check_ff32757226c4_13 e :=
  complete_iff check_ff32757226c4_13 e
example : tests check_ff32757226c4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十八条（节选）　自治区人民政府科学技术行政部门应当会同有关部门建立完善利用财政性资金设立的科学技术研究开发机构的评估制度，
会同办理
-/
def check_54079843570b_28 : Rule := ⟨.joint, "自治区人民政府科学技术行政部门", "会同有关部门", "建立完善利用财政性资金设立的科学技术研究开发机构的评估制度"⟩
theorem rule_54079843570b_28 (e : Evidence) :
    review check_54079843570b_28 e = .complete ↔ fulfilled check_54079843570b_28 e :=
  complete_iff check_54079843570b_28 e
example : tests check_54079843570b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十条（节选）　国家机关、企业事业单位和其他组织等统计调查对象，应当按照有关规定设置原始记录和统计台账，
依指定依据办理
-/
def check_e43192586c54_30 : Rule := ⟨.basis, "国家机关、企业事业单位和其他组织等统计调查对象，", "按照有关规定", "设置原始记录和统计台账"⟩
theorem rule_e43192586c54_30 (e : Evidence) :
    review check_e43192586c54_30 e = .complete ↔ fulfilled check_e43192586c54_30 e :=
  complete_iff check_e43192586c54_30 e
example : tests check_e43192586c54_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十八条（节选）　对90周岁以上的老年人，当地卫生医疗部门应当每年组织为其免费常规体检。
逐年办理
-/
def check_d526e8aaf9ea_18 : Rule := ⟨.period, "对90周岁以上的老年人，当地卫生医疗部门", "每年", "组织为其免费常规体检"⟩
theorem rule_d526e8aaf9ea_18 (e : Evidence) :
    review check_d526e8aaf9ea_18 e = .complete ↔ fulfilled check_d526e8aaf9ea_18 e :=
  complete_iff check_d526e8aaf9ea_18 e
example : tests check_d526e8aaf9ea_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十五条（节选）　县级以上人民政府负责管理地震工作的部门或者机构，应当会同同级住房和城乡建设、公安、国土资源等有关部门按照国家有关规定划定地震观测环境保护范围，
会同办理
-/
def check_c8a4fd7ea7a5_25 : Rule := ⟨.joint, "县级以上人民政府负责管理地震工作的部门或者机构，", "会同同级住房和城乡建设、公安、国土资源等有关部门", "按照国家有关规定划定地震观测环境保护范围"⟩
theorem rule_c8a4fd7ea7a5_25 (e : Evidence) :
    review check_c8a4fd7ea7a5_25 e = .complete ↔ fulfilled check_c8a4fd7ea7a5_25 e :=
  complete_iff check_c8a4fd7ea7a5_25 e
example : tests check_c8a4fd7ea7a5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十条（节选）　预报期内未发生地震的，原发布机关应当及时做出撤销或者延期决定，
及时办理
-/
def check_c8a4fd7ea7a5_30 : Rule := ⟨.time, "预报期内未发生地震的，原发布机关", "及时", "做出撤销或者延期决定"⟩
theorem rule_c8a4fd7ea7a5_30 (e : Evidence) :
    review check_c8a4fd7ea7a5_30 e = .complete ↔ fulfilled check_c8a4fd7ea7a5_30 e :=
  complete_iff check_c8a4fd7ea7a5_30 e
example : tests check_c8a4fd7ea7a5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十九条（节选）　地震灾区的县级以上人民政府对提供的援助，应当及时组织接受和分配。
及时办理
-/
def check_c8a4fd7ea7a5_59 : Rule := ⟨.time, "地震灾区的县级以上人民政府对提供的援助，", "及时", "组织接受和分配"⟩
theorem rule_c8a4fd7ea7a5_59 (e : Evidence) :
    review check_c8a4fd7ea7a5_59 e = .complete ↔ fulfilled check_c8a4fd7ea7a5_59 e :=
  complete_iff check_c8a4fd7ea7a5_59 e
example : tests check_c8a4fd7ea7a5_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十五条（节选）　对于濒临消失的非物质文化遗产项目，文化主管部门应当及时真实、完整记录和收集有关实物、资料，
及时办理
-/
def check_2f78473c90f6_15 : Rule := ⟨.time, "对于濒临消失的非物质文化遗产项目，文化主管部门", "及时", "真实、完整记录和收集有关实物、资料"⟩
theorem rule_2f78473c90f6_15 (e : Evidence) :
    review check_2f78473c90f6_15 e = .complete ↔ fulfilled check_2f78473c90f6_15 e :=
  complete_iff check_2f78473c90f6_15 e
example : tests check_2f78473c90f6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十四条（节选）　涉及国家秘密或者商业秘密的非物质文化遗产代表性项目，应当按照有关法律、法规的规定进行传播和利用。
依指定依据办理
-/
def check_2f78473c90f6_44 : Rule := ⟨.basis, "涉及国家秘密或者商业秘密的非物质文化遗产代表性项目，", "按照有关法律、法规的规定", "进行传播和利用"⟩
theorem rule_2f78473c90f6_44 (e : Evidence) :
    review check_2f78473c90f6_44 e = .complete ↔ fulfilled check_2f78473c90f6_44 e :=
  complete_iff check_2f78473c90f6_44 e
example : tests check_2f78473c90f6_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十六条（节选）　对布达拉宫文化遗产出现的异常情况或危险因素，应当及时进行反应性监测。
及时办理
-/
def check_bc75d3aab00d_16 : Rule := ⟨.time, "对布达拉宫文化遗产出现的异常情况或危险因素，", "及时", "进行反应性监测"⟩
theorem rule_bc75d3aab00d_16 (e : Evidence) :
    review check_bc75d3aab00d_16 e = .complete ↔ fulfilled check_bc75d3aab00d_16 e :=
  complete_iff check_bc75d3aab00d_16 e
example : tests check_bc75d3aab00d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十八条（节选）　各级平安建设组织协调机构应当每年组织相关部门研判可能存在的社会稳定风险，
逐年办理
-/
def check_80f33d97f99c_18 : Rule := ⟨.period, "各级平安建设组织协调机构", "每年", "组织相关部门研判可能存在的社会稳定风险"⟩
theorem rule_80f33d97f99c_18 (e : Evidence) :
    review check_80f33d97f99c_18 e = .complete ↔ fulfilled check_80f33d97f99c_18 e :=
  complete_iff check_80f33d97f99c_18 e
example : tests check_80f33d97f99c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十五条（节选）　检验检测机构进行施工起重机械和整体提升脚手架、模板等自升式架设设施检测时，发现安全隐患的，应当及时书面告知使用单位进行整改，
及时办理
-/
def check_0fc350cb0dbe_25 : Rule := ⟨.time, "检验检测机构进行施工起重机械和整体提升脚手架、模板等自升式架设设施检测时，发现安全隐患的，", "及时", "书面告知使用单位进行整改"⟩
theorem rule_0fc350cb0dbe_25 (e : Evidence) :
    review check_0fc350cb0dbe_25 e = .complete ↔ fulfilled check_0fc350cb0dbe_25 e :=
  complete_iff check_0fc350cb0dbe_25 e
example : tests check_0fc350cb0dbe_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第四十条（节选）　施工现场发生建设工程安全生产事故时，施工单位应当及时采取措施抢救受伤人员和财产，
及时办理
-/
def check_0fc350cb0dbe_40 : Rule := ⟨.time, "施工现场发生建设工程安全生产事故时，施工单位", "及时", "采取措施抢救受伤人员和财产"⟩
theorem rule_0fc350cb0dbe_40 (e : Evidence) :
    review check_0fc350cb0dbe_40 e = .complete ↔ fulfilled check_0fc350cb0dbe_40 e :=
  complete_iff check_0fc350cb0dbe_40 e
example : tests check_0fc350cb0dbe_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十三条（节选）　志愿者组织对志愿服务申请应当及时予以答复。
及时办理
-/
def check_4981980315b6_23 : Rule := ⟨.time, "志愿者组织对志愿服务申请", "及时", "予以答复"⟩
theorem rule_4981980315b6_23 (e : Evidence) :
    review check_4981980315b6_23 e = .complete ↔ fulfilled check_4981980315b6_23 e :=
  complete_iff check_4981980315b6_23 e
example : tests check_4981980315b6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十七条（节选）　报刊、广播、电视和互联网等媒体，应当及时刊播旱情信息并标明发布机构名称和发布时间。
及时办理
-/
def check_cc96109000b4_27 : Rule := ⟨.time, "报刊、广播、电视和互联网等媒体，", "及时", "刊播旱情信息并标明发布机构名称和发布时间"⟩
theorem rule_cc96109000b4_27 (e : Evidence) :
    review check_cc96109000b4_27 e = .complete ↔ fulfilled check_cc96109000b4_27 e :=
  complete_iff check_cc96109000b4_27 e
example : tests check_cc96109000b4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十五条（节选）　依法核定公布的历史文化名城、街区和村镇所在地县级以上人民政府应当按照国家和自治区有关规定组织编制专门的保护规划，
依指定依据办理
-/
def check_51bd77633b37_15 : Rule := ⟨.basis, "依法核定公布的历史文化名城、街区和村镇所在地县级以上人民政府", "按照国家和自治区有关规定", "组织编制专门的保护规划"⟩
theorem rule_51bd77633b37_15 (e : Evidence) :
    review check_51bd77633b37_15 e = .complete ↔ fulfilled check_51bd77633b37_15 e :=
  complete_iff check_51bd77633b37_15 e
example : tests check_51bd77633b37_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十七条（节选）　发生旅游安全事故，旅游经营者和从业人员应当及时采取措施予以处理，
及时办理
-/
def check_88912db05c36_47 : Rule := ⟨.time, "发生旅游安全事故，旅游经营者和从业人员", "及时", "采取措施予以处理"⟩
theorem rule_88912db05c36_47 (e : Evidence) :
    review check_88912db05c36_47 e = .complete ↔ fulfilled check_88912db05c36_47 e :=
  complete_iff check_88912db05c36_47 e
example : tests check_88912db05c36_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十六条（节选）　取得无线电频率使用权的单位或者个人，应当按照国家有关规定缴纳无线电频率占用费。
依指定依据办理
-/
def check_0bb85db506d1_16 : Rule := ⟨.basis, "取得无线电频率使用权的单位或者个人，", "按照国家有关规定", "缴纳无线电频率占用费"⟩
theorem rule_0bb85db506d1_16 (e : Evidence) :
    review check_0bb85db506d1_16 e = .complete ↔ fulfilled check_0bb85db506d1_16 e :=
  complete_iff check_0bb85db506d1_16 e
example : tests check_0bb85db506d1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十八条（节选）　设置、使用业余无线电台，应当按照国家规定申请取得业余无线电台执照和无线电台识别码。
依指定依据办理
-/
def check_0bb85db506d1_28 : Rule := ⟨.basis, "设置、使用业余无线电台，", "按照国家规定", "申请取得业余无线电台执照和无线电台识别码"⟩
theorem rule_0bb85db506d1_28 (e : Evidence) :
    review check_0bb85db506d1_28 e = .complete ↔ fulfilled check_0bb85db506d1_28 e :=
  complete_iff check_0bb85db506d1_28 e
example : tests check_0bb85db506d1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十四条（节选）　无线电主管部门应当定期对无线电台（站）进行检查和检测，
周期办理
-/
def check_0bb85db506d1_34 : Rule := ⟨.period, "无线电主管部门", "定期", "对无线电台（站）进行检查和检测"⟩
theorem rule_0bb85db506d1_34 (e : Evidence) :
    review check_0bb85db506d1_34 e = .complete ↔ fulfilled check_0bb85db506d1_34 e :=
  complete_iff check_0bb85db506d1_34 e
example : tests check_0bb85db506d1_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十七条（节选）　无线电管理机构应当会同民航管理机构按照国家无线电管理的有关规定和标准编制电磁环境保护图表，
会同办理
-/
def check_655d09f74285_47 : Rule := ⟨.joint, "无线电管理机构", "会同民航管理机构", "按照国家无线电管理的有关规定和标准编制电磁环境保护图表"⟩
theorem rule_655d09f74285_47 (e : Evidence) :
    review check_655d09f74285_47 e = .complete ↔ fulfilled check_655d09f74285_47 e :=
  complete_iff check_655d09f74285_47 e
example : tests check_655d09f74285_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十一条（节选）　民用航空无线电台（站）受到其他非民用航空无线电台（站）或者不明干扰源的有害干扰时，民航管理机构应当立即采取排查措施，
立即办理
-/
def check_655d09f74285_51 : Rule := ⟨.time, "民用航空无线电台（站）受到其他非民用航空无线电台（站）或者不明干扰源的有害干扰时，民航管理机构", "立即", "采取排查措施"⟩
theorem rule_655d09f74285_51 (e : Evidence) :
    review check_655d09f74285_51 e = .complete ↔ fulfilled check_655d09f74285_51 e :=
  complete_iff check_655d09f74285_51 e
example : tests check_655d09f74285_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十二条（节选）　国务院其他有关部门和自治区人民政府其他有关部门所属的气象台站以及其他从事气象探测的组织和个人，应当按照国家有关规定向国务院气象主管机构或者自治区气象主管机构汇交所获得的气象探测资料。
依指定依据办理
-/
def check_dab0a617fa17_12 : Rule := ⟨.basis, "国务院其他有关部门和自治区人民政府其他有关部门所属的气象台站以及其他从事气象探测的组织和个人，", "按照国家有关规定", "向国务院气象主管机构或者自治区气象主管机构汇交所获得的气象探测资料"⟩
theorem rule_dab0a617fa17_12 (e : Evidence) :
    review check_dab0a617fa17_12 e = .complete ↔ fulfilled check_dab0a617fa17_12 e :=
  complete_iff check_dab0a617fa17_12 e
example : tests check_dab0a617fa17_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十二条（节选）　非气象主管机构所属的气象台站和与灾害性天气监测、预报有关的单位，应当及时向当地气象主管机构提供监测、预报气象灾害所需要的气象信息和防灾减灾所需的雪情、火情、水情等监测信息。
及时办理
-/
def check_dab0a617fa17_22 : Rule := ⟨.time, "非气象主管机构所属的气象台站和与灾害性天气监测、预报有关的单位，", "及时", "向当地气象主管机构提供监测、预报气象灾害所需要的气象信息和防灾减灾所需的雪情、火情、水情等监测信息"⟩
theorem rule_dab0a617fa17_22 (e : Evidence) :
    review check_dab0a617fa17_22 e = .complete ↔ fulfilled check_dab0a617fa17_22 e :=
  complete_iff check_dab0a617fa17_22 e
example : tests check_dab0a617fa17_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十八条（节选）　自治区人民政府、地（市）行署（人民政府）的生态环境主管部门及其派出机构应当定期发布本行政区域水环境质量状况信息，
周期办理
-/
def check_1b3607fc53e0_18 : Rule := ⟨.period, "自治区人民政府、地（市）行署（人民政府）的生态环境主管部门及其派出机构", "定期", "发布本行政区域水环境质量状况信息"⟩
theorem rule_1b3607fc53e0_18 (e : Evidence) :
    review check_1b3607fc53e0_18 e = .complete ↔ fulfilled check_1b3607fc53e0_18 e :=
  complete_iff check_1b3607fc53e0_18 e
example : tests check_1b3607fc53e0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十六条（节选）　饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位应当立即采取应急处理措施，
立即办理
-/
def check_1b3607fc53e0_56 : Rule := ⟨.time, "饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位", "立即", "采取应急处理措施"⟩
theorem rule_1b3607fc53e0_56 (e : Evidence) :
    review check_1b3607fc53e0_56 e = .complete ↔ fulfilled check_1b3607fc53e0_56 e :=
  complete_iff check_1b3607fc53e0_56 e
example : tests check_1b3607fc53e0_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十八条（节选）　发生事故或者其他突发性事件，造成或者可能造成水污染事故时，企业事业单位和其他生产经营者应当立即启动应急预案，
立即办理
-/
def check_1b3607fc53e0_58 : Rule := ⟨.time, "发生事故或者其他突发性事件，造成或者可能造成水污染事故时，企业事业单位和其他生产经营者", "立即", "启动应急预案"⟩
theorem rule_1b3607fc53e0_58 (e : Evidence) :
    review check_1b3607fc53e0_58 e = .complete ↔ fulfilled check_1b3607fc53e0_58 e :=
  complete_iff check_1b3607fc53e0_58 e
example : tests check_1b3607fc53e0_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十九条（节选）　城镇污水集中处理设施的运营单位在出现进水水质和水量发生重大变化可能导致出水水质超标，或者发生影响城镇污水集中处理设施安全运行的突发情况时，应当立即采取应急处理措施，
立即办理
-/
def check_1b3607fc53e0_59 : Rule := ⟨.time, "城镇污水集中处理设施的运营单位在出现进水水质和水量发生重大变化可能导致出水水质超标，或者发生影响城镇污水集中处理设施安全运行的突发情况时，", "立即", "采取应急处理措施"⟩
theorem rule_1b3607fc53e0_59 (e : Evidence) :
    review check_1b3607fc53e0_59 e = .complete ↔ fulfilled check_1b3607fc53e0_59 e :=
  complete_iff check_1b3607fc53e0_59 e
example : tests check_1b3607fc53e0_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第七条（节选）　法治宣传教育工作中的重大事项和重大问题应当及时向本级党委请示报告。
及时办理
-/
def check_ea614c42eb4b_7 : Rule := ⟨.time, "法治宣传教育工作中的重大事项和重大问题", "及时", "向本级党委请示报告"⟩
theorem rule_ea614c42eb4b_7 (e : Evidence) :
    review check_ea614c42eb4b_7 e = .complete ↔ fulfilled check_ea614c42eb4b_7 e :=
  complete_iff check_ea614c42eb4b_7 e
example : tests check_ea614c42eb4b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第五十三条（节选）　国家综合性消防救援队、专职消防队接到火警后应当立即赶赴现场，
立即办理
-/
def check_a62c00e7ea04_53 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队接到火警后", "立即", "赶赴现场"⟩
theorem rule_a62c00e7ea04_53 (e : Evidence) :
    review check_a62c00e7ea04_53 e = .complete ↔ fulfilled check_a62c00e7ea04_53 e :=
  complete_iff check_a62c00e7ea04_53 e
example : tests check_a62c00e7ea04_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十八条（节选）　登山活动发生事故的，登山活动发起单位、登山团队应当立即采取紧急救助和处置措施，
立即办理
-/
def check_f134837770a5_18 : Rule := ⟨.time, "登山活动发生事故的，登山活动发起单位、登山团队", "立即", "采取紧急救助和处置措施"⟩
theorem rule_f134837770a5_18 (e : Evidence) :
    review check_f134837770a5_18 e = .complete ↔ fulfilled check_f134837770a5_18 e :=
  complete_iff check_f134837770a5_18 e
example : tests check_f134837770a5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二十二条（节选）　从事基础性、公益性地质调查，应当按照国家和自治区有关规定向登记管理机关办理地质调查手续。
依指定依据办理
-/
def check_94352a7cabee_22 : Rule := ⟨.basis, "从事基础性、公益性地质调查，", "按照国家和自治区有关规定", "向登记管理机关办理地质调查手续"⟩
theorem rule_94352a7cabee_22 (e : Evidence) :
    review check_94352a7cabee_22 e = .complete ↔ fulfilled check_94352a7cabee_22 e :=
  complete_iff check_94352a7cabee_22 e
example : tests check_94352a7cabee_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十条（节选）　开采矿产资源造成地质环境破坏或引发地质灾害的，应当及时向当地地质矿产主管部门报告并采取必要的措施进行恢复和治理，
及时办理
-/
def check_94352a7cabee_50 : Rule := ⟨.time, "开采矿产资源造成地质环境破坏或引发地质灾害的，", "及时", "向当地地质矿产主管部门报告并采取必要的措施进行恢复和治理"⟩
theorem rule_94352a7cabee_50 (e : Evidence) :
    review check_94352a7cabee_50 e = .complete ↔ fulfilled check_94352a7cabee_50 e :=
  complete_iff check_94352a7cabee_50 e
example : tests check_94352a7cabee_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十一条（节选）　自治区网信部门应当会同有关部门建立健全网络信息安全风险评估和应急处置工作机制，
会同办理
-/
def check_40f5add89353_21 : Rule := ⟨.joint, "自治区网信部门", "会同有关部门", "建立健全网络信息安全风险评估和应急处置工作机制"⟩
theorem rule_40f5add89353_21 (e : Evidence) :
    review check_40f5add89353_21 e = .complete ↔ fulfilled check_40f5add89353_21 e :=
  complete_iff check_40f5add89353_21 e
example : tests check_40f5add89353_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十二条（节选）　有关单位应当及时采取核查处置、执法监管、积极回应等措施，
及时办理
-/
def check_40f5add89353_22 : Rule := ⟨.time, "有关单位", "及时", "采取核查处置、执法监管、积极回应等措施"⟩
theorem rule_40f5add89353_22 (e : Evidence) :
    review check_40f5add89353_22 e = .complete ↔ fulfilled check_40f5add89353_22 e :=
  complete_iff check_40f5add89353_22 e
example : tests check_40f5add89353_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十九条（节选）　行政执法活动中形成的检查记录、证据材料、执法文书等，应当按照档案管理的有关规定进行收集、整理、立卷、归档，
依指定依据办理
-/
def check_d6e4d08b4c84_19 : Rule := ⟨.basis, "行政执法活动中形成的检查记录、证据材料、执法文书等，", "按照档案管理的有关规定", "进行收集、整理、立卷、归档"⟩
theorem rule_d6e4d08b4c84_19 (e : Evidence) :
    review check_d6e4d08b4c84_19 e = .complete ↔ fulfilled check_d6e4d08b4c84_19 e :=
  complete_iff check_d6e4d08b4c84_19 e
example : tests check_d6e4d08b4c84_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十二条（节选）　对打击报复、诬告陷害见义勇为人员及其亲属的违法犯罪行为应当及时依法处理。
及时办理
-/
def check_9964549933cd_32 : Rule := ⟨.time, "对打击报复、诬告陷害见义勇为人员及其亲属的违法犯罪行为", "及时", "依法处理"⟩
theorem rule_9964549933cd_32 (e : Evidence) :
    review check_9964549933cd_32 e = .complete ↔ fulfilled check_9964549933cd_32 e :=
  complete_iff check_9964549933cd_32 e
example : tests check_9964549933cd_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十三条（节选）　遇有可疑情况，应当立即向公安机关交通管理部门报告。
立即办理
-/
def check_cd73cbb174f5_23 : Rule := ⟨.time, "遇有可疑情况，", "立即", "向公安机关交通管理部门报告"⟩
theorem rule_cd73cbb174f5_23 (e : Evidence) :
    review check_cd73cbb174f5_23 e = .complete ↔ fulfilled check_cd73cbb174f5_23 e :=
  complete_iff check_cd73cbb174f5_23 e
example : tests check_cd73cbb174f5_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十五条（节选）　机动车停车位不足的街区，公安机关交通管理部门应当会同住房城乡建设部门根据交通状况，
会同办理
-/
def check_cd73cbb174f5_35 : Rule := ⟨.joint, "机动车停车位不足的街区，公安机关交通管理部门", "会同住房城乡建设部门", "根据交通状况"⟩
theorem rule_cd73cbb174f5_35 (e : Evidence) :
    review check_cd73cbb174f5_35 e = .complete ↔ fulfilled check_cd73cbb174f5_35 e :=
  complete_iff check_cd73cbb174f5_35 e
example : tests check_cd73cbb174f5_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十条（节选）　医疗机构接到救援请求或者公安机关交通管理部门的通知后，应当立即派出急救车辆和医护人员，
立即办理
-/
def check_cd73cbb174f5_50 : Rule := ⟨.time, "医疗机构接到救援请求或者公安机关交通管理部门的通知后，", "立即", "派出急救车辆和医护人员"⟩
theorem rule_cd73cbb174f5_50 (e : Evidence) :
    review check_cd73cbb174f5_50 e = .complete ↔ fulfilled check_cd73cbb174f5_50 e :=
  complete_iff check_cd73cbb174f5_50 e
example : tests check_cd73cbb174f5_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十条（节选）　交通警察对行人不经人行横道横过道路、不按照交通信号灯指示通过人行横道、跨越道路隔离设施等违反道路通行规定的行为，应当及时予以纠正并进行教育。
及时办理
-/
def check_cd73cbb174f5_60 : Rule := ⟨.time, "交通警察对行人不经人行横道横过道路、不按照交通信号灯指示通过人行横道、跨越道路隔离设施等违反道路通行规定的行为，", "及时", "予以纠正并进行教育"⟩
theorem rule_cd73cbb174f5_60 (e : Evidence) :
    review check_cd73cbb174f5_60 e = .complete ↔ fulfilled check_cd73cbb174f5_60 e :=
  complete_iff check_cd73cbb174f5_60 e
example : tests check_cd73cbb174f5_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十六条（节选）　县级以上人民政府公安机关、监察机关应当向社会公布举报电话、通讯地址和电子邮件地址，
社会公开
-/
def check_cd73cbb174f5_66 : Rule := ⟨.publicNotice, "县级以上人民政府公安机关、监察机关", "向社会", "公布举报电话、通讯地址和电子邮件地址"⟩
theorem rule_cd73cbb174f5_66 (e : Evidence) :
    review check_cd73cbb174f5_66 e = .complete ↔ fulfilled check_cd73cbb174f5_66 e :=
  complete_iff check_cd73cbb174f5_66 e
example : tests check_cd73cbb174f5_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第八十九条（节选）　公安机关交通管理部门扣留机动车、非机动车，应当当场出具凭证，
当场办理
-/
def check_cd73cbb174f5_89 : Rule := ⟨.time, "公安机关交通管理部门扣留机动车、非机动车，", "当场", "出具凭证"⟩
theorem rule_cd73cbb174f5_89 (e : Evidence) :
    review check_cd73cbb174f5_89 e = .complete ↔ fulfilled check_cd73cbb174f5_89 e :=
  complete_iff check_cd73cbb174f5_89 e
example : tests check_cd73cbb174f5_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第八条（节选）　邮政企业应当按照国家和自治区的规定承担邮政普遍服务的义务。
依指定依据办理
-/
def check_0d2d1d5d9e34_8 : Rule := ⟨.basis, "邮政企业", "按照国家和自治区的规定", "承担邮政普遍服务的义务"⟩
theorem rule_0d2d1d5d9e34_8 (e : Evidence) :
    review check_0d2d1d5d9e34_8 e = .complete ↔ fulfilled check_0d2d1d5d9e34_8 e :=
  complete_iff check_0d2d1d5d9e34_8 e
example : tests check_0d2d1d5d9e34_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二十八条（节选）　邮政企业对给据邮件丢失、毁损、短少的，应当及时采取补救措施，
及时办理
-/
def check_0d2d1d5d9e34_28 : Rule := ⟨.time, "邮政企业对给据邮件丢失、毁损、短少的，", "及时", "采取补救措施"⟩
theorem rule_0d2d1d5d9e34_28 (e : Evidence) :
    review check_0d2d1d5d9e34_28 e = .complete ↔ fulfilled check_0d2d1d5d9e34_28 e :=
  complete_iff check_0d2d1d5d9e34_28 e
example : tests check_0d2d1d5d9e34_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十六条（节选）　雷电防护装置应当每年检测一次，
逐年办理
-/
def check_67c3ed3cee5e_16 : Rule := ⟨.period, "雷电防护装置", "每年", "检测一次"⟩
theorem rule_67c3ed3cee5e_16 (e : Evidence) :
    review check_67c3ed3cee5e_16 e = .complete ↔ fulfilled check_67c3ed3cee5e_16 e :=
  complete_iff check_67c3ed3cee5e_16 e
example : tests check_67c3ed3cee5e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二十二条（节选）　遭受、发现雷电灾害的单位和个人，应当及时向当地人民政府或者气象主管机构报告，
及时办理
-/
def check_67c3ed3cee5e_22 : Rule := ⟨.time, "遭受、发现雷电灾害的单位和个人，", "及时", "向当地人民政府或者气象主管机构报告"⟩
theorem rule_67c3ed3cee5e_22 (e : Evidence) :
    review check_67c3ed3cee5e_22 e = .complete ↔ fulfilled check_67c3ed3cee5e_22 e :=
  complete_iff check_67c3ed3cee5e_22 e
example : tests check_67c3ed3cee5e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二十三条（节选）　雷电灾害发生地的人民政府和气象主管机构接到雷电灾害报告后，应当立即采取措施，
立即办理
-/
def check_67c3ed3cee5e_23 : Rule := ⟨.time, "雷电灾害发生地的人民政府和气象主管机构接到雷电灾害报告后，", "立即", "采取措施"⟩
theorem rule_67c3ed3cee5e_23 (e : Evidence) :
    review check_67c3ed3cee5e_23 e = .complete ↔ fulfilled check_67c3ed3cee5e_23 e :=
  complete_iff check_67c3ed3cee5e_23 e
example : tests check_67c3ed3cee5e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第八条（节选）　县级以上人民代表大会及其常务委员会开展预算审查监督工作中的重要事项和重要问题，应当及时向本级党委请示报告。
及时办理
-/
def check_fff913ea8e78_8 : Rule := ⟨.time, "县级以上人民代表大会及其常务委员会开展预算审查监督工作中的重要事项和重要问题，", "及时", "向本级党委请示报告"⟩
theorem rule_fff913ea8e78_8 (e : Evidence) :
    review check_fff913ea8e78_8 e = .complete ↔ fulfilled check_fff913ea8e78_8 e :=
  complete_iff check_fff913ea8e78_8 e
example : tests check_fff913ea8e78_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十六条（节选）　本级人民政府有关部门应当及时反馈研究处理结果。
及时办理
-/
def check_fff913ea8e78_26 : Rule := ⟨.time, "本级人民政府有关部门", "及时", "反馈研究处理结果"⟩
theorem rule_fff913ea8e78_26 (e : Evidence) :
    review check_fff913ea8e78_26 e = .complete ↔ fulfilled check_fff913ea8e78_26 e :=
  complete_iff check_fff913ea8e78_26 e
example : tests check_fff913ea8e78_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
