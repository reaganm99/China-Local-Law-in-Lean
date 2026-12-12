import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十五条（节选）　省人民政府，有关市、县人民政府及所属环境保护、水行政主管部门，应当按照各自的职责，对万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库依法实施管理，
遵照依据核对
-/
def check_8e94426cd2ad_15 : Rule := ⟨"省人民政府，有关市、县人民政府及所属环境保护、水行政主管部门，", .source, "按照", "各自的职责", "对万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库依法实施管理"⟩
theorem rule_8e94426cd2ad_15 (e : Evidence) :
    review check_8e94426cd2ad_15 e = .met ↔ fulfilled check_8e94426cd2ad_15 e :=
  met_iff check_8e94426cd2ad_15 e
example : tests check_8e94426cd2ad_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十九条（节选）　工资集体协商应当采取协商会议的形式进行。
明示途径核对
-/
def check_fa111cf5f5b2_19 : Rule := ⟨"工资集体协商", .means, "采取", "协商会议的形式", "进行"⟩
theorem rule_fa111cf5f5b2_19 (e : Evidence) :
    review check_fa111cf5f5b2_19 e = .met ↔ fulfilled check_fa111cf5f5b2_19 e :=
  met_iff check_fa111cf5f5b2_19 e
example : tests check_fa111cf5f5b2_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十七条（节选）　行政机关、司法机关对企业的财物采取查封、扣押、冻结等强制措施，应当依照法律、行政法规的规定进行。
遵照依据核对
-/
def check_375bd5577111_17 : Rule := ⟨"行政机关、司法机关对企业的财物采取查封、扣押、冻结等强制措施，", .source, "依照", "法律、行政法规的规定", "进行"⟩
theorem rule_375bd5577111_17 (e : Evidence) :
    review check_375bd5577111_17 e = .met ↔ fulfilled check_375bd5577111_17 e :=
  met_iff check_375bd5577111_17 e
example : tests check_375bd5577111_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第六条（节选）　企业职工参与本企业的民主管理活动，应当依照法律、法规的规定进行，
遵照依据核对
-/
def check_eae9ad3893a9_6 : Rule := ⟨"企业职工参与本企业的民主管理活动，", .source, "依照", "法律、法规的规定", "进行"⟩
theorem rule_eae9ad3893a9_6 (e : Evidence) :
    review check_eae9ad3893a9_6 e = .met ↔ fulfilled check_eae9ad3893a9_6 e :=
  met_iff check_eae9ad3893a9_6 e
example : tests check_eae9ad3893a9_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第二十二条（节选）　县级以上人民政府应当通过出资新设、增资扩股、引入社会资本等方式，发展政府性融资担保机构；
明示途径核对
-/
def check_1d01b2bea735_22 : Rule := ⟨"县级以上人民政府", .means, "通过", "出资新设、增资扩股、引入社会资本等方式", "发展政府性融资担保机构"⟩
theorem rule_1d01b2bea735_22 (e : Evidence) :
    review check_1d01b2bea735_22 e = .met ↔ fulfilled check_1d01b2bea735_22 e :=
  met_iff check_1d01b2bea735_22 e
example : tests check_1d01b2bea735_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第四十六条（节选）　新建、改建、扩建居住社区，应当按照国家有关规定，同步规划、设计、建设用于居民日常健身的配套体育场地设施，
遵照依据核对
-/
def check_87760d182a8a_46 : Rule := ⟨"新建、改建、扩建居住社区，", .source, "按照", "国家有关规定", "同步规划、设计、建设用于居民日常健身的配套体育场地设施"⟩
theorem rule_87760d182a8a_46 (e : Evidence) :
    review check_87760d182a8a_46 e = .met ↔ fulfilled check_87760d182a8a_46 e :=
  met_iff check_87760d182a8a_46 e
example : tests check_87760d182a8a_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第九条（节选）　城市三级医院应当采取组建医联体、人才共享、技术支持、专科联盟、远程医疗、组织培训等方式，帮助县级医疗集团提升医疗服务能力。
明示途径核对
-/
def check_1f56b77b9fd0_9 : Rule := ⟨"城市三级医院", .means, "采取", "组建医联体、人才共享、技术支持、专科联盟、远程医疗、组织培训等方式", "帮助县级医疗集团提升医疗服务能力"⟩
theorem rule_1f56b77b9fd0_9 (e : Evidence) :
    review check_1f56b77b9fd0_9 e = .met ↔ fulfilled check_1f56b77b9fd0_9 e :=
  met_iff check_1f56b77b9fd0_9 e
