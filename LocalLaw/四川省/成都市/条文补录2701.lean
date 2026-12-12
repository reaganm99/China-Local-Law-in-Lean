import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第六条（节选）　编制旅游发展规划，应当与建设世界文化旅游名城和国际消费中心城市的目标定位相一致，
一致关系核对
-/
def check_81eb5e09953f_6 : Rule := ⟨"编制旅游发展规划，", .relation, "与", "建设世界文化旅游名城和国际消费中心城市的目标定位", "相一致"⟩
theorem rule_81eb5e09953f_6 (e : Evidence) :
    review check_81eb5e09953f_6 e = .met ↔ fulfilled check_81eb5e09953f_6 e :=
  met_iff check_81eb5e09953f_6 e
example : tests check_81eb5e09953f_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十四条（节选）　公厕外立面造型、色调和风格应当与周围环境景观相协调，
协调关系核对
-/
def check_a88d2e34a41d_14 : Rule := ⟨"公厕外立面造型、色调和风格", .relation, "与", "周围环境景观", "相协调"⟩
theorem rule_a88d2e34a41d_14 (e : Evidence) :
    review check_a88d2e34a41d_14 e = .met ↔ fulfilled check_a88d2e34a41d_14 e :=
  met_iff check_a88d2e34a41d_14 e
example : tests check_a88d2e34a41d_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十四条（节选）　公园建设施工、监理应由具有相应资质等级的单位承担，施工、监理单位必须按照批准的公园设计进行施工和监理。
遵照依据核对
-/
def check_150ddaea0c1c_14 : Rule := ⟨"公园建设施工、监理应由具有相应资质等级的单位承担，施工、监理单位", .source, "按照", "批准的公园设计", "进行施工和监理"⟩
theorem rule_150ddaea0c1c_14 (e : Evidence) :
    review check_150ddaea0c1c_14 e = .met ↔ fulfilled check_150ddaea0c1c_14 e :=
  met_iff check_150ddaea0c1c_14 e
example : tests check_150ddaea0c1c_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十二条（节选）　市人民政府应当采取有效措施确保兴隆湖区域生态用地规模不减少。
明示途径核对
-/
def check_4c9598dcd48e_12 : Rule := ⟨"市人民政府", .means, "采取", "有效措施", "确保兴隆湖区域生态用地规模不减少"⟩
theorem rule_4c9598dcd48e_12 (e : Evidence) :
    review check_4c9598dcd48e_12 e = .met ↔ fulfilled check_4c9598dcd48e_12 e :=
  met_iff check_4c9598dcd48e_12 e
example : tests check_4c9598dcd48e_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三十八条（节选）　养老护理人员的工资待遇应当与职业资格证书、技术等级相适应，
适应关系核对
-/
def check_f429f881d0e9_38 : Rule := ⟨"养老护理人员的工资待遇", .relation, "与", "职业资格证书、技术等级", "相适应"⟩
theorem rule_f429f881d0e9_38 (e : Evidence) :
    review check_f429f881d0e9_38 e = .met ↔ fulfilled check_f429f881d0e9_38 e :=
  met_iff check_f429f881d0e9_38 e
example : tests check_f429f881d0e9_38 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十六条（节选）　地下空间建设项目施工过程中，施工单位应当根据需要进行风险评估，
遵照依据核对
-/
def check_0b453f2f8185_26 : Rule := ⟨"地下空间建设项目施工过程中，施工单位", .source, "根据", "需要", "进行风险评估"⟩
theorem rule_0b453f2f8185_26 (e : Evidence) :
    review check_0b453f2f8185_26 e = .met ↔ fulfilled check_0b453f2f8185_26 e :=
  met_iff check_0b453f2f8185_26 e
example : tests check_0b453f2f8185_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十八条（节选）　市人民政府年度立法工作计划应当与常务委员会立法规划和年度立法计划相衔接。
衔接关系核对
-/
def check_13842227fe27_18 : Rule := ⟨"市人民政府年度立法工作计划", .relation, "与", "常务委员会立法规划和年度立法计划", "相衔接"⟩
theorem rule_13842227fe27_18 (e : Evidence) :
    review check_13842227fe27_18 e = .met ↔ fulfilled check_13842227fe27_18 e :=
  met_iff check_13842227fe27_18 e
