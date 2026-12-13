import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十一条（节选）　违反本办法第三十五条规定，未经验线即进行基础工程或者隐蔽工程施工的，由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设，并按每幢处1000元以上5000元以下罚款；经验线后符合建设工程规划许可证规定的，方可复工。
责令事项及前提核对
-/
def check_eb01f3285929_61 : Rule :=
  ⟨"违反本办法第三十五条规定，未经验线即进行基础工程或者隐蔽工程施工的", "由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设，并按每幢处1000元以上5000元以下罚款", .rectify⟩
theorem rule_eb01f3285929_61 (e : Evidence) :
    inspectCase check_eb01f3285929_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_61.situation = .yes ∧ e.responseScope check_eb01f3285929_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_61.branch e = .yes ∧
    e.record check_eb01f3285929_61.branch check_eb01f3285929_61.response = .yes :=
  documented_iff check_eb01f3285929_61 e
example : tests check_eb01f3285929_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十六条（节选）　违反本办法规定，应当给予处罚的其他行为，依照有关法律、法规的规定执行。
处罚条件及认定核对
-/
def check_eb01f3285929_66 : Rule :=
  ⟨"违反本办法规定", "应当给予处罚的其他行为，依照有关法律、法规的规定执行", .impose⟩
theorem rule_eb01f3285929_66 (e : Evidence) :
    inspectCase check_eb01f3285929_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_66.situation = .yes ∧ e.responseScope check_eb01f3285929_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_66.branch e = .yes ∧
    e.record check_eb01f3285929_66.branch check_eb01f3285929_66.response = .yes :=
  documented_iff check_eb01f3285929_66 e
example : tests check_eb01f3285929_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第三十条（节选）　违反本办法规定，侵占、挪用居民委员会财产的，由当地人民政府责令限期改正；并视情节轻重，由其上级主管部门或者监察机关对直接责任人和单位主要负责人给予处分。
责令事项及前提核对
-/
def check_f322ead241b9_30 : Rule :=
  ⟨"违反本办法规定，侵占、挪用居民委员会财产的", "由当地人民政府责令限期改正", .rectify⟩
theorem rule_f322ead241b9_30 (e : Evidence) :
    inspectCase check_f322ead241b9_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f322ead241b9_30.situation = .yes ∧ e.responseScope check_f322ead241b9_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f322ead241b9_30.branch e = .yes ∧
    e.record check_f322ead241b9_30.branch check_f322ead241b9_30.response = .yes :=
  documented_iff check_f322ead241b9_30 e
example : tests check_f322ead241b9_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十八条（节选）　县级以上人民政府和有关部门发现下级人民政府和有关部门作出的决定或者行为，乡镇人民政府发现村民自治章程、村规民约以及村民会议或者村民代表讨论决定涉及村民利益的事项违反保护妇女权益法律、法规的，应当责令其改正。
责令事项及前提核对
-/
def check_33663d30cb0a_38 : Rule :=
  ⟨"县级以上人民政府和有关部门发现下级人民政府和有关部门作出的决定或者行为，乡镇人民政府发现村民自治章程、村规民约以及村民会议或者村民代表讨论决定涉及村民利益的事项违反保护妇女权益法律、法规的", "应当责令其改正", .rectify⟩
theorem rule_33663d30cb0a_38 (e : Evidence) :
    inspectCase check_33663d30cb0a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33663d30cb0a_38.situation = .yes ∧ e.responseScope check_33663d30cb0a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33663d30cb0a_38.branch e = .yes ∧
    e.record check_33663d30cb0a_38.branch check_33663d30cb0a_38.response = .yes :=
  documented_iff check_33663d30cb0a_38 e
example : tests check_33663d30cb0a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十一条（节选）　违反本办法规定，国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_33663d30cb0a_41 : Rule :=
  ⟨"违反本办法规定，国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", "由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_33663d30cb0a_41 (e : Evidence) :
    inspectCase check_33663d30cb0a_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33663d30cb0a_41.situation = .yes ∧ e.responseScope check_33663d30cb0a_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33663d30cb0a_41.branch e = .yes ∧
    e.record check_33663d30cb0a_41.branch check_33663d30cb0a_41.response = .yes :=
  documented_iff check_33663d30cb0a_41 e
example : tests check_33663d30cb0a_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十条（节选）　招标人在规定时间内拒不公示中标候选人的，由有关行政监督部门责令其公示。
责令事项及前提核对
-/
def check_a840c81e489b_30 : Rule :=
  ⟨"招标人在规定时间内拒不公示中标候选人的", "由有关行政监督部门责令其公示", .rectify⟩
theorem rule_a840c81e489b_30 (e : Evidence) :
    inspectCase check_a840c81e489b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a840c81e489b_30.situation = .yes ∧ e.responseScope check_a840c81e489b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a840c81e489b_30.branch e = .yes ∧
    e.record check_a840c81e489b_30.branch check_a840c81e489b_30.response = .yes :=
  documented_iff check_a840c81e489b_30 e
example : tests check_a840c81e489b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十八条（节选）　违反本办法第三十五条第二款规定，列入招标投标集中交易目录的项目，在招标投标集中交易平台之外进行交易的，由县级以上人民政府责令限期改正；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_a840c81e489b_38 : Rule :=
  ⟨"违反本办法第三十五条第二款规定，列入招标投标集中交易目录的项目，在招标投标集中交易平台之外进行交易的", "由县级以上人民政府责令限期改正", .rectify⟩
theorem rule_a840c81e489b_38 (e : Evidence) :
    inspectCase check_a840c81e489b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a840c81e489b_38.situation = .yes ∧ e.responseScope check_a840c81e489b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a840c81e489b_38.branch e = .yes ∧
    e.record check_a840c81e489b_38.branch check_a840c81e489b_38.response = .yes :=
  documented_iff check_a840c81e489b_38 e
example : tests check_a840c81e489b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十二条（节选）　违反本办法规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8874921c0d76_52 : Rule :=
  ⟨"违反本办法规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8874921c0d76_52 (e : Evidence) :
    inspectCase check_8874921c0d76_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8874921c0d76_52.situation = .yes ∧ e.responseScope check_8874921c0d76_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8874921c0d76_52.branch e = .yes ∧
    e.record check_8874921c0d76_52.branch check_8874921c0d76_52.response = .yes :=
  documented_iff check_8874921c0d76_52 e
example : tests check_8874921c0d76_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十六条（节选）　未成年人保护委员会及其日常办事机构工作人员不依法履行保护未成年人合法权益的职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_8874921c0d76_56 : Rule :=
  ⟨"未成年人保护委员会及其日常办事机构工作人员不依法履行保护未成年人合法权益的职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的", "由其所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_8874921c0d76_56 (e : Evidence) :
    inspectCase check_8874921c0d76_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8874921c0d76_56.situation = .yes ∧ e.responseScope check_8874921c0d76_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8874921c0d76_56.branch e = .yes ∧
    e.record check_8874921c0d76_56.branch check_8874921c0d76_56.response = .yes :=
  documented_iff check_8874921c0d76_56 e
example : tests check_8874921c0d76_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第四十条（节选）　违反本办法规定砍伐天然林木烧炭的，按照《中华人民共和国森林法》第三十九条的规定处罚。
处理依据转引核对
-/
def check_62b6d113b4d1_40 : Rule :=
  ⟨"违反本办法规定砍伐天然林木烧炭的", "按照《中华人民共和国森林法》第三十九条的规定处罚", .refer⟩
theorem rule_62b6d113b4d1_40 (e : Evidence) :
    inspectCase check_62b6d113b4d1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62b6d113b4d1_40.situation = .yes ∧ e.responseScope check_62b6d113b4d1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62b6d113b4d1_40.branch e = .yes ∧
    e.record check_62b6d113b4d1_40.branch check_62b6d113b4d1_40.response = .yes :=
  documented_iff check_62b6d113b4d1_40 e
example : tests check_62b6d113b4d1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十七条（节选）　违反本办法第十二条第二款规定，普通小学、初级中等学校拒绝接收具有接受普通教育能力的残疾适龄儿童、少年入学的，由县级以上人民政府教育行政部门责令限期改正；情节严重的，给予通报批评，并对直接负责的主管人员和其他直接责任人员给予行政处分。
责令事项及前提核对
-/
def check_aabcd80cb4c1_37 : Rule :=
  ⟨"违反本办法第十二条第二款规定，普通小学、初级中等学校拒绝接收具有接受普通教育能力的残疾适龄儿童、少年入学的", "由县级以上人民政府教育行政部门责令限期改正", .rectify⟩
theorem rule_aabcd80cb4c1_37 (e : Evidence) :
    inspectCase check_aabcd80cb4c1_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aabcd80cb4c1_37.situation = .yes ∧ e.responseScope check_aabcd80cb4c1_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aabcd80cb4c1_37.branch e = .yes ∧
    e.record check_aabcd80cb4c1_37.branch check_aabcd80cb4c1_37.response = .yes :=
  documented_iff check_aabcd80cb4c1_37 e
example : tests check_aabcd80cb4c1_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十八条（节选）　违反本办法第二十条第一款规定，用人单位未按照规定缴纳残疾人就业保障金的，依照国务院和自治区人民政府的有关规定予以处理。
处理依据转引核对
-/
def check_aabcd80cb4c1_38 : Rule :=
  ⟨"违反本办法第二十条第一款规定，用人单位未按照规定缴纳残疾人就业保障金的", "依照国务院和自治区人民政府的有关规定予以处理", .refer⟩
theorem rule_aabcd80cb4c1_38 (e : Evidence) :
    inspectCase check_aabcd80cb4c1_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aabcd80cb4c1_38.situation = .yes ∧ e.responseScope check_aabcd80cb4c1_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aabcd80cb4c1_38.branch e = .yes ∧
    e.record check_aabcd80cb4c1_38.branch check_aabcd80cb4c1_38.response = .yes :=
  documented_iff check_aabcd80cb4c1_38 e