example : tests check_1f56b77b9fd0_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十五条（节选）　公共图书馆应当根据其功能、馆藏规模、馆舍面积、服务范围以及服务人口等因素，配备相应数量的具有相应专业知识与技能的工作人员。
遵照依据核对
-/
def check_64d1420e8d2b_15 : Rule := ⟨"公共图书馆", .source, "根据", "其功能、馆藏规模、馆舍面积、服务范围以及服务人口等因素", "配备相应数量的具有相应专业知识与技能的工作人员"⟩
theorem rule_64d1420e8d2b_15 (e : Evidence) :
    review check_64d1420e8d2b_15 e = .met ↔ fulfilled check_64d1420e8d2b_15 e :=
  met_iff check_64d1420e8d2b_15 e
example : tests check_64d1420e8d2b_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十二条（节选）　公共图书馆应当按照国家、省相关标准和技术规范，对新纳入馆藏的文献信息及时加工、整理、排序，
遵照依据核对
-/
def check_64d1420e8d2b_22 : Rule := ⟨"公共图书馆", .source, "按照", "国家、省相关标准和技术规范", "对新纳入馆藏的文献信息及时加工、整理、排序"⟩
theorem rule_64d1420e8d2b_22 (e : Evidence) :
    review check_64d1420e8d2b_22 e = .met ↔ fulfilled check_64d1420e8d2b_22 e :=
  met_iff check_64d1420e8d2b_22 e
example : tests check_64d1420e8d2b_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第二十二条（节选）　县级以上人民政府有关主管部门和乡（镇）人民政府、街道办事处应当按照各自职责，对群众性文化体育活动给予支持和引导。
遵照依据核对
-/
def check_e37694a748cb_22 : Rule := ⟨"县级以上人民政府有关主管部门和乡（镇）人民政府、街道办事处", .source, "按照", "各自职责", "对群众性文化体育活动给予支持和引导"⟩
theorem rule_e37694a748cb_22 (e : Evidence) :
    review check_e37694a748cb_22 e = .met ↔ fulfilled check_e37694a748cb_22 e :=
  met_iff check_e37694a748cb_22 e
example : tests check_e37694a748cb_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十八条（节选）　超限运输车辆的型号及运输的物品应当与通行证记载的内容保持一致。
一致关系核对
-/
def check_42190a381f1e_38 : Rule := ⟨"超限运输车辆的型号及运输的物品", .relation, "与", "通行证记载的内容", "保持一致"⟩
theorem rule_42190a381f1e_38 (e : Evidence) :
    review check_42190a381f1e_38 e = .met ↔ fulfilled check_42190a381f1e_38 e :=
  met_iff check_42190a381f1e_38 e
example : tests check_42190a381f1e_38 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十五条（节选）　劳动合同的解除和终止应当按照劳动合同法律、行政法规规定的条件和程序进行。
遵照依据核对
-/
def check_7eb5d47f2ead_25 : Rule := ⟨"劳动合同的解除和终止", .source, "按照", "劳动合同法律、行政法规规定的条件和程序", "进行"⟩
theorem rule_7eb5d47f2ead_25 (e : Evidence) :
    review check_7eb5d47f2ead_25 e = .met ↔ fulfilled check_7eb5d47f2ead_25 e :=
  met_iff check_7eb5d47f2ead_25 e
example : tests check_7eb5d47f2ead_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第八条（节选）　设区的市、县（市、区）人大常委会和有关国家机关应当按照各自职责，参与数据库建设和维护，
遵照依据核对
-/
def check_53cb005f1437_8 : Rule := ⟨"设区的市、县（市、区）人大常委会和有关国家机关", .source, "按照", "各自职责", "参与数据库建设和维护"⟩
theorem rule_53cb005f1437_8 (e : Evidence) :
    review check_53cb005f1437_8 e = .met ↔ fulfilled check_53cb005f1437_8 e :=
  met_iff check_53cb005f1437_8 e
example : tests check_53cb005f1437_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第二十一条（节选）　县级以上人民政府有关部门、社科联应当通过哲学社会科学课题立项等形式，鼓励和支持哲学社会科学普及的理论研究与应用。
明示途径核对
-/
def check_2ea40d7bdc68_21 : Rule := ⟨"县级以上人民政府有关部门、社科联", .means, "通过", "哲学社会科学课题立项等形式", "鼓励和支持哲学社会科学普及的理论研究与应用"⟩
theorem rule_2ea40d7bdc68_21 (e : Evidence) :
    review check_2ea40d7bdc68_21 e = .met ↔ fulfilled check_2ea40d7bdc68_21 e :=
  met_iff check_2ea40d7bdc68_21 e