example : tests check_13842227fe27_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十五条（节选）　常务委员会法制工作机构应当按要求，将审查情况向提出审查建议的单位和个人反馈，
遵照依据核对
-/
def check_13842227fe27_65 : Rule := ⟨"常务委员会法制工作机构", .source, "按", "要求", "将审查情况向提出审查建议的单位和个人反馈"⟩
theorem rule_13842227fe27_65 (e : Evidence) :
    review check_13842227fe27_65 e = .met ↔ fulfilled check_13842227fe27_65 e :=
  met_iff check_13842227fe27_65 e
example : tests check_13842227fe27_65 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七十五条（节选）　对本市法规、规章和其他配套实施的规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_13842227fe27_75 : Rule := ⟨"对本市法规、规章和其他配套实施的规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_13842227fe27_75 (e : Evidence) :
    review check_13842227fe27_75 e = .met ↔ fulfilled check_13842227fe27_75 e :=
  met_iff check_13842227fe27_75 e
example : tests check_13842227fe27_75 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十条（节选）　市辖区和市人民政府确定的特定区域规划的制定和实施应当与完善功能、提高产业层次、提升城市品质、合理调控人口规模、控制建设强度相结合，
结合关系核对
-/
def check_e8fa2328d344_10 : Rule := ⟨"市辖区和市人民政府确定的特定区域规划的制定和实施", .relation, "与", "完善功能、提高产业层次、提升城市品质、合理调控人口规模、控制建设强度", "相结合"⟩
theorem rule_e8fa2328d344_10 (e : Evidence) :
    review check_e8fa2328d344_10 e = .met ↔ fulfilled check_e8fa2328d344_10 e :=
  met_iff check_e8fa2328d344_10 e
example : tests check_e8fa2328d344_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第十条（节选）　市和区（市）县人民政府编制和实施城乡规划、各类专项规划和设计，应当按照城市总体规划确定的一山连两翼的城市整体空间格局和人城境业和谐统一的公园城市形态，
遵照依据核对
-/
def check_9bd4cf5abcf3_10 : Rule := ⟨"市和区（市）县人民政府编制和实施城乡规划、各类专项规划和设计，", .source, "按照", "城市总体规划", "确定的一山连两翼的城市整体空间格局和人城境业和谐统一的公园城市形态"⟩
theorem rule_9bd4cf5abcf3_10 (e : Evidence) :
    review check_9bd4cf5abcf3_10 e = .met ↔ fulfilled check_9bd4cf5abcf3_10 e :=
  met_iff check_9bd4cf5abcf3_10 e
example : tests check_9bd4cf5abcf3_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十六条（节选）　编制城市更新年度实施计划应当结合城市体检评估结果，优先考虑存在安全隐患、居住环境差、市政基础设施和公共服务设施薄弱、风貌急需整治提升，
结合情形核对
-/
def check_8b551e7085db_16 : Rule := ⟨"编制城市更新年度实施计划", .circumstance, "结合", "城市体检评估结果", "优先考虑存在安全隐患、居住环境差、市政基础设施和公共服务设施薄弱、风貌急需整治提升"⟩
theorem rule_8b551e7085db_16 (e : Evidence) :
    review check_8b551e7085db_16 e = .met ↔ fulfilled check_8b551e7085db_16 e :=
  met_iff check_8b551e7085db_16 e
example : tests check_8b551e7085db_16 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十三条（节选）　城市道路、广场、绿道、公园绿地、下穿隧道、水利设施、重要水域岸线以及实行城市化管理区域内的其他道路等公共区域，应当按照城市照明规划设置功能照明设施。
遵照依据核对
-/
def check_3c7f56a488ab_13 : Rule := ⟨"城市道路、广场、绿道、公园绿地、下穿隧道、水利设施、重要水域岸线以及实行城市化管理区域内的其他道路等公共区域，", .source, "按照", "城市照明规划", "设置功能照明设施"⟩
theorem rule_3c7f56a488ab_13 (e : Evidence) :
    review check_3c7f56a488ab_13 e = .met ↔ fulfilled check_3c7f56a488ab_13 e :=
  met_iff check_3c7f56a488ab_13 e
