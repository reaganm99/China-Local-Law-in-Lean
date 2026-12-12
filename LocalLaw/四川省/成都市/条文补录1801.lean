import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十五条（节选）　本市人民政府、人民法院和人民检察院应当按照各自职责，推动完善本市知识产权保护体系，
依明示要求办理
-/
def check_aafa900937ca_65 : Rule := ⟨"本市人民政府、人民法院和人民检察院", .instruction, "按照各自职责", "推动完善本市知识产权保护体系"⟩
theorem rule_aafa900937ca_65 (e : Evidence) :
    review check_aafa900937ca_65 e = .missing ↔ gap check_aafa900937ca_65 e :=
  gap_iff check_aafa900937ca_65 e
example : tests check_aafa900937ca_65 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当结合实际，组织开展各类体育活动。
结合特定情况办理
-/
def check_96e70077625b_5 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .consider, "结合实际", "组织开展各类体育活动"⟩
theorem rule_96e70077625b_5 (e : Evidence) :
    review check_96e70077625b_5 e = .missing ↔ gap check_96e70077625b_5 e :=
  gap_iff check_96e70077625b_5 e
example : tests check_96e70077625b_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十四条（节选）　镇人民政府、街道办事处以及村（居）民委员会应当结合实际，组织开展具有地方特色的全民健身活动。
结合特定情况办理
-/
def check_96e70077625b_14 : Rule := ⟨"镇人民政府、街道办事处以及村（居）民委员会", .consider, "结合实际", "组织开展具有地方特色的全民健身活动"⟩
theorem rule_96e70077625b_14 (e : Evidence) :
    review check_96e70077625b_14 e = .missing ↔ gap check_96e70077625b_14 e :=
  gap_iff check_96e70077625b_14 e
example : tests check_96e70077625b_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十一条（节选）　市和县（市、区）人民政府应当按照国家有关规定，推动土地混合开发利用和用途依法合理转换，
依明示要求办理
-/
def check_81eb5e09953f_21 : Rule := ⟨"市和县（市、区）人民政府", .instruction, "按照国家有关规定", "推动土地混合开发利用和用途依法合理转换"⟩
theorem rule_81eb5e09953f_21 (e : Evidence) :
    review check_81eb5e09953f_21 e = .missing ↔ gap check_81eb5e09953f_21 e :=
  gap_iff check_81eb5e09953f_21 e
example : tests check_81eb5e09953f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十二条（节选）　市公厕管理部门应当根据国家和四川省的有关规定，制定本行业公厕的保洁、维护等管理规范，
依明示要求办理
-/
def check_a88d2e34a41d_22 : Rule := ⟨"市公厕管理部门", .instruction, "根据国家和四川省的有关规定", "制定本行业公厕的保洁、维护等管理规范"⟩
theorem rule_a88d2e34a41d_22 (e : Evidence) :
    review check_a88d2e34a41d_22 e = .missing ↔ gap check_a88d2e34a41d_22 e :=
  gap_iff check_a88d2e34a41d_22 e
example : tests check_a88d2e34a41d_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十二条（节选）　市、区（市）县房产主管部门应当根据历史建筑的现状和保护要求，组织编制年度保护修缮计划，
依明示要求办理
-/
def check_25e98c4a04dc_32 : Rule := ⟨"市、区（市）县房产主管部门", .instruction, "根据历史建筑的现状和保护要求", "组织编制年度保护修缮计划"⟩
theorem rule_25e98c4a04dc_32 (e : Evidence) :
    review check_25e98c4a04dc_32 e = .missing ↔ gap check_25e98c4a04dc_32 e :=
  gap_iff check_25e98c4a04dc_32 e
example : tests check_25e98c4a04dc_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十四条（节选）　古树名木主管部门应当结合古树名木资源普查情况，完善古树后续资源档案，
结合特定情况办理
-/
def check_986f4c53a5f9_14 : Rule := ⟨"古树名木主管部门", .consider, "结合古树名木资源普查情况", "完善古树后续资源档案"⟩
theorem rule_986f4c53a5f9_14 (e : Evidence) :
    review check_986f4c53a5f9_14 e = .missing ↔ gap check_986f4c53a5f9_14 e :=
  gap_iff check_986f4c53a5f9_14 e