example : tests check_2ea40d7bdc68_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第六条（节选）　土地整治规划的主要指标及重点工程布局应当与上一级土地整治规划相衔接。
衔接关系核对
-/
def check_eda67111f45a_6 : Rule := ⟨"土地整治规划的主要指标及重点工程布局", .relation, "与", "上一级土地整治规划", "相衔接"⟩
theorem rule_eda67111f45a_6 (e : Evidence) :
    review check_eda67111f45a_6 e = .met ↔ fulfilled check_eda67111f45a_6 e :=
  met_iff check_eda67111f45a_6 e
example : tests check_eda67111f45a_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十五条（节选）　县(市、区)人民政府应当按照统一规划、分别实施的原则，保证政府土地整治资金集中投向土地整治项目区，
遵照依据核对
-/
def check_eda67111f45a_25 : Rule := ⟨"县(市、区)人民政府", .source, "按照", "统一规划、分别实施的原则", "保证政府土地整治资金集中投向土地整治项目区"⟩
theorem rule_eda67111f45a_25 (e : Evidence) :
    review check_eda67111f45a_25 e = .met ↔ fulfilled check_eda67111f45a_25 e :=
  met_iff check_eda67111f45a_25 e
example : tests check_eda67111f45a_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十五条（节选）　矿山企业在开采、选矿、运输、仓储等活动中应当采取措施，防止废气、废水、废渣等污染土壤环境。
明示途径核对
-/
def check_a3f3f8843a0e_15 : Rule := ⟨"矿山企业在开采、选矿、运输、仓储等活动中", .means, "采取", "措施", "防止废气、废水、废渣等污染土壤环境"⟩
theorem rule_a3f3f8843a0e_15 (e : Evidence) :
    review check_a3f3f8843a0e_15 e = .met ↔ fulfilled check_a3f3f8843a0e_15 e :=
  met_iff check_a3f3f8843a0e_15 e
example : tests check_a3f3f8843a0e_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十二条（节选）　临时饮食摊点应当采取有效措施，防止油污、污水和垃圾污染环境。
明示途径核对
-/
def check_6a364033d690_22 : Rule := ⟨"临时饮食摊点", .means, "采取", "有效措施", "防止油污、污水和垃圾污染环境"⟩
theorem rule_6a364033d690_22 (e : Evidence) :
    review check_6a364033d690_22 e = .met ↔ fulfilled check_6a364033d690_22 e :=
  met_iff check_6a364033d690_22 e
example : tests check_6a364033d690_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十八条（节选）　县级以上人民政府财政、审计等部门应当按照各自职责和有关规定，对城市更新中的国有资金使用情况进行监督。
遵照依据核对
-/
def check_4f5332f62436_38 : Rule := ⟨"县级以上人民政府财政、审计等部门", .source, "按照", "各自职责和有关规定", "对城市更新中的国有资金使用情况进行监督"⟩
theorem rule_4f5332f62436_38 (e : Evidence) :
    review check_4f5332f62436_38 e = .met ↔ fulfilled check_4f5332f62436_38 e :=
  met_iff check_4f5332f62436_38 e
example : tests check_4f5332f62436_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第十五条（节选）　在保护范围和周边建设控制地带内的各项建设活动，应当按照相关法律、法规执行。
遵照依据核对
-/
def check_3db002981768_15 : Rule := ⟨"在保护范围和周边建设控制地带内的各项建设活动，", .source, "按照", "相关法律、法规", "执行"⟩
theorem rule_3db002981768_15 (e : Evidence) :
    review check_3db002981768_15 e = .met ↔ fulfilled check_3db002981768_15 e :=
  met_iff check_3db002981768_15 e
example : tests check_3db002981768_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第七条（节选）　代表在出席本级人民代表大会会议前，应当采取多种方式开展调查研究，
明示途径核对
-/
def check_7c3410b654ad_7 : Rule := ⟨"代表在出席本级人民代表大会会议前，", .means, "采取", "多种方式", "开展调查研究"⟩
theorem rule_7c3410b654ad_7 (e : Evidence) :
    review check_7c3410b654ad_7 e = .met ↔ fulfilled check_7c3410b654ad_7 e :=
  met_iff check_7c3410b654ad_7 e
example : tests check_7c3410b654ad_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第十七条（节选）　承包合同订立、变更和终止的，县级人民政府农村土地承包主管部门、乡镇人民政府，应当按照农村土地承包经营权调查规程，组织开展土地承包经营权调查。
遵照依据核对
-/
def check_75338733373c_17 : Rule := ⟨"承包合同订立、变更和终止的，县级人民政府农村土地承包主管部门、乡镇人民政府，", .source, "按照", "农村土地承包经营权调查规程", "组织开展土地承包经营权调查"⟩
theorem rule_75338733373c_17 (e : Evidence) :
    review check_75338733373c_17 e = .met ↔ fulfilled check_75338733373c_17 e :=
  met_iff check_75338733373c_17 e