example : tests check_3c7f56a488ab_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十五条（节选）　在本市使用的重型柴油车、重型燃气车和在用的非道路移动机械，应当按照规定安装远程排放管理车载终端，
遵照依据核对
-/
def check_e5d34c41c2db_25 : Rule := ⟨"在本市使用的重型柴油车、重型燃气车和在用的非道路移动机械，", .source, "按照", "规定", "安装远程排放管理车载终端"⟩
theorem rule_e5d34c41c2db_25 (e : Evidence) :
    review check_e5d34c41c2db_25 e = .met ↔ fulfilled check_e5d34c41c2db_25 e :=
  met_iff check_e5d34c41c2db_25 e
example : tests check_e5d34c41c2db_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十二条（节选）　房屋建筑和市政基础设施工程、道路施工等工地及混凝土（砂浆）搅拌站，应当按照规定安装扬尘在线视频监测系统并接入有关部门的监管平台。
遵照依据核对
-/
def check_e5d34c41c2db_32 : Rule := ⟨"房屋建筑和市政基础设施工程、道路施工等工地及混凝土（砂浆）搅拌站，", .source, "按照", "规定", "安装扬尘在线视频监测系统并接入有关部门的监管平台"⟩
theorem rule_e5d34c41c2db_32 (e : Evidence) :
    review check_e5d34c41c2db_32 e = .met ↔ fulfilled check_e5d34c41c2db_32 e :=
  met_iff check_e5d34c41c2db_32 e
example : tests check_e5d34c41c2db_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十九条（节选）　河道、市政排水管网及污水处理厂等可能产生恶臭的水体和场所，其管理者和经营管理单位应当采取有效措施减少恶臭气体排放。
明示途径核对
-/
def check_e5d34c41c2db_39 : Rule := ⟨"河道、市政排水管网及污水处理厂等可能产生恶臭的水体和场所，其管理者和经营管理单位", .means, "采取", "有效措施", "减少恶臭气体排放"⟩
theorem rule_e5d34c41c2db_39 (e : Evidence) :
    review check_e5d34c41c2db_39 e = .met ↔ fulfilled check_e5d34c41c2db_39 e :=
  met_iff check_e5d34c41c2db_39 e
example : tests check_e5d34c41c2db_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十二条（节选）　各单位职工代表大会的妇女代表比例应当与本单位的女职工比例相适应。
适应关系核对
-/
def check_02a158a1f9fd_12 : Rule := ⟨"各单位职工代表大会的妇女代表比例", .relation, "与", "本单位的女职工比例", "相适应"⟩
theorem rule_02a158a1f9fd_12 (e : Evidence) :
    review check_02a158a1f9fd_12 e = .met ↔ fulfilled check_02a158a1f9fd_12 e :=
  met_iff check_02a158a1f9fd_12 e
example : tests check_02a158a1f9fd_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第二十三条（节选）　用人单位和公共场所管理单位应当采取措施，预防和制止对妇女的性骚扰。
明示途径核对
-/
def check_02a158a1f9fd_23 : Rule := ⟨"用人单位和公共场所管理单位", .means, "采取", "措施", "预防和制止对妇女的性骚扰"⟩
theorem rule_02a158a1f9fd_23 (e : Evidence) :
    review check_02a158a1f9fd_23 e = .met ↔ fulfilled check_02a158a1f9fd_23 e :=
  met_iff check_02a158a1f9fd_23 e
example : tests check_02a158a1f9fd_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十六条（节选）　因公共利益需要征收、征用宗教活动场所的建（构）筑物、园林等，应当按照法律、法规的有关规定办理。
遵照依据核对
-/
def check_6703b884312d_16 : Rule := ⟨"因公共利益需要征收、征用宗教活动场所的建（构）筑物、园林等，", .source, "按照", "法律、法规的有关规定", "办理"⟩
theorem rule_6703b884312d_16 (e : Evidence) :
    review check_6703b884312d_16 e = .met ↔ fulfilled check_6703b884312d_16 e :=
  met_iff check_6703b884312d_16 e
