import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十七条（节选）　市人民政府有关部门应当根据国家自主创新战略和首都科学发展需要，定期发布一批关键核心技术研发和重大科技成果产业化与应用示范项目，
根据实际情况办理
-/
def check_735b9808b856_27 : Rule := ⟨"市人民政府有关部门", .circumstance, "根据国家自主创新战略和首都科学发展需要", "定期发布一批关键核心技术研发和重大科技成果产业化与应用示范项目"⟩
theorem rule_735b9808b856_27 (e : Evidence) :
    review check_735b9808b856_27 e = .missing ↔ gap check_735b9808b856_27 e :=
  gap_iff check_735b9808b856_27 e
example : tests check_735b9808b856_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十九条（节选）　市和区、县人民政府应当根据示范区发展规划纲要的要求，统筹示范区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用。
依明示要求办理
-/
def check_735b9808b856_49 : Rule := ⟨"市和区、县人民政府", .instruction, "根据示范区发展规划纲要的要求", "统筹示范区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用"⟩
theorem rule_735b9808b856_49 (e : Evidence) :
    review check_735b9808b856_49 e = .missing ↔ gap check_735b9808b856_49 e :=
  gap_iff check_735b9808b856_49 e
example : tests check_735b9808b856_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六十三条（节选）　城市副中心应当根据现代化首都都市圈分工，推进通州区与天津市武清区、河北省廊坊市周边地区一体化发展。
依明示要求办理
-/
def check_a6bfe7439702_63 : Rule := ⟨"城市副中心", .instruction, "根据现代化首都都市圈分工", "推进通州区与天津市武清区、河北省廊坊市周边地区一体化发展"⟩
theorem rule_a6bfe7439702_63 (e : Evidence) :
    review check_a6bfe7439702_63 e = .missing ↔ gap check_a6bfe7439702_63 e :=
  gap_iff check_a6bfe7439702_63 e
example : tests check_a6bfe7439702_63 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第八条（节选）　企业、事业单位应当根据继续教育规划、本单位发展目标和工作需要以及不同层次专业技术人员素质提高的要求，制定年度计划和管理制度，
依明示要求办理
-/
def check_fb856ee4d24c_8 : Rule := ⟨"企业、事业单位", .instruction, "根据继续教育规划、本单位发展目标和工作需要以及不同层次专业技术人员素质提高的要求", "制定年度计划和管理制度"⟩
theorem rule_fb856ee4d24c_8 (e : Evidence) :
    review check_fb856ee4d24c_8 e = .missing ↔ gap check_fb856ee4d24c_8 e :=
  gap_iff check_fb856ee4d24c_8 e
example : tests check_fb856ee4d24c_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五条（节选）　发展和改革、教育、科技、经济和信息化、民政、财政、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理、统计、知识产权、医疗保障、药品监督管理等部门应当按照各自工作职责，做好与中医药有关的工作。
依明示要求办理
-/
def check_45fd5cbb52ca_5 : Rule := ⟨"发展和改革、教育、科技、经济和信息化、民政、财政、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理、统计、知识产权、医疗保障、药品监督管理等部门", .instruction, "按照各自工作职责", "做好与中医药有关的工作"⟩
theorem rule_45fd5cbb52ca_5 (e : Evidence) :
    review check_45fd5cbb52ca_5 e = .missing ↔ gap check_45fd5cbb52ca_5 e :=
  gap_iff check_45fd5cbb52ca_5 e
example : tests check_45fd5cbb52ca_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十五条（节选）　市、相关区人民政府应当按照绿化隔离地区建设发展相关规划要求，统筹非建设空间与建设空间，
依明示要求办理
-/
def check_9233738b5baf_15 : Rule := ⟨"市、相关区人民政府", .instruction, "按照绿化隔离地区建设发展相关规划要求", "统筹非建设空间与建设空间"⟩
theorem rule_9233738b5baf_15 (e : Evidence) :
    review check_9233738b5baf_15 e = .missing ↔ gap check_9233738b5baf_15 e :=
  gap_iff check_9233738b5baf_15 e
example : tests check_9233738b5baf_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十七条（节选）　乡镇人民政府、村民委员会应当按照本市公共文化服务有关规定，建设乡镇综合文化中心、村综合文化室，
依明示要求办理
-/
def check_9233738b5baf_37 : Rule := ⟨"乡镇人民政府、村民委员会", .instruction, "按照本市公共文化服务有关规定", "建设乡镇综合文化中心、村综合文化室"⟩
theorem rule_9233738b5baf_37 (e : Evidence) :
    review check_9233738b5baf_37 e = .missing ↔ gap check_9233738b5baf_37 e :=
  gap_iff check_9233738b5baf_37 e
example : tests check_9233738b5baf_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十三条（节选）　司法行政部门应当根据信访工作需要，组织律师采取多种形式为信访人提供法律咨询服务。
根据实际情况办理
-/
def check_dc11849470fc_13 : Rule := ⟨"司法行政部门", .circumstance, "根据信访工作需要", "组织律师采取多种形式为信访人提供法律咨询服务"⟩
theorem rule_dc11849470fc_13 (e : Evidence) :
    review check_dc11849470fc_13 e = .missing ↔ gap check_dc11849470fc_13 e :=
  gap_iff check_dc11849470fc_13 e
example : tests check_dc11849470fc_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十九条（节选）　工会、共青团、妇联、残联等社会团体应当结合自身特点，组织成员开展全民健身活动。
结合特定情况办理
-/
def check_a0ef8dd9b933_29 : Rule := ⟨"工会、共青团、妇联、残联等社会团体", .consider, "结合自身特点", "组织成员开展全民健身活动"⟩
theorem rule_a0ef8dd9b933_29 (e : Evidence) :
    review check_a0ef8dd9b933_29 e = .missing ↔ gap check_a0ef8dd9b933_29 e :=
  gap_iff check_a0ef8dd9b933_29 e