example : tests check_75338733373c_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十条（节选）　主任会议应当根据年度监督工作计划，将有关专项工作报告提请常务委员会会议进行满意度测评。
遵照依据核对
-/
def check_3b4db355cb08_10 : Rule := ⟨"主任会议", .source, "根据", "年度监督工作计划", "将有关专项工作报告提请常务委员会会议进行满意度测评"⟩
theorem rule_3b4db355cb08_10 (e : Evidence) :
    review check_3b4db355cb08_10 e = .met ↔ fulfilled check_3b4db355cb08_10 e :=
  met_iff check_3b4db355cb08_10 e
example : tests check_3b4db355cb08_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十五条（节选）　国防动员潜力专项统计调查应当采用信息化手段，使用统一的表格、软件系统和指标体系。
明示途径核对
-/
def check_c3ed34ecc74f_15 : Rule := ⟨"国防动员潜力专项统计调查", .means, "采用", "信息化手段", "使用统一的表格、软件系统和指标体系"⟩
theorem rule_c3ed34ecc74f_15 (e : Evidence) :
    review check_c3ed34ecc74f_15 e = .met ↔ fulfilled check_c3ed34ecc74f_15 e :=
  met_iff check_c3ed34ecc74f_15 e
example : tests check_c3ed34ecc74f_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十三条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织，应当结合各自的工作特点，采用多种方式，
结合情形核对
-/
def check_c3ed34ecc74f_43 : Rule := ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织，", .circumstance, "结合", "各自的工作特点", "采用多种方式"⟩
theorem rule_c3ed34ecc74f_43 (e : Evidence) :
    review check_c3ed34ecc74f_43 e = .met ↔ fulfilled check_c3ed34ecc74f_43 e :=
  met_iff check_c3ed34ecc74f_43 e
example : tests check_c3ed34ecc74f_43 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十五条（节选）　战时应当根据国防动员的需要和要求，遵守新闻宣传管理规定，
遵照依据核对
-/
def check_c3ed34ecc74f_45 : Rule := ⟨"战时", .source, "根据", "国防动员的需要和要求", "遵守新闻宣传管理规定"⟩
theorem rule_c3ed34ecc74f_45 (e : Evidence) :
    review check_c3ed34ecc74f_45 e = .met ↔ fulfilled check_c3ed34ecc74f_45 e :=
  met_iff check_c3ed34ecc74f_45 e
example : tests check_c3ed34ecc74f_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十六条（节选）　设区的市人民政府应当根据当地实际制定本行政区域地上附着物和青苗等的征收补偿标准，报省人民政府批准后执行。
遵照依据核对
-/
def check_d2a70db78af1_26 : Rule := ⟨"设区的市人民政府", .source, "根据", "当地实际制定本行政区域地上附着物和青苗等的征收补偿标准", "报省人民政府批准后执行"⟩
theorem rule_d2a70db78af1_26 (e : Evidence) :
    review check_d2a70db78af1_26 e = .met ↔ fulfilled check_d2a70db78af1_26 e :=
  met_iff check_d2a70db78af1_26 e
example : tests check_d2a70db78af1_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第三十条（节选）　县级以上人民政府及其有关部门、学校应当采取设立奖（助）学金、组织开展公益捐赠、减免相关费用等方式，帮助流动、留守儿童和贫困、残疾等适龄女性未成年人解决义务教育阶段的就学困难，
明示途径核对
-/
def check_fac3b17b4d69_30 : Rule := ⟨"县级以上人民政府及其有关部门、学校", .means, "采取", "设立奖（助）学金、组织开展公益捐赠、减免相关费用等方式", "帮助流动、留守儿童和贫困、残疾等适龄女性未成年人解决义务教育阶段的就学困难"⟩
theorem rule_fac3b17b4d69_30 (e : Evidence) :
    review check_fac3b17b4d69_30 e = .met ↔ fulfilled check_fac3b17b4d69_30 e :=
  met_iff check_fac3b17b4d69_30 e
example : tests check_fac3b17b4d69_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第九条（节选）　国家机关、社会团体、企业、事业单位、村（居）民委员会及其他组织，应当根据自身的特点开展科普工作。
遵照依据核对
-/
def check_af2c12cd3728_9 : Rule := ⟨"国家机关、社会团体、企业、事业单位、村（居）民委员会及其他组织，", .source, "根据", "自身的特点", "开展科普工作"⟩
theorem rule_af2c12cd3728_9 (e : Evidence) :
    review check_af2c12cd3728_9 e = .met ↔ fulfilled check_af2c12cd3728_9 e :=
  met_iff check_af2c12cd3728_9 e