example : tests check_aabcd80cb4c1_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十七条（节选）　违反本办法规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_02fabbaf05f7_17 : Rule :=
  ⟨"违反本办法规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_02fabbaf05f7_17 (e : Evidence) :
    inspectCase check_02fabbaf05f7_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02fabbaf05f7_17.situation = .yes ∧ e.responseScope check_02fabbaf05f7_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02fabbaf05f7_17.branch e = .yes ∧
    e.record check_02fabbaf05f7_17.branch check_02fabbaf05f7_17.response = .yes :=
  documented_iff check_02fabbaf05f7_17 e
example : tests check_02fabbaf05f7_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十四条（节选）　在鱼、虾、蟹洄游通道建闸筑坝或者进行其他水下工程作业，对渔业资源有严重影响，建设单位未按要求建造过鱼设施或者增殖站，或者未按要求采取其他补救措施的，责令改正，处三万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_c58b2087891c_44 : Rule :=
  ⟨"在鱼、虾、蟹洄游通道建闸筑坝或者进行其他水下工程作业，对渔业资源有严重影响，建设单位未按要求建造过鱼设施或者增殖站，或者未按要求采取其他补救措施的", "责令改正，处三万元以上十万元以下罚款", .rectify⟩
theorem rule_c58b2087891c_44 (e : Evidence) :
    inspectCase check_c58b2087891c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c58b2087891c_44.situation = .yes ∧ e.responseScope check_c58b2087891c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c58b2087891c_44.branch e = .yes ∧
    e.record check_c58b2087891c_44.branch check_c58b2087891c_44.response = .yes :=
  documented_iff check_c58b2087891c_44 e
example : tests check_c58b2087891c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十六条（节选）　违反本办法规定，《中华人民共和国老年人权益保障法》及其他有关法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d3d3cafba063_56 : Rule :=
  ⟨"违反本办法规定，《中华人民共和国老年人权益保障法》及其他有关法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d3d3cafba063_56 (e : Evidence) :
    inspectCase check_d3d3cafba063_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3d3cafba063_56.situation = .yes ∧ e.responseScope check_d3d3cafba063_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3d3cafba063_56.branch e = .yes ∧
    e.record check_d3d3cafba063_56.branch check_d3d3cafba063_56.response = .yes :=
  documented_iff check_d3d3cafba063_56 e
example : tests check_d3d3cafba063_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十九条（节选）　违反本办法第四十九条第二款规定，擅自改变政府投资建设的各类老年人活动场所用途的，由上级主管部门或者所在地人民政府责令改正。
责令事项及前提核对
-/
def check_d3d3cafba063_59 : Rule :=
  ⟨"违反本办法第四十九条第二款规定，擅自改变政府投资建设的各类老年人活动场所用途的", "由上级主管部门或者所在地人民政府责令改正", .rectify⟩
theorem rule_d3d3cafba063_59 (e : Evidence) :
    inspectCase check_d3d3cafba063_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3d3cafba063_59.situation = .yes ∧ e.responseScope check_d3d3cafba063_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3d3cafba063_59.branch e = .yes ∧
    e.record check_d3d3cafba063_59.branch check_d3d3cafba063_59.response = .yes :=
  documented_iff check_d3d3cafba063_59 e
example : tests check_d3d3cafba063_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第六十条（节选）　违反本办法第五十三条第二款规定，单位因老年人参加其他社会活动获得报酬，而扣减其养老金或者福利待遇的，由其上级主管部门责令改正。
责令事项及前提核对
-/
def check_d3d3cafba063_60 : Rule :=
  ⟨"违反本办法第五十三条第二款规定，单位因老年人参加其他社会活动获得报酬，而扣减其养老金或者福利待遇的", "由其上级主管部门责令改正", .rectify⟩
theorem rule_d3d3cafba063_60 (e : Evidence) :
    inspectCase check_d3d3cafba063_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3d3cafba063_60.situation = .yes ∧ e.responseScope check_d3d3cafba063_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3d3cafba063_60.branch e = .yes ∧
    e.record check_d3d3cafba063_60.branch check_d3d3cafba063_60.response = .yes :=
  documented_iff check_d3d3cafba063_60 e
example : tests check_d3d3cafba063_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十六条（节选）　违反本办法第十二条规定以及其他有关规定的行为，《中华人民共和国节约能源法》以及有关法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_42a2ead5104d_36 : Rule :=
  ⟨"违反本办法第十二条规定以及其他有关规定的行为，《中华人民共和国节约能源法》以及有关法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_42a2ead5104d_36 (e : Evidence) :
    inspectCase check_42a2ead5104d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42a2ead5104d_36.situation = .yes ∧ e.responseScope check_42a2ead5104d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42a2ead5104d_36.branch e = .yes ∧
    e.record check_42a2ead5104d_36.branch check_42a2ead5104d_36.response = .yes :=
  documented_iff check_42a2ead5104d_36 e
example : tests check_42a2ead5104d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十七条（节选）　在巴马盘阳河流域生态环境保护范围内因开发建设造成生态环境破坏和地质灾害的，建设单位应当依法承担治理和赔偿责任。
赔偿和致损归属核对
-/
def check_43f787d9297f_47 : Rule :=
  ⟨"在巴马盘阳河流域生态环境保护范围内因开发建设造成生态环境破坏和地质灾害的", "建设单位应当依法承担治理和赔偿责任", .compensate⟩
theorem rule_43f787d9297f_47 (e : Evidence) :
    inspectCase check_43f787d9297f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_47.situation = .yes ∧ e.responseScope check_43f787d9297f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_47.branch e = .yes ∧
    e.record check_43f787d9297f_47.branch check_43f787d9297f_47.response = .yes :=
  documented_iff check_43f787d9297f_47 e
example : tests check_43f787d9297f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_43f787d9297f_62 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_43f787d9297f_62 (e : Evidence) :
    inspectCase check_43f787d9297f_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_62.situation = .yes ∧ e.responseScope check_43f787d9297f_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_62.branch e = .yes ∧
    e.record check_43f787d9297f_62.branch check_43f787d9297f_62.response = .yes :=
  documented_iff check_43f787d9297f_62 e
example : tests check_43f787d9297f_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十三条（节选）　违反本条例第二十七条第二款规定，向巴马盘阳河源头、干流、主要支流和水库等水体倾倒农业农村生活废弃物以及其他污染水体的废弃物的，由县级人民政府环境保护行政主管部门依法责令停止违法行为，限期采取治理措施；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；对单位可以处二万元以上二十万元以下罚款；对个人可以处二百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_63 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，向巴马盘阳河源头、干流、主要支流和水库等水体倾倒农业农村生活废弃物以及其他污染水体的废弃物的", "由县级人民政府环境保护行政主管部门依法责令停止违法行为，限期采取治理措施", .rectify⟩
theorem rule_43f787d9297f_63 (e : Evidence) :
    inspectCase check_43f787d9297f_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_63.situation = .yes ∧ e.responseScope check_43f787d9297f_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_63.branch e = .yes ∧
    e.record check_43f787d9297f_63.branch check_43f787d9297f_63.response = .yes :=
  documented_iff check_43f787d9297f_63 e
example : tests check_43f787d9297f_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十四条（节选）　违反第二十八条第二款规定，将餐厨废弃物直接排入河流的，由县级人民政府环境保护行政主管部门责令停止违法行为，限期采取治理措施；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；对单位可以处二万元以上二十万元以下罚款，对个人可以处二百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_64 : Rule :=
  ⟨"违反第二十八条第二款规定，将餐厨废弃物直接排入河流的", "由县级人民政府环境保护行政主管部门责令停止违法行为，限期采取治理措施", .rectify⟩
theorem rule_43f787d9297f_64 (e : Evidence) :
    inspectCase check_43f787d9297f_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_64.situation = .yes ∧ e.responseScope check_43f787d9297f_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_64.branch e = .yes ∧
    e.record check_43f787d9297f_64.branch check_43f787d9297f_64.response = .yes :=
  documented_iff check_43f787d9297f_64 e
example : tests check_43f787d9297f_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十五条（节选）　违反本条例第二十九条规定，在巴马盘阳河流域生产、销售或者在经营中使用一次性发泡餐盒、不可降解塑料袋等物品的，由县级人民政府产品质量监督部门或者工商行政管理部门按照管理权限，责令停止违法行为，没收物品和违法所得，并处二千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_65 : Rule :=
  ⟨"违反本条例第二十九条规定，在巴马盘阳河流域生产、销售或者在经营中使用一次性发泡餐盒、不可降解塑料袋等物品的", "由县级人民政府产品质量监督部门或者工商行政管理部门按照管理权限，责令停止违法行为，没收物品和违法所得，并处二千元以上一万元以下罚款", .rectify⟩
theorem rule_43f787d9297f_65 (e : Evidence) :
    inspectCase check_43f787d9297f_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_65.situation = .yes ∧ e.responseScope check_43f787d9297f_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_65.branch e = .yes ∧
    e.record check_43f787d9297f_65.branch check_43f787d9297f_65.response = .yes :=
  documented_iff check_43f787d9297f_65 e
example : tests check_43f787d9297f_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十七条（节选）　违反本条例第四十二条规定，在本条例第三十七条规定的植被保护的重点区域内放养山羊的，由县级人民政府林业行政主管部门责令停止违法行为，可以处二百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_67 : Rule :=
  ⟨"违反本条例第四十二条规定，在本条例第三十七条规定的植被保护的重点区域内放养山羊的", "由县级人民政府林业行政主管部门责令停止违法行为，可以处二百元以上一千元以下罚款", .rectify⟩
theorem rule_43f787d9297f_67 (e : Evidence) :
    inspectCase check_43f787d9297f_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_67.situation = .yes ∧ e.responseScope check_43f787d9297f_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_67.branch e = .yes ∧
    e.record check_43f787d9297f_67.branch check_43f787d9297f_67.response = .yes :=
  documented_iff check_43f787d9297f_67 e
