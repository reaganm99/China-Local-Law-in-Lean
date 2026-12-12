import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当根据发展需要，安排全域旅游发展经费，
根据实际情况办理
-/
def check_3a54d505a63c_29 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据发展需要", "安排全域旅游发展经费"⟩
theorem rule_3a54d505a63c_29 (e : Evidence) :
    review check_3a54d505a63c_29 e = .missing ↔ gap check_3a54d505a63c_29 e :=
  gap_iff check_3a54d505a63c_29 e
example : tests check_3a54d505a63c_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十一条（节选）　旅游景区、交通枢纽站点、商业中心等游客集中的场所，应当根据有关规定、标准，配建母婴设施、无障碍设施等公共服务设施，
依明示要求办理
-/
def check_3a54d505a63c_31 : Rule := ⟨"旅游景区、交通枢纽站点、商业中心等游客集中的场所，", .instruction, "根据有关规定、标准", "配建母婴设施、无障碍设施等公共服务设施"⟩
theorem rule_3a54d505a63c_31 (e : Evidence) :
    review check_3a54d505a63c_31 e = .missing ↔ gap check_3a54d505a63c_31 e :=
  gap_iff check_3a54d505a63c_31 e
example : tests check_3a54d505a63c_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第七条（节选）　市人民政府住房和城乡建设、生态环境、水行政等有关部门应当根据城市内河湖泊水生态、水环境情况，提出治理工程项目，
根据实际情况办理
-/
def check_fc0bdabb3c50_7 : Rule := ⟨"市人民政府住房和城乡建设、生态环境、水行政等有关部门", .circumstance, "根据城市内河湖泊水生态、水环境情况", "提出治理工程项目"⟩
theorem rule_fc0bdabb3c50_7 (e : Evidence) :
    review check_fc0bdabb3c50_7 e = .missing ↔ gap check_fc0bdabb3c50_7 e :=
  gap_iff check_fc0bdabb3c50_7 e
example : tests check_fc0bdabb3c50_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第九条（节选）　市、城区人民政府组织治理黑臭水体，应当结合城市内河湖泊污染源、水系分布和补水来源等情况，采取控源截污、内源治理、生态修复、活水保质等多种措施。
结合特定情况办理
-/
def check_fc0bdabb3c50_9 : Rule := ⟨"市、城区人民政府组织治理黑臭水体，", .consider, "结合城市内河湖泊污染源、水系分布和补水来源等情况", "采取控源截污、内源治理、生态修复、活水保质等多种措施"⟩
theorem rule_fc0bdabb3c50_9 (e : Evidence) :
    review check_fc0bdabb3c50_9 e = .missing ↔ gap check_fc0bdabb3c50_9 e :=
  gap_iff check_fc0bdabb3c50_9 e
example : tests check_fc0bdabb3c50_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第五条（节选）　县（市、区）人民政府、乡镇人民政府、街道办事处应当按照国家和自治区有关标准，组织开展卫生县（市）、卫生镇（乡）、卫生村、卫生先进单位创建活动和巩固提升活动。
依明示要求办理
-/
def check_5c3f6b84805c_5 : Rule := ⟨"县（市、区）人民政府、乡镇人民政府、街道办事处", .instruction, "按照国家和自治区有关标准", "组织开展卫生县（市）、卫生镇（乡）、卫生村、卫生先进单位创建活动和巩固提升活动"⟩
theorem rule_5c3f6b84805c_5 (e : Evidence) :
    review check_5c3f6b84805c_5 e = .missing ↔ gap check_5c3f6b84805c_5 e :=
  gap_iff check_5c3f6b84805c_5 e
example : tests check_5c3f6b84805c_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十五条（节选）　市、县（区）人民政府应当按照本行政区域环境噪声污染防治规划的要求，依法制定并实施辖区范围内造成环境噪声污染的工业企业搬迁计划。
依明示要求办理
-/
def check_19822b9404c3_15 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照本行政区域环境噪声污染防治规划的要求", "依法制定并实施辖区范围内造成环境噪声污染的工业企业搬迁计划"⟩
theorem rule_19822b9404c3_15 (e : Evidence) :
    review check_19822b9404c3_15 e = .missing ↔ gap check_19822b9404c3_15 e :=
  gap_iff check_19822b9404c3_15 e
example : tests check_19822b9404c3_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十条（节选）　建设单位和施工单位应当根据建设项目工程施工需要，安排噪声污染的防治费用，
根据实际情况办理
-/
def check_19822b9404c3_20 : Rule := ⟨"建设单位和施工单位", .circumstance, "根据建设项目工程施工需要", "安排噪声污染的防治费用"⟩
theorem rule_19822b9404c3_20 (e : Evidence) :
    review check_19822b9404c3_20 e = .missing ↔ gap check_19822b9404c3_20 e :=
  gap_iff check_19822b9404c3_20 e