example : tests check_af2c12cd3728_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第十五条（节选）　职业学校和职业培训机构的举办者应当按照法定条件和当地职业教育发展规划，确保占地面积、建筑面积、教师队伍、设施设备等方面达到设置标准，
遵照依据核对
-/
def check_aece02b685da_15 : Rule := ⟨"职业学校和职业培训机构的举办者", .source, "按照", "法定条件和当地职业教育发展规划", "确保占地面积、建筑面积、教师队伍、设施设备等方面达到设置标准"⟩
theorem rule_aece02b685da_15 (e : Evidence) :
    review check_aece02b685da_15 e = .met ↔ fulfilled check_aece02b685da_15 e :=
  met_iff check_aece02b685da_15 e
example : tests check_aece02b685da_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十九条（节选）　农村公共设施和有公共投资的移民搬迁、抗震改建、危房改造等工程，应当按照抗震设防要求和建筑抗震设计规范进行抗震设计和施工。
遵照依据核对
-/
def check_638e27c35494_29 : Rule := ⟨"农村公共设施和有公共投资的移民搬迁、抗震改建、危房改造等工程，", .source, "按照", "抗震设防要求和建筑抗震设计", "规范进行抗震设计和施工"⟩
theorem rule_638e27c35494_29 (e : Evidence) :
    review check_638e27c35494_29 e = .met ↔ fulfilled check_638e27c35494_29 e :=
  met_iff check_638e27c35494_29 e
example : tests check_638e27c35494_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十八条（节选）　各级机关应当采取技术上可行、经济上合理的措施，降低能源资源消耗，
明示途径核对
-/
def check_4f43aa8b1966_28 : Rule := ⟨"各级机关", .means, "采取", "技术上可行、经济上合理的措施", "降低能源资源消耗"⟩
theorem rule_4f43aa8b1966_28 (e : Evidence) :
    review check_4f43aa8b1966_28 e = .met ↔ fulfilled check_4f43aa8b1966_28 e :=
  met_iff check_4f43aa8b1966_28 e
example : tests check_4f43aa8b1966_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十条（节选）　森林公园建设应当按照森林公园总体规划进行，
遵照依据核对
-/
def check_11f5a6be7026_20 : Rule := ⟨"森林公园建设", .source, "按照", "森林公园总体规划", "进行"⟩
theorem rule_11f5a6be7026_20 (e : Evidence) :
    review check_11f5a6be7026_20 e = .met ↔ fulfilled check_11f5a6be7026_20 e :=
  met_iff check_11f5a6be7026_20 e
example : tests check_11f5a6be7026_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第十五条（节选）　设计单位及其注册执业人员，应当按照民用建筑节能强制性标准和可再生能源的利用要求进行设计。
遵照依据核对
-/
def check_fe8bf1208709_15 : Rule := ⟨"设计单位及其注册执业人员，", .source, "按照", "民用建筑节能强制性标准和可再生能源的利用要求", "进行设计"⟩
theorem rule_fe8bf1208709_15 (e : Evidence) :
    review check_fe8bf1208709_15 e = .met ↔ fulfilled check_fe8bf1208709_15 e :=
  met_iff check_fe8bf1208709_15 e
example : tests check_fe8bf1208709_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第十九条（节选）　城乡规划、建设项目和气候资源开发利用项目，应当与当地气候资源承载能力相适应，
适应关系核对
-/
def check_8722c52b9c5c_19 : Rule := ⟨"城乡规划、建设项目和气候资源开发利用项目，", .relation, "与", "当地气候资源承载能力", "相适应"⟩
theorem rule_8722c52b9c5c_19 (e : Evidence) :
    review check_8722c52b9c5c_19 e = .met ↔ fulfilled check_8722c52b9c5c_19 e :=
  met_iff check_8722c52b9c5c_19 e
example : tests check_8722c52b9c5c_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十三条（节选）　县级以上人民政府编制国民经济和社会发展规划时，应当根据本地水环境保护需要，
遵照依据核对
-/
def check_13905b1b4cad_13 : Rule := ⟨"县级以上人民政府编制国民经济和社会发展规划时，", .source, "根据", "本地水环境", "保护需要"⟩
theorem rule_13905b1b4cad_13 (e : Evidence) :
    review check_13905b1b4cad_13 e = .met ↔ fulfilled check_13905b1b4cad_13 e :=
  met_iff check_13905b1b4cad_13 e
example : tests check_13905b1b4cad_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第四十条（节选）　从事矿产资源开采的企业应当采取有效措施，推进矿井水综合利用和老窑水治理。
明示途径核对
-/
def check_13905b1b4cad_40 : Rule := ⟨"从事矿产资源开采的企业", .means, "采取", "有效措施", "推进矿井水综合利用和老窑水治理"⟩
theorem rule_13905b1b4cad_40 (e : Evidence) :
    review check_13905b1b4cad_40 e = .met ↔ fulfilled check_13905b1b4cad_40 e :=
  met_iff check_13905b1b4cad_40 e