example : tests check_43f787d9297f_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十八条（节选）　违反本条例第四十八条第一款规定，在重点保护区域内从事开山、开矿等破坏地形、地貌、植被和景观活动的，由县级人民政府国土资源行政主管部门或者林业行政主管部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，可以并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_68 : Rule :=
  ⟨"违反本条例第四十八条第一款规定，在重点保护区域内从事开山、开矿等破坏地形、地貌、植被和景观活动的", "由县级人民政府国土资源行政主管部门或者林业行政主管部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，可以并处五万元以上五十万元以下罚款", .rectify⟩
theorem rule_43f787d9297f_68 (e : Evidence) :
    inspectCase check_43f787d9297f_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_68.situation = .yes ∧ e.responseScope check_43f787d9297f_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_68.branch e = .yes ∧
    e.record check_43f787d9297f_68.branch check_43f787d9297f_68.response = .yes :=
  documented_iff check_43f787d9297f_68 e
example : tests check_43f787d9297f_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十九条（节选）　违反本条例第五十一条第一项规定，在重点保护区域内烧山开垦、烧炭的，由县级人民政府林业行政主管部门、水行政主管部门或者国土资源行政主管部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，可以并处三百元以上一万元以下罚款。
责令事项及前提核对
-/
def check_43f787d9297f_69 : Rule :=
  ⟨"违反本条例第五十一条第一项规定，在重点保护区域内烧山开垦、烧炭的", "由县级人民政府林业行政主管部门、水行政主管部门或者国土资源行政主管部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，可以并处三百元以上一万元以下罚款", .rectify⟩
theorem rule_43f787d9297f_69 (e : Evidence) :
    inspectCase check_43f787d9297f_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_69.situation = .yes ∧ e.responseScope check_43f787d9297f_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_69.branch e = .yes ∧
    e.record check_43f787d9297f_69.branch check_43f787d9297f_69.response = .yes :=
  documented_iff check_43f787d9297f_69 e
example : tests check_43f787d9297f_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十条（节选）　因施工不当造成广播电视设施损坏的，应当依法承担修复、赔偿损失等民事责任。
赔偿和致损归属核对
-/
def check_8980488282e3_20 : Rule :=
  ⟨"因施工不当造成广播电视设施损坏的", "应当依法承担修复、赔偿损失等民事责任", .compensate⟩
theorem rule_8980488282e3_20 (e : Evidence) :
    inspectCase check_8980488282e3_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_20.situation = .yes ∧ e.responseScope check_8980488282e3_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_20.branch e = .yes ∧
    e.record check_8980488282e3_20.branch check_8980488282e3_20.response = .yes :=
  documented_iff check_8980488282e3_20 e
example : tests check_8980488282e3_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十六条（节选）　违反本条例第九条规定，广播电台、电视台播放有偿新闻、虚假新闻的，由县级以上人民政府广播电视行政主管部门责令停止违法活动，消除不良影响，没收违法所得，并处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_8980488282e3_26 : Rule :=
  ⟨"违反本条例第九条规定，广播电台、电视台播放有偿新闻、虚假新闻的", "由县级以上人民政府广播电视行政主管部门责令停止违法活动，消除不良影响，没收违法所得，并处五千元以上二万元以下罚款", .rectify⟩
theorem rule_8980488282e3_26 (e : Evidence) :
    inspectCase check_8980488282e3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_26.situation = .yes ∧ e.responseScope check_8980488282e3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_26.branch e = .yes ∧
    e.record check_8980488282e3_26.branch check_8980488282e3_26.response = .yes :=
  documented_iff check_8980488282e3_26 e
example : tests check_8980488282e3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十七条（节选）　违反本条例第十一条第二款规定，广播电台、电视台干扰、阻碍广播电视行政主管部门的监测活动或者使用未获得有效入网认定证书的广播电视设备器材的，由县级以上人民政府广播电视行政主管部门责令停止违法活动，并处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_8980488282e3_27 : Rule :=
  ⟨"违反本条例第十一条第二款规定，广播电台、电视台干扰、阻碍广播电视行政主管部门的监测活动或者使用未获得有效入网认定证书的广播电视设备器材的", "由县级以上人民政府广播电视行政主管部门责令停止违法活动，并处五千元以上二万元以下罚款", .rectify⟩
theorem rule_8980488282e3_27 (e : Evidence) :
    inspectCase check_8980488282e3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_27.situation = .yes ∧ e.responseScope check_8980488282e3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_27.branch e = .yes ∧
    e.record check_8980488282e3_27.branch check_8980488282e3_27.response = .yes :=
  documented_iff check_8980488282e3_27 e
example : tests check_8980488282e3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十条（节选）　违反本条例第十四条、第十五条、第十六条规定，运营单位或者个人不按时备案或者不履行相关管理责任的，由县级以上人民政府广播电视行政主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_8980488282e3_30 : Rule :=
  ⟨"违反本条例第十四条、第十五条、第十六条规定，运营单位或者个人不按时备案或者不履行相关管理责任的", "由县级以上人民政府广播电视行政主管部门责令改正", .rectify⟩
theorem rule_8980488282e3_30 (e : Evidence) :
    inspectCase check_8980488282e3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_30.situation = .yes ∧ e.responseScope check_8980488282e3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_30.branch e = .yes ∧
    e.record check_8980488282e3_30.branch check_8980488282e3_30.response = .yes :=
  documented_iff check_8980488282e3_30 e
example : tests check_8980488282e3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十三条（节选）　广播电视行政主管部门及其工作人员在广播电视管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8980488282e3_33 : Rule :=
  ⟨"广播电视行政主管部门及其工作人员在广播电视管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", .discipline⟩
theorem rule_8980488282e3_33 (e : Evidence) :
    inspectCase check_8980488282e3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_33.situation = .yes ∧ e.responseScope check_8980488282e3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_33.branch e = .yes ∧
    e.record check_8980488282e3_33.branch check_8980488282e3_33.response = .yes :=
  documented_iff check_8980488282e3_33 e
example : tests check_8980488282e3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8980488282e3_34 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8980488282e3_34 (e : Evidence) :
    inspectCase check_8980488282e3_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8980488282e3_34.situation = .yes ∧ e.responseScope check_8980488282e3_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8980488282e3_34.branch e = .yes ∧
    e.record check_8980488282e3_34.branch check_8980488282e3_34.response = .yes :=
  documented_iff check_8980488282e3_34 e
example : tests check_8980488282e3_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十二条（节选）　对违反本条例第十七条、第十八条以及有关建设工程质量管理规定的违法行为，按照《广西壮族自治区建设工程质量管理条例》的规定处罚。
处理依据转引核对
-/
def check_6dcfe50c32d3_32 : Rule :=
  ⟨"对违反本条例第十七条、第十八条以及有关建设工程质量管理规定的违法行为", "按照《广西壮族自治区建设工程质量管理条例》的规定处罚", .refer⟩
theorem rule_6dcfe50c32d3_32 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_32.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_32.branch e = .yes ∧
    e.record check_6dcfe50c32d3_32.branch check_6dcfe50c32d3_32.response = .yes :=
  documented_iff check_6dcfe50c32d3_32 e
example : tests check_6dcfe50c32d3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十三条（节选）　对违反本条例有关招标投标管理规定的违法行为，按照国家和自治区有关建设工程招标投标管理的法律、法规的规定处罚。
处理依据转引核对
-/
def check_6dcfe50c32d3_33 : Rule :=
  ⟨"对违反本条例有关招标投标管理规定的违法行为", "按照国家和自治区有关建设工程招标投标管理的法律、法规的规定处罚", .refer⟩
theorem rule_6dcfe50c32d3_33 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_33.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_33.branch e = .yes ∧
    e.record check_6dcfe50c32d3_33.branch check_6dcfe50c32d3_33.response = .yes :=
  documented_iff check_6dcfe50c32d3_33 e
example : tests check_6dcfe50c32d3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十五条（节选）　违反本条例第十六条、第二十一条规定的，由县级以上建设行政主管部门没收其违法所得，可并处违法所得５倍以下罚款；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_6dcfe50c32d3_35 : Rule :=
  ⟨"违反本条例第十六条、第二十一条规定的", "由县级以上建设行政主管部门没收其违法所得，可并处违法所得５倍以下罚款", .impose⟩
theorem rule_6dcfe50c32d3_35 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_35.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_35.branch e = .yes ∧
    e.record check_6dcfe50c32d3_35.branch check_6dcfe50c32d3_35.response = .yes :=
  documented_iff check_6dcfe50c32d3_35 e
example : tests check_6dcfe50c32d3_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十六条（节选）　违反本条例规定，未按规定办理报建、安全监督手续的，由县级以上建设行政主管部门责令停止施工、限期补办手续，可并处5000元以上50000元以下的罚款。
责令事项及前提核对
-/
def check_6dcfe50c32d3_36 : Rule :=
  ⟨"违反本条例规定，未按规定办理报建、安全监督手续的", "由县级以上建设行政主管部门责令停止施工、限期补办手续，可并处5000元以上50000元以下的罚款", .rectify⟩
theorem rule_6dcfe50c32d3_36 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_36.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_36.branch e = .yes ∧
    e.record check_6dcfe50c32d3_36.branch check_6dcfe50c32d3_36.response = .yes :=
  documented_iff check_6dcfe50c32d3_36 e
example : tests check_6dcfe50c32d3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十八条（节选）　对违反本条例有关中介服务管理规定的违法行为，按照国家有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_6dcfe50c32d3_38 : Rule :=
  ⟨"对违反本条例有关中介服务管理规定的违法行为", "按照国家有关法律、法规的规定处罚", .refer⟩
theorem rule_6dcfe50c32d3_38 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_38.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_38.branch e = .yes ∧
    e.record check_6dcfe50c32d3_38.branch check_6dcfe50c32d3_38.response = .yes :=
  documented_iff check_6dcfe50c32d3_38 e
