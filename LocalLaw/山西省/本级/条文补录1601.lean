import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十一条（节选）　集中审批部门应当制定行政审批事项容缺受理目录；
制定文件
-/
def check_674456536423_11 : Rule := ⟨.formulate, "集中审批部门", "行政审批事项容缺受理目录"⟩
theorem rule_674456536423_11 (e : Evidence) :
    review check_674456536423_11 e = .missing ↔ gap check_674456536423_11 e :=
  gap_iff check_674456536423_11 e
example : tests check_674456536423_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府应当建立行政审批信息推送、公示、接收、处理的标准化流程，
建立或设立事项
-/
def check_674456536423_22 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "行政审批信息推送、公示、接收、处理的标准化流程"⟩
theorem rule_674456536423_22 (e : Evidence) :
    review check_674456536423_22 e = .missing ↔ gap check_674456536423_22 e :=
  gap_iff check_674456536423_22 e
example : tests check_674456536423_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第三条（节选）　引黄工程沿线各级人民政府对本行政区域内的引黄工程保护工作负有重要责任，应当将引黄工程保护工作纳入当地社会治安综合治理的内容。
纳入或列入事项
-/
def check_8e94426cd2ad_3 : Rule := ⟨.includeIn "当地社会治安综合治理的内容", "引黄工程沿线各级人民政府对本行政区域内的引黄工程保护工作负有重要责任，", "引黄工程保护工作"⟩
theorem rule_8e94426cd2ad_3 (e : Evidence) :
    review check_8e94426cd2ad_3 e = .missing ↔ gap check_8e94426cd2ad_3 e :=
  gap_iff check_8e94426cd2ad_3 e
example : tests check_8e94426cd2ad_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第十一条（节选）　人大街道工委应当建立健全代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等工作机制，
建立与健全事项
-/
def check_0a8363e350aa_11 : Rule := ⟨.both, "人大街道工委", "代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等工作机制"⟩
theorem rule_0a8363e350aa_11 (e : Evidence) :
    review check_0a8363e350aa_11 e = .missing ↔ gap check_0a8363e350aa_11 e :=
  gap_iff check_0a8363e350aa_11 e
example : tests check_0a8363e350aa_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第二十六条（节选）　省、设区的市人民政府专利行政主管部门应当建立假冒专利举报制度，
建立或设立事项
-/
def check_917fbf72c0e2_26 : Rule := ⟨.establish, "省、设区的市人民政府专利行政主管部门", "假冒专利举报制度"⟩
theorem rule_917fbf72c0e2_26 (e : Evidence) :
    review check_917fbf72c0e2_26 e = .missing ↔ gap check_917fbf72c0e2_26 e :=
  gap_iff check_917fbf72c0e2_26 e
example : tests check_917fbf72c0e2_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十五条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当建立五台山文化景观保护监测信息系统，
建立或设立事项
-/
def check_92055c2e7f47_15 : Rule := ⟨.establish, "五台县人民政府、繁峙县人民政府、五台山管委会", "五台山文化景观保护监测信息系统"⟩
theorem rule_92055c2e7f47_15 (e : Evidence) :
    review check_92055c2e7f47_15 e = .missing ↔ gap check_92055c2e7f47_15 e :=
  gap_iff check_92055c2e7f47_15 e
example : tests check_92055c2e7f47_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十六条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当编制五台山文化景观保护应急预案，
编制文件
-/
def check_92055c2e7f47_16 : Rule := ⟨.compile, "五台县人民政府、繁峙县人民政府、五台山管委会", "五台山文化景观保护应急预案"⟩
theorem rule_92055c2e7f47_16 (e : Evidence) :
    review check_92055c2e7f47_16 e = .missing ↔ gap check_92055c2e7f47_16 e :=
  gap_iff check_92055c2e7f47_16 e
example : tests check_92055c2e7f47_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十九条（节选）　从事交通、游览等活动的经营单位应当制定安全管理制度，
制定文件
-/
def check_92055c2e7f47_29 : Rule := ⟨.formulate, "从事交通、游览等活动的经营单位", "安全管理制度"⟩
theorem rule_92055c2e7f47_29 (e : Evidence) :
    review check_92055c2e7f47_29 e = .missing ↔ gap check_92055c2e7f47_29 e :=
  gap_iff check_92055c2e7f47_29 e
example : tests check_92055c2e7f47_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二十条（节选）　供水、供电、燃气、热力、通信等市政公用服务单位应当建立健全管理制度，
建立与健全事项
-/
def check_b55ef44ffe1b_20 : Rule := ⟨.both, "供水、供电、燃气、热力、通信等市政公用服务单位", "管理制度"⟩
theorem rule_b55ef44ffe1b_20 (e : Evidence) :
    review check_b55ef44ffe1b_20 e = .missing ↔ gap check_b55ef44ffe1b_20 e :=
  gap_iff check_b55ef44ffe1b_20 e
example : tests check_b55ef44ffe1b_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十七条（节选）　县级以上人民政府应当建立健全体育执法机制，
建立与健全事项
-/
def check_87760d182a8a_57 : Rule := ⟨.both, "县级以上人民政府", "体育执法机制"⟩
theorem rule_87760d182a8a_57 (e : Evidence) :
    review check_87760d182a8a_57 e = .missing ↔ gap check_87760d182a8a_57 e :=
  gap_iff check_87760d182a8a_57 e
example : tests check_87760d182a8a_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十八条（节选）　研究开发机构、高等院校应当建立科技成果转化管理制度，
建立或设立事项
-/
def check_fdba6997c789_18 : Rule := ⟨.establish, "研究开发机构、高等院校", "科技成果转化管理制度"⟩
theorem rule_fdba6997c789_18 (e : Evidence) :
    review check_fdba6997c789_18 e = .missing ↔ gap check_fdba6997c789_18 e :=
  gap_iff check_fdba6997c789_18 e
example : tests check_fdba6997c789_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十九条（节选）　科技、教育等相关部门应当建立有利于促进科技成果转化的绩效考核评价体系，
建立或设立事项
-/
def check_fdba6997c789_29 : Rule := ⟨.establish, "科技、教育等相关部门", "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_fdba6997c789_29 (e : Evidence) :
    review check_fdba6997c789_29 e = .missing ↔ gap check_fdba6997c789_29 e :=
  gap_iff check_fdba6997c789_29 e
example : tests check_fdba6997c789_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十七条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当建立健全企业与农户的利益联结机制；
建立与健全事项
-/
def check_a060a236c9e1_27 : Rule := ⟨.both, "雁门关农牧交错带内设区的市、县（市、区）人民政府", "企业与农户的利益联结机制"⟩
theorem rule_a060a236c9e1_27 (e : Evidence) :
    review check_a060a236c9e1_27 e = .missing ↔ gap check_a060a236c9e1_27 e :=
  gap_iff check_a060a236c9e1_27 e