example : tests check_a0ef8dd9b933_29 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十七条（节选）　公路养护作业单位应当按照国家和本市有关标准规范，建立公路养护巡查制度，
依明示要求办理
-/
def check_45c91a7b44e6_17 : Rule := ⟨"公路养护作业单位", .instruction, "按照国家和本市有关标准规范", "建立公路养护巡查制度"⟩
theorem rule_45c91a7b44e6_17 (e : Evidence) :
    review check_45c91a7b44e6_17 e = .missing ↔ gap check_45c91a7b44e6_17 e :=
  gap_iff check_45c91a7b44e6_17 e
example : tests check_45c91a7b44e6_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十五条（节选）　区人民政府应当根据全市危险废物处置设施、场所建设实施规划，组织建设本行政区域内医疗废物的中转贮存设施。
依明示要求办理
-/
def check_e7a45bffd17e_15 : Rule := ⟨"区人民政府", .instruction, "根据全市危险废物处置设施、场所建设实施规划", "组织建设本行政区域内医疗废物的中转贮存设施"⟩
theorem rule_e7a45bffd17e_15 (e : Evidence) :
    review check_e7a45bffd17e_15 e = .missing ↔ gap check_e7a45bffd17e_15 e :=
  gap_iff check_e7a45bffd17e_15 e
example : tests check_e7a45bffd17e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十二条（节选）　市生态环境主管部门应当按照国家和本市要求，制定危险废物污染环境防治信用机制的具体办法。
依明示要求办理
-/
def check_e7a45bffd17e_22 : Rule := ⟨"市生态环境主管部门", .instruction, "按照国家和本市要求", "制定危险废物污染环境防治信用机制的具体办法"⟩
theorem rule_e7a45bffd17e_22 (e : Evidence) :
    review check_e7a45bffd17e_22 e = .missing ↔ gap check_e7a45bffd17e_22 e :=
  gap_iff check_e7a45bffd17e_22 e
example : tests check_e7a45bffd17e_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第三十五条（节选）　市、区人民政府及其有关部门应当根据可再生能源开发利用需要和财力状况，合理安排资金支持可再生能源科技研发和成果转化、示范工程建设等事项。
根据实际情况办理
-/
def check_b70f2588d1a3_35 : Rule := ⟨"市、区人民政府及其有关部门", .circumstance, "根据可再生能源开发利用需要和财力状况", "合理安排资金支持可再生能源科技研发和成果转化、示范工程建设等事项"⟩
theorem rule_b70f2588d1a3_35 (e : Evidence) :
    review check_b70f2588d1a3_35 e = .missing ↔ gap check_b70f2588d1a3_35 e :=
  gap_iff check_b70f2588d1a3_35 e
example : tests check_b70f2588d1a3_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十八条（节选）　地方金融组织的董事、监事和高级管理人员应当按照国家和本市相关监督管理要求，履行忠实勤勉义务和所在地方金融组织明确的风险管理职责，
依明示要求办理
-/
def check_29dd9e4fd8af_18 : Rule := ⟨"地方金融组织的董事、监事和高级管理人员", .instruction, "按照国家和本市相关监督管理要求", "履行忠实勤勉义务和所在地方金融组织明确的风险管理职责"⟩
theorem rule_29dd9e4fd8af_18 (e : Evidence) :
    review check_29dd9e4fd8af_18 e = .missing ↔ gap check_29dd9e4fd8af_18 e :=
  gap_iff check_29dd9e4fd8af_18 e
example : tests check_29dd9e4fd8af_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十四条（节选）　本市城乡规划实施应当按照减量提质的要求，建立城乡建设用地减量、增减挂钩、综合平衡的实施机制，
依明示要求办理
-/
def check_6265f046b122_24 : Rule := ⟨"本市城乡规划实施", .instruction, "按照减量提质的要求", "建立城乡建设用地减量、增减挂钩、综合平衡的实施机制"⟩
theorem rule_6265f046b122_24 (e : Evidence) :
    review check_6265f046b122_24 e = .missing ↔ gap check_6265f046b122_24 e :=
  gap_iff check_6265f046b122_24 e
example : tests check_6265f046b122_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第十三条（节选）　市人民政府应当根据限期达标的工作目标，制定大气环境质量达标规划和严于国家规定的大气污染控制阶段措施，
根据实际情况办理
-/
def check_070b03337fb1_13 : Rule := ⟨"市人民政府", .circumstance, "根据限期达标的工作目标", "制定大气环境质量达标规划和严于国家规定的大气污染控制阶段措施"⟩
theorem rule_070b03337fb1_13 (e : Evidence) :
    review check_070b03337fb1_13 e = .missing ↔ gap check_070b03337fb1_13 e :=
  gap_iff check_070b03337fb1_13 e
example : tests check_070b03337fb1_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十二条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家和本市有关规定，缴纳环境保护税。
依明示要求办理
-/
def check_070b03337fb1_32 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .instruction, "按照国家和本市有关规定", "缴纳环境保护税"⟩
theorem rule_070b03337fb1_32 (e : Evidence) :
    review check_070b03337fb1_32 e = .missing ↔ gap check_070b03337fb1_32 e :=
  gap_iff check_070b03337fb1_32 e
example : tests check_070b03337fb1_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十一条（节选）　区人民政府和重点行业主管部门应当根据本市大气污染物排放总量控制要求，制定年度总量控制计划，
依明示要求办理
-/
def check_070b03337fb1_41 : Rule := ⟨"区人民政府和重点行业主管部门", .instruction, "根据本市大气污染物排放总量控制要求", "制定年度总量控制计划"⟩
theorem rule_070b03337fb1_41 (e : Evidence) :
    review check_070b03337fb1_41 e = .missing ↔ gap check_070b03337fb1_41 e :=
  gap_iff check_070b03337fb1_41 e