example : tests check_6dcfe50c32d3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十九条（节选）　建设及工业、交通、水利等有关行政主管部门的工作人员玩忽职守，滥用职权的，由其所在单位或者有关主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6dcfe50c32d3_39 : Rule :=
  ⟨"建设及工业、交通、水利等有关行政主管部门的工作人员玩忽职守，滥用职权的", "由其所在单位或者有关主管机关给予行政处分", .discipline⟩
theorem rule_6dcfe50c32d3_39 (e : Evidence) :
    inspectCase check_6dcfe50c32d3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dcfe50c32d3_39.situation = .yes ∧ e.responseScope check_6dcfe50c32d3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dcfe50c32d3_39.branch e = .yes ∧
    e.record check_6dcfe50c32d3_39.branch check_6dcfe50c32d3_39.response = .yes :=
  documented_iff check_6dcfe50c32d3_39 e
example : tests check_6dcfe50c32d3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十九条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定；法律、法规没有规定的，依照本条例的规定处理。
处理依据转引核对
-/
def check_992dd5d68951_29 : Rule :=
  ⟨"违反本条例的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_992dd5d68951_29 (e : Evidence) :
    inspectCase check_992dd5d68951_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_992dd5d68951_29.situation = .yes ∧ e.responseScope check_992dd5d68951_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_992dd5d68951_29.branch e = .yes ∧
    e.record check_992dd5d68951_29.branch check_992dd5d68951_29.response = .yes :=
  documented_iff check_992dd5d68951_29 e
example : tests check_992dd5d68951_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十条（节选）　违反本条例第十五条第三款规定以科技咨询、技术服务名义承包工程勘察设计业务的，责令停止违法行为，没收违法所得，并处以一万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_992dd5d68951_30 : Rule :=
  ⟨"违反本条例第十五条第三款规定以科技咨询、技术服务名义承包工程勘察设计业务的", "责令停止违法行为，没收违法所得，并处以一万元以上五万元以下的罚款", .rectify⟩
theorem rule_992dd5d68951_30 (e : Evidence) :
    inspectCase check_992dd5d68951_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_992dd5d68951_30.situation = .yes ∧ e.responseScope check_992dd5d68951_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_992dd5d68951_30.branch e = .yes ∧
    e.record check_992dd5d68951_30.branch check_992dd5d68951_30.response = .yes :=
  documented_iff check_992dd5d68951_30 e
example : tests check_992dd5d68951_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十一条（节选）　违反本条例第十九条规定的，对建设单位或者工程勘察设计单位直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_992dd5d68951_31 : Rule :=
  ⟨"违反本条例第十九条规定的", "对建设单位或者工程勘察设计单位直接负责的主管人员和其他直接责任人员，依法给予行政处分", .discipline⟩
theorem rule_992dd5d68951_31 (e : Evidence) :
    inspectCase check_992dd5d68951_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_992dd5d68951_31.situation = .yes ∧ e.responseScope check_992dd5d68951_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_992dd5d68951_31.branch e = .yes ∧
    e.record check_992dd5d68951_31.branch check_992dd5d68951_31.response = .yes :=
  documented_iff check_992dd5d68951_31 e
example : tests check_992dd5d68951_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十四条（节选）　给建设单位造成经济损失的，应当减收、免收勘察设计费，并承担相应赔偿。
赔偿和致损归属核对
-/
def check_992dd5d68951_34 : Rule :=
  ⟨"给建设单位造成经济损失的", "应当减收、免收勘察设计费，并承担相应赔偿", .compensate⟩
theorem rule_992dd5d68951_34 (e : Evidence) :
    inspectCase check_992dd5d68951_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_992dd5d68951_34.situation = .yes ∧ e.responseScope check_992dd5d68951_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_992dd5d68951_34.branch e = .yes ∧
    e.record check_992dd5d68951_34.branch check_992dd5d68951_34.response = .yes :=
  documented_iff check_992dd5d68951_34 e
example : tests check_992dd5d68951_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门，以及相关工作人员对开发区管理机构上报的事项未依法及时办理，或者干扰开发区管理机构正常行使管理职权的，由其上级机关、主管部门或者监察机关责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_be749c895b3d_54 : Rule :=
  ⟨"县级以上人民政府及其有关部门，以及相关工作人员对开发区管理机构上报的事项未依法及时办理，或者干扰开发区管理机构正常行使管理职权的", "由其上级机关、主管部门或者监察机关责令改正、通报批评", .rectify⟩
theorem rule_be749c895b3d_54 (e : Evidence) :
    inspectCase check_be749c895b3d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be749c895b3d_54.situation = .yes ∧ e.responseScope check_be749c895b3d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be749c895b3d_54.branch e = .yes ∧
    e.record check_be749c895b3d_54.branch check_be749c895b3d_54.response = .yes :=
  documented_iff check_be749c895b3d_54 e
example : tests check_be749c895b3d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十五条（节选）　开发区管理机构工作人员在开发区管理和服务工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_be749c895b3d_55 : Rule :=
  ⟨"开发区管理机构工作人员在开发区管理和服务工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_be749c895b3d_55 (e : Evidence) :
    inspectCase check_be749c895b3d_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be749c895b3d_55.situation = .yes ∧ e.responseScope check_be749c895b3d_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be749c895b3d_55.branch e = .yes ∧
    e.record check_be749c895b3d_55.branch check_be749c895b3d_55.response = .yes :=
  documented_iff check_be749c895b3d_55 e
example : tests check_be749c895b3d_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_e77a4d17dba5_25 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_e77a4d17dba5_25 (e : Evidence) :
    inspectCase check_e77a4d17dba5_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e77a4d17dba5_25.situation = .yes ∧ e.responseScope check_e77a4d17dba5_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e77a4d17dba5_25.branch e = .yes ∧
    e.record check_e77a4d17dba5_25.branch check_e77a4d17dba5_25.response = .yes :=
  documented_iff check_e77a4d17dba5_25 e
example : tests check_e77a4d17dba5_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_36cb7aec25a5_46 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_36cb7aec25a5_46 (e : Evidence) :
    inspectCase check_36cb7aec25a5_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36cb7aec25a5_46.situation = .yes ∧ e.responseScope check_36cb7aec25a5_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36cb7aec25a5_46.branch e = .yes ∧
    e.record check_36cb7aec25a5_46.branch check_36cb7aec25a5_46.response = .yes :=
  documented_iff check_36cb7aec25a5_46 e
example : tests check_36cb7aec25a5_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_cc06983fe49c_60 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_cc06983fe49c_60 (e : Evidence) :
    inspectCase check_cc06983fe49c_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc06983fe49c_60.situation = .yes ∧ e.responseScope check_cc06983fe49c_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc06983fe49c_60.branch e = .yes ∧
    e.record check_cc06983fe49c_60.branch check_cc06983fe49c_60.response = .yes :=
  documented_iff check_cc06983fe49c_60 e
example : tests check_cc06983fe49c_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十二条（节选）　违反本条例第五十二条第二款规定，损坏或者非法占用、处置扶贫开发项目设施、设备和资产的，由县级人民政府扶贫开发项目主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_cc06983fe49c_62 : Rule :=
  ⟨"违反本条例第五十二条第二款规定，损坏或者非法占用、处置扶贫开发项目设施、设备和资产的", "由县级人民政府扶贫开发项目主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_cc06983fe49c_62 (e : Evidence) :
    inspectCase check_cc06983fe49c_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc06983fe49c_62.situation = .yes ∧ e.responseScope check_cc06983fe49c_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc06983fe49c_62.branch e = .yes ∧
    e.record check_cc06983fe49c_62.branch check_cc06983fe49c_62.response = .yes :=
  documented_iff check_cc06983fe49c_62 e
example : tests check_cc06983fe49c_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十七条（节选）　违反本条例第十条第一款规定，未办理登记注册，从事技术中介活动的，由市场监督管理部门依法处罚。
处罚条件及认定核对
-/
def check_c787f8783220_37 : Rule :=
  ⟨"违反本条例第十条第一款规定，未办理登记注册，从事技术中介活动的", "由市场监督管理部门依法处罚", .impose⟩
theorem rule_c787f8783220_37 (e : Evidence) :
    inspectCase check_c787f8783220_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c787f8783220_37.situation = .yes ∧ e.responseScope check_c787f8783220_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c787f8783220_37.branch e = .yes ∧
    e.record check_c787f8783220_37.branch check_c787f8783220_37.response = .yes :=
  documented_iff check_c787f8783220_37 e
example : tests check_c787f8783220_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十八条（节选）　违反本条例第十一条规定，侵害公民、法人或者其他组织合法权益的，由有关主管部门责令停止侵害、赔偿损失并依法没收违法所得；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_c787f8783220_38 : Rule :=
  ⟨"违反本条例第十一条规定，侵害公民、法人或者其他组织合法权益的", "由有关主管部门责令停止侵害、赔偿损失并依法没收违法所得", .rectify⟩
theorem rule_c787f8783220_38 (e : Evidence) :
    inspectCase check_c787f8783220_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c787f8783220_38.situation = .yes ∧ e.responseScope check_c787f8783220_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c787f8783220_38.branch e = .yes ∧
    e.record check_c787f8783220_38.branch check_c787f8783220_38.response = .yes :=
  documented_iff check_c787f8783220_38 e
example : tests check_c787f8783220_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十四条（节选）　技术市场管理工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关主管机关给予处分。
处分对象及认定核对
-/
def check_c787f8783220_44 : Rule :=
  ⟨"技术市场管理工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者有关主管机关给予处分", .discipline⟩
theorem rule_c787f8783220_44 (e : Evidence) :
    inspectCase check_c787f8783220_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c787f8783220_44.situation = .yes ∧ e.responseScope check_c787f8783220_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c787f8783220_44.branch e = .yes ∧
    e.record check_c787f8783220_44.branch check_c787f8783220_44.response = .yes :=
  documented_iff check_c787f8783220_44 e