example : tests check_6703b884312d_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第四条（节选）　设置户外广告和招牌应当与区域规划功能相适应，
适应关系核对
-/
def check_1d3a7abe210d_4 : Rule := ⟨"设置户外广告和招牌", .relation, "与", "区域规划功能", "相适应"⟩
theorem rule_1d3a7abe210d_4 (e : Evidence) :
    review check_1d3a7abe210d_4 e = .met ↔ fulfilled check_1d3a7abe210d_4 e :=
  met_iff check_1d3a7abe210d_4 e
example : tests check_1d3a7abe210d_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十三条（节选）　进行地下勘探、采矿、工程降排水、地下空间利用等可能造成地下水污染的活动，应当采取防护性措施，防止地下水污染。
明示途径核对
-/
def check_709a0cf85ff7_33 : Rule := ⟨"进行地下勘探、采矿、工程降排水、地下空间利用等可能造成地下水污染的活动，", .means, "采取", "防护性措施", "防止地下水污染"⟩
theorem rule_709a0cf85ff7_33 (e : Evidence) :
    review check_709a0cf85ff7_33 e = .met ↔ fulfilled check_709a0cf85ff7_33 e :=
  met_iff check_709a0cf85ff7_33 e
example : tests check_709a0cf85ff7_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第十条（节选）　开发利用水资源，应当依照水资源综合规划和专业规划实施，
遵照依据核对
-/
def check_a0564e1806c3_10 : Rule := ⟨"开发利用水资源，", .source, "依照", "水资源综合规划和专业规划", "实施"⟩
theorem rule_a0564e1806c3_10 (e : Evidence) :
    review check_a0564e1806c3_10 e = .met ↔ fulfilled check_a0564e1806c3_10 e :=
  met_iff check_a0564e1806c3_10 e
example : tests check_a0564e1806c3_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第九条（节选）　法律援助人员提供法律服务的形式和范围，应当与其从业资格相适应。
适应关系核对
-/
def check_05f22fa19209_9 : Rule := ⟨"法律援助人员提供法律服务的形式和范围，", .relation, "与", "其从业资格", "相适应"⟩
theorem rule_05f22fa19209_9 (e : Evidence) :
    review check_05f22fa19209_9 e = .met ↔ fulfilled check_05f22fa19209_9 e :=
  met_iff check_05f22fa19209_9 e
example : tests check_05f22fa19209_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第二十四条（节选）　燃气销售价格，应当与当地经济社会发展水平相适应。
适应关系核对
-/
def check_4188d2d5268c_24 : Rule := ⟨"燃气销售价格，", .relation, "与", "当地经济社会发展水平", "相适应"⟩
theorem rule_4188d2d5268c_24 (e : Evidence) :
    review check_4188d2d5268c_24 e = .met ↔ fulfilled check_4188d2d5268c_24 e :=
  met_iff check_4188d2d5268c_24 e
example : tests check_4188d2d5268c_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十四条（节选）　市和有关区县人民政府应当采取有效措施，确保本辖区内的环城生态区生态用地规模不减少。
明示途径核对
-/
def check_ab30fc61aa5b_14 : Rule := ⟨"市和有关区县人民政府", .means, "采取", "有效措施", "确保本辖区内的环城生态区生态用地规模不减少"⟩
theorem rule_ab30fc61aa5b_14 (e : Evidence) :
    review check_ab30fc61aa5b_14 e = .met ↔ fulfilled check_ab30fc61aa5b_14 e :=
  met_iff check_ab30fc61aa5b_14 e
example : tests check_ab30fc61aa5b_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三条（节选）　社区发展治理应当按照建设践行新发展理念的公园城市示范区的要求，凸显舒心美好、宜居乐业、绿色生态、蜀风雅韵、良序善治的高品质生活特质，
遵照依据核对
-/
def check_67152250d4cb_3 : Rule := ⟨"社区发展治理", .source, "按照", "建设践行新发展理念的公园城市示范区的要求", "凸显舒心美好、宜居乐业、绿色生态、蜀风雅韵、良序善治的高品质生活特质"⟩
theorem rule_67152250d4cb_3 (e : Evidence) :
    review check_67152250d4cb_3 e = .met ↔ fulfilled check_67152250d4cb_3 e :=
  met_iff check_67152250d4cb_3 e