example : tests check_070b03337fb1_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十三条（节选）　居民住宅生活用煤应当按照市人民政府的规定，使用符合标准的低硫优质煤。
依明示要求办理
-/
def check_070b03337fb1_53 : Rule := ⟨"居民住宅生活用煤", .instruction, "按照市人民政府的规定", "使用符合标准的低硫优质煤"⟩
theorem rule_070b03337fb1_53 (e : Evidence) :
    review check_070b03337fb1_53 e = .missing ↔ gap check_070b03337fb1_53 e :=
  gap_iff check_070b03337fb1_53 e
example : tests check_070b03337fb1_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十四条（节选）　生产经营单位的主要负责人应当依照安全生产法的规定，组织落实全员安全生产责任制，
依明示要求办理
-/
def check_714a6aeecc12_14 : Rule := ⟨"生产经营单位的主要负责人", .instruction, "依照安全生产法的规定", "组织落实全员安全生产责任制"⟩
theorem rule_714a6aeecc12_14 (e : Evidence) :
    review check_714a6aeecc12_14 e = .missing ↔ gap check_714a6aeecc12_14 e :=
  gap_iff check_714a6aeecc12_14 e
example : tests check_714a6aeecc12_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十二条（节选）　负有安全生产监督管理职责的部门应当根据本行业、领域的特点，建立健全分级分类监管制度，
根据实际情况办理
-/
def check_714a6aeecc12_52 : Rule := ⟨"负有安全生产监督管理职责的部门", .circumstance, "根据本行业、领域的特点", "建立健全分级分类监管制度"⟩
theorem rule_714a6aeecc12_52 (e : Evidence) :
    review check_714a6aeecc12_52 e = .missing ↔ gap check_714a6aeecc12_52 e :=
  gap_iff check_714a6aeecc12_52 e
example : tests check_714a6aeecc12_52 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十三条（节选）　宗教团体、宗教院校、宗教活动场所应当按照相关法律、法规规定，加强对管理、使用的文物和历史建筑的日常巡查和维护，
依明示要求办理
-/
def check_30bb351ee42a_43 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .instruction, "按照相关法律、法规规定", "加强对管理、使用的文物和历史建筑的日常巡查和维护"⟩
theorem rule_30bb351ee42a_43 (e : Evidence) :
    review check_30bb351ee42a_43 e = .missing ↔ gap check_30bb351ee42a_43 e :=
  gap_iff check_30bb351ee42a_43 e
example : tests check_30bb351ee42a_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十八条（节选）　即时递送业务经营者、服务提供者应当按照国家和本市有关规定以及主管部门的要求，制定、落实递送安全管理制度和服务规范，
依明示要求办理
-/
def check_51829f9577e9_28 : Rule := ⟨"即时递送业务经营者、服务提供者", .instruction, "按照国家和本市有关规定以及主管部门的要求", "制定、落实递送安全管理制度和服务规范"⟩
theorem rule_51829f9577e9_28 (e : Evidence) :
    review check_51829f9577e9_28 e = .missing ↔ gap check_51829f9577e9_28 e :=
  gap_iff check_51829f9577e9_28 e
example : tests check_51829f9577e9_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二条（节选）　本市国家机关、社会团体、企业事业单位、城乡基层群众性自治组织、其他组织和公民，应当依照《中华人民共和国妇女权益保障法》、有关法律法规和本办法的规定，保障妇女权益。
依明示要求办理
-/
def check_608c67bfe4b5_2 : Rule := ⟨"本市国家机关、社会团体、企业事业单位、城乡基层群众性自治组织、其他组织和公民，", .instruction, "依照《中华人民共和国妇女权益保障法》、有关法律法规和本办法的规定", "保障妇女权益"⟩
theorem rule_608c67bfe4b5_2 (e : Evidence) :
    review check_608c67bfe4b5_2 e = .missing ↔ gap check_608c67bfe4b5_2 e :=
  gap_iff check_608c67bfe4b5_2 e
example : tests check_608c67bfe4b5_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十八条（节选）　公益林经营者应当按照森林经营规划、森林经营方案以及森林管护的有关要求，采取森林抚育、退化林修复、低效林改造等措施，
依明示要求办理
-/
def check_663cc1b16af1_28 : Rule := ⟨"公益林经营者", .instruction, "按照森林经营规划、森林经营方案以及森林管护的有关要求", "采取森林抚育、退化林修复、低效林改造等措施"⟩
theorem rule_663cc1b16af1_28 (e : Evidence) :
    review check_663cc1b16af1_28 e = .missing ↔ gap check_663cc1b16af1_28 e :=
  gap_iff check_663cc1b16af1_28 e
example : tests check_663cc1b16af1_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十二条（节选）　医疗保健机构对新出生的婴儿必须按照有关规定，出具卫生健康部门统一印制并盖有专用章的出生医学证明。
依明示要求办理
-/
def check_2d953da17fac_12 : Rule := ⟨"医疗保健机构对新出生的婴儿", .instruction, "按照有关规定", "出具卫生健康部门统一印制并盖有专用章的出生医学证明"⟩
theorem rule_2d953da17fac_12 (e : Evidence) :
    review check_2d953da17fac_12 e = .missing ↔ gap check_2d953da17fac_12 e :=
  gap_iff check_2d953da17fac_12 e
example : tests check_2d953da17fac_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十九条（节选）　民办学校应当根据市教育、劳动和社会保障行政部门的有关规定，制定具体的学费退费办法并公示，
依明示要求办理
-/
def check_637859406bb9_29 : Rule := ⟨"民办学校", .instruction, "根据市教育、劳动和社会保障行政部门的有关规定", "制定具体的学费退费办法并公示"⟩
theorem rule_637859406bb9_29 (e : Evidence) :
    review check_637859406bb9_29 e = .missing ↔ gap check_637859406bb9_29 e :=
  gap_iff check_637859406bb9_29 e