example : tests check_986f4c53a5f9_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十条（节选）　规划和自然资源主管部门在组织编制控制性详细规划时，应当根据城市总体规划和绿地系统规划，提出不同类型绿地的用地界限，
依明示要求办理
-/
def check_09c8087cfe6e_10 : Rule := ⟨"规划和自然资源主管部门在组织编制控制性详细规划时，", .instruction, "根据城市总体规划和绿地系统规划", "提出不同类型绿地的用地界限"⟩
theorem rule_09c8087cfe6e_10 (e : Evidence) :
    review check_09c8087cfe6e_10 e = .missing ↔ gap check_09c8087cfe6e_10 e :=
  gap_iff check_09c8087cfe6e_10 e
example : tests check_09c8087cfe6e_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_13842227fe27_31 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_13842227fe27_31 (e : Evidence) :
    review check_13842227fe27_31 e = .missing ↔ gap check_13842227fe27_31 e :=
  gap_iff check_13842227fe27_31 e
example : tests check_13842227fe27_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十五条（节选）　城乡规划主管部门应当依据控制性详细规划及规划管理技术规定，提出规划条件，
依明示要求办理
-/
def check_e8fa2328d344_35 : Rule := ⟨"城乡规划主管部门", .instruction, "依据控制性详细规划及规划管理技术规定", "提出规划条件"⟩
theorem rule_e8fa2328d344_35 (e : Evidence) :
    review check_e8fa2328d344_35 e = .missing ↔ gap check_e8fa2328d344_35 e :=
  gap_iff check_e8fa2328d344_35 e
example : tests check_e8fa2328d344_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十八条（节选）　城市规划区、镇（乡）场镇规划区内集体建设用地上的建设项目，城乡规划主管部门应当依据控制性详细规划确定的用地性质等要求，提出规划条件。
依明示要求办理
-/
def check_e8fa2328d344_38 : Rule := ⟨"城市规划区、镇（乡）场镇规划区内集体建设用地上的建设项目，城乡规划主管部门", .instruction, "依据控制性详细规划确定的用地性质等要求", "提出规划条件"⟩
theorem rule_e8fa2328d344_38 (e : Evidence) :
    review check_e8fa2328d344_38 e = .missing ↔ gap check_e8fa2328d344_38 e :=
  gap_iff check_e8fa2328d344_38 e
example : tests check_e8fa2328d344_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十条（节选）　排水主管部门应当根据排水与污水处理设施建设推进情况，制定临时应急污水处理设施退出计划，
根据实际情况办理
-/
def check_c61c57343173_30 : Rule := ⟨"排水主管部门", .circumstance, "根据排水与污水处理设施建设推进情况", "制定临时应急污水处理设施退出计划"⟩
theorem rule_c61c57343173_30 (e : Evidence) :
    review check_c61c57343173_30 e = .missing ↔ gap check_c61c57343173_30 e :=
  gap_iff check_c61c57343173_30 e
example : tests check_c61c57343173_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十一条（节选）　石化、医药、涂料制造等使用有机溶剂的企业应当按照有关规定，依法加强挥发性有机物的无组织排放管控，
依明示要求办理
-/
def check_e5d34c41c2db_31 : Rule := ⟨"石化、医药、涂料制造等使用有机溶剂的企业", .instruction, "按照有关规定", "依法加强挥发性有机物的无组织排放管控"⟩
theorem rule_e5d34c41c2db_31 (e : Evidence) :
    review check_e5d34c41c2db_31 e = .missing ↔ gap check_e5d34c41c2db_31 e :=
  gap_iff check_e5d34c41c2db_31 e
example : tests check_e5d34c41c2db_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十三条（节选）　市和区（市）县人民政府应当根据本市大气环境质量改善目标发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案，确定管控时间、管控范围、管控单位名单等措施。
依明示要求办理
-/
def check_e5d34c41c2db_43 : Rule := ⟨"市和区（市）县人民政府", .instruction, "根据本市大气环境质量改善目标发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案", "确定管控时间、管控范围、管控单位名单等措施"⟩
theorem rule_e5d34c41c2db_43 (e : Evidence) :
    review check_e5d34c41c2db_43 e = .missing ↔ gap check_e5d34c41c2db_43 e :=
  gap_iff check_e5d34c41c2db_43 e
