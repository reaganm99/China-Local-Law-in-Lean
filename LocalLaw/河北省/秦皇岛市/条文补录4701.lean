import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第四条（节选）　市、县级人民政府应当将入海河流水污染防治工作纳入国民经济和社会发展规划、国土空间规划以及水资源保护规划，确定年度河流水污染防治工作任务和目标，保障本行政区域的入海河流水环境质量达到或者优于国家和本省规定的标准，将入海河流污染防治工作经费纳入本级财政预算。
层级履行核对
-/
def check_81b68c1c9d14_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将入海河流水污染防治工作纳入国民经济和社会发展规划、国土空间规划以及水资源保护规划，确定年度河流水污染防治工作任务和目标，保障本行政区域的入海河流水环境质量达到或者优于国家和本省规定的标准，将入海河流污染防治工作经费纳入本级财政预算"⟩
theorem rule_81b68c1c9d14_4 (e : Evidence) :
    review check_81b68c1c9d14_4 e = .differentLevel ↔
    (e check_81b68c1c9d14_4).area = .yes ∧ ∃ k, (e check_81b68c1c9d14_4).category = some k ∧
      k ∉ check_81b68c1c9d14_4.named := other_level_iff check_81b68c1c9d14_4 e
example : tests check_81b68c1c9d14_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十四条（节选）　市、县级人民政府及其有关部门应当统筹协调指导，有序推进沟渠、坑塘管理工作。
层级履行核对
-/
def check_81b68c1c9d14_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "统筹协调指导，有序推进沟渠、坑塘管理工作"⟩
theorem rule_81b68c1c9d14_24 (e : Evidence) :
    review check_81b68c1c9d14_24 e = .differentLevel ↔
    (e check_81b68c1c9d14_24).area = .yes ∧ ∃ k, (e check_81b68c1c9d14_24).category = some k ∧
      k ∉ check_81b68c1c9d14_24.named := other_level_iff check_81b68c1c9d14_24 e
example : tests check_81b68c1c9d14_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十九条（节选）　市、县（区）人民政府应当巩固国家森林城市建设成果，统筹规划造林绿化空间，优化城市绿地布局，构建绿道系统，加大公园绿地、附属绿地、防护绿地等建设力度，因地制宜开展沿河、沿海、沿路和村庄绿化工作，逐步实现城乡绿地连接贯通。
层级履行核对
-/
def check_c2c9a1e27bee_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "巩固国家森林城市建设成果，统筹规划造林绿化空间，优化城市绿地布局，构建绿道系统，加大公园绿地、附属绿地、防护绿地等建设力度，因地制宜开展沿河、沿海、沿路和村庄绿化工作，逐步实现城乡绿地连接贯通"⟩
theorem rule_c2c9a1e27bee_19 (e : Evidence) :
    review check_c2c9a1e27bee_19 e = .differentLevel ↔
    (e check_c2c9a1e27bee_19).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_19).category = some k ∧
      k ∉ check_c2c9a1e27bee_19.named := other_level_iff check_c2c9a1e27bee_19 e
example : tests check_c2c9a1e27bee_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十九条（节选）　市、县（区）人民政府应当依托长城、滨海核心旅游资源，创建富有文化底蕴的世界级旅游景区和旅游度假区，建设夜间文化和旅游消费集聚区、旅游休闲街区、文化产业和旅游产业融合发展示范区。
层级履行核对
-/
def check_c2c9a1e27bee_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托长城、滨海核心旅游资源，创建富有文化底蕴的世界级旅游景区和旅游度假区，建设夜间文化和旅游消费集聚区、旅游休闲街区、文化产业和旅游产业融合发展示范区"⟩
theorem rule_c2c9a1e27bee_39 (e : Evidence) :
    review check_c2c9a1e27bee_39 e = .differentLevel ↔
    (e check_c2c9a1e27bee_39).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_39).category = some k ∧
      k ∉ check_c2c9a1e27bee_39.named := other_level_iff check_c2c9a1e27bee_39 e