example : tests check_637859406bb9_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十七条（节选）　本市气象台站应当根据需要，发布城市环境、交通、旅游、农业和火险气象等级等专业气象预报。
根据实际情况办理
-/
def check_de0bb4aa3ade_17 : Rule := ⟨"本市气象台站", .circumstance, "根据需要", "发布城市环境、交通、旅游、农业和火险气象等级等专业气象预报"⟩
theorem rule_de0bb4aa3ade_17 (e : Evidence) :
    review check_de0bb4aa3ade_17 e = .missing ↔ gap check_de0bb4aa3ade_17 e :=
  gap_iff check_de0bb4aa3ade_17 e
example : tests check_de0bb4aa3ade_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十二条（节选）　大型社会活动的主办者应当按照国家和本市关于大型社会活动的管理规定，制定保障大型社会活动安全的应急预案。
依明示要求办理
-/
def check_c747a087ce4a_12 : Rule := ⟨"大型社会活动的主办者", .instruction, "按照国家和本市关于大型社会活动的管理规定", "制定保障大型社会活动安全的应急预案"⟩
theorem rule_c747a087ce4a_12 (e : Evidence) :
    review check_c747a087ce4a_12 e = .missing ↔ gap check_c747a087ce4a_12 e :=
  gap_iff check_c747a087ce4a_12 e
example : tests check_c747a087ce4a_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十四条（节选）　制定应急预案的行政机关和单位应当根据实际需要和情势变化，适时修订应急预案。
根据实际情况办理
-/
def check_c747a087ce4a_14 : Rule := ⟨"制定应急预案的行政机关和单位", .circumstance, "根据实际需要和情势变化", "适时修订应急预案"⟩
theorem rule_c747a087ce4a_14 (e : Evidence) :
    review check_c747a087ce4a_14 e = .missing ↔ gap check_c747a087ce4a_14 e :=
  gap_iff check_c747a087ce4a_14 e
example : tests check_c747a087ce4a_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十七条（节选）　道路、交通设施的管理部门应当根据通行需要，及时增设、调换、更新道路交通信号。
根据实际情况办理
-/
def check_b63be49b9f98_27 : Rule := ⟨"道路、交通设施的管理部门", .circumstance, "根据通行需要", "及时增设、调换、更新道路交通信号"⟩
theorem rule_b63be49b9f98_27 (e : Evidence) :
    review check_b63be49b9f98_27 e = .missing ↔ gap check_b63be49b9f98_27 e :=
  gap_iff check_b63be49b9f98_27 e
example : tests check_b63be49b9f98_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十六条（节选）　新闻出版、文艺创作、广播影视等宣传部门应当根据法律、法规和民族政策，做好宣传工作。
依明示要求办理
-/
def check_3a418b23f3a3_26 : Rule := ⟨"新闻出版、文艺创作、广播影视等宣传部门", .instruction, "根据法律、法规和民族政策", "做好宣传工作"⟩
theorem rule_3a418b23f3a3_26 (e : Evidence) :
    review check_3a418b23f3a3_26 e = .missing ↔ gap check_3a418b23f3a3_26 e :=
  gap_iff check_3a418b23f3a3_26 e
example : tests check_3a418b23f3a3_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十九条（节选）　乡镇人民政府、街道办事处和机关、团体、企业事业单位应当根据区、县人民政府下达的征集任务和要求，组织当年预定征集的应征公民参加体格检查。
依明示要求办理
-/
def check_c8e0383d6045_19 : Rule := ⟨"乡镇人民政府、街道办事处和机关、团体、企业事业单位", .instruction, "根据区、县人民政府下达的征集任务和要求", "组织当年预定征集的应征公民参加体格检查"⟩
theorem rule_c8e0383d6045_19 (e : Evidence) :
    review check_c8e0383d6045_19 e = .missing ↔ gap check_c8e0383d6045_19 e :=
  gap_iff check_c8e0383d6045_19 e
example : tests check_c8e0383d6045_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十六条（节选）　有关单位应当按照区、县人民政府征兵办公室的要求，移交被批准服现役公民的档案材料。
依明示要求办理
-/
def check_c8e0383d6045_26 : Rule := ⟨"有关单位", .instruction, "按照区、县人民政府征兵办公室的要求", "移交被批准服现役公民的档案材料"⟩
theorem rule_c8e0383d6045_26 (e : Evidence) :
    review check_c8e0383d6045_26 e = .missing ↔ gap check_c8e0383d6045_26 e :=
  gap_iff check_c8e0383d6045_26 e
example : tests check_c8e0383d6045_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第七条（节选）　规划和自然资源、市场监管、公安、城市管理、财政、应急管理、城管执法等部门应当按照职责，做好房屋建筑使用安全管理相关工作。
依明示要求办理
-/
def check_0358d2cfdd3e_7 : Rule := ⟨"规划和自然资源、市场监管、公安、城市管理、财政、应急管理、城管执法等部门", .instruction, "按照职责", "做好房屋建筑使用安全管理相关工作"⟩
theorem rule_0358d2cfdd3e_7 (e : Evidence) :
    review check_0358d2cfdd3e_7 e = .missing ↔ gap check_0358d2cfdd3e_7 e :=
  gap_iff check_0358d2cfdd3e_7 e
example : tests check_0358d2cfdd3e_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第九条（节选）　市、区人民政府及其有关部门应当按照统筹规划、合理布局、集约高效、绿色低碳的原则，加快建设信息网络基础设施、算力基础设施、新技术基础设施等数字基础设施，
依明示要求办理
-/
def check_38d40b066a52_9 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照统筹规划、合理布局、集约高效、绿色低碳的原则", "加快建设信息网络基础设施、算力基础设施、新技术基础设施等数字基础设施"⟩
theorem rule_38d40b066a52_9 (e : Evidence) :
    review check_38d40b066a52_9 e = .missing ↔ gap check_38d40b066a52_9 e :=
  gap_iff check_38d40b066a52_9 e