example : tests check_a060a236c9e1_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十条（节选）　县级医疗集团应当制定县级医疗集团内部县、乡两级疾病诊疗目录，
制定文件
-/
def check_1f56b77b9fd0_10 : Rule := ⟨.formulate, "县级医疗集团", "县级医疗集团内部县、乡两级疾病诊疗目录"⟩
theorem rule_1f56b77b9fd0_10 (e : Evidence) :
    review check_1f56b77b9fd0_10 e = .missing ↔ gap check_1f56b77b9fd0_10 e :=
  gap_iff check_1f56b77b9fd0_10 e
example : tests check_1f56b77b9fd0_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十八条（节选）　省、设区的市人民政府应当完善医疗保障基金支付方式和结算管理制度。
健全或完善事项
-/
def check_1f56b77b9fd0_28 : Rule := ⟨.improve, "省、设区的市人民政府", "医疗保障基金支付方式和结算管理制度"⟩
theorem rule_1f56b77b9fd0_28 (e : Evidence) :
    review check_1f56b77b9fd0_28 e = .missing ↔ gap check_1f56b77b9fd0_28 e :=
  gap_iff check_1f56b77b9fd0_28 e
example : tests check_1f56b77b9fd0_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十九条（节选）　县级以上人民政府应当建立综合监督管理制度，
建立或设立事项
-/
def check_1f56b77b9fd0_29 : Rule := ⟨.establish, "县级以上人民政府", "综合监督管理制度"⟩
theorem rule_1f56b77b9fd0_29 (e : Evidence) :
    review check_1f56b77b9fd0_29 e = .missing ↔ gap check_1f56b77b9fd0_29 e :=
  gap_iff check_1f56b77b9fd0_29 e
example : tests check_1f56b77b9fd0_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第三十六条（节选）　社会保障、环境保护、交通运输、教育、卫生、广播电视、气象等部门以及供电、供水、供气等公共服务机构，应当建立健全公共服务信息系统，
建立与健全事项
-/
def check_5116096802ad_36 : Rule := ⟨.both, "社会保障、环境保护、交通运输、教育、卫生、广播电视、气象等部门以及供电、供水、供气等公共服务机构，", "公共服务信息系统"⟩
theorem rule_5116096802ad_36 (e : Evidence) :
    review check_5116096802ad_36 e = .missing ↔ gap check_5116096802ad_36 e :=
  gap_iff check_5116096802ad_36 e
example : tests check_5116096802ad_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十条（节选）　信息网络与信息系统的运营、使用单位及其主管单位，应当建立信息安全警示、宣传教育等管理制度，
建立或设立事项
-/
def check_5116096802ad_40 : Rule := ⟨.establish, "信息网络与信息系统的运营、使用单位及其主管单位，", "信息安全警示、宣传教育等管理制度"⟩
theorem rule_5116096802ad_40 (e : Evidence) :
    review check_5116096802ad_40 e = .missing ↔ gap check_5116096802ad_40 e :=
  gap_iff check_5116096802ad_40 e
example : tests check_5116096802ad_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十五条（节选）　信息网络与信息系统运营、使用单位及其主管单位，应当建立和完善信息安全监控系统，
建立与健全事项
-/
def check_5116096802ad_45 : Rule := ⟨.both, "信息网络与信息系统运营、使用单位及其主管单位，", "信息安全监控系统"⟩
theorem rule_5116096802ad_45 (e : Evidence) :
    review check_5116096802ad_45 e = .missing ↔ gap check_5116096802ad_45 e :=
  gap_iff check_5116096802ad_45 e
example : tests check_5116096802ad_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第九条（节选）　公共图书馆应当完善网络化服务和配送体系，
健全或完善事项
-/
def check_62cb0aeb1fbb_9 : Rule := ⟨.improve, "公共图书馆", "网络化服务和配送体系"⟩
theorem rule_62cb0aeb1fbb_9 (e : Evidence) :
    review check_62cb0aeb1fbb_9 e = .missing ↔ gap check_62cb0aeb1fbb_9 e :=
  gap_iff check_62cb0aeb1fbb_9 e
example : tests check_62cb0aeb1fbb_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十七条（节选）　政府设立的公共图书馆应当健全馆藏体系，
健全或完善事项
-/
def check_64d1420e8d2b_17 : Rule := ⟨.improve, "政府设立的公共图书馆", "馆藏体系"⟩
theorem rule_64d1420e8d2b_17 (e : Evidence) :
    review check_64d1420e8d2b_17 e = .missing ↔ gap check_64d1420e8d2b_17 e :=
  gap_iff check_64d1420e8d2b_17 e
example : tests check_64d1420e8d2b_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十八条（节选）　公共图书馆应当建立健全文献信息采购征询机制，
建立与健全事项
-/
def check_64d1420e8d2b_18 : Rule := ⟨.both, "公共图书馆", "文献信息采购征询机制"⟩
theorem rule_64d1420e8d2b_18 (e : Evidence) :
    review check_64d1420e8d2b_18 e = .missing ↔ gap check_64d1420e8d2b_18 e :=
  gap_iff check_64d1420e8d2b_18 e
example : tests check_64d1420e8d2b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十八条（节选）　公共图书馆应当建立健全安全管理制度，
建立与健全事项
-/
def check_64d1420e8d2b_28 : Rule := ⟨.both, "公共图书馆", "安全管理制度"⟩
theorem rule_64d1420e8d2b_28 (e : Evidence) :
    review check_64d1420e8d2b_28 e = .missing ↔ gap check_64d1420e8d2b_28 e :=
  gap_iff check_64d1420e8d2b_28 e
example : tests check_64d1420e8d2b_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第四十条（节选）　公共图书馆应当建立读者意见建议反馈受理和主动征询机制，
建立或设立事项
-/
def check_64d1420e8d2b_40 : Rule := ⟨.establish, "公共图书馆", "读者意见建议反馈受理和主动征询机制"⟩
theorem rule_64d1420e8d2b_40 (e : Evidence) :
    review check_64d1420e8d2b_40 e = .missing ↔ gap check_64d1420e8d2b_40 e :=
  gap_iff check_64d1420e8d2b_40 e
example : tests check_64d1420e8d2b_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第九条（节选）　承担公路建设项目的设计、施工和工程监理单位，应当建立质量和安全保证体系，
建立或设立事项
-/
def check_42190a381f1e_9 : Rule := ⟨.establish, "承担公路建设项目的设计、施工和工程监理单位，", "质量和安全保证体系"⟩
theorem rule_42190a381f1e_9 (e : Evidence) :
    review check_42190a381f1e_9 e = .missing ↔ gap check_42190a381f1e_9 e :=
  gap_iff check_42190a381f1e_9 e
example : tests check_42190a381f1e_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十一条（节选）　农业投入品市场的开办者应当建立健全农业投入品安全责任管理制度，
建立与健全事项
-/
def check_9d0126ff3feb_21 : Rule := ⟨.both, "农业投入品市场的开办者", "农业投入品安全责任管理制度"⟩
theorem rule_9d0126ff3feb_21 (e : Evidence) :
    review check_9d0126ff3feb_21 e = .missing ↔ gap check_9d0126ff3feb_21 e :=
  gap_iff check_9d0126ff3feb_21 e