example : tests check_c787f8783220_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_589507efeda6_46 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_589507efeda6_46 (e : Evidence) :
    inspectCase check_589507efeda6_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_589507efeda6_46.situation = .yes ∧ e.responseScope check_589507efeda6_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_589507efeda6_46.branch e = .yes ∧
    e.record check_589507efeda6_46.branch check_589507efeda6_46.response = .yes :=
  documented_iff check_589507efeda6_46 e
example : tests check_589507efeda6_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门的工作人员在开展投资促进活动中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_589507efeda6_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门的工作人员在开展投资促进活动中滥用职权、徇私舞弊、玩忽职守的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_589507efeda6_47 (e : Evidence) :
    inspectCase check_589507efeda6_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_589507efeda6_47.situation = .yes ∧ e.responseScope check_589507efeda6_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_589507efeda6_47.branch e = .yes ∧
    e.record check_589507efeda6_47.branch check_589507efeda6_47.response = .yes :=
  documented_iff check_589507efeda6_47 e
example : tests check_589507efeda6_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第五十条（节选）　投资者违反本条例规定，采取虚假投资或者其他违法手段骗取投资待遇的，由有关主管部门取消其待遇，追缴违法所得，依法给予处罚并纳入全国公共信用信息共享平台；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_589507efeda6_50 : Rule :=
  ⟨"投资者违反本条例规定，采取虚假投资或者其他违法手段骗取投资待遇的", "由有关主管部门取消其待遇，追缴违法所得，依法给予处罚并纳入全国公共信用信息共享平台", .impose⟩
theorem rule_589507efeda6_50 (e : Evidence) :
    inspectCase check_589507efeda6_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_589507efeda6_50.situation = .yes ∧ e.responseScope check_589507efeda6_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_589507efeda6_50.branch e = .yes ∧
    e.record check_589507efeda6_50.branch check_589507efeda6_50.response = .yes :=
  documented_iff check_589507efeda6_50 e
example : tests check_589507efeda6_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_3c0ff846b905_28 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_3c0ff846b905_28 (e : Evidence) :
    inspectCase check_3c0ff846b905_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c0ff846b905_28.situation = .yes ∧ e.responseScope check_3c0ff846b905_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c0ff846b905_28.branch e = .yes ∧
    e.record check_3c0ff846b905_28.branch check_3c0ff846b905_28.response = .yes :=
  documented_iff check_3c0ff846b905_28 e
example : tests check_3c0ff846b905_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十七条（节选）　财政部门和其他有关监督部门工作人员在政府非税收入管理中玩忽职守、徇私舞弊、滥用职权以及有其他违法违纪行为的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_875437753adb_27 : Rule :=
  ⟨"财政部门和其他有关监督部门工作人员在政府非税收入管理中玩忽职守、徇私舞弊、滥用职权以及有其他违法违纪行为的", "依法给予行政处分", .discipline⟩
theorem rule_875437753adb_27 (e : Evidence) :
    inspectCase check_875437753adb_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_875437753adb_27.situation = .yes ∧ e.responseScope check_875437753adb_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_875437753adb_27.branch e = .yes ∧
    e.record check_875437753adb_27.branch check_875437753adb_27.response = .yes :=
  documented_iff check_875437753adb_27 e
example : tests check_875437753adb_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已规定处罚、处分的，从其规定。
处理依据转引核对
-/
def check_875437753adb_28 : Rule :=
  ⟨"违反本条例规定，法律、法规已规定处罚、处分的", "从其规定", .refer⟩
theorem rule_875437753adb_28 (e : Evidence) :
    inspectCase check_875437753adb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_875437753adb_28.situation = .yes ∧ e.responseScope check_875437753adb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_875437753adb_28.branch e = .yes ∧
    e.record check_875437753adb_28.branch check_875437753adb_28.response = .yes :=
  documented_iff check_875437753adb_28 e
example : tests check_875437753adb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_641e3d33b94c_65 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_641e3d33b94c_65 (e : Evidence) :
    inspectCase check_641e3d33b94c_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_641e3d33b94c_65.situation = .yes ∧ e.responseScope check_641e3d33b94c_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_641e3d33b94c_65.branch e = .yes ∧
    e.record check_641e3d33b94c_65.branch check_641e3d33b94c_65.response = .yes :=
  documented_iff check_641e3d33b94c_65 e
example : tests check_641e3d33b94c_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第七十条（节选）　违反本条例规定，在英雄烈士纪念设施等地从事有损纪念英雄烈士环境和氛围的活动不听劝阻的，由县级以上人民政府负责英雄烈士保护工作的部门、文物主管部门按照职责规定给予批评教育，责令改正。
责令事项及前提核对
-/
def check_641e3d33b94c_70 : Rule :=
  ⟨"违反本条例规定，在英雄烈士纪念设施等地从事有损纪念英雄烈士环境和氛围的活动不听劝阻的", "由县级以上人民政府负责英雄烈士保护工作的部门、文物主管部门按照职责规定给予批评教育，责令改正", .rectify⟩
theorem rule_641e3d33b94c_70 (e : Evidence) :
    inspectCase check_641e3d33b94c_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_641e3d33b94c_70.situation = .yes ∧ e.responseScope check_641e3d33b94c_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_641e3d33b94c_70.branch e = .yes ∧
    e.record check_641e3d33b94c_70.branch check_641e3d33b94c_70.response = .yes :=
  documented_iff check_641e3d33b94c_70 e
example : tests check_641e3d33b94c_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第七十一条（节选）　违反本条例第二十六条至第三十四条规定的，由县级以上人民政府有关部门责令改正，依法予以处罚；拒不改正的，对单位予以公开曝光，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_641e3d33b94c_71 : Rule :=
  ⟨"违反本条例第二十六条至第三十四条规定的", "由县级以上人民政府有关部门责令改正，依法予以处罚", .rectify⟩
theorem rule_641e3d33b94c_71 (e : Evidence) :
    inspectCase check_641e3d33b94c_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_641e3d33b94c_71.situation = .yes ∧ e.responseScope check_641e3d33b94c_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_641e3d33b94c_71.branch e = .yes ∧
    e.record check_641e3d33b94c_71.branch check_641e3d33b94c_71.response = .yes :=
  documented_iff check_641e3d33b94c_71 e
example : tests check_641e3d33b94c_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_9a7551d8aa07_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_9a7551d8aa07_39 (e : Evidence) :
    inspectCase check_9a7551d8aa07_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a7551d8aa07_39.situation = .yes ∧ e.responseScope check_9a7551d8aa07_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a7551d8aa07_39.branch e = .yes ∧
    e.record check_9a7551d8aa07_39.branch check_9a7551d8aa07_39.response = .yes :=
  documented_iff check_9a7551d8aa07_39 e
example : tests check_9a7551d8aa07_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十八条（节选）　各级住房城乡建设行政主管部门和墙体材料改革管理机构以及其他有关部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，由其所在单位或上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e11178799758_28 : Rule :=
  ⟨"各级住房城乡建设行政主管部门和墙体材料改革管理机构以及其他有关部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", "由其所在单位或上级主管部门依法给予处分", .discipline⟩
theorem rule_e11178799758_28 (e : Evidence) :
    inspectCase check_e11178799758_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e11178799758_28.situation = .yes ∧ e.responseScope check_e11178799758_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e11178799758_28.branch e = .yes ∧
    e.record check_e11178799758_28.branch check_e11178799758_28.response = .yes :=
  documented_iff check_e11178799758_28 e
example : tests check_e11178799758_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_568236a136d9_57 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_568236a136d9_57 (e : Evidence) :
    inspectCase check_568236a136d9_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_568236a136d9_57.situation = .yes ∧ e.responseScope check_568236a136d9_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_568236a136d9_57.branch e = .yes ∧
    e.record check_568236a136d9_57.branch check_568236a136d9_57.response = .yes :=
  documented_iff check_568236a136d9_57 e
example : tests check_568236a136d9_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第六十条（节选）　景区经营者违反本条例第四十七条第一款规定，强行出售联票、套票的，由县级以上人民政府工商行政管理部门没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处一万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_568236a136d9_60 : Rule :=
  ⟨"景区经营者违反本条例第四十七条第一款规定，强行出售联票、套票的", "由县级以上人民政府工商行政管理部门没收违法所得，并处违法所得一倍以上五倍以下罚款", .impose⟩
theorem rule_568236a136d9_60 (e : Evidence) :
    inspectCase check_568236a136d9_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_568236a136d9_60.situation = .yes ∧ e.responseScope check_568236a136d9_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_568236a136d9_60.branch e = .yes ∧
    e.record check_568236a136d9_60.branch check_568236a136d9_60.response = .yes :=
  documented_iff check_568236a136d9_60 e
example : tests check_568236a136d9_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_33235bf33820_34 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_33235bf33820_34 (e : Evidence) :
    inspectCase check_33235bf33820_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33235bf33820_34.situation = .yes ∧ e.responseScope check_33235bf33820_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33235bf33820_34.branch e = .yes ∧
    e.record check_33235bf33820_34.branch check_33235bf33820_34.response = .yes :=
  documented_iff check_33235bf33820_34 e
example : tests check_33235bf33820_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十五条（节选）　《中华人民共和国海岛保护法》施行后，未依法取得无居民海岛使用权的或者伪造、变造无居民海岛使用论证材料、资信证明等申请材料骗取无居民海岛使用权的，由沿海县级以上人民政府海洋主管部门收回非法占用的无居民海岛，没收违法所得，并处非法占用无居民海岛面积应缴无居民海岛使用金五倍以上十五倍以下罚款。
处罚条件及认定核对
-/
def check_33235bf33820_35 : Rule :=
  ⟨"《中华人民共和国海岛保护法》施行后，未依法取得无居民海岛使用权的或者伪造、变造无居民海岛使用论证材料、资信证明等申请材料骗取无居民海岛使用权的", "由沿海县级以上人民政府海洋主管部门收回非法占用的无居民海岛，没收违法所得，并处非法占用无居民海岛面积应缴无居民海岛使用金五倍以上十五倍以下罚款", .impose⟩