example : tests check_38d40b066a52_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十二条（节选）　算力基础设施建设应当按照绿色低碳、集约高效的原则，建设城市智能计算集群，
依明示要求办理
-/
def check_38d40b066a52_12 : Rule := ⟨"算力基础设施建设", .instruction, "按照绿色低碳、集约高效的原则", "建设城市智能计算集群"⟩
theorem rule_38d40b066a52_12 (e : Evidence) :
    review check_38d40b066a52_12 e = .missing ↔ gap check_38d40b066a52_12 e :=
  gap_iff check_38d40b066a52_12 e
example : tests check_38d40b066a52_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十六条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_f169fc7964b5_46 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_f169fc7964b5_46 (e : Evidence) :
    review check_f169fc7964b5_46 e = .missing ↔ gap check_f169fc7964b5_46 e :=
  gap_iff check_f169fc7964b5_46 e
example : tests check_f169fc7964b5_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十一条（节选）　开发旅游资源和建设旅游设施，应当结合当地自然人文环境特点，保护自然资源和历史原貌，
结合特定情况办理
-/
def check_4c578a87a59e_11 : Rule := ⟨"开发旅游资源和建设旅游设施，", .consider, "结合当地自然人文环境特点", "保护自然资源和历史原貌"⟩
theorem rule_4c578a87a59e_11 (e : Evidence) :
    review check_4c578a87a59e_11 e = .missing ↔ gap check_4c578a87a59e_11 e :=
  gap_iff check_4c578a87a59e_11 e
example : tests check_4c578a87a59e_11 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十八条（节选）　市、区人民政府应当根据旅游发展规划，加强对民宿经营的引导，
依明示要求办理
-/
def check_4c578a87a59e_58 : Rule := ⟨"市、区人民政府", .instruction, "根据旅游发展规划", "加强对民宿经营的引导"⟩
theorem rule_4c578a87a59e_58 (e : Evidence) :
    review check_4c578a87a59e_58 e = .missing ↔ gap check_4c578a87a59e_58 e :=
  gap_iff check_4c578a87a59e_58 e
example : tests check_4c578a87a59e_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十七条（节选）　本市提供政务服务和其他公共服务的场所应当根据残疾人、老年人等社会成员的需求，提供助视、助听、助行设备以及辅助服务，
根据实际情况办理
-/
def check_79c697495497_27 : Rule := ⟨"本市提供政务服务和其他公共服务的场所", .circumstance, "根据残疾人、老年人等社会成员的需求", "提供助视、助听、助行设备以及辅助服务"⟩
theorem rule_79c697495497_27 (e : Evidence) :
    review check_79c697495497_27 e = .missing ↔ gap check_79c697495497_27 e :=
  gap_iff check_79c697495497_27 e
example : tests check_79c697495497_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第八条（节选）　市交通主管部门应当按照国家和本市要求，制定停车信用机制的具体办法。
依明示要求办理
-/
def check_68a446d89fc1_8 : Rule := ⟨"市交通主管部门", .instruction, "按照国家和本市要求", "制定停车信用机制的具体办法"⟩
theorem rule_68a446d89fc1_8 (e : Evidence) :
    review check_68a446d89fc1_8 e = .missing ↔ gap check_68a446d89fc1_8 e :=
  gap_iff check_68a446d89fc1_8 e
example : tests check_68a446d89fc1_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第三十一条（节选）　市和区人民政府应当按照防灾减灾救灾要求和相关规划，制定本行政区域应急避险场所建设、维护和使用方案，
依明示要求办理
-/
def check_3672cad15814_31 : Rule := ⟨"市和区人民政府", .instruction, "按照防灾减灾救灾要求和相关规划", "制定本行政区域应急避险场所建设、维护和使用方案"⟩
theorem rule_3672cad15814_31 (e : Evidence) :
    review check_3672cad15814_31 e = .missing ↔ gap check_3672cad15814_31 e :=
  gap_iff check_3672cad15814_31 e
example : tests check_3672cad15814_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十五条（节选）　市人民政府有关部门和区人民政府应当根据分解的总量控制指标及削减计划，制定年度总量控制实施方案，
依明示要求办理
-/
def check_c07088b7d566_15 : Rule := ⟨"市人民政府有关部门和区人民政府", .instruction, "根据分解的总量控制指标及削减计划", "制定年度总量控制实施方案"⟩
theorem rule_c07088b7d566_15 (e : Evidence) :
    review check_c07088b7d566_15 e = .missing ↔ gap check_c07088b7d566_15 e :=
  gap_iff check_c07088b7d566_15 e
example : tests check_c07088b7d566_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十五条（节选）　本市应当根据水资源承载力和水污染防治的要求，优化农村产业结构和产业发展布局，
依明示要求办理
-/
def check_c07088b7d566_45 : Rule := ⟨"本市", .instruction, "根据水资源承载力和水污染防治的要求", "优化农村产业结构和产业发展布局"⟩
theorem rule_c07088b7d566_45 (e : Evidence) :
    review check_c07088b7d566_45 e = .missing ↔ gap check_c07088b7d566_45 e :=
  gap_iff check_c07088b7d566_45 e
example : tests check_c07088b7d566_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十四条（节选）　市水务部门编制防洪排涝规划，应当按照国家海河流域防洪规划、永定河防御洪水方案、永定河洪水调度方案等要求，明确永定河防御洪水安排以及河道、水库、蓄滞洪区、排涝工程等建设要求。
依明示要求办理
-/
def check_a1d28a3cc3d7_14 : Rule := ⟨"市水务部门编制防洪排涝规划，", .instruction, "按照国家海河流域防洪规划、永定河防御洪水方案、永定河洪水调度方案等要求", "明确永定河防御洪水安排以及河道、水库、蓄滞洪区、排涝工程等建设要求"⟩
theorem rule_a1d28a3cc3d7_14 (e : Evidence) :
    review check_a1d28a3cc3d7_14 e = .missing ↔ gap check_a1d28a3cc3d7_14 e :=
  gap_iff check_a1d28a3cc3d7_14 e