example : tests check_9d0126ff3feb_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十条（节选）　农民专业合作社应当建立健全农产品生产、销售质量安全管理制度，
建立与健全事项
-/
def check_ea300d78147b_10 : Rule := ⟨.both, "农民专业合作社", "农产品生产、销售质量安全管理制度"⟩
theorem rule_ea300d78147b_10 (e : Evidence) :
    review check_ea300d78147b_10 e = .missing ↔ gap check_ea300d78147b_10 e :=
  gap_iff check_ea300d78147b_10 e
example : tests check_ea300d78147b_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十二条（节选）　农民专业合作社应当建立健全财务管理制度，
建立与健全事项
-/
def check_ea300d78147b_12 : Rule := ⟨.both, "农民专业合作社", "财务管理制度"⟩
theorem rule_ea300d78147b_12 (e : Evidence) :
    review check_ea300d78147b_12 e = .missing ↔ gap check_ea300d78147b_12 e :=
  gap_iff check_ea300d78147b_12 e
example : tests check_ea300d78147b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二十四条（节选）　县级以上人大常委会应当健全主动审查工作机制，
健全或完善事项
-/
def check_53cb005f1437_24 : Rule := ⟨.improve, "县级以上人大常委会", "主动审查工作机制"⟩
theorem rule_53cb005f1437_24 (e : Evidence) :
    review check_53cb005f1437_24 e = .missing ↔ gap check_53cb005f1437_24 e :=
  gap_iff check_53cb005f1437_24 e
example : tests check_53cb005f1437_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十一条（节选）　土地权利人对整治后的土地及形成的田间道路、农业基础设施、林木等，应当制定管护措施，
制定文件
-/
def check_eda67111f45a_21 : Rule := ⟨.formulate, "土地权利人对整治后的土地及形成的田间道路、农业基础设施、林木等，", "管护措施"⟩
theorem rule_eda67111f45a_21 (e : Evidence) :
    review check_eda67111f45a_21 e = .missing ↔ gap check_eda67111f45a_21 e :=
  gap_iff check_eda67111f45a_21 e
example : tests check_eda67111f45a_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十七条（节选）　土壤污染责任人对产出的农产品污染物含量超标，需要实施修复的农用地地块，应当编制修复方案，
编制文件
-/
def check_a3f3f8843a0e_27 : Rule := ⟨.compile, "土壤污染责任人对产出的农产品污染物含量超标，需要实施修复的农用地地块，", "修复方案"⟩
theorem rule_a3f3f8843a0e_27 (e : Evidence) :
    review check_a3f3f8843a0e_27 e = .missing ↔ gap check_a3f3f8843a0e_27 e :=
  gap_iff check_a3f3f8843a0e_27 e
example : tests check_a3f3f8843a0e_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十九条（节选）　在城乡结合部、人口密集的农村地区和其他有条件的地方，应当建立城乡一体的生活垃圾管理系统，
建立或设立事项
-/
def check_87fdbc05e6f0_39 : Rule := ⟨.establish, "在城乡结合部、人口密集的农村地区和其他有条件的地方，", "城乡一体的生活垃圾管理系统"⟩
theorem rule_87fdbc05e6f0_39 (e : Evidence) :
    review check_87fdbc05e6f0_39 e = .missing ↔ gap check_87fdbc05e6f0_39 e :=
  gap_iff check_87fdbc05e6f0_39 e
example : tests check_87fdbc05e6f0_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府城乡环境综合治理主管部门应当建立餐厨垃圾处理的源头登记、定点回收、集中处理制度，
建立或设立事项
-/
def check_6a364033d690_27 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府城乡环境综合治理主管部门", "餐厨垃圾处理的源头登记、定点回收、集中处理制度"⟩
theorem rule_6a364033d690_27 (e : Evidence) :
    review check_6a364033d690_27 e = .missing ↔ gap check_6a364033d690_27 e :=
  gap_iff check_6a364033d690_27 e
example : tests check_6a364033d690_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十八条（节选）　企业应当将节约用水纳入企业技术改造计划，
纳入或列入事项
-/
def check_30a492a1f802_28 : Rule := ⟨.includeIn "企业技术改造计划", "企业", "节约用水"⟩
theorem rule_30a492a1f802_28 (e : Evidence) :
    review check_30a492a1f802_28 e = .missing ↔ gap check_30a492a1f802_28 e :=
  gap_iff check_30a492a1f802_28 e
example : tests check_30a492a1f802_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十三条（节选）　设区的市、县（市）人民政府应当完善适应城市更新的多元土地供应体系，
健全或完善事项
-/
def check_4f5332f62436_33 : Rule := ⟨.improve, "设区的市、县（市）人民政府", "适应城市更新的多元土地供应体系"⟩
theorem rule_4f5332f62436_33 (e : Evidence) :
    review check_4f5332f62436_33 e = .missing ↔ gap check_4f5332f62436_33 e :=
  gap_iff check_4f5332f62436_33 e
example : tests check_4f5332f62436_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十七条（节选）　农业农村、林业等主管部门应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_224eedd27f0b_47 : Rule := ⟨.formulate, "农业农村、林业等主管部门", "农药、化肥减量计划和措施"⟩
theorem rule_224eedd27f0b_47 (e : Evidence) :
    review check_224eedd27f0b_47 e = .missing ↔ gap check_224eedd27f0b_47 e :=
  gap_iff check_224eedd27f0b_47 e
example : tests check_224eedd27f0b_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第三十六条（节选）　学校组织学生实习，应当建立实习安全管理制度和安全评估机制，
建立或设立事项
-/
def check_e27fb7a7b4a1_36 : Rule := ⟨.establish, "学校组织学生实习，", "实习安全管理制度和安全评估机制"⟩
theorem rule_e27fb7a7b4a1_36 (e : Evidence) :
    review check_e27fb7a7b4a1_36 e = .missing ↔ gap check_e27fb7a7b4a1_36 e :=
  gap_iff check_e27fb7a7b4a1_36 e
example : tests check_e27fb7a7b4a1_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十七条（节选）　县（市、区）人民政府教育行政部门应当建立校长、教师交流制度，
建立或设立事项
-/
def check_2a9cad52974b_27 : Rule := ⟨.establish, "县（市、区）人民政府教育行政部门", "校长、教师交流制度"⟩
theorem rule_2a9cad52974b_27 (e : Evidence) :
    review check_2a9cad52974b_27 e = .missing ↔ gap check_2a9cad52974b_27 e :=
  gap_iff check_2a9cad52974b_27 e
example : tests check_2a9cad52974b_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十七条（节选）　县级以上的各级人民代表大会常务委员会，乡、镇的人民代表大会应当建立网上代表联络平台，
建立或设立事项
-/
def check_7c3410b654ad_37 : Rule := ⟨.establish, "县级以上的各级人民代表大会常务委员会，乡、镇的人民代表大会", "网上代表联络平台"⟩
theorem rule_7c3410b654ad_37 (e : Evidence) :
    review check_7c3410b654ad_37 e = .missing ↔ gap check_7c3410b654ad_37 e :=
  gap_iff check_7c3410b654ad_37 e