example : tests check_c2c9a1e27bee_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十条（节选）　市、县（区）人民政府应当深化旅游供给侧结构性改革，培育滨海度假游，大力发展邮轮游艇、滨海温泉、康体疗养等高端滨海旅游业态以及帆船、帆板、潜水、航海模型、水上滑翔等海上运动休闲旅游项目。
层级履行核对
-/
def check_c2c9a1e27bee_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "深化旅游供给侧结构性改革，培育滨海度假游，大力发展邮轮游艇、滨海温泉、康体疗养等高端滨海旅游业态以及帆船、帆板、潜水、航海模型、水上滑翔等海上运动休闲旅游项目"⟩
theorem rule_c2c9a1e27bee_40 (e : Evidence) :
    review check_c2c9a1e27bee_40 e = .differentLevel ↔
    (e check_c2c9a1e27bee_40).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_40).category = some k ∧
      k ∉ check_c2c9a1e27bee_40.named := other_level_iff check_c2c9a1e27bee_40 e
example : tests check_c2c9a1e27bee_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十一条（节选）　市、县（区）人民政府应当大力发展红色旅游，深度挖掘革命遗址、纪念设施等红色旅游资源，开发红色研学等精品旅游项目和路线，加强红色旅游宣传推广，开展爱国主义和革命传统教育。
层级履行核对
-/
def check_c2c9a1e27bee_41 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "大力发展红色旅游，深度挖掘革命遗址、纪念设施等红色旅游资源，开发红色研学等精品旅游项目和路线，加强红色旅游宣传推广，开展爱国主义和革命传统教育"⟩
theorem rule_c2c9a1e27bee_41 (e : Evidence) :
    review check_c2c9a1e27bee_41 e = .differentLevel ↔
    (e check_c2c9a1e27bee_41).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_41).category = some k ∧
      k ∉ check_c2c9a1e27bee_41.named := other_level_iff check_c2c9a1e27bee_41 e
example : tests check_c2c9a1e27bee_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十三条（节选）　市、县（区）人民政府应当依托葡萄、板栗、大樱桃、甘薯等特色农业产业，发展观光农业、休闲农业和乡村旅游，引导本地土特产品向旅游商品转化，培育农业旅游品牌。
层级履行核对
-/
def check_c2c9a1e27bee_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托葡萄、板栗、大樱桃、甘薯等特色农业产业，发展观光农业、休闲农业和乡村旅游，引导本地土特产品向旅游商品转化，培育农业旅游品牌"⟩
theorem rule_c2c9a1e27bee_43 (e : Evidence) :
    review check_c2c9a1e27bee_43 e = .differentLevel ↔
    (e check_c2c9a1e27bee_43).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_43).category = some k ∧
      k ∉ check_c2c9a1e27bee_43.named := other_level_iff check_c2c9a1e27bee_43 e
example : tests check_c2c9a1e27bee_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十四条（节选）　市、县（区）人民政府应当持续推进港口近代建筑群、耀华玻璃厂旧址等工业遗产的保护和利用，支持利用工业遗产资源、工业产业园区和工业企业等，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目。
层级履行核对
-/
def check_c2c9a1e27bee_44 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "持续推进港口近代建筑群、耀华玻璃厂旧址等工业遗产的保护和利用，支持利用工业遗产资源、工业产业园区和工业企业等，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目"⟩
theorem rule_c2c9a1e27bee_44 (e : Evidence) :
    review check_c2c9a1e27bee_44 e = .differentLevel ↔
    (e check_c2c9a1e27bee_44).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_44).category = some k ∧
      k ∉ check_c2c9a1e27bee_44.named := other_level_iff check_c2c9a1e27bee_44 e