example : tests check_a1d28a3cc3d7_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十六条（节选）　有关区人民政府应当根据本行政区域水资源利用总量控制要求，统筹考虑区域用水结构和水平，
依明示要求办理
-/
def check_a1d28a3cc3d7_36 : Rule := ⟨"有关区人民政府", .instruction, "根据本行政区域水资源利用总量控制要求", "统筹考虑区域用水结构和水平"⟩
theorem rule_a1d28a3cc3d7_36 (e : Evidence) :
    review check_a1d28a3cc3d7_36 e = .missing ↔ gap check_a1d28a3cc3d7_36 e :=
  gap_iff check_a1d28a3cc3d7_36 e
example : tests check_a1d28a3cc3d7_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十三条（节选）　河湖治理及保护管理规划应当结合城乡发展的需要，坚持以人为本、人水和谐的理念，
结合特定情况办理
-/
def check_67ba9cb96090_13 : Rule := ⟨"河湖治理及保护管理规划", .consider, "结合城乡发展的需要", "坚持以人为本、人水和谐的理念"⟩
theorem rule_67ba9cb96090_13 (e : Evidence) :
    review check_67ba9cb96090_13 e = .missing ↔ gap check_67ba9cb96090_13 e :=
  gap_iff check_67ba9cb96090_13 e
example : tests check_67ba9cb96090_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十四条（节选）　河湖沿岸的绿化、岸坡及河底防护应当按照河湖功能、生态和环保景观要求及绿化技术标准，进行统一规划、设计。
依明示要求办理
-/
def check_67ba9cb96090_34 : Rule := ⟨"河湖沿岸的绿化、岸坡及河底防护", .instruction, "按照河湖功能、生态和环保景观要求及绿化技术标准", "进行统一规划、设计"⟩
theorem rule_67ba9cb96090_34 (e : Evidence) :
    review check_67ba9cb96090_34 e = .missing ↔ gap check_67ba9cb96090_34 e :=
  gap_iff check_67ba9cb96090_34 e
example : tests check_67ba9cb96090_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十九条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体应当结合各自工作对象的特点，组织开展消防宣传教育。
结合特定情况办理
-/
def check_e9ae54ac125c_59 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体", .consider, "结合各自工作对象的特点", "组织开展消防宣传教育"⟩
theorem rule_e9ae54ac125c_59 (e : Evidence) :
    review check_e9ae54ac125c_59 e = .missing ↔ gap check_e9ae54ac125c_59 e :=
  gap_iff check_e9ae54ac125c_59 e
example : tests check_e9ae54ac125c_59 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十九条（节选）　市、有关区人民政府应当依照国家和本市有关河长制、湖长制的规定，组织政府有关部门加强河流和湖泊管理，
依明示要求办理
-/
def check_3c0366df0d92_19 : Rule := ⟨"市、有关区人民政府", .instruction, "依照国家和本市有关河长制、湖长制的规定", "组织政府有关部门加强河流和湖泊管理"⟩
theorem rule_3c0366df0d92_19 (e : Evidence) :
    review check_3c0366df0d92_19 e = .missing ↔ gap check_3c0366df0d92_19 e :=
  gap_iff check_3c0366df0d92_19 e
example : tests check_3c0366df0d92_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二十八条（节选）　有关区人民政府应当依据绿色、低碳相关标准规范，明确产业园区设计、建设、准入、运营、退出标准并组织开展评估，
依明示要求办理
-/
def check_3c0366df0d92_28 : Rule := ⟨"有关区人民政府", .instruction, "依据绿色、低碳相关标准规范", "明确产业园区设计、建设、准入、运营、退出标准并组织开展评估"⟩
theorem rule_3c0366df0d92_28 (e : Evidence) :
    review check_3c0366df0d92_28 e = .missing ↔ gap check_3c0366df0d92_28 e :=
  gap_iff check_3c0366df0d92_28 e
example : tests check_3c0366df0d92_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十三条（节选）　有关区人民政府应当根据生态涵养区特点，加强乡村风貌、房屋建筑风貌设计的引导和管理。
根据实际情况办理
-/
def check_3c0366df0d92_33 : Rule := ⟨"有关区人民政府", .circumstance, "根据生态涵养区特点", "加强乡村风貌、房屋建筑风貌设计的引导和管理"⟩
theorem rule_3c0366df0d92_33 (e : Evidence) :
    review check_3c0366df0d92_33 e = .missing ↔ gap check_3c0366df0d92_33 e :=
  gap_iff check_3c0366df0d92_33 e
example : tests check_3c0366df0d92_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第七条（节选）　从事生活垃圾清扫、收集、运输、处理服务的企业事业单位应当按照作业标准以及相关规定，提供安全并符合环境保护要求的服务。
依明示要求办理
-/
def check_1cbc7a1b3f49_7 : Rule := ⟨"从事生活垃圾清扫、收集、运输、处理服务的企业事业单位", .instruction, "按照作业标准以及相关规定", "提供安全并符合环境保护要求的服务"⟩
theorem rule_1cbc7a1b3f49_7 (e : Evidence) :
    review check_1cbc7a1b3f49_7 e = .missing ↔ gap check_1cbc7a1b3f49_7 e :=
  gap_iff check_1cbc7a1b3f49_7 e
example : tests check_1cbc7a1b3f49_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十八条（节选）　市、区人民政府应当根据本市种业发展规划，优化种业发展布局，
依明示要求办理
-/
def check_ea7d5f1b9db0_38 : Rule := ⟨"市、区人民政府", .instruction, "根据本市种业发展规划", "优化种业发展布局"⟩
theorem rule_ea7d5f1b9db0_38 (e : Evidence) :
    review check_ea7d5f1b9db0_38 e = .missing ↔ gap check_ea7d5f1b9db0_38 e :=
  gap_iff check_ea7d5f1b9db0_38 e