example : tests check_7c3410b654ad_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十六条（节选）　承担重要目标防护任务的单位，应当制定防护计划和应急预案，
制定文件
-/
def check_c3ed34ecc74f_36 : Rule := ⟨.formulate, "承担重要目标防护任务的单位，", "防护计划和应急预案"⟩
theorem rule_c3ed34ecc74f_36 (e : Evidence) :
    review check_c3ed34ecc74f_36 e = .missing ↔ gap check_c3ed34ecc74f_36 e :=
  gap_iff check_c3ed34ecc74f_36 e
example : tests check_c3ed34ecc74f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第三条（节选）　县级以上人民政府领导本行政区域内的国防教育工作，应当将国防教育事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f9f04e62cf01_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "县级以上人民政府领导本行政区域内的国防教育工作，", "国防教育事业"⟩
theorem rule_f9f04e62cf01_3 (e : Evidence) :
    review check_f9f04e62cf01_3 e = .missing ↔ gap check_f9f04e62cf01_3 e :=
  gap_iff check_f9f04e62cf01_3 e
example : tests check_f9f04e62cf01_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第十一条（节选）　培训国家工作人员的教育机构，应当将国防教育纳入教学和培训计划，
纳入或列入事项
-/
def check_f9f04e62cf01_11 : Rule := ⟨.includeIn "教学和培训计划", "培训国家工作人员的教育机构，", "国防教育"⟩
theorem rule_f9f04e62cf01_11 (e : Evidence) :
    review check_f9f04e62cf01_11 e = .missing ↔ gap check_f9f04e62cf01_11 e :=
  gap_iff check_f9f04e62cf01_11 e
example : tests check_f9f04e62cf01_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第十六条（节选）　企业、事业单位应当将国防教育列入职工教育计划，
纳入或列入事项
-/
def check_f9f04e62cf01_16 : Rule := ⟨.includeIn "职工教育计划", "企业、事业单位", "国防教育"⟩
theorem rule_f9f04e62cf01_16 (e : Evidence) :
    review check_f9f04e62cf01_16 e = .missing ↔ gap check_f9f04e62cf01_16 e :=
  gap_iff check_f9f04e62cf01_16 e
example : tests check_f9f04e62cf01_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第十五条（节选）　用人单位有会员二十五人以上的，成立的基层工会应当建立基层工会委员会；
建立或设立事项
-/
def check_d71271ee31c6_15 : Rule := ⟨.establish, "用人单位有会员二十五人以上的，成立的基层工会", "基层工会委员会"⟩
theorem rule_d71271ee31c6_15 (e : Evidence) :
    review check_d71271ee31c6_15 e = .missing ↔ gap check_d71271ee31c6_15 e :=
  gap_iff check_d71271ee31c6_15 e
example : tests check_d71271ee31c6_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十条（节选）　女会员十人以上的工会应当建立女职工委员会，
建立或设立事项
-/
def check_d71271ee31c6_20 : Rule := ⟨.establish, "女会员十人以上的工会", "女职工委员会"⟩
theorem rule_d71271ee31c6_20 (e : Evidence) :
    review check_d71271ee31c6_20 e = .missing ↔ gap check_d71271ee31c6_20 e :=
  gap_iff check_d71271ee31c6_20 e
example : tests check_d71271ee31c6_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十三条（节选）　各级总工会应当建立健全集体协商专职指导员制度，
建立与健全事项
-/
def check_d71271ee31c6_23 : Rule := ⟨.both, "各级总工会", "集体协商专职指导员制度"⟩
theorem rule_d71271ee31c6_23 (e : Evidence) :
    review check_d71271ee31c6_23 e = .missing ↔ gap check_d71271ee31c6_23 e :=
  gap_iff check_d71271ee31c6_23 e
example : tests check_d71271ee31c6_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十八条（节选）　各级总工会应当建立健全工会法律援助工作机制，
建立与健全事项
-/
def check_d71271ee31c6_38 : Rule := ⟨.both, "各级总工会", "工会法律援助工作机制"⟩
theorem rule_d71271ee31c6_38 (e : Evidence) :
    review check_d71271ee31c6_38 e = .missing ↔ gap check_d71271ee31c6_38 e :=
  gap_iff check_d71271ee31c6_38 e
example : tests check_d71271ee31c6_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十条（节选）　国有林业企业事业单位和自然保护区，应当编制森林经营方案，
编制文件
-/
def check_06e6f8ea9e51_10 : Rule := ⟨.compile, "国有林业企业事业单位和自然保护区，", "森林经营方案"⟩
theorem rule_06e6f8ea9e51_10 (e : Evidence) :
    review check_06e6f8ea9e51_10 e = .missing ↔ gap check_06e6f8ea9e51_10 e :=
  gap_iff check_06e6f8ea9e51_10 e
example : tests check_06e6f8ea9e51_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十四条（节选）　县级人民政府和有关部门、乡（镇）人民政府、街道办事处应当建立居家养老服务网络，
建立或设立事项
-/
def check_d192356ce639_24 : Rule := ⟨.establish, "县级人民政府和有关部门、乡（镇）人民政府、街道办事处", "居家养老服务网络"⟩
theorem rule_d192356ce639_24 (e : Evidence) :
    review check_d192356ce639_24 e = .missing ↔ gap check_d192356ce639_24 e :=
  gap_iff check_d192356ce639_24 e
example : tests check_d192356ce639_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十四条（节选）　幼儿园、中小学、中等职业学校应当建立健全家庭教育工作制度，
建立与健全事项
-/
def check_0ca0daf1bf8e_24 : Rule := ⟨.both, "幼儿园、中小学、中等职业学校", "家庭教育工作制度"⟩
theorem rule_0ca0daf1bf8e_24 (e : Evidence) :
    review check_0ca0daf1bf8e_24 e = .missing ↔ gap check_0ca0daf1bf8e_24 e :=
  gap_iff check_0ca0daf1bf8e_24 e
example : tests check_0ca0daf1bf8e_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十九条（节选）　评标专家库应当建立专家工作档案，
建立或设立事项
-/
def check_18b91f7b3923_19 : Rule := ⟨.establish, "评标专家库", "专家工作档案"⟩
theorem rule_18b91f7b3923_19 (e : Evidence) :
    review check_18b91f7b3923_19 e = .missing ↔ gap check_18b91f7b3923_19 e :=
  gap_iff check_18b91f7b3923_19 e
example : tests check_18b91f7b3923_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第四条（节选）　省人民政府、晋中市人民政府、平遥县人民政府（以下简称省、市、县人民政府）应当将平遥古城保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5b7b12dccc7e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府、晋中市人民政府、平遥县人民政府（以下简称省、市、县人民政府）", "平遥古城保护工作"⟩
theorem rule_5b7b12dccc7e_4 (e : Evidence) :
    review check_5b7b12dccc7e_4 e = .missing ↔ gap check_5b7b12dccc7e_4 e :=
  gap_iff check_5b7b12dccc7e_4 e