example : tests check_13905b1b4cad_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第九条（节选）　规划的修改，必须按照规划编制程序经原批准机关批准。
遵照依据核对
-/
def check_1afa8a0a96d5_9 : Rule := ⟨"规划的修改，", .source, "按照", "规划", "编制程序经原批准机关批准"⟩
theorem rule_1afa8a0a96d5_9 (e : Evidence) :
    review check_1afa8a0a96d5_9 e = .met ↔ fulfilled check_1afa8a0a96d5_9 e :=
  met_iff check_1afa8a0a96d5_9 e
example : tests check_1afa8a0a96d5_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十八条（节选）　因批准征收、征用、占用林地而减少的永久性生态公益林地面积，应当按照占一补一的原则和划定程序进行调整补充，
遵照依据核对
-/
def check_52ff6c746df4_18 : Rule := ⟨"因批准征收、征用、占用林地而减少的永久性生态公益林地面积，", .source, "按照", "占一补一的原则和划定程序", "进行调整补充"⟩
theorem rule_52ff6c746df4_18 (e : Evidence) :
    review check_52ff6c746df4_18 e = .met ↔ fulfilled check_52ff6c746df4_18 e :=
  met_iff check_52ff6c746df4_18 e
example : tests check_52ff6c746df4_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府应当结合当地水资源的实际情况，统一调度开发流域地表水、地下水和引黄水，
结合情形核对
-/
def check_e47aae4d68ce_10 : Rule := ⟨"省人民政府和流域内设区的市、县（市、区）人民政府", .circumstance, "结合", "当地水资源的实际情况", "统一调度开发流域地表水、地下水和引黄水"⟩
theorem rule_e47aae4d68ce_10 (e : Evidence) :
    review check_e47aae4d68ce_10 e = .met ↔ fulfilled check_e47aae4d68ce_10 e :=
  met_iff check_e47aae4d68ce_10 e
example : tests check_e47aae4d68ce_10 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十二条（节选）　在汾河流域内从事农副产品加工、规模化畜禽养殖等生产活动的，应当采取有效措施，防止水污染。
明示途径核对
-/
def check_65a5093646bd_22 : Rule := ⟨"在汾河流域内从事农副产品加工、规模化畜禽养殖等生产活动的，", .means, "采取", "有效措施", "防止水污染"⟩
theorem rule_65a5093646bd_22 (e : Evidence) :
    review check_65a5093646bd_22 e = .met ↔ fulfilled check_65a5093646bd_22 e :=
  met_iff check_65a5093646bd_22 e
example : tests check_65a5093646bd_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十二条（节选）　汾河流域生态修复与保护综合规划应当与国民经济和社会发展规划以及土地利用总体规划、城乡规划、水资源综合规划、环境保护总体规划等相协调。
协调关系核对
-/
def check_900383ee45fc_12 : Rule := ⟨"汾河流域生态修复与保护综合规划", .relation, "与", "国民经济和社会发展规划以及土地利用总体规划、城乡规划、水资源综合规划、环境保护总体规划等", "相协调"⟩
theorem rule_900383ee45fc_12 (e : Evidence) :
    review check_900383ee45fc_12 e = .met ↔ fulfilled check_900383ee45fc_12 e :=
  met_iff check_900383ee45fc_12 e
example : tests check_900383ee45fc_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第三十九条（节选）　旅游资源的开发与利用应当与当地生态环境相协调。
协调关系核对
-/
def check_900383ee45fc_39 : Rule := ⟨"旅游资源的开发与利用", .relation, "与", "当地生态环境", "相协调"⟩
theorem rule_900383ee45fc_39 (e : Evidence) :
    review check_900383ee45fc_39 e = .met ↔ fulfilled check_900383ee45fc_39 e :=
  met_iff check_900383ee45fc_39 e
example : tests check_900383ee45fc_39 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十条（节选）　机关、团体、企业、事业等单位应当采取多种形式开展消防宣传教育培训。
明示途径核对
-/
def check_926a84e4ae54_40 : Rule := ⟨"机关、团体、企业、事业等单位", .means, "采取", "多种形式", "开展消防宣传教育培训"⟩
theorem rule_926a84e4ae54_40 (e : Evidence) :
    review check_926a84e4ae54_40 e = .met ↔ fulfilled check_926a84e4ae54_40 e :=
  met_iff check_926a84e4ae54_40 e