example : tests check_c2c9a1e27bee_44 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十九条（节选）　市、县（区）人民政府应当支持高校、科研机构加强国际交流合作，引进优质教育资源建立分校或者联合办学。
层级履行核对
-/
def check_c2c9a1e27bee_49 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持高校、科研机构加强国际交流合作，引进优质教育资源建立分校或者联合办学"⟩
theorem rule_c2c9a1e27bee_49 (e : Evidence) :
    review check_c2c9a1e27bee_49 e = .differentLevel ↔
    (e check_c2c9a1e27bee_49).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_49).category = some k ∧
      k ∉ check_c2c9a1e27bee_49.named := other_level_iff check_c2c9a1e27bee_49 e
example : tests check_c2c9a1e27bee_49 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十条（节选）　市、县（区）人民政府应当积极承办发展论坛、国际峰会等国家、区域重要会议，对接全球知名会展组织，引进国际展览会。
层级履行核对
-/
def check_c2c9a1e27bee_50 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "积极承办发展论坛、国际峰会等国家、区域重要会议，对接全球知名会展组织，引进国际展览会"⟩
theorem rule_c2c9a1e27bee_50 (e : Evidence) :
    review check_c2c9a1e27bee_50 e = .differentLevel ↔
    (e check_c2c9a1e27bee_50).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_50).category = some k ∧
      k ∉ check_c2c9a1e27bee_50.named := other_level_iff check_c2c9a1e27bee_50 e
example : tests check_c2c9a1e27bee_50 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十二条（节选）　市、县（区）人民政府应当将国际一流旅游城市建设重点项目作为年度重大项目推进，优先做好用地、用水、用电、交通等保障工作。
层级履行核对
-/
def check_c2c9a1e27bee_52 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将国际一流旅游城市建设重点项目作为年度重大项目推进，优先做好用地、用水、用电、交通等保障工作"⟩
theorem rule_c2c9a1e27bee_52 (e : Evidence) :
    review check_c2c9a1e27bee_52 e = .differentLevel ↔
    (e check_c2c9a1e27bee_52).area = .yes ∧ ∃ k, (e check_c2c9a1e27bee_52).category = some k ∧
      k ∉ check_c2c9a1e27bee_52.named := other_level_iff check_c2c9a1e27bee_52 e
example : tests check_c2c9a1e27bee_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十一条（节选）　市、县级人民政府应当逐步消除排水管网空白区，改造不达标管网，提高雨水排放能力。
层级履行核对
-/
def check_fad214dbd945_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "逐步消除排水管网空白区，改造不达标管网，提高雨水排放能力"⟩
theorem rule_fad214dbd945_11 (e : Evidence) :
    review check_fad214dbd945_11 e = .differentLevel ↔
    (e check_fad214dbd945_11).area = .yes ∧ ∃ k, (e check_fad214dbd945_11).category = some k ∧
      k ∉ check_fad214dbd945_11.named := other_level_iff check_fad214dbd945_11 e
example : tests check_fad214dbd945_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，科学施划配套的停车点位。
层级履行核对
-/
def check_8187ee855d7d_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，科学施划配套的停车点位"⟩
theorem rule_8187ee855d7d_23 (e : Evidence) :
    review check_8187ee855d7d_23 e = .differentLevel ↔
    (e check_8187ee855d7d_23).area = .yes ∧ ∃ k, (e check_8187ee855d7d_23).category = some k ∧
      k ∉ check_8187ee855d7d_23.named := other_level_iff check_8187ee855d7d_23 e
example : tests check_8187ee855d7d_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十五条（节选）　市、县（区）人民政府应当合理规划布局集贸市场和便民市场，按照标准化市场设置与管理规范要求，配套建设相关设施，引导经营者进入市场从事经营活动。
层级履行核对
-/
def check_8187ee855d7d_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "合理规划布局集贸市场和便民市场，按照标准化市场设置与管理规范要求，配套建设相关设施，引导经营者进入市场从事经营活动"⟩
theorem rule_8187ee855d7d_25 (e : Evidence) :
    review check_8187ee855d7d_25 e = .differentLevel ↔
    (e check_8187ee855d7d_25).area = .yes ∧ ∃ k, (e check_8187ee855d7d_25).category = some k ∧
      k ∉ check_8187ee855d7d_25.named := other_level_iff check_8187ee855d7d_25 e