example : tests check_5b7b12dccc7e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十七条（节选）　县人民政府应当建立古城保护联席会议制度，
建立或设立事项
-/
def check_5b7b12dccc7e_37 : Rule := ⟨.establish, "县人民政府", "古城保护联席会议制度"⟩
theorem rule_5b7b12dccc7e_37 (e : Evidence) :
    review check_5b7b12dccc7e_37 e = .missing ↔ gap check_5b7b12dccc7e_37 e :=
  gap_iff check_5b7b12dccc7e_37 e
example : tests check_5b7b12dccc7e_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第四条（节选）　设区的市、县（市、区）人民政府应当将开发区的建设和发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ce976d69f611_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "设区的市、县（市、区）人民政府", "开发区的建设和发展"⟩
theorem rule_ce976d69f611_4 (e : Evidence) :
    review check_ce976d69f611_4 e = .missing ↔ gap check_ce976d69f611_4 e :=
  gap_iff check_ce976d69f611_4 e
example : tests check_ce976d69f611_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十二条（节选）　县级以上人民政府和开发区应当建立吸引高层次人才的激励机制，
建立或设立事项
-/
def check_ce976d69f611_22 : Rule := ⟨.establish, "县级以上人民政府和开发区", "吸引高层次人才的激励机制"⟩
theorem rule_ce976d69f611_22 (e : Evidence) :
    review check_ce976d69f611_22 e = .missing ↔ gap check_ce976d69f611_22 e :=
  gap_iff check_ce976d69f611_22 e
example : tests check_ce976d69f611_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十二条（节选）　开发区应当建立知识产权保护和运用机制，
建立或设立事项
-/
def check_ce976d69f611_32 : Rule := ⟨.establish, "开发区", "知识产权保护和运用机制"⟩
theorem rule_ce976d69f611_32 (e : Evidence) :
    review check_ce976d69f611_32 e = .missing ↔ gap check_ce976d69f611_32 e :=
  gap_iff check_ce976d69f611_32 e
example : tests check_ce976d69f611_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第五条（节选）　省、市（地）以及具备发展旅游业条件的县（市、区）人民政府应当把旅游业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d1eefdaebe9d_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "省、市（地）以及具备发展旅游业条件的县（市、区）人民政府", "旅游业"⟩
theorem rule_d1eefdaebe9d_5 (e : Evidence) :
    review check_d1eefdaebe9d_5 e = .missing ↔ gap check_d1eefdaebe9d_5 e :=
  gap_iff check_d1eefdaebe9d_5 e
example : tests check_d1eefdaebe9d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十七条（节选）　学校、幼儿园应当建立健全卫生保健制度，
建立与健全事项
-/
def check_cb49d8ffcad8_17 : Rule := ⟨.both, "学校、幼儿园", "卫生保健制度"⟩
theorem rule_cb49d8ffcad8_17 (e : Evidence) :
    review check_cb49d8ffcad8_17 e = .missing ↔ gap check_cb49d8ffcad8_17 e :=
  gap_iff check_cb49d8ffcad8_17 e
example : tests check_cb49d8ffcad8_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十九条（节选）　学校、幼儿园应当建立健全安全管理制度，
建立与健全事项
-/
def check_cb49d8ffcad8_19 : Rule := ⟨.both, "学校、幼儿园", "安全管理制度"⟩
theorem rule_cb49d8ffcad8_19 (e : Evidence) :
    review check_cb49d8ffcad8_19 e = .missing ↔ gap check_cb49d8ffcad8_19 e :=
  gap_iff check_cb49d8ffcad8_19 e
example : tests check_cb49d8ffcad8_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十四条（节选）　提供住宿的学校、幼儿园应当建立住宿安全管理制度，
建立或设立事项
-/
def check_cb49d8ffcad8_24 : Rule := ⟨.establish, "提供住宿的学校、幼儿园", "住宿安全管理制度"⟩
theorem rule_cb49d8ffcad8_24 (e : Evidence) :
    review check_cb49d8ffcad8_24 e = .missing ↔ gap check_cb49d8ffcad8_24 e :=
  gap_iff check_cb49d8ffcad8_24 e
example : tests check_cb49d8ffcad8_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第七条（节选）　县级以上机关事务管理部门和同级机关之间应当建立密切协作、互相配合、信息共享的机制，
建立或设立事项
-/
def check_4f43aa8b1966_7 : Rule := ⟨.establish, "县级以上机关事务管理部门和同级机关之间", "密切协作、互相配合、信息共享的机制"⟩
theorem rule_4f43aa8b1966_7 (e : Evidence) :
    review check_4f43aa8b1966_7 e = .missing ↔ gap check_4f43aa8b1966_7 e :=
  gap_iff check_4f43aa8b1966_7 e
example : tests check_4f43aa8b1966_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第三十条（节选）　县级以上机关事务管理部门应当建立健全应对重特大突发事件后勤保障机制，
建立与健全事项
-/
def check_4f43aa8b1966_30 : Rule := ⟨.both, "县级以上机关事务管理部门", "应对重特大突发事件后勤保障机制"⟩
theorem rule_4f43aa8b1966_30 (e : Evidence) :
    review check_4f43aa8b1966_30 e = .missing ↔ gap check_4f43aa8b1966_30 e :=
  gap_iff check_4f43aa8b1966_30 e
example : tests check_4f43aa8b1966_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，
建立与健全事项
-/
def check_41982529919a_16 : Rule := ⟨.both, "档案馆和机关、团体、企业事业单位以及其他组织", "档案安全工作机制"⟩
theorem rule_41982529919a_16 (e : Evidence) :
    review check_41982529919a_16 e = .missing ↔ gap check_41982529919a_16 e :=
  gap_iff check_41982529919a_16 e
example : tests check_41982529919a_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十条（节选）　省、设区的市人民政府应当完善政府性融资担保体系，
健全或完善事项
-/
def check_f5bc3fadea96_30 : Rule := ⟨.improve, "省、设区的市人民政府", "政府性融资担保体系"⟩
theorem rule_f5bc3fadea96_30 (e : Evidence) :
    review check_f5bc3fadea96_30 e = .missing ↔ gap check_f5bc3fadea96_30 e :=
  gap_iff check_f5bc3fadea96_30 e
example : tests check_f5bc3fadea96_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十八条（节选）　建设项目应当制定节约用水方案，
制定文件
-/
def check_1afa8a0a96d5_38 : Rule := ⟨.formulate, "建设项目", "节约用水方案"⟩
theorem rule_1afa8a0a96d5_38 (e : Evidence) :
    review check_1afa8a0a96d5_38 e = .missing ↔ gap check_1afa8a0a96d5_38 e :=
  gap_iff check_1afa8a0a96d5_38 e
example : tests check_1afa8a0a96d5_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第三条（节选）　流域内设区的市、县（市、区）人民政府应当将水资源管理和水环境保护工作纳入本级人民政府目标责任制考核范围。
纳入或列入事项
-/
def check_e47aae4d68ce_3 : Rule := ⟨.includeIn "本级人民政府目标责任制考核范围", "流域内设区的市、县（市、区）人民政府", "水资源管理和水环境保护工作"⟩
theorem rule_e47aae4d68ce_3 (e : Evidence) :
    review check_e47aae4d68ce_3 e = .missing ↔ gap check_e47aae4d68ce_3 e :=
  gap_iff check_e47aae4d68ce_3 e