theorem rule_33235bf33820_35 (e : Evidence) :
    inspectCase check_33235bf33820_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33235bf33820_35.situation = .yes ∧ e.responseScope check_33235bf33820_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33235bf33820_35.branch e = .yes ∧
    e.record check_33235bf33820_35.branch check_33235bf33820_35.response = .yes :=
  documented_iff check_33235bf33820_35 e
example : tests check_33235bf33820_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十九条（节选）　沿海县级以上人民政府海洋主管部门及其工作人员在无居民海岛管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由有关机关依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_33235bf33820_39 : Rule :=
  ⟨"沿海县级以上人民政府海洋主管部门及其工作人员在无居民海岛管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "由有关机关依法给予行政处分", .discipline⟩
theorem rule_33235bf33820_39 (e : Evidence) :
    inspectCase check_33235bf33820_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33235bf33820_39.situation = .yes ∧ e.responseScope check_33235bf33820_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33235bf33820_39.branch e = .yes ∧
    e.record check_33235bf33820_39.branch check_33235bf33820_39.response = .yes :=
  documented_iff check_33235bf33820_39 e
example : tests check_33235bf33820_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规另有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_1b91ffc9bf2c_26 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规另有法律责任规定的", "从其规定", .refer⟩
theorem rule_1b91ffc9bf2c_26 (e : Evidence) :
    inspectCase check_1b91ffc9bf2c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b91ffc9bf2c_26.situation = .yes ∧ e.responseScope check_1b91ffc9bf2c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b91ffc9bf2c_26.branch e = .yes ∧
    e.record check_1b91ffc9bf2c_26.branch check_1b91ffc9bf2c_26.response = .yes :=
  documented_iff check_1b91ffc9bf2c_26 e
example : tests check_1b91ffc9bf2c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十六条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_94fa0fd9c1e6_36 : Rule :=
  ⟨"违反本办法规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_94fa0fd9c1e6_36 (e : Evidence) :
    inspectCase check_94fa0fd9c1e6_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94fa0fd9c1e6_36.situation = .yes ∧ e.responseScope check_94fa0fd9c1e6_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94fa0fd9c1e6_36.branch e = .yes ∧
    e.record check_94fa0fd9c1e6_36.branch check_94fa0fd9c1e6_36.response = .yes :=
  documented_iff check_94fa0fd9c1e6_36 e
example : tests check_94fa0fd9c1e6_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十九条（节选）　违反本办法第三十条规定，村民选举委员会不主持工作移交或者村民委员会换届、村民委员会成员离任拒不办理移交手续的，由乡、民族乡、镇人民政府或者街道办事处责令改正；造成村集体财产损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_94fa0fd9c1e6_39 : Rule :=
  ⟨"违反本办法第三十条规定，村民选举委员会不主持工作移交或者村民委员会换届、村民委员会成员离任拒不办理移交手续的", "由乡、民族乡、镇人民政府或者街道办事处责令改正", .rectify⟩
theorem rule_94fa0fd9c1e6_39 (e : Evidence) :
    inspectCase check_94fa0fd9c1e6_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94fa0fd9c1e6_39.situation = .yes ∧ e.responseScope check_94fa0fd9c1e6_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94fa0fd9c1e6_39.branch e = .yes ∧
    e.record check_94fa0fd9c1e6_39.branch check_94fa0fd9c1e6_39.response = .yes :=
  documented_iff check_94fa0fd9c1e6_39 e
example : tests check_94fa0fd9c1e6_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a1748d8fa2ae_41 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a1748d8fa2ae_41 (e : Evidence) :
    inspectCase check_a1748d8fa2ae_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1748d8fa2ae_41.situation = .yes ∧ e.responseScope check_a1748d8fa2ae_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1748d8fa2ae_41.branch e = .yes ∧
    e.record check_a1748d8fa2ae_41.branch check_a1748d8fa2ae_41.response = .yes :=
  documented_iff check_a1748d8fa2ae_41 e
example : tests check_a1748d8fa2ae_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十三条（节选）　违反本条例第十五条第三款、第二十一条规定，在审定的适宜生态区域以外推广、销售林木良种的，由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_a1748d8fa2ae_43 : Rule :=
  ⟨"违反本条例第十五条第三款、第二十一条规定，在审定的适宜生态区域以外推广、销售林木良种的", "由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二万元以上十万元以下罚款", .rectify⟩
theorem rule_a1748d8fa2ae_43 (e : Evidence) :
    inspectCase check_a1748d8fa2ae_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1748d8fa2ae_43.situation = .yes ∧ e.responseScope check_a1748d8fa2ae_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1748d8fa2ae_43.branch e = .yes ∧
    e.record check_a1748d8fa2ae_43.branch check_a1748d8fa2ae_43.response = .yes :=
  documented_iff check_a1748d8fa2ae_43 e
example : tests check_a1748d8fa2ae_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十条（节选）　违反本条例第九条规定，擅自修改骑楼街区保护总体规划或者详细规划的，对直接负责的主管人员和其他直接责任人员由其所在单位或者相关主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_224adb9e9170_20 : Rule :=
  ⟨"违反本条例第九条规定，擅自修改骑楼街区保护总体规划或者详细规划的", "对直接负责的主管人员和其他直接责任人员由其所在单位或者相关主管部门依法给予行政处分", .discipline⟩
theorem rule_224adb9e9170_20 (e : Evidence) :
    inspectCase check_224adb9e9170_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224adb9e9170_20.situation = .yes ∧ e.responseScope check_224adb9e9170_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224adb9e9170_20.branch e = .yes ∧
    e.record check_224adb9e9170_20.branch check_224adb9e9170_20.response = .yes :=
  documented_iff check_224adb9e9170_20 e
example : tests check_224adb9e9170_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十一条（节选）　违反本条例第十条规定，在骑楼街区内违反保护规划从事建设活动，损坏或者擅自迁移、拆除骑楼建筑，对骑楼传统格局和风貌造成破坏性影响的，由梧州市人民政府住房和城乡建设主管部门责令其限期恢复原状或者采取其他补救措施；对单位可处以三十万元以下的罚款，对个人可处以五万元以下的罚款；造成严重后果的，对单位处三十万元以上一百万元以下的罚款，对个人处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_224adb9e9170_21 : Rule :=
  ⟨"违反本条例第十条规定，在骑楼街区内违反保护规划从事建设活动，损坏或者擅自迁移、拆除骑楼建筑，对骑楼传统格局和风貌造成破坏性影响的", "由梧州市人民政府住房和城乡建设主管部门责令其限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_224adb9e9170_21 (e : Evidence) :
    inspectCase check_224adb9e9170_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224adb9e9170_21.situation = .yes ∧ e.responseScope check_224adb9e9170_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224adb9e9170_21.branch e = .yes ∧
    e.record check_224adb9e9170_21.branch check_224adb9e9170_21.response = .yes :=
  documented_iff check_224adb9e9170_21 e
example : tests check_224adb9e9170_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十二条（节选）　违反本条例第十五条、第十九条第三项和第四项规定，在骑楼街区内未按照标准设置广告牌匾、霓虹灯、泛光照明等外部设施，在主要街道占道经营，在街道堆放沙石、杂物的，由梧州市人民政府市政主管部门或者其委托的单位依照《城市市容和环境卫生管理条例》有关规定处罚。
处罚条件及认定核对
-/
def check_224adb9e9170_22 : Rule :=
  ⟨"违反本条例第十五条、第十九条第三项和第四项规定，在骑楼街区内未按照标准设置广告牌匾、霓虹灯、泛光照明等外部设施，在主要街道占道经营，在街道堆放沙石、杂物的", "由梧州市人民政府市政主管部门或者其委托的单位依照《城市市容和环境卫生管理条例》有关规定处罚", .impose⟩
theorem rule_224adb9e9170_22 (e : Evidence) :
    inspectCase check_224adb9e9170_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224adb9e9170_22.situation = .yes ∧ e.responseScope check_224adb9e9170_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224adb9e9170_22.branch e = .yes ∧
    e.record check_224adb9e9170_22.branch check_224adb9e9170_22.response = .yes :=
  documented_iff check_224adb9e9170_22 e
example : tests check_224adb9e9170_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十三条（节选）　违反本条例第十六条第二款规定，擅自设置、移动、涂改或者损毁保护标志的，由梧州市人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处五百元以上五千元以下的罚款。
责令事项及前提核对
-/
def check_224adb9e9170_23 : Rule :=
  ⟨"违反本条例第十六条第二款规定，擅自设置、移动、涂改或者损毁保护标志的", "由梧州市人民政府住房和城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_224adb9e9170_23 (e : Evidence) :
    inspectCase check_224adb9e9170_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224adb9e9170_23.situation = .yes ∧ e.responseScope check_224adb9e9170_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224adb9e9170_23.branch e = .yes ∧
    e.record check_224adb9e9170_23.branch check_224adb9e9170_23.response = .yes :=
  documented_iff check_224adb9e9170_23 e
example : tests check_224adb9e9170_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十四条（节选）　违反本条例第十九条第一项规定，擅自对骑楼建筑进行外部修缮装饰、添加设施以及改变骑楼建筑结构的，由梧州市人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_224adb9e9170_24 : Rule :=
  ⟨"违反本条例第十九条第一项规定，擅自对骑楼建筑进行外部修缮装饰、添加设施以及改变骑楼建筑结构的", "由梧州市人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_224adb9e9170_24 (e : Evidence) :
    inspectCase check_224adb9e9170_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224adb9e9170_24.situation = .yes ∧ e.responseScope check_224adb9e9170_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224adb9e9170_24.branch e = .yes ∧
    e.record check_224adb9e9170_24.branch check_224adb9e9170_24.response = .yes :=
  documented_iff check_224adb9e9170_24 e