example : tests check_e5d34c41c2db_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第九条（节选）　市和区(市)县人民政府所属部门应当按照各自的职责分工，协调配合，
依明示要求办理
-/
def check_b038cac912cf_9 : Rule := ⟨"市和区(市)县人民政府所属部门", .instruction, "按照各自的职责分工", "协调配合"⟩
theorem rule_b038cac912cf_9 (e : Evidence) :
    review check_b038cac912cf_9 e = .missing ↔ gap check_b038cac912cf_9 e :=
  gap_iff check_b038cac912cf_9 e
example : tests check_b038cac912cf_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十五条（节选）　市和区(市)县人民政府应当按照优势互补、互惠共赢的原则，建立跨区域人力资源合作机制。
依明示要求办理
-/
def check_b038cac912cf_15 : Rule := ⟨"市和区(市)县人民政府", .instruction, "按照优势互补、互惠共赢的原则", "建立跨区域人力资源合作机制"⟩
theorem rule_b038cac912cf_15 (e : Evidence) :
    review check_b038cac912cf_15 e = .missing ↔ gap check_b038cac912cf_15 e :=
  gap_iff check_b038cac912cf_15 e
example : tests check_b038cac912cf_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十五条（节选）　机场、车站、大型商场、文化娱乐、旅游景区（点）及其他人流集散场所，应当按照环境卫生设施设置规定和标准，配套建设公共厕所和其他环境卫生设施。
依明示要求办理
-/
def check_20990d653258_45 : Rule := ⟨"机场、车站、大型商场、文化娱乐、旅游景区（点）及其他人流集散场所，", .instruction, "按照环境卫生设施设置规定和标准", "配套建设公共厕所和其他环境卫生设施"⟩
theorem rule_20990d653258_45 (e : Evidence) :
    review check_20990d653258_45 e = .missing ↔ gap check_20990d653258_45 e :=
  gap_iff check_20990d653258_45 e
example : tests check_20990d653258_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十一条（节选）　市政工程设施主管部门应当按照便民利民的原则，合理设置占道、挖掘许可的范围和时间，
依明示要求办理
-/
def check_9d62371b0773_21 : Rule := ⟨"市政工程设施主管部门", .instruction, "按照便民利民的原则", "合理设置占道、挖掘许可的范围和时间"⟩
theorem rule_9d62371b0773_21 (e : Evidence) :
    review check_9d62371b0773_21 e = .missing ↔ gap check_9d62371b0773_21 e :=
  gap_iff check_9d62371b0773_21 e
example : tests check_9d62371b0773_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十一条（节选）　国家机关、企业事业单位、人民团体和社会组织应当根据本行业、本单位特点，制定和完善文明服务规范，
根据实际情况办理
-/
def check_fb6b8ec3676f_31 : Rule := ⟨"国家机关、企业事业单位、人民团体和社会组织", .circumstance, "根据本行业、本单位特点", "制定和完善文明服务规范"⟩
theorem rule_fb6b8ec3676f_31 (e : Evidence) :
    review check_fb6b8ec3676f_31 e = .missing ↔ gap check_fb6b8ec3676f_31 e :=
  gap_iff check_fb6b8ec3676f_31 e
example : tests check_fb6b8ec3676f_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十三条（节选）　商场、医院、图书音像制品店等公共场所电梯的设置、使用、维护，应当根据未成年人的特点，采取设置安全警示等防护措施。
根据实际情况办理
-/
def check_999769ae7558_53 : Rule := ⟨"商场、医院、图书音像制品店等公共场所电梯的设置、使用、维护，", .circumstance, "根据未成年人的特点", "采取设置安全警示等防护措施"⟩
theorem rule_999769ae7558_53 (e : Evidence) :
    review check_999769ae7558_53 e = .missing ↔ gap check_999769ae7558_53 e :=
  gap_iff check_999769ae7558_53 e