example : tests check_e47aae4d68ce_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第七条（节选）　省人民政府和汾河流域市、县（市、区）人民政府，应当把汾河流域水污染防治规划纳入本行政区域的国民经济和社会发展中长期规划，
纳入或列入事项
-/
def check_65a5093646bd_7 : Rule := ⟨.includeIn "本行政区域的国民经济和社会发展中长期规划", "省人民政府和汾河流域市、县（市、区）人民政府，", "汾河流域水污染防治规划"⟩
theorem rule_65a5093646bd_7 (e : Evidence) :
    review check_65a5093646bd_7 e = .missing ↔ gap check_65a5093646bd_7 e :=
  gap_iff check_65a5093646bd_7 e
example : tests check_65a5093646bd_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十七条（节选）　县（市、区）人民政府水行政主管部门应当建立河道检查制度，
建立或设立事项
-/
def check_5fd285067b00_27 : Rule := ⟨.establish, "县（市、区）人民政府水行政主管部门", "河道检查制度"⟩
theorem rule_5fd285067b00_27 (e : Evidence) :
    review check_5fd285067b00_27 e = .missing ↔ gap check_5fd285067b00_27 e :=
  gap_iff check_5fd285067b00_27 e
example : tests check_5fd285067b00_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第三十五条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全法律援助信息共享机制，
建立与健全事项
-/
def check_5b0efa5aada2_35 : Rule := ⟨.both, "人民法院、人民检察院、公安机关、司法行政部门", "法律援助信息共享机制"⟩
theorem rule_5b0efa5aada2_35 (e : Evidence) :
    review check_5b0efa5aada2_35 e = .missing ↔ gap check_5b0efa5aada2_35 e :=
  gap_iff check_5b0efa5aada2_35 e
example : tests check_5b0efa5aada2_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第二十九条（节选）　消费维权服务站应当建立和完善消费维权服务制度，
建立与健全事项
-/
def check_1e40c6ff9d63_29 : Rule := ⟨.both, "消费维权服务站", "消费维权服务制度"⟩
theorem rule_1e40c6ff9d63_29 (e : Evidence) :
    review check_1e40c6ff9d63_29 e = .missing ↔ gap check_1e40c6ff9d63_29 e :=
  gap_iff check_1e40c6ff9d63_29 e
example : tests check_1e40c6ff9d63_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十四条（节选）　消防救援机构应当制定年度消防监督检查计划，
制定文件
-/
def check_926a84e4ae54_54 : Rule := ⟨.formulate, "消防救援机构", "年度消防监督检查计划"⟩
theorem rule_926a84e4ae54_54 (e : Evidence) :
    review check_926a84e4ae54_54 e = .missing ↔ gap check_926a84e4ae54_54 e :=
  gap_iff check_926a84e4ae54_54 e
example : tests check_926a84e4ae54_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第七条（节选）　设区的市人民政府和具有清真饮食习惯的少数民族人口较多的县（市、区）人民政府，应当将清真食品网点建设纳入商业网点建设规划，
纳入或列入事项
-/
def check_81b35950058a_7 : Rule := ⟨.includeIn "商业网点建设规划", "设区的市人民政府和具有清真饮食习惯的少数民族人口较多的县（市、区）人民政府，", "清真食品网点建设"⟩
theorem rule_81b35950058a_7 (e : Evidence) :
    review check_81b35950058a_7 e = .missing ↔ gap check_81b35950058a_7 e :=
  gap_iff check_81b35950058a_7 e
example : tests check_81b35950058a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第八条（节选）　省人民政府、设区的市人民政府应当编制煤炭清洁高效利用规划，
编制文件
-/
def check_0606e41092f9_8 : Rule := ⟨.compile, "省人民政府、设区的市人民政府", "煤炭清洁高效利用规划"⟩
theorem rule_0606e41092f9_8 (e : Evidence) :
    review check_0606e41092f9_8 e = .missing ↔ gap check_0606e41092f9_8 e :=
  gap_iff check_0606e41092f9_8 e
example : tests check_0606e41092f9_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十七条（节选）　有关主管部门应当将国有企业煤炭清洁高效利用研发投入纳入企业绩效评价内容。
纳入或列入事项
-/
def check_0606e41092f9_27 : Rule := ⟨.includeIn "企业绩效评价内容", "有关主管部门", "国有企业煤炭清洁高效利用研发投入"⟩
theorem rule_0606e41092f9_27 (e : Evidence) :
    review check_0606e41092f9_27 e = .missing ↔ gap check_0606e41092f9_27 e :=
  gap_iff check_0606e41092f9_27 e
example : tests check_0606e41092f9_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十三条（节选）　瓶装液化石油气经营企业应当建立健全燃气用户服务信息系统，
建立与健全事项
-/
def check_4af4c06e380b_23 : Rule := ⟨.both, "瓶装液化石油气经营企业", "燃气用户服务信息系统"⟩
theorem rule_4af4c06e380b_23 (e : Evidence) :
    review check_4af4c06e380b_23 e = .missing ↔ gap check_4af4c06e380b_23 e :=
  gap_iff check_4af4c06e380b_23 e
example : tests check_4af4c06e380b_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第三十一条（节选）　非居民用户应当建立健全燃气安全管理制度，
建立与健全事项
-/
def check_4af4c06e380b_31 : Rule := ⟨.both, "非居民用户", "燃气安全管理制度"⟩
theorem rule_4af4c06e380b_31 (e : Evidence) :
    review check_4af4c06e380b_31 e = .missing ↔ gap check_4af4c06e380b_31 e :=
  gap_iff check_4af4c06e380b_31 e
example : tests check_4af4c06e380b_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第十二条（节选）　畜禽定点屠宰厂（场）应当建立畜禽屠宰质量安全管理制度，
建立或设立事项
-/
def check_0bf1c96b9d2f_12 : Rule := ⟨.establish, "畜禽定点屠宰厂（场）", "畜禽屠宰质量安全管理制度"⟩
theorem rule_0bf1c96b9d2f_12 (e : Evidence) :
    review check_0bf1c96b9d2f_12 e = .missing ↔ gap check_0bf1c96b9d2f_12 e :=
  gap_iff check_0bf1c96b9d2f_12 e
example : tests check_0bf1c96b9d2f_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第八条（节选）　设区的市、县（市、区）人民政府应当建立知识产权保护工作协调机制。
建立或设立事项
-/
def check_89a4654f3225_8 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "知识产权保护工作协调机制"⟩
theorem rule_89a4654f3225_8 (e : Evidence) :
    review check_89a4654f3225_8 e = .missing ↔ gap check_89a4654f3225_8 e :=
  gap_iff check_89a4654f3225_8 e