example : tests check_19822b9404c3_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第四条（节选）　市、县（市、区）人民政府应当根据重点产业领域发展需要，加大对基础研究、应用基础研究、技术创新、成果转化的支持力度，
根据实际情况办理
-/
def check_2148dbf131d9_4 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据重点产业领域发展需要", "加大对基础研究、应用基础研究、技术创新、成果转化的支持力度"⟩
theorem rule_2148dbf131d9_4 (e : Evidence) :
    review check_2148dbf131d9_4 e = .missing ↔ gap check_2148dbf131d9_4 e :=
  gap_iff check_2148dbf131d9_4 e
example : tests check_2148dbf131d9_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第八条（节选）　市场监督管理、商务、住房城乡建设、交通运输、文化广电和旅游、卫生健康等部门应当按照职责，督促商品交易市场、住宅小区、施工现场、交通场站、旅游景区、医疗服务场所等场所的经营管理人及时清理违法小广告。
依明示要求办理
-/
def check_cdbf14db2846_8 : Rule := ⟨"市场监督管理、商务、住房城乡建设、交通运输、文化广电和旅游、卫生健康等部门", .instruction, "按照职责", "督促商品交易市场、住宅小区、施工现场、交通场站、旅游景区、医疗服务场所等场所的经营管理人及时清理违法小广告"⟩
theorem rule_cdbf14db2846_8 (e : Evidence) :
    review check_cdbf14db2846_8 e = .missing ↔ gap check_cdbf14db2846_8 e :=
  gap_iff check_cdbf14db2846_8 e
example : tests check_cdbf14db2846_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十四条（节选）　市、沿岸城区人民政府及其相关部门应当根据规划要求和有关技术标准、规范，建设对社会公众开放，
依明示要求办理
-/
def check_720546f42490_14 : Rule := ⟨"市、沿岸城区人民政府及其相关部门", .instruction, "根据规划要求和有关技术标准、规范", "建设对社会公众开放"⟩
theorem rule_720546f42490_14 (e : Evidence) :
    review check_720546f42490_14 e = .missing ↔ gap check_720546f42490_14 e :=
  gap_iff check_720546f42490_14 e
example : tests check_720546f42490_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十八条（节选）　邕江滨水区域公共空间内应当按照有关技术标准、规范，配套建设无障碍设施，
依明示要求办理
-/
def check_720546f42490_18 : Rule := ⟨"邕江滨水区域公共空间内", .instruction, "按照有关技术标准、规范", "配套建设无障碍设施"⟩
theorem rule_720546f42490_18 (e : Evidence) :
    review check_720546f42490_18 e = .missing ↔ gap check_720546f42490_18 e :=
  gap_iff check_720546f42490_18 e
example : tests check_720546f42490_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十条（节选）　市、县（区）人民政府应当根据本辖区重点水污染物排放总量控制指标和减排目标的要求，分解总量控制指标，
依明示要求办理
-/
def check_04302eb74247_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据本辖区重点水污染物排放总量控制指标和减排目标的要求", "分解总量控制指标"⟩
theorem rule_04302eb74247_10 (e : Evidence) :
    review check_04302eb74247_10 e = .missing ↔ gap check_04302eb74247_10 e :=
  gap_iff check_04302eb74247_10 e
example : tests check_04302eb74247_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十三条（节选）　市、县（区）人民政府应当根据流域水环境承载力和水质保护要求，依法划定畜禽和水产养殖禁养区、限养区，
依明示要求办理
-/
def check_04302eb74247_23 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据流域水环境承载力和水质保护要求", "依法划定畜禽和水产养殖禁养区、限养区"⟩
theorem rule_04302eb74247_23 (e : Evidence) :
    review check_04302eb74247_23 e = .missing ↔ gap check_04302eb74247_23 e :=
  gap_iff check_04302eb74247_23 e
example : tests check_04302eb74247_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二十四条（节选）　饮用水水源准保护区所在地的县（区）人民政府，应当按照饮用水水源保护规划，组织建设生活污水、垃圾的集中处理设施。
依明示要求办理
-/
def check_0c6ee43ad832_24 : Rule := ⟨"饮用水水源准保护区所在地的县（区）人民政府，", .instruction, "按照饮用水水源保护规划", "组织建设生活污水、垃圾的集中处理设施"⟩
theorem rule_0c6ee43ad832_24 (e : Evidence) :
    review check_0c6ee43ad832_24 e = .missing ↔ gap check_0c6ee43ad832_24 e :=
  gap_iff check_0c6ee43ad832_24 e
example : tests check_0c6ee43ad832_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十五条（节选）　经济技术开发区内的企事业单位应当依照国家、自治区和本市有关规定，实行最低工资标准和社会保障制度，
依明示要求办理
-/
def check_be165f0c0486_25 : Rule := ⟨"经济技术开发区内的企事业单位", .instruction, "依照国家、自治区和本市有关规定", "实行最低工资标准和社会保障制度"⟩
theorem rule_be165f0c0486_25 (e : Evidence) :
    review check_be165f0c0486_25 e = .missing ↔ gap check_be165f0c0486_25 e :=
  gap_iff check_be165f0c0486_25 e
example : tests check_be165f0c0486_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