example : tests check_8187ee855d7d_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十一条（节选）　市、县（区）人民政府应当充分发挥旅游服务热线和旅游投诉举报网络平台作用，明确旅游投诉受理机构，拓宽投诉、举报受理渠道，在景区、酒店和旅行社的显著位置公布投诉、举报电话和网站，鼓励社会各界积极提供各类违法违规行为线索。
层级履行核对
-/
def check_c815a808ddc9_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "充分发挥旅游服务热线和旅游投诉举报网络平台作用，明确旅游投诉受理机构，拓宽投诉、举报受理渠道，在景区、酒店和旅行社的显著位置公布投诉、举报电话和网站，鼓励社会各界积极提供各类违法违规行为线索"⟩
theorem rule_c815a808ddc9_11 (e : Evidence) :
    review check_c815a808ddc9_11 e = .differentLevel ↔
    (e check_c815a808ddc9_11).area = .yes ∧ ∃ k, (e check_c815a808ddc9_11).category = some k ∧
      k ∉ check_c815a808ddc9_11.named := other_level_iff check_c815a808ddc9_11 e
example : tests check_c815a808ddc9_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第二十一条（节选）　县、区人民政府海水浴场主管部门应当在游客相对集中的非海水浴场海域，设立非游泳区内禁止游泳的公示牌。
层级履行核对
-/
def check_89e5066661fc_21 : Rule :=
  ⟨"县、区人民政府", [.county, .district], (some "海水浴场主管部门"), false, .duty, "在游客相对集中的非海水浴场海域，设立非游泳区内禁止游泳的公示牌"⟩
theorem rule_89e5066661fc_21 (e : Evidence) :
    review check_89e5066661fc_21 e = .differentLevel ↔
    (e check_89e5066661fc_21).area = .yes ∧ ∃ k, (e check_89e5066661fc_21).category = some k ∧
      k ∉ check_89e5066661fc_21.named := other_level_iff check_89e5066661fc_21 e
example : tests check_89e5066661fc_21 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十条（节选）　市、县（区）人民政府应当扶持、引进具有国内外先进水平的葡萄酒产业项目，提高产区整体装备、技术水平，打造国际、国内和区域性葡萄酒产业博览交易等葡萄酒产品和服务展示交易平台，推动葡萄酒产品和服务交易。
层级履行核对
-/
def check_f0eaa9326ff2_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "扶持、引进具有国内外先进水平的葡萄酒产业项目，提高产区整体装备、技术水平，打造国际、国内和区域性葡萄酒产业博览交易等葡萄酒产品和服务展示交易平台，推动葡萄酒产品和服务交易"⟩
theorem rule_f0eaa9326ff2_20 (e : Evidence) :
    review check_f0eaa9326ff2_20 e = .differentLevel ↔
    (e check_f0eaa9326ff2_20).area = .yes ∧ ∃ k, (e check_f0eaa9326ff2_20).category = some k ∧
      k ∉ check_f0eaa9326ff2_20.named := other_level_iff check_f0eaa9326ff2_20 e
example : tests check_f0eaa9326ff2_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十三条（节选）　市、县级人民政府应当通过政府公报、政府网站以及报刊、广播、电视等新闻媒体及时公布饮用水水源地名称、类型等内容。
层级履行核对
-/
def check_52659eff2075_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过政府公报、政府网站以及报刊、广播、电视等新闻媒体及时公布饮用水水源地名称、类型等内容"⟩
theorem rule_52659eff2075_13 (e : Evidence) :
    review check_52659eff2075_13 e = .differentLevel ↔
    (e check_52659eff2075_13).area = .yes ∧ ∃ k, (e check_52659eff2075_13).category = some k ∧
      k ∉ check_52659eff2075_13.named := other_level_iff check_52659eff2075_13 e
example : tests check_52659eff2075_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