example : tests check_89a4654f3225_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十三条（节选）　县级以上人民政府确定的社会信用工作机构应当建立公共信用信息查询登记管理制度，
建立或设立事项
-/
def check_6a9c7b1d79ed_23 : Rule := ⟨.establish, "县级以上人民政府确定的社会信用工作机构", "公共信用信息查询登记管理制度"⟩
theorem rule_6a9c7b1d79ed_23 (e : Evidence) :
    review check_6a9c7b1d79ed_23 e = .missing ↔ gap check_6a9c7b1d79ed_23 e :=
  gap_iff check_6a9c7b1d79ed_23 e
example : tests check_6a9c7b1d79ed_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十四条（节选）　学校、有关职业培训机构等应当将诚信教育和信用知识纳入教学、培训的内容。
纳入或列入事项
-/
def check_6a9c7b1d79ed_34 : Rule := ⟨.includeIn "教学、培训的内容", "学校、有关职业培训机构等", "诚信教育和信用知识"⟩
theorem rule_6a9c7b1d79ed_34 (e : Evidence) :
    review check_6a9c7b1d79ed_34 e = .missing ↔ gap check_6a9c7b1d79ed_34 e :=
  gap_iff check_6a9c7b1d79ed_34 e
example : tests check_6a9c7b1d79ed_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第四十五条（节选）　省人民政府有关部门应当建立本行业、本领域信用评价机制，
建立或设立事项
-/
def check_6a9c7b1d79ed_45 : Rule := ⟨.establish, "省人民政府有关部门", "本行业、本领域信用评价机制"⟩
theorem rule_6a9c7b1d79ed_45 (e : Evidence) :
    review check_6a9c7b1d79ed_45 e = .missing ↔ gap check_6a9c7b1d79ed_45 e :=
  gap_iff check_6a9c7b1d79ed_45 e
example : tests check_6a9c7b1d79ed_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府应当建立公共场所随地吐痰行政处罚记录制度，
建立或设立事项
-/
def check_9e62fb888857_16 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "公共场所随地吐痰行政处罚记录制度"⟩
theorem rule_9e62fb888857_16 (e : Evidence) :
    review check_9e62fb888857_16 e = .missing ↔ gap check_9e62fb888857_16 e :=
  gap_iff check_9e62fb888857_16 e
example : tests check_9e62fb888857_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第七条（节选）　县级以上人民政府林业草原主管部门和农业农村、发展改革、财政、自然资源、公安等部门，应当建立禁牧、轮牧、休牧工作协调机制。
建立或设立事项
-/
def check_7b8bf3112d48_7 : Rule := ⟨.establish, "县级以上人民政府林业草原主管部门和农业农村、发展改革、财政、自然资源、公安等部门，", "禁牧、轮牧、休牧工作协调机制"⟩
theorem rule_7b8bf3112d48_7 (e : Evidence) :
    review check_7b8bf3112d48_7 e = .missing ↔ gap check_7b8bf3112d48_7 e :=
  gap_iff check_7b8bf3112d48_7 e
example : tests check_7b8bf3112d48_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第十五条（节选）　县级以上人民政府应当制定扶持政策，
制定文件
-/
def check_7b8bf3112d48_15 : Rule := ⟨.formulate, "县级以上人民政府", "扶持政策"⟩
theorem rule_7b8bf3112d48_15 (e : Evidence) :
    review check_7b8bf3112d48_15 e = .missing ↔ gap check_7b8bf3112d48_15 e :=
  gap_iff check_7b8bf3112d48_15 e
example : tests check_7b8bf3112d48_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第三十八条（节选）　省人民政府应当建立科学技术人才评价机制，
建立或设立事项
-/
def check_ffcac9ec235b_38 : Rule := ⟨.establish, "省人民政府", "科学技术人才评价机制"⟩
theorem rule_ffcac9ec235b_38 (e : Evidence) :
    review check_ffcac9ec235b_38 e = .missing ↔ gap check_ffcac9ec235b_38 e :=
  gap_iff check_ffcac9ec235b_38 e
example : tests check_ffcac9ec235b_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内的突发事件应对工作，应当将突发事件应对体系建设规划纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3b529a425401_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府负责本行政区域内的突发事件应对工作，", "突发事件应对体系建设规划"⟩
theorem rule_3b529a425401_5 (e : Evidence) :
    review check_3b529a425401_5 e = .missing ↔ gap check_3b529a425401_5 e :=
  gap_iff check_3b529a425401_5 e
example : tests check_3b529a425401_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十六条（节选）　县（市、区）人民政府及其相关部门、乡（镇）人民政府、街道办事处、居民委员会、村民委员会应当建立健全突发事件应对决策风险评估机制、矛盾纠纷调解机制，
建立与健全事项
-/
def check_3b529a425401_16 : Rule := ⟨.both, "县（市、区）人民政府及其相关部门、乡（镇）人民政府、街道办事处、居民委员会、村民委员会", "突发事件应对决策风险评估机制、矛盾纠纷调解机制"⟩
theorem rule_3b529a425401_16 (e : Evidence) :
    review check_3b529a425401_16 e = .missing ↔ gap check_3b529a425401_16 e :=
  gap_iff check_3b529a425401_16 e
example : tests check_3b529a425401_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第二十四条（节选）　省人民政府及有关部门和单位、设区的市人民政府、县（市、区）人民政府应当建立应急平台，
建立或设立事项
-/
def check_3b529a425401_24 : Rule := ⟨.establish, "省人民政府及有关部门和单位、设区的市人民政府、县（市、区）人民政府", "应急平台"⟩
theorem rule_3b529a425401_24 (e : Evidence) :
    review check_3b529a425401_24 e = .missing ↔ gap check_3b529a425401_24 e :=
  gap_iff check_3b529a425401_24 e
example : tests check_3b529a425401_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十三条（节选）　省、设区的市人民政府应当建立健全粮食风险基金制度。
建立与健全事项
-/
def check_1921ee1cca1e_33 : Rule := ⟨.both, "省、设区的市人民政府", "粮食风险基金制度"⟩
theorem rule_1921ee1cca1e_33 (e : Evidence) :
    review check_1921ee1cca1e_33 e = .missing ↔ gap check_1921ee1cca1e_33 e :=
  gap_iff check_1921ee1cca1e_33 e
example : tests check_1921ee1cca1e_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十三条（节选）　县级以上红十字会应当建立红十字应急救援体系，
建立或设立事项
-/
def check_ff18f64d3188_13 : Rule := ⟨.establish, "县级以上红十字会", "红十字应急救援体系"⟩
theorem rule_ff18f64d3188_13 (e : Evidence) :
    review check_ff18f64d3188_13 e = .missing ↔ gap check_ff18f64d3188_13 e :=
  gap_iff check_ff18f64d3188_13 e
example : tests check_ff18f64d3188_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十四条（节选）　县级以上红十字会应当建立红十字人道救助体系，
建立或设立事项
-/
def check_ff18f64d3188_14 : Rule := ⟨.establish, "县级以上红十字会", "红十字人道救助体系"⟩
theorem rule_ff18f64d3188_14 (e : Evidence) :
    review check_ff18f64d3188_14 e = .missing ↔ gap check_ff18f64d3188_14 e :=
  gap_iff check_ff18f64d3188_14 e