example : tests check_999769ae7558_53 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第十六条（节选）　工会、共青团、妇联等人民团体，应当结合自身特点，加强对职工、青少年、妇女等群体的法制宣传教育。
结合特定情况办理
-/
def check_f7b7ac4345d5_16 : Rule := ⟨"工会、共青团、妇联等人民团体，", .consider, "结合自身特点", "加强对职工、青少年、妇女等群体的法制宣传教育"⟩
theorem rule_f7b7ac4345d5_16 (e : Evidence) :
    review check_f7b7ac4345d5_16 e = .missing ↔ gap check_f7b7ac4345d5_16 e :=
  gap_iff check_f7b7ac4345d5_16 e
example : tests check_f7b7ac4345d5_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十八条（节选）　市和县（市、区）人民政府应当按照国家相关标准，统筹辖区内消防安全布局以及消防站、消防供水、消防通信、消防车通道、消防装备等公共消防设施的规划建设。
依明示要求办理
-/
def check_1fe73089caaf_28 : Rule := ⟨"市和县（市、区）人民政府", .instruction, "按照国家相关标准", "统筹辖区内消防安全布局以及消防站、消防供水、消防通信、消防车通道、消防装备等公共消防设施的规划建设"⟩
theorem rule_1fe73089caaf_28 (e : Evidence) :
    review check_1fe73089caaf_28 e = .missing ↔ gap check_1fe73089caaf_28 e :=
  gap_iff check_1fe73089caaf_28 e
example : tests check_1fe73089caaf_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十一条（节选）　市和区（市）县人民政府应当按照业主自愿、政府引导的原则，依法推动既有住宅增设电梯。
依明示要求办理
-/
def check_82d30cd49249_81 : Rule := ⟨"市和区（市）县人民政府", .instruction, "按照业主自愿、政府引导的原则", "依法推动既有住宅增设电梯"⟩
theorem rule_82d30cd49249_81 (e : Evidence) :
    review check_82d30cd49249_81 e = .missing ↔ gap check_82d30cd49249_81 e :=
  gap_iff check_82d30cd49249_81 e
example : tests check_82d30cd49249_81 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十七条（节选）　新建、改建、扩建项目，开发建设单位应当按照国家和省市标准，配套建设生活垃圾分类设施，
依明示要求办理
-/
def check_2a90d6335968_17 : Rule := ⟨"新建、改建、扩建项目，开发建设单位", .instruction, "按照国家和省市标准", "配套建设生活垃圾分类设施"⟩
theorem rule_2a90d6335968_17 (e : Evidence) :
    review check_2a90d6335968_17 e = .missing ↔ gap check_2a90d6335968_17 e :=
  gap_iff check_2a90d6335968_17 e
example : tests check_2a90d6335968_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十三条（节选）　市场监管部门应当按照限制商品过度包装的相关国家标准，做好产品包装物减量的监督管理工作。
依明示要求办理
-/
def check_2a90d6335968_23 : Rule := ⟨"市场监管部门", .instruction, "按照限制商品过度包装的相关国家标准", "做好产品包装物减量的监督管理工作"⟩
theorem rule_2a90d6335968_23 (e : Evidence) :
    review check_2a90d6335968_23 e = .missing ↔ gap check_2a90d6335968_23 e :=
  gap_iff check_2a90d6335968_23 e
example : tests check_2a90d6335968_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十六条（节选）　社区发展治理、规划和自然资源、住建、城市管理、民政、商务、公园城市、外事等部门应当依据居民需求，实施社区有机更新，
根据实际情况办理
-/
def check_67152250d4cb_16 : Rule := ⟨"社区发展治理、规划和自然资源、住建、城市管理、民政、商务、公园城市、外事等部门", .circumstance, "依据居民需求", "实施社区有机更新"⟩
theorem rule_67152250d4cb_16 (e : Evidence) :
    review check_67152250d4cb_16 e = .missing ↔ gap check_67152250d4cb_16 e :=
  gap_iff check_67152250d4cb_16 e
example : tests check_67152250d4cb_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十八条（节选）　各产业功能区管理机构应当按照产业功能区总体规划，组织编制和实施产业社区规划，
依明示要求办理
-/
def check_67152250d4cb_18 : Rule := ⟨"各产业功能区管理机构", .instruction, "按照产业功能区总体规划", "组织编制和实施产业社区规划"⟩
theorem rule_67152250d4cb_18 (e : Evidence) :
    review check_67152250d4cb_18 e = .missing ↔ gap check_67152250d4cb_18 e :=
  gap_iff check_67152250d4cb_18 e