example : tests check_224adb9e9170_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_5b45c14116b7_42 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_5b45c14116b7_42 (e : Evidence) :
    inspectCase check_5b45c14116b7_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b45c14116b7_42.situation = .yes ∧ e.responseScope check_5b45c14116b7_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b45c14116b7_42.branch e = .yes ∧
    e.record check_5b45c14116b7_42.branch check_5b45c14116b7_42.response = .yes :=
  documented_iff check_5b45c14116b7_42 e
example : tests check_5b45c14116b7_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十四条（节选）　违反本条例第十六条第三款规定，破坏、挪用、拆除、侵占森林防火设施，或者堵塞森林防火通道、阻碍开设森林防火隔离带的，由县级以上人民政府林业主管部门责令停止违法行为，依法赔偿损失，并对个人处500元以上2000元以下罚款，对单位处1万元以上3万元以下罚款。
责令事项及前提核对
-/
def check_5b45c14116b7_44 : Rule :=
  ⟨"违反本条例第十六条第三款规定，破坏、挪用、拆除、侵占森林防火设施，或者堵塞森林防火通道、阻碍开设森林防火隔离带的", "由县级以上人民政府林业主管部门责令停止违法行为，依法赔偿损失，并对个人处500元以上2000元以下罚款，对单位处1万元以上3万元以下罚款", .rectify⟩
theorem rule_5b45c14116b7_44 (e : Evidence) :
    inspectCase check_5b45c14116b7_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b45c14116b7_44.situation = .yes ∧ e.responseScope check_5b45c14116b7_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b45c14116b7_44.branch e = .yes ∧
    e.record check_5b45c14116b7_44.branch check_5b45c14116b7_44.response = .yes :=
  documented_iff check_5b45c14116b7_44 e
example : tests check_5b45c14116b7_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十六条（节选）　违反本条例第二十四条第一款规定，制造、销售封建迷信丧葬用品的，由县级以上人民政府民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款。
处罚条件及认定核对
-/
def check_357a4e09601b_26 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，制造、销售封建迷信丧葬用品的", "由县级以上人民政府民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款", .impose⟩
theorem rule_357a4e09601b_26 (e : Evidence) :
    inspectCase check_357a4e09601b_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_357a4e09601b_26.situation = .yes ∧ e.responseScope check_357a4e09601b_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_357a4e09601b_26.branch e = .yes ∧
    e.record check_357a4e09601b_26.branch check_357a4e09601b_26.response = .yes :=
  documented_iff check_357a4e09601b_26 e
example : tests check_357a4e09601b_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_bc71b5b9cbe7_37 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_bc71b5b9cbe7_37 (e : Evidence) :
    inspectCase check_bc71b5b9cbe7_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc71b5b9cbe7_37.situation = .yes ∧ e.responseScope check_bc71b5b9cbe7_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc71b5b9cbe7_37.branch e = .yes ∧
    e.record check_bc71b5b9cbe7_37.branch check_bc71b5b9cbe7_37.response = .yes :=
  documented_iff check_bc71b5b9cbe7_37 e
example : tests check_bc71b5b9cbe7_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十八条（节选）　施工图设计文件审查机构违反本条例第十条规定，对不符合民用建筑节能强制性标准的施工图设计文件出具审查合格意见的，由县级以上人民政府住房城乡建设主管部门责令限期改正，并处三万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_bc71b5b9cbe7_38 : Rule :=
  ⟨"施工图设计文件审查机构违反本条例第十条规定，对不符合民用建筑节能强制性标准的施工图设计文件出具审查合格意见的", "由县级以上人民政府住房城乡建设主管部门责令限期改正，并处三万元以上十万元以下罚款", .rectify⟩
theorem rule_bc71b5b9cbe7_38 (e : Evidence) :
    inspectCase check_bc71b5b9cbe7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc71b5b9cbe7_38.situation = .yes ∧ e.responseScope check_bc71b5b9cbe7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc71b5b9cbe7_38.branch e = .yes ∧
    e.record check_bc71b5b9cbe7_38.branch check_bc71b5b9cbe7_38.response = .yes :=
  documented_iff check_bc71b5b9cbe7_38 e
example : tests check_bc71b5b9cbe7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十九条（节选）　建设单位违反本条例第十一条第一款、第十四条规定，未在施工现场显著位置公布在建建筑物的能源消耗指标，太阳能、浅层地能利用以及保温隔热节能工程措施等民用建筑节能信息或者未及时组织民用建筑节能工程竣工验收的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处三万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_bc71b5b9cbe7_39 : Rule :=
  ⟨"建设单位违反本条例第十一条第一款、第十四条规定，未在施工现场显著位置公布在建建筑物的能源消耗指标，太阳能、浅层地能利用以及保温隔热节能工程措施等民用建筑节能信息或者未及时组织民用建筑节能工程竣工验收的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_bc71b5b9cbe7_39 (e : Evidence) :
    inspectCase check_bc71b5b9cbe7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc71b5b9cbe7_39.situation = .yes ∧ e.responseScope check_bc71b5b9cbe7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc71b5b9cbe7_39.branch e = .yes ∧
    e.record check_bc71b5b9cbe7_39.branch check_bc71b5b9cbe7_39.response = .yes :=
  documented_iff check_bc71b5b9cbe7_39 e
example : tests check_bc71b5b9cbe7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第四十一条（节选）　建设单位违反本条例第三十六条规定，在城市规划区内未按照可再生能源利用要求进行建设的，由县级以上人民政府住房城乡建设主管部门责令限期改正，并处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_bc71b5b9cbe7_41 : Rule :=
  ⟨"建设单位违反本条例第三十六条规定，在城市规划区内未按照可再生能源利用要求进行建设的", "由县级以上人民政府住房城乡建设主管部门责令限期改正，并处五万元以上十万元以下罚款", .rectify⟩
theorem rule_bc71b5b9cbe7_41 (e : Evidence) :
    inspectCase check_bc71b5b9cbe7_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc71b5b9cbe7_41.situation = .yes ∧ e.responseScope check_bc71b5b9cbe7_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc71b5b9cbe7_41.branch e = .yes ∧
    e.record check_bc71b5b9cbe7_41.branch check_bc71b5b9cbe7_41.response = .yes :=
  documented_iff check_bc71b5b9cbe7_41 e
example : tests check_bc71b5b9cbe7_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十九条（节选）　未经批准，擅自移动气象设施的，由有关气象主管机构责令限期恢复原状或者承担恢复原状的费用，可以并处三千元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_9444dac13ef7_29 : Rule :=
  ⟨"未经批准，擅自移动气象设施的", "由有关气象主管机构责令限期恢复原状或者承担恢复原状的费用，可以并处三千元以上五万元以下的罚款", .rectify⟩
theorem rule_9444dac13ef7_29 (e : Evidence) :
    inspectCase check_9444dac13ef7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_29.situation = .yes ∧ e.responseScope check_9444dac13ef7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_29.branch e = .yes ∧
    e.record check_9444dac13ef7_29.branch check_9444dac13ef7_29.response = .yes :=
  documented_iff check_9444dac13ef7_29 e
example : tests check_9444dac13ef7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十条（节选）　违反本条例规定，擅自在对比观测期内强行实施建设项目干扰气象工作的，由有关气象主管机构按照权限责令停止违法行为，限期拆除违法建筑物；造成气象信息资料损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_9444dac13ef7_30 : Rule :=
  ⟨"违反本条例规定，擅自在对比观测期内强行实施建设项目干扰气象工作的", "由有关气象主管机构按照权限责令停止违法行为，限期拆除违法建筑物", .rectify⟩
theorem rule_9444dac13ef7_30 (e : Evidence) :
    inspectCase check_9444dac13ef7_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_30.situation = .yes ∧ e.responseScope check_9444dac13ef7_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_30.branch e = .yes ∧
    e.record check_9444dac13ef7_30.branch check_9444dac13ef7_30.response = .yes :=
  documented_iff check_9444dac13ef7_30 e
example : tests check_9444dac13ef7_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十二条（节选）　违反本条例规定，在新闻报道、商业宣传中，使用不是气象主管机构所属的气象台站提供或者未经气象主管机构审定的资料的，由有关气象主管机构责令改正。
责令事项及前提核对
-/
def check_9444dac13ef7_32 : Rule :=
  ⟨"违反本条例规定，在新闻报道、商业宣传中，使用不是气象主管机构所属的气象台站提供或者未经气象主管机构审定的资料的", "由有关气象主管机构责令改正", .rectify⟩
theorem rule_9444dac13ef7_32 (e : Evidence) :
    inspectCase check_9444dac13ef7_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_32.situation = .yes ∧ e.responseScope check_9444dac13ef7_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_32.branch e = .yes ∧
    e.record check_9444dac13ef7_32.branch check_9444dac13ef7_32.response = .yes :=
  documented_iff check_9444dac13ef7_32 e
example : tests check_9444dac13ef7_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_2a70b631d5a6_32 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_2a70b631d5a6_32 (e : Evidence) :
    inspectCase check_2a70b631d5a6_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a70b631d5a6_32.situation = .yes ∧ e.responseScope check_2a70b631d5a6_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a70b631d5a6_32.branch e = .yes ∧
    e.record check_2a70b631d5a6_32.branch check_2a70b631d5a6_32.response = .yes :=
  documented_iff check_2a70b631d5a6_32 e
example : tests check_2a70b631d5a6_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十四条（节选）　违反本条例第二十七条规定，移动和破坏水利工程界桩的，由水行政主管部门责令停止违法行为，采取补救措施或者赔偿损失。
责令事项及前提核对
-/
def check_2a70b631d5a6_34 : Rule :=
  ⟨"违反本条例第二十七条规定，移动和破坏水利工程界桩的", "由水行政主管部门责令停止违法行为，采取补救措施或者赔偿损失", .rectify⟩