example : tests check_926a84e4ae54_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十二条（节选）　消防协会应当依照法律法规和协会章程开展消防学术交流和消防宣传教育，
遵照依据核对
-/
def check_926a84e4ae54_42 : Rule := ⟨"消防协会", .source, "依照", "法律法规和协会章程", "开展消防学术交流和消防宣传教育"⟩
theorem rule_926a84e4ae54_42 (e : Evidence) :
    review check_926a84e4ae54_42 e = .met ↔ fulfilled check_926a84e4ae54_42 e :=
  met_iff check_926a84e4ae54_42 e
example : tests check_926a84e4ae54_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十一条（节选）　湿地保护规划应当与流域综合规划、防洪规划等相衔接。
衔接关系核对
-/
def check_fc7b5e9e58a3_11 : Rule := ⟨"湿地保护规划", .relation, "与", "流域综合规划、防洪规划等", "相衔接"⟩
theorem rule_fc7b5e9e58a3_11 (e : Evidence) :
    review check_fc7b5e9e58a3_11 e = .met ↔ fulfilled check_fc7b5e9e58a3_11 e :=
  met_iff check_fc7b5e9e58a3_11 e
example : tests check_fc7b5e9e58a3_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二十三条（节选）　在业主、业主大会选聘物业服务企业之前，建设单位应当按照国家和本省有关规定选聘物业服务企业，
遵照依据核对
-/
def check_17b1f4937134_23 : Rule := ⟨"在业主、业主大会选聘物业服务企业之前，建设单位", .source, "按照", "国家和本省有关规定", "选聘物业服务企业"⟩
theorem rule_17b1f4937134_23 (e : Evidence) :
    review check_17b1f4937134_23 e = .met ↔ fulfilled check_17b1f4937134_23 e :=
  met_iff check_17b1f4937134_23 e
example : tests check_17b1f4937134_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二十四条（节选）　住宅物业的建设单位应当通过招标投标的方式选聘物业服务企业；
明示途径核对
-/
def check_17b1f4937134_24 : Rule := ⟨"住宅物业的建设单位", .means, "通过", "招标投标的方式", "选聘物业服务企业"⟩
theorem rule_17b1f4937134_24 (e : Evidence) :
    review check_17b1f4937134_24 e = .met ↔ fulfilled check_17b1f4937134_24 e :=
  met_iff check_17b1f4937134_24 e
example : tests check_17b1f4937134_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第四十四条（节选）　开展地下勘探、采矿、工程降排水、地下空间的开发利用等可能干扰地下含水层的活动的，应当采取防护性措施，防止地下水污染。
明示途径核对
-/
def check_56943767deaf_44 : Rule := ⟨"开展地下勘探、采矿、工程降排水、地下空间的开发利用等可能干扰地下含水层的活动的，", .means, "采取", "防护性措施", "防止地下水污染"⟩
theorem rule_56943767deaf_44 (e : Evidence) :
    review check_56943767deaf_44 e = .met ↔ fulfilled check_56943767deaf_44 e :=
  met_iff check_56943767deaf_44 e
example : tests check_56943767deaf_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第二十一条（节选）　负责知识产权保护的部门和商务、文化和旅游等部门应当采取措施，支持文化传承、文化产业、新型文化业态等方面知识产权的创造和保护，
明示途径核对
-/
def check_89a4654f3225_21 : Rule := ⟨"负责知识产权保护的部门和商务、文化和旅游等部门", .means, "采取", "措施", "支持文化传承、文化产业、新型文化业态等方面知识产权的创造和保护"⟩
theorem rule_89a4654f3225_21 (e : Evidence) :
    review check_89a4654f3225_21 e = .met ↔ fulfilled check_89a4654f3225_21 e :=
  met_iff check_89a4654f3225_21 e
example : tests check_89a4654f3225_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十条（节选）　广告经营者、发布者对涉及知识产权的广告应当按照有关法律、法规查验有关证明文件，核实知识产权权属情况。
遵照依据核对
-/
def check_89a4654f3225_30 : Rule := ⟨"广告经营者、发布者对涉及知识产权的广告", .source, "按照", "有关法律、法规查验有关证明文件", "核实知识产权权属情况"⟩
theorem rule_89a4654f3225_30 (e : Evidence) :
    review check_89a4654f3225_30 e = .met ↔ fulfilled check_89a4654f3225_30 e :=
  met_iff check_89a4654f3225_30 e
example : tests check_89a4654f3225_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十四条（节选）　机场、车站、码头、广场、公园、景区、娱乐场所、经营服务场所等公共场所和道路、公共交通工具的经营者、管理者应当根据实际情况设立禁毒警示标语，
遵照依据核对
-/
def check_71629d58bdc4_14 : Rule := ⟨"机场、车站、码头、广场、公园、景区、娱乐场所、经营服务场所等公共场所和道路、公共交通工具的经营者、管理者", .source, "根据", "实际情况", "设立禁毒警示标语"⟩
theorem rule_71629d58bdc4_14 (e : Evidence) :
    review check_71629d58bdc4_14 e = .met ↔ fulfilled check_71629d58bdc4_14 e :=
  met_iff check_71629d58bdc4_14 e