example : tests check_67152250d4cb_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十六条（节选）　利用财政性资金设立的科学技术研究开发机构和高等院校应当根据经济社会发展需要，开展基础性、应用性、公益性科学技术研究，
根据实际情况办理
-/
def check_dc9e860d555c_16 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构和高等院校", .circumstance, "根据经济社会发展需要", "开展基础性、应用性、公益性科学技术研究"⟩
theorem rule_dc9e860d555c_16 (e : Evidence) :
    review check_dc9e860d555c_16 e = .missing ↔ gap check_dc9e860d555c_16 e :=
  gap_iff check_dc9e860d555c_16 e
example : tests check_dc9e860d555c_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十五条（节选）　市教育、人社行政主管部门应当根据国家相关规定，制定符合职业教育特点的专(兼)职教师资格标准、专业技术职务(职称)评聘办法，
依明示要求办理
-/
def check_76cf1a8fa0d1_15 : Rule := ⟨"市教育、人社行政主管部门", .instruction, "根据国家相关规定", "制定符合职业教育特点的专(兼)职教师资格标准、专业技术职务(职称)评聘办法"⟩
theorem rule_76cf1a8fa0d1_15 (e : Evidence) :
    review check_76cf1a8fa0d1_15 e = .missing ↔ gap check_76cf1a8fa0d1_15 e :=
  gap_iff check_76cf1a8fa0d1_15 e
example : tests check_76cf1a8fa0d1_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十七条（节选）　市教育、人社行政主管部门应当根据本市产业发展和人力资源市场需求，制定年度招生计划。
根据实际情况办理
-/
def check_76cf1a8fa0d1_17 : Rule := ⟨"市教育、人社行政主管部门", .circumstance, "根据本市产业发展和人力资源市场需求", "制定年度招生计划"⟩
theorem rule_76cf1a8fa0d1_17 (e : Evidence) :
    review check_76cf1a8fa0d1_17 e = .missing ↔ gap check_76cf1a8fa0d1_17 e :=
  gap_iff check_76cf1a8fa0d1_17 e
example : tests check_76cf1a8fa0d1_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十八条（节选）　市和区(市)县人民政府应当根据国家有关规定，鼓励和支持职业教育集团的发展。
依明示要求办理
-/
def check_76cf1a8fa0d1_38 : Rule := ⟨"市和区(市)县人民政府", .instruction, "根据国家有关规定", "鼓励和支持职业教育集团的发展"⟩
theorem rule_76cf1a8fa0d1_38 (e : Evidence) :
    review check_76cf1a8fa0d1_38 e = .missing ↔ gap check_76cf1a8fa0d1_38 e :=
  gap_iff check_76cf1a8fa0d1_38 e
example : tests check_76cf1a8fa0d1_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十条（节选）　行业协会、重点企业、职业院校应当按照平等自愿、互惠互利、共同发展的原则，制定职业教育集团章程，
依明示要求办理
-/
def check_76cf1a8fa0d1_40 : Rule := ⟨"行业协会、重点企业、职业院校", .instruction, "按照平等自愿、互惠互利、共同发展的原则", "制定职业教育集团章程"⟩
theorem rule_76cf1a8fa0d1_40 (e : Evidence) :
    review check_76cf1a8fa0d1_40 e = .missing ↔ gap check_76cf1a8fa0d1_40 e :=
  gap_iff check_76cf1a8fa0d1_40 e
example : tests check_76cf1a8fa0d1_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十六条（节选）　市和区（市）县人民政府应当根据经济社会可持续发展需要，规划建设本区域的备用水源，
根据实际情况办理
-/
def check_316db6803b46_16 : Rule := ⟨"市和区（市）县人民政府", .circumstance, "根据经济社会可持续发展需要", "规划建设本区域的备用水源"⟩
theorem rule_316db6803b46_16 (e : Evidence) :
    review check_316db6803b46_16 e = .missing ↔ gap check_316db6803b46_16 e :=
  gap_iff check_316db6803b46_16 e
example : tests check_316db6803b46_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