example : tests check_ea7d5f1b9db0_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十四条（节选）　工会、共青团、妇联等群众团体应当结合职工、青少年、妇女的特点，开展多种形式的科普活动。
结合特定情况办理
-/
def check_d02355c26278_14 : Rule := ⟨"工会、共青团、妇联等群众团体", .consider, "结合职工、青少年、妇女的特点", "开展多种形式的科普活动"⟩
theorem rule_d02355c26278_14 (e : Evidence) :
    review check_d02355c26278_14 e = .missing ↔ gap check_d02355c26278_14 e :=
  gap_iff check_d02355c26278_14 e
example : tests check_d02355c26278_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十九条（节选）　动物园、植物园、自然保护区等场所应当结合各自特点，开展有关环境、生态和生物多样性保护等方面的科普活动。
结合特定情况办理
-/
def check_d02355c26278_19 : Rule := ⟨"动物园、植物园、自然保护区等场所", .consider, "结合各自特点", "开展有关环境、生态和生物多样性保护等方面的科普活动"⟩
theorem rule_d02355c26278_19 (e : Evidence) :
    review check_d02355c26278_19 e = .missing ↔ gap check_d02355c26278_19 e :=
  gap_iff check_d02355c26278_19 e
example : tests check_d02355c26278_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十条（节选）　本市大型医院、公园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，应当根据各自特点，开展面向公众的科普宣传。
根据实际情况办理
-/
def check_d02355c26278_20 : Rule := ⟨"本市大型医院、公园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，", .circumstance, "根据各自特点", "开展面向公众的科普宣传"⟩
theorem rule_d02355c26278_20 (e : Evidence) :
    review check_d02355c26278_20 e = .missing ↔ gap check_d02355c26278_20 e :=
  gap_iff check_d02355c26278_20 e
example : tests check_d02355c26278_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十四条（节选）　市、区卫生健康和教育、民政等部门应当根据突发公共卫生事件应急处置情况，组织精神卫生医疗机构、高等学校、社会组织和志愿服务组织，
根据实际情况办理
-/
def check_d0d3c410d074_34 : Rule := ⟨"市、区卫生健康和教育、民政等部门", .circumstance, "根据突发公共卫生事件应急处置情况", "组织精神卫生医疗机构、高等学校、社会组织和志愿服务组织"⟩
theorem rule_d0d3c410d074_34 (e : Evidence) :
    review check_d0d3c410d074_34 e = .missing ↔ gap check_d0d3c410d074_34 e :=
  gap_iff check_d0d3c410d074_34 e
example : tests check_d0d3c410d074_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十五条（节选）　社区卫生服务机构应当根据精神卫生工作的需求，开展相关精神卫生服务。
根据实际情况办理
-/
def check_20a816d10e6c_25 : Rule := ⟨"社区卫生服务机构", .circumstance, "根据精神卫生工作的需求", "开展相关精神卫生服务"⟩
theorem rule_20a816d10e6c_25 (e : Evidence) :
    review check_20a816d10e6c_25 e = .missing ↔ gap check_20a816d10e6c_25 e :=
  gap_iff check_20a816d10e6c_25 e
example : tests check_20a816d10e6c_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第六条（节选）　基层群众性自治组织、学校应当结合本单位实际，教育居民和在校师生履行绿化义务，
结合特定情况办理
-/
def check_0073d439641f_6 : Rule := ⟨"基层群众性自治组织、学校", .consider, "结合本单位实际", "教育居民和在校师生履行绿化义务"⟩
theorem rule_0073d439641f_6 (e : Evidence) :
    review check_0073d439641f_6 e = .missing ↔ gap check_0073d439641f_6 e :=
  gap_iff check_0073d439641f_6 e
example : tests check_0073d439641f_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第六条（节选）　本市国家机关、社会团体、企业事业单位应当按照各自的职责，做好老年人合法权益的保障工作。
依明示要求办理
-/
def check_e5aafec255f5_6 : Rule := ⟨"本市国家机关、社会团体、企业事业单位", .instruction, "按照各自的职责", "做好老年人合法权益的保障工作"⟩
theorem rule_e5aafec255f5_6 (e : Evidence) :
    review check_e5aafec255f5_6 e = .missing ↔ gap check_e5aafec255f5_6 e :=
  gap_iff check_e5aafec255f5_6 e
example : tests check_e5aafec255f5_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十四条（节选）　规划、设计、建设部门，在规划、设计和建设城乡公共设施和居住区时，应当根据老年人的特殊需要，安排和建设老年人生活服务设施和活动场所。
根据实际情况办理
-/
def check_e5aafec255f5_34 : Rule := ⟨"规划、设计、建设部门，在规划、设计和建设城乡公共设施和居住区时，", .circumstance, "根据老年人的特殊需要", "安排和建设老年人生活服务设施和活动场所"⟩
theorem rule_e5aafec255f5_34 (e : Evidence) :
    review check_e5aafec255f5_34 e = .missing ↔ gap check_e5aafec255f5_34 e :=
  gap_iff check_e5aafec255f5_34 e
example : tests check_e5aafec255f5_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第九条（节选）　区水务部门应当依据全市节水规划，组织编制本区节水规划，
依明示要求办理
-/
def check_a06122e15e49_9 : Rule := ⟨"区水务部门", .instruction, "依据全市节水规划", "组织编制本区节水规划"⟩
theorem rule_a06122e15e49_9 (e : Evidence) :
    review check_a06122e15e49_9 e = .missing ↔ gap check_a06122e15e49_9 e :=
  gap_iff check_a06122e15e49_9 e
example : tests check_a06122e15e49_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十二条（节选）　市水务、市场监督管理部门应当根据节水工作需要，组织有关行业主管部门制定和完善节水相关地方标准。
根据实际情况办理
-/
def check_a06122e15e49_12 : Rule := ⟨"市水务、市场监督管理部门", .circumstance, "根据节水工作需要", "组织有关行业主管部门制定和完善节水相关地方标准"⟩
theorem rule_a06122e15e49_12 (e : Evidence) :
    review check_a06122e15e49_12 e = .missing ↔ gap check_a06122e15e49_12 e :=
  gap_iff check_a06122e15e49_12 e