example : tests check_67152250d4cb_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第十二条（节选）　新建建筑应当按照国家、四川省和本市关于装配式建筑的有关要求分级分类进行规划、设计、建设。
遵照依据核对
-/
def check_f0914e60044f_12 : Rule := ⟨"新建建筑", .source, "按照", "国家、四川省和本市关于装配式建筑的有关要求分级分类", "进行规划、设计、建设"⟩
theorem rule_f0914e60044f_12 (e : Evidence) :
    review check_f0914e60044f_12 e = .met ↔ fulfilled check_f0914e60044f_12 e :=
  met_iff check_f0914e60044f_12 e
example : tests check_f0914e60044f_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十四条（节选）　市和区（市）县人民政府及相关部门应当按照绿色、低碳、健康发展要求，大力培育绿色建材生产企业，
遵照依据核对
-/
def check_f0914e60044f_34 : Rule := ⟨"市和区（市）县人民政府及相关部门", .source, "按照", "绿色、低碳、健康发展要求", "大力培育绿色建材生产企业"⟩
theorem rule_f0914e60044f_34 (e : Evidence) :
    review check_f0914e60044f_34 e = .met ↔ fulfilled check_f0914e60044f_34 e :=
  met_iff check_f0914e60044f_34 e
example : tests check_f0914e60044f_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第三十一条（节选）　公园场景设计应当根据地域特点，利用原有地形地貌、水体、植被和历史文化遗址等自然、人文条件，
遵照依据核对
-/
def check_959632bbfd68_31 : Rule := ⟨"公园场景设计", .source, "根据", "地域特点", "利用原有地形地貌、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_959632bbfd68_31 (e : Evidence) :
    review check_959632bbfd68_31 e = .met ↔ fulfilled check_959632bbfd68_31 e :=
  met_iff check_959632bbfd68_31 e
example : tests check_959632bbfd68_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四条（节选）　市和区(市)县人民政府编制的土地利用总体规划和城乡统筹规划，应当与本地职业教育发展规划相衔接。
衔接关系核对
-/
def check_76cf1a8fa0d1_4 : Rule := ⟨"市和区(市)县人民政府编制的土地利用总体规划和城乡统筹规划，", .relation, "与", "本地职业教育发展规划", "相衔接"⟩
theorem rule_76cf1a8fa0d1_4 (e : Evidence) :
    review check_76cf1a8fa0d1_4 e = .met ↔ fulfilled check_76cf1a8fa0d1_4 e :=
  met_iff check_76cf1a8fa0d1_4 e
example : tests check_76cf1a8fa0d1_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十条（节选）　市和区（市）县规划和自然资源行政主管部门编制国土空间规划，应当依据相关法律法规，严格控制饮用水水源保护区内的规划用地和项目建设。
遵照依据核对
-/
def check_316db6803b46_30 : Rule := ⟨"市和区（市）县规划和自然资源行政主管部门编制国土空间规划，", .source, "依据", "相关法律法规", "严格控制饮用水水源保护区内的规划用地和项目建设"⟩
theorem rule_316db6803b46_30 (e : Evidence) :
    review check_316db6803b46_30 e = .met ↔ fulfilled check_316db6803b46_30 e :=
  met_iff check_316db6803b46_30 e
example : tests check_316db6803b46_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十条（节选）　城市森林公园规划应当与本区域国土空间规划、生态环境保护规划、风景名胜区等保护区的规划相衔接。
衔接关系核对
-/
def check_e581c3678186_10 : Rule := ⟨"城市森林公园规划", .relation, "与", "本区域国土空间规划、生态环境保护规划、风景名胜区等保护区的规划", "相衔接"⟩
theorem rule_e581c3678186_10 (e : Evidence) :
    review check_e581c3678186_10 e = .met ↔ fulfilled check_e581c3678186_10 e :=
  met_iff check_e581c3678186_10 e
example : tests check_e581c3678186_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