theorem rule_2a70b631d5a6_34 (e : Evidence) :
    inspectCase check_2a70b631d5a6_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a70b631d5a6_34.situation = .yes ∧ e.responseScope check_2a70b631d5a6_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a70b631d5a6_34.branch e = .yes ∧
    e.record check_2a70b631d5a6_34.branch check_2a70b631d5a6_34.response = .yes :=
  documented_iff check_2a70b631d5a6_34 e
example : tests check_2a70b631d5a6_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十六条（节选）　违反本条例第三十一条第一款规定，机动车辆在无机动车通行功能的堤顶、坝顶、水闸工作桥及渠岸上通行的，由水行政主管部门责令停止违法行为，处五百元以上三千元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_2a70b631d5a6_36 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，机动车辆在无机动车通行功能的堤顶、坝顶、水闸工作桥及渠岸上通行的", "由水行政主管部门责令停止违法行为，处五百元以上三千元以下的罚款", .rectify⟩
theorem rule_2a70b631d5a6_36 (e : Evidence) :
    inspectCase check_2a70b631d5a6_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a70b631d5a6_36.situation = .yes ∧ e.responseScope check_2a70b631d5a6_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a70b631d5a6_36.branch e = .yes ∧
    e.record check_2a70b631d5a6_36.branch check_2a70b631d5a6_36.response = .yes :=
  documented_iff check_2a70b631d5a6_36 e
example : tests check_2a70b631d5a6_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十四条（节选）　违反本条例第二十七条第二款规定，擅自利用水文机构提供的水文监测资料进行营利性活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并处一万元以下罚款。
责令事项及前提核对
-/
def check_11b53b821def_34 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，擅自利用水文机构提供的水文监测资料进行营利性活动的", "由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并处一万元以下罚款", .rectify⟩
theorem rule_11b53b821def_34 (e : Evidence) :
    inspectCase check_11b53b821def_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11b53b821def_34.situation = .yes ∧ e.responseScope check_11b53b821def_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11b53b821def_34.branch e = .yes ∧
    e.record check_11b53b821def_34.branch check_11b53b821def_34.response = .yes :=
  documented_iff check_11b53b821def_34 e
example : tests check_11b53b821def_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十五条（节选）　违反本条例第三十三条规定，在水文监测环境保护范围内从事养殖等影响水文监测的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一万元以下罚款。
责令事项及前提核对
-/
def check_11b53b821def_35 : Rule :=
  ⟨"违反本条例第三十三条规定，在水文监测环境保护范围内从事养殖等影响水文监测的活动的", "由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一万元以下罚款", .rectify⟩
theorem rule_11b53b821def_35 (e : Evidence) :
    inspectCase check_11b53b821def_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11b53b821def_35.situation = .yes ∧ e.responseScope check_11b53b821def_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11b53b821def_35.branch e = .yes ∧
    e.record check_11b53b821def_35.branch check_11b53b821def_35.response = .yes :=
  documented_iff check_11b53b821def_35 e
example : tests check_11b53b821def_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十一条（节选）　违反本条例第十条规定，开发利用不符合水能资源开发利用规划的水能资源的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建（构）筑物，恢复原状；逾期不拆除的，强行拆除，所需费用由违法者承担，并处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_dcc5af0d7460_31 : Rule :=
  ⟨"违反本条例第十条规定，开发利用不符合水能资源开发利用规划的水能资源的", "由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建（构）筑物，恢复原状", .rectify⟩
theorem rule_dcc5af0d7460_31 (e : Evidence) :
    inspectCase check_dcc5af0d7460_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc5af0d7460_31.situation = .yes ∧ e.responseScope check_dcc5af0d7460_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc5af0d7460_31.branch e = .yes ∧
    e.record check_dcc5af0d7460_31.branch check_dcc5af0d7460_31.response = .yes :=
  documented_iff check_dcc5af0d7460_31 e
example : tests check_dcc5af0d7460_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十二条（节选）　违反本条例第十五条第二款规定，转让水能资源开发利用项目未办理变更手续的，由县级以上人民政府水行政主管部门责令停止施工、限期补办变更手续，并对转让方处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_dcc5af0d7460_32 : Rule :=
  ⟨"违反本条例第十五条第二款规定，转让水能资源开发利用项目未办理变更手续的", "由县级以上人民政府水行政主管部门责令停止施工、限期补办变更手续，并对转让方处一万元以上五万元以下罚款", .rectify⟩
theorem rule_dcc5af0d7460_32 (e : Evidence) :
    inspectCase check_dcc5af0d7460_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc5af0d7460_32.situation = .yes ∧ e.responseScope check_dcc5af0d7460_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc5af0d7460_32.branch e = .yes ∧
    e.record check_dcc5af0d7460_32.branch check_dcc5af0d7460_32.response = .yes :=
  documented_iff check_dcc5af0d7460_32 e
example : tests check_dcc5af0d7460_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十四条（节选）　违反本条例第二十六条规定，未按照已批复下泄流量的要求生产运行的，由县级以上人民政府水行政主管部门按照管理权限责令限期改正，采取补救措施；逾期不改正的，责令停止生产运行，并处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_dcc5af0d7460_34 : Rule :=
  ⟨"违反本条例第二十六条规定，未按照已批复下泄流量的要求生产运行的", "由县级以上人民政府水行政主管部门按照管理权限责令限期改正，采取补救措施", .rectify⟩
theorem rule_dcc5af0d7460_34 (e : Evidence) :
    inspectCase check_dcc5af0d7460_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc5af0d7460_34.situation = .yes ∧ e.responseScope check_dcc5af0d7460_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc5af0d7460_34.branch e = .yes ∧
    e.record check_dcc5af0d7460_34.branch check_dcc5af0d7460_34.response = .yes :=
  documented_iff check_dcc5af0d7460_34 e
example : tests check_dcc5af0d7460_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十五条（节选）　违反本条例规定，给他人造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_dcc5af0d7460_35 : Rule :=
  ⟨"违反本条例规定，给他人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_dcc5af0d7460_35 (e : Evidence) :
    inspectCase check_dcc5af0d7460_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc5af0d7460_35.situation = .yes ∧ e.responseScope check_dcc5af0d7460_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc5af0d7460_35.branch e = .yes ∧
    e.record check_dcc5af0d7460_35.branch check_dcc5af0d7460_35.response = .yes :=
  documented_iff check_dcc5af0d7460_35 e
example : tests check_dcc5af0d7460_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_df6a4cf76645_28 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_df6a4cf76645_28 (e : Evidence) :
    inspectCase check_df6a4cf76645_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df6a4cf76645_28.situation = .yes ∧ e.responseScope check_df6a4cf76645_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df6a4cf76645_28.branch e = .yes ∧
    e.record check_df6a4cf76645_28.branch check_df6a4cf76645_28.response = .yes :=
  documented_iff check_df6a4cf76645_28 e
example : tests check_df6a4cf76645_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第三十条（节选）　违反本条例第二十条第二款规定，使用水泥船、农用船舶、渔业船舶或者报废船舶等非载客船舶从事水路旅客运输的，由海事管理机构、县级以上人民政府负责水路运输管理的部门或者农业农村等部门按照管理权限责令停止航行，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_df6a4cf76645_30 : Rule :=
  ⟨"违反本条例第二十条第二款规定，使用水泥船、农用船舶、渔业船舶或者报废船舶等非载客船舶从事水路旅客运输的", "由海事管理机构、县级以上人民政府负责水路运输管理的部门或者农业农村等部门按照管理权限责令停止航行，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_df6a4cf76645_30 (e : Evidence) :
    inspectCase check_df6a4cf76645_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df6a4cf76645_30.situation = .yes ∧ e.responseScope check_df6a4cf76645_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df6a4cf76645_30.branch e = .yes ∧
    e.record check_df6a4cf76645_30.branch check_df6a4cf76645_30.response = .yes :=
  documented_iff check_df6a4cf76645_30 e
example : tests check_df6a4cf76645_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十三条（节选）　擅自设置和扩大的，由河道主管机关或者有关部门责令其停建、封闭或者采取其他补救措施。
责令事项及前提核对
-/
def check_43bbf5a33ccd_13 : Rule :=
  ⟨"擅自设置和扩大的", "由河道主管机关或者有关部门责令其停建、封闭或者采取其他补救措施", .rectify⟩
theorem rule_43bbf5a33ccd_13 (e : Evidence) :
    inspectCase check_43bbf5a33ccd_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43bbf5a33ccd_13.situation = .yes ∧ e.responseScope check_43bbf5a33ccd_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43bbf5a33ccd_13.branch e = .yes ∧
    e.record check_43bbf5a33ccd_13.branch check_43bbf5a33ccd_13.response = .yes :=
  documented_iff check_43bbf5a33ccd_13 e
example : tests check_43bbf5a33ccd_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十八条（节选）　违反本规定第十二条规定，在河道中流放竹木或者进行水产养殖、捕捞作业，影响河道行洪、排涝、航运和危及水工程安全的，由河道主管机关责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五百元以上五千元以下的罚款。
责令事项及前提核对
-/
def check_43bbf5a33ccd_38 : Rule :=
  ⟨"违反本规定第十二条规定，在河道中流放竹木或者进行水产养殖、捕捞作业，影响河道行洪、排涝、航运和危及水工程安全的", "由河道主管机关责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五百元以上五千元以下的罚款", .rectify⟩
theorem rule_43bbf5a33ccd_38 (e : Evidence) :
    inspectCase check_43bbf5a33ccd_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43bbf5a33ccd_38.situation = .yes ∧ e.responseScope check_43bbf5a33ccd_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43bbf5a33ccd_38.branch e = .yes ∧
    e.record check_43bbf5a33ccd_38.branch check_43bbf5a33ccd_38.response = .yes :=
  documented_iff check_43bbf5a33ccd_38 e
example : tests check_43bbf5a33ccd_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