example : tests check_a06122e15e49_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十三条（节选）　行业用水定额应当根据本市经济社会发展水平、水资源条件、供水能力、产业结构变化和产品技术进步等情况，适时进行评估和修订。
根据实际情况办理
-/
def check_a06122e15e49_13 : Rule := ⟨"行业用水定额", .circumstance, "根据本市经济社会发展水平、水资源条件、供水能力、产业结构变化和产品技术进步等情况", "适时进行评估和修订"⟩
theorem rule_a06122e15e49_13 (e : Evidence) :
    review check_a06122e15e49_13 e = .missing ↔ gap check_a06122e15e49_13 e :=
  gap_iff check_a06122e15e49_13 e
example : tests check_a06122e15e49_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十三条（节选）　区人民政府应当根据本行政区域内的水资源状况，指导农业生产经营单位和个人合理调整农作物种植结构，
根据实际情况办理
-/
def check_a06122e15e49_33 : Rule := ⟨"区人民政府", .circumstance, "根据本行政区域内的水资源状况", "指导农业生产经营单位和个人合理调整农作物种植结构"⟩
theorem rule_a06122e15e49_33 (e : Evidence) :
    review check_a06122e15e49_33 e = .missing ↔ gap check_a06122e15e49_33 e :=
  gap_iff check_a06122e15e49_33 e
example : tests check_a06122e15e49_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十五条（节选）　街道办事处应当按照本市统一标准，建设和完善综合政务服务设施，
依明示要求办理
-/
def check_bb64a57ec8c1_15 : Rule := ⟨"街道办事处", .instruction, "按照本市统一标准", "建设和完善综合政务服务设施"⟩
theorem rule_bb64a57ec8c1_15 (e : Evidence) :
    review check_bb64a57ec8c1_15 e = .missing ↔ gap check_bb64a57ec8c1_15 e :=
  gap_iff check_bb64a57ec8c1_15 e
example : tests check_bb64a57ec8c1_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十六条（节选）　街道办事处应当结合辖区实际，制定接诉即办制度规范，
结合特定情况办理
-/
def check_bb64a57ec8c1_16 : Rule := ⟨"街道办事处", .consider, "结合辖区实际", "制定接诉即办制度规范"⟩
theorem rule_bb64a57ec8c1_16 (e : Evidence) :
    review check_bb64a57ec8c1_16 e = .missing ↔ gap check_bb64a57ec8c1_16 e :=
  gap_iff check_bb64a57ec8c1_16 e
example : tests check_bb64a57ec8c1_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十一条（节选）　街道办事处应当根据区生活性服务业设施规划，引导市场主体完善便民商业服务设施布局，
依明示要求办理
-/
def check_bb64a57ec8c1_21 : Rule := ⟨"街道办事处", .instruction, "根据区生活性服务业设施规划", "引导市场主体完善便民商业服务设施布局"⟩
theorem rule_bb64a57ec8c1_21 (e : Evidence) :
    review check_bb64a57ec8c1_21 e = .missing ↔ gap check_bb64a57ec8c1_21 e :=
  gap_iff check_bb64a57ec8c1_21 e
example : tests check_bb64a57ec8c1_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十二条（节选）　街道办事处应当根据有关规定和辖区基本公共服务需求，制定政府购买服务指导性目录并向社会公布，
根据实际情况办理
-/
def check_bb64a57ec8c1_22 : Rule := ⟨"街道办事处", .circumstance, "根据有关规定和辖区基本公共服务需求", "制定政府购买服务指导性目录并向社会公布"⟩
theorem rule_bb64a57ec8c1_22 (e : Evidence) :
    review check_bb64a57ec8c1_22 e = .missing ↔ gap check_bb64a57ec8c1_22 e :=
  gap_iff check_bb64a57ec8c1_22 e
example : tests check_bb64a57ec8c1_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十八条（节选）　街道办事处应当按照本市城市环境和居住区环境整治标准，组织开展街巷环境、居住区（居民小区）、违法建设、地下空间、停车秩序整治，
依明示要求办理
-/
def check_bb64a57ec8c1_28 : Rule := ⟨"街道办事处", .instruction, "按照本市城市环境和居住区环境整治标准", "组织开展街巷环境、居住区（居民小区）、违法建设、地下空间、停车秩序整治"⟩
theorem rule_bb64a57ec8c1_28 (e : Evidence) :
    review check_bb64a57ec8c1_28 e = .missing ↔ gap check_bb64a57ec8c1_28 e :=
  gap_iff check_bb64a57ec8c1_28 e
example : tests check_bb64a57ec8c1_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十八条（节选）　院前医疗急救机构应当按照院前医疗急救服务规范和质量控制标准制定相应的管理制度，定期组织急救业务培训。
依明示要求办理
-/
def check_07bdbb0617bb_18 : Rule := ⟨"院前医疗急救机构", .instruction, "按照院前医疗急救服务规范和质量控制标准制定相应的管理制度", "定期组织急救业务培训"⟩
theorem rule_07bdbb0617bb_18 (e : Evidence) :
    review check_07bdbb0617bb_18 e = .missing ↔ gap check_07bdbb0617bb_18 e :=
  gap_iff check_07bdbb0617bb_18 e
example : tests check_07bdbb0617bb_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第六条（节选）　市、区人民政府及其有关部门应当结合非机动车安全管理情况，加强道路交通安全、消防安全等法律法规和安全常识的宣传，
结合特定情况办理
-/
def check_3b6d4c5db074_6 : Rule := ⟨"市、区人民政府及其有关部门", .consider, "结合非机动车安全管理情况", "加强道路交通安全、消防安全等法律法规和安全常识的宣传"⟩
theorem rule_3b6d4c5db074_6 (e : Evidence) :
    review check_3b6d4c5db074_6 e = .missing ↔ gap check_3b6d4c5db074_6 e :=
  gap_iff check_3b6d4c5db074_6 e
example : tests check_3b6d4c5db074_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