example : tests check_71629d58bdc4_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门，应当根据各自职责和业务范围，合理划分监测区域，
遵照依据核对
-/
def check_3b529a425401_31 : Rule := ⟨"县级以上人民政府及其有关部门，", .source, "根据", "各自职责和业务范围", "合理划分监测区域"⟩
theorem rule_3b529a425401_31 (e : Evidence) :
    review check_3b529a425401_31 e = .met ↔ fulfilled check_3b529a425401_31 e :=
  met_iff check_3b529a425401_31 e
example : tests check_3b529a425401_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十条（节选）　红十字会财产的使用应当与红十字会宗旨相一致，
一致关系核对
-/
def check_ff18f64d3188_20 : Rule := ⟨"红十字会财产的使用", .relation, "与", "红十字会宗旨", "相一致"⟩
theorem rule_ff18f64d3188_20 (e : Evidence) :
    review check_ff18f64d3188_20 e = .met ↔ fulfilled check_ff18f64d3188_20 e :=
  met_iff check_ff18f64d3188_20 e
example : tests check_ff18f64d3188_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十条（节选）　省、设区的市人民政府负责固定资产投资项目审批的部门应当按照管理权限，对未完成节能目标的地区，
遵照依据核对
-/
def check_97994a3462b1_10 : Rule := ⟨"省、设区的市人民政府负责固定资产投资项目审批的部门", .source, "按照", "管理权限", "对未完成节能目标的地区"⟩
theorem rule_97994a3462b1_10 (e : Evidence) :
    review check_97994a3462b1_10 e = .met ↔ fulfilled check_97994a3462b1_10 e :=
  met_iff check_97994a3462b1_10 e
example : tests check_97994a3462b1_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十八条（节选）　通信设施施工单位应当按照国家有关标准和设计要求组织施工，
遵照依据核对
-/
def check_c877cf91a0ca_18 : Rule := ⟨"通信设施施工单位", .source, "按照", "国家有关标准和设计要求", "组织施工"⟩
theorem rule_c877cf91a0ca_18 (e : Evidence) :
    review check_c877cf91a0ca_18 e = .met ↔ fulfilled check_c877cf91a0ca_18 e :=
  met_iff check_c877cf91a0ca_18 e
example : tests check_c877cf91a0ca_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第二十九条（节选）　图书馆、文化馆（站）、博物馆、科技馆、美术馆等公共文化服务机构和非物质文化遗产保护研究机构、非物质文化遗产馆，应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示等活动。
遵照依据核对
-/
def check_44f8e6b58630_29 : Rule := ⟨"图书馆、文化馆（站）、博物馆、科技馆、美术馆等公共文化服务机构和非物质文化遗产保护研究机构、非物质文化遗产馆，", .source, "根据", "各自业务范围", "开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示等活动"⟩
theorem rule_44f8e6b58630_29 (e : Evidence) :
    review check_44f8e6b58630_29 e = .met ↔ fulfilled check_44f8e6b58630_29 e :=
  met_iff check_44f8e6b58630_29 e
example : tests check_44f8e6b58630_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第九条（节选）　教育机构食堂应当根据学生的性别、年龄、民族、地域、体质情况改进供餐方式，满足不同学生群体的餐饮需求，
遵照依据核对
-/
def check_d1ab33cc2c2b_9 : Rule := ⟨"教育机构食堂", .source, "根据", "学生的性别、年龄、民族、地域、体质情况改进供餐方式", "满足不同学生群体的餐饮需求"⟩
theorem rule_d1ab33cc2c2b_9 (e : Evidence) :
    review check_d1ab33cc2c2b_9 e = .met ↔ fulfilled check_d1ab33cc2c2b_9 e :=
  met_iff check_d1ab33cc2c2b_9 e
example : tests check_d1ab33cc2c2b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第三十五条（节选）　开展城市新区建设、旧城区改造和市政基础设施建设等，应当按照海绵城市建设要求，因地制宜规划、建设雨水滞渗、净化、利用和调蓄设施。
遵照依据核对
-/
def check_e0ce3311300c_35 : Rule := ⟨"开展城市新区建设、旧城区改造和市政基础设施建设等，", .source, "按照", "海绵城市建设要求", "因地制宜规划、建设雨水滞渗、净化、利用和调蓄设施"⟩
theorem rule_e0ce3311300c_35 (e : Evidence) :
    review check_e0ce3311300c_35 e = .met ↔ fulfilled check_e0ce3311300c_35 e :=
  met_iff check_e0ce3311300c_35 e
example : tests check_e0ce3311300c_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