example : tests check_ff18f64d3188_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十五条（节选）　县级以上红十字会应当建立红十字应急救护培训体系，
建立或设立事项
-/
def check_ff18f64d3188_15 : Rule := ⟨.establish, "县级以上红十字会", "红十字应急救护培训体系"⟩
theorem rule_ff18f64d3188_15 (e : Evidence) :
    review check_ff18f64d3188_15 e = .missing ↔ gap check_ff18f64d3188_15 e :=
  gap_iff check_ff18f64d3188_15 e
example : tests check_ff18f64d3188_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十八条（节选）　县级以上红十字会应当建立财务管理、内部控制、审计公开、监督检查等制度。
建立或设立事项
-/
def check_ff18f64d3188_28 : Rule := ⟨.establish, "县级以上红十字会", "财务管理、内部控制、审计公开、监督检查等制度"⟩
theorem rule_ff18f64d3188_28 (e : Evidence) :
    review check_ff18f64d3188_28 e = .missing ↔ gap check_ff18f64d3188_28 e :=
  gap_iff check_ff18f64d3188_28 e
example : tests check_ff18f64d3188_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三十条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府灾害应急响应体系；
纳入或列入事项
-/
def check_ff18f64d3188_30 : Rule := ⟨.includeIn "政府灾害应急响应体系", "县级以上人民政府", "红十字应急救援工作"⟩
theorem rule_ff18f64d3188_30 (e : Evidence) :
    review check_ff18f64d3188_30 e = .missing ↔ gap check_ff18f64d3188_30 e :=
  gap_iff check_ff18f64d3188_30 e
example : tests check_ff18f64d3188_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第九条（节选）　设区的市、县(市)人民政府规划主管部门应当将绿色建筑发展专项规划相关要求纳入控制性详细规划，
纳入或列入事项
-/
def check_604cbc00275b_9 : Rule := ⟨.includeIn "控制性详细规划", "设区的市、县(市)人民政府规划主管部门", "绿色建筑发展专项规划相关要求"⟩
theorem rule_604cbc00275b_9 (e : Evidence) :
    review check_604cbc00275b_9 e = .missing ↔ gap check_604cbc00275b_9 e :=
  gap_iff check_604cbc00275b_9 e
example : tests check_604cbc00275b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十二条（节选）　设区的市、县(市)人民政府自然资源、审批服务管理部门应当将绿色建筑建设指标纳入建设工程规划审查范围。
纳入或列入事项
-/
def check_604cbc00275b_12 : Rule := ⟨.includeIn "建设工程规划审查范围", "设区的市、县(市)人民政府自然资源、审批服务管理部门", "绿色建筑建设指标"⟩
theorem rule_604cbc00275b_12 (e : Evidence) :
    review check_604cbc00275b_12 e = .missing ↔ gap check_604cbc00275b_12 e :=
  gap_iff check_604cbc00275b_12 e
example : tests check_604cbc00275b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第二十八条（节选）　新建、改建、扩建的建设项目，建设单位应当制定节水措施，
制定文件
-/
def check_5aade6f0fe33_28 : Rule := ⟨.formulate, "新建、改建、扩建的建设项目，建设单位", "节水措施"⟩
theorem rule_5aade6f0fe33_28 (e : Evidence) :
    review check_5aade6f0fe33_28 e = .missing ↔ gap check_5aade6f0fe33_28 e :=
  gap_iff check_5aade6f0fe33_28 e
example : tests check_5aade6f0fe33_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第四十六条（节选）　交通运输主管部门以及公安、生态环境、市场监督管理等相关部门应当建立道路运输信息共享机制。
建立或设立事项
-/
def check_299b4f41a4cb_46 : Rule := ⟨.establish, "交通运输主管部门以及公安、生态环境、市场监督管理等相关部门", "道路运输信息共享机制"⟩
theorem rule_299b4f41a4cb_46 (e : Evidence) :
    review check_299b4f41a4cb_46 e = .missing ↔ gap check_299b4f41a4cb_46 e :=
  gap_iff check_299b4f41a4cb_46 e
example : tests check_299b4f41a4cb_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第八条（节选）　职工食堂应当建立用餐人数和就餐情况统计分析制度，
建立或设立事项
-/
def check_d1ab33cc2c2b_8 : Rule := ⟨.establish, "职工食堂", "用餐人数和就餐情况统计分析制度"⟩
theorem rule_d1ab33cc2c2b_8 (e : Evidence) :
    review check_d1ab33cc2c2b_8 e = .missing ↔ gap check_d1ab33cc2c2b_8 e :=
  gap_iff check_d1ab33cc2c2b_8 e
example : tests check_d1ab33cc2c2b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十条（节选）　公安机关对有严重不良行为的未成年人进行矫治教育，应当建立矫治教育档案，
建立或设立事项
-/
def check_e2e5ce352c7f_30 : Rule := ⟨.establish, "公安机关对有严重不良行为的未成年人进行矫治教育，", "矫治教育档案"⟩
theorem rule_e2e5ce352c7f_30 (e : Evidence) :
    review check_e2e5ce352c7f_30 e = .missing ↔ gap check_e2e5ce352c7f_30 e :=
  gap_iff check_e2e5ce352c7f_30 e
example : tests check_e2e5ce352c7f_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十二条（节选）　县（市、区）人民政府应当制定食品安全年度监督管理计划，
制定文件
-/
def check_e87f9fb5337d_32 : Rule := ⟨.formulate, "县（市、区）人民政府", "食品安全年度监督管理计划"⟩
theorem rule_e87f9fb5337d_32 (e : Evidence) :
    review check_e87f9fb5337d_32 e = .missing ↔ gap check_e87f9fb5337d_32 e :=
  gap_iff check_e87f9fb5337d_32 e
example : tests check_e87f9fb5337d_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十一条（节选）　省高速公路综合行政执法机构、省公安机关交通管理部门应当建立联合执法机制，
建立或设立事项
-/
def check_bc3d1024eb4a_41 : Rule := ⟨.establish, "省高速公路综合行政执法机构、省公安机关交通管理部门", "联合执法机制"⟩
theorem rule_bc3d1024eb4a_41 (e : Evidence) :
    review check_bc3d1024eb4a_41 e = .missing ↔ gap check_bc3d1024eb4a_41 e :=
  gap_iff check_bc3d1024eb4a_41 e
example : tests check_bc3d1024eb4a_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第十五条（节选）　省人民政府应当编制生态环境分区管控方案，
编制文件
-/
def check_e0ce3311300c_15 : Rule := ⟨.compile, "省人民政府", "生态环境分区管控方案"⟩
theorem rule_e0ce3311300c_15 (e : Evidence) :
    review check_e0ce3311300c_15 e = .missing ↔ gap check_e0ce3311300c_15 e :=
  gap_iff check_e0ce3311300c_15 e
example : tests check_e0ce3311300c_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
