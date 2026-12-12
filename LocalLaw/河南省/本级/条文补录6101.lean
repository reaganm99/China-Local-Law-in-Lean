import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第八条（节选）　乡镇人民代表大会主席、副主席的职责是：（一）负责处理主席团的日常工作，召集和主持主席团会议；（二）联系本级人民代表大会代表，根据主席团的安排组织代表开展活动；
列举前两项归类核对
-/
def check_5e05bcc8fbce_8 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的职责是", .member, "负责处理主席团的日常工作，召集和主持主席团会议", "联系本级人民代表大会代表，根据主席团的安排组织代表开展活动"⟩
theorem rule_5e05bcc8fbce_8 (e : Evidence) (i : Position) :
    review check_5e05bcc8fbce_8 e i = .listed ↔
    e.applies check_5e05bcc8fbce_8 i (words check_5e05bcc8fbce_8 i) = .yes ∧
    e.fact check_5e05bcc8fbce_8 i (words check_5e05bcc8fbce_8 i) = .yes :=
  positive_iff check_5e05bcc8fbce_8 e i
example : tests check_5e05bcc8fbce_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第五条（节选）　云台山景区管理委员会的主要职责是：（一）宣传、贯彻执行有关景区保护和管理的法律、法规；（二）参与编制并组织实施云台山景区总体规划和详细规划；
列举前两项归类核对
-/
def check_9d14d090eaf7_5 : Rule :=
  ⟨"云台山景区管理委员会的主要职责是", .member, "宣传、贯彻执行有关景区保护和管理的法律、法规", "参与编制并组织实施云台山景区总体规划和详细规划"⟩
theorem rule_9d14d090eaf7_5 (e : Evidence) (i : Position) :
    review check_9d14d090eaf7_5 e i = .listed ↔
    e.applies check_9d14d090eaf7_5 i (words check_9d14d090eaf7_5 i) = .yes ∧
    e.fact check_9d14d090eaf7_5 i (words check_9d14d090eaf7_5 i) = .yes :=
  positive_iff check_9d14d090eaf7_5 e i
example : tests check_9d14d090eaf7_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十条（节选）　县级以上价格监督检查机构行使政府价格监督的职能，其职责是：（一）宣传贯彻价格法律、法规、规章；（二）监督检查机关、团体、企事业单位及其他组织和个人执行价格法律、法规、规章的情况；
列举前两项归类核对
-/
def check_36cc2c82e290_10 : Rule :=
  ⟨"县级以上价格监督检查机构行使政府价格监督的职能，其职责是", .member, "宣传贯彻价格法律、法规、规章", "监督检查机关、团体、企事业单位及其他组织和个人执行价格法律、法规、规章的情况"⟩
theorem rule_36cc2c82e290_10 (e : Evidence) (i : Position) :
    review check_36cc2c82e290_10 e i = .listed ↔
    e.applies check_36cc2c82e290_10 i (words check_36cc2c82e290_10 i) = .yes ∧
    e.fact check_36cc2c82e290_10 i (words check_36cc2c82e290_10 i) = .yes :=
  positive_iff check_36cc2c82e290_10 e i
example : tests check_36cc2c82e290_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第十七条（节选）　劳动行政部门应当依法对下列内容进行审查：（一）双方主体资格是否符合法律、法规的规定；（二）是否经过集体协商，集体协商是否符合规定的程序；
列举前两项分别核对
-/
def check_7badb2e6bccf_17 : Rule :=
  ⟨"劳动行政部门应当依法对下列内容进行审查", .must, "双方主体资格是否符合法律、法规的规定", "是否经过集体协商，集体协商是否符合规定的程序"⟩
theorem rule_7badb2e6bccf_17 (e : Evidence) (i : Position) :
    review check_7badb2e6bccf_17 e i = .fulfilled ↔
    e.applies check_7badb2e6bccf_17 i (words check_7badb2e6bccf_17 i) = .yes ∧
    e.fact check_7badb2e6bccf_17 i (words check_7badb2e6bccf_17 i) = .yes :=
  positive_iff check_7badb2e6bccf_17 e i
example : tests check_7badb2e6bccf_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第十五条（节选）　住房公积金管理中心的具体职责是：（一）编制、执行住房公积金的归集、使用计划；（二）负责记载职工住房公积金的缴存、提取、使用等情况；
列举前两项归类核对
-/
def check_df76a975640b_15 : Rule :=
  ⟨"住房公积金管理中心的具体职责是", .member, "编制、执行住房公积金的归集、使用计划", "负责记载职工住房公积金的缴存、提取、使用等情况"⟩
theorem rule_df76a975640b_15 (e : Evidence) (i : Position) :
    review check_df76a975640b_15 e i = .listed ↔
    e.applies check_df76a975640b_15 i (words check_df76a975640b_15 i) = .yes ∧
    e.fact check_df76a975640b_15 i (words check_df76a975640b_15 i) = .yes :=
  positive_iff check_df76a975640b_15 e i
example : tests check_df76a975640b_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十条（节选）　司法鉴定人执业享有以下权利：（一）了解与鉴定有关的案情，询问与鉴定有关的当事人、证人等；（二）要求鉴定委托人无偿提供鉴定所需检材；
列举前两项归类核对
-/
def check_d3a4547c00b5_20 : Rule :=
  ⟨"司法鉴定人执业享有以下权利", .member, "了解与鉴定有关的案情，询问与鉴定有关的当事人、证人等", "要求鉴定委托人无偿提供鉴定所需检材"⟩
theorem rule_d3a4547c00b5_20 (e : Evidence) (i : Position) :
    review check_d3a4547c00b5_20 e i = .listed ↔
    e.applies check_d3a4547c00b5_20 i (words check_d3a4547c00b5_20 i) = .yes ∧
    e.fact check_d3a4547c00b5_20 i (words check_d3a4547c00b5_20 i) = .yes :=
  positive_iff check_d3a4547c00b5_20 e i
example : tests check_d3a4547c00b5_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第九条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省、设区的市人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的规范性文件；
列举前两项分别核对
-/
def check_d76a9909748f_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省、设区的市人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的规范性文件"⟩
theorem rule_d76a9909748f_9 (e : Evidence) (i : Position) :
    review check_d76a9909748f_9 e i = .fulfilled ↔
    e.applies check_d76a9909748f_9 i (words check_d76a9909748f_9 i) = .yes ∧
    e.fact check_d76a9909748f_9 i (words check_d76a9909748f_9 i) = .yes :=
  positive_iff check_d76a9909748f_9 e i
example : tests check_d76a9909748f_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定；（二）设区的市人民政府制定的规章；
列举前两项分别核对
-/
def check_d76a9909748f_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定", "设区的市人民政府制定的规章"⟩
theorem rule_d76a9909748f_10 (e : Evidence) (i : Position) :
    review check_d76a9909748f_10 e i = .fulfilled ↔
    e.applies check_d76a9909748f_10 i (words check_d76a9909748f_10 i) = .yes ∧
    e.fact check_d76a9909748f_10 i (words check_d76a9909748f_10 i) = .yes :=
  positive_iff check_d76a9909748f_10 e i
example : tests check_d76a9909748f_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第五条（节选）　国家安全机关对本条例第四条所列建设项目审查的内容包括：（一）选址和场所的用途；（二）建设项目设计方案；
列举前两项归类核对
-/
def check_5dacc0773899_5 : Rule :=
  ⟨"国家安全机关对本条例第四条所列建设项目审查的内容包括", .member, "选址和场所的用途", "建设项目设计方案"⟩
theorem rule_5dacc0773899_5 (e : Evidence) (i : Position) :
    review check_5dacc0773899_5 e i = .listed ↔
    e.applies check_5dacc0773899_5 i (words check_5dacc0773899_5 i) = .yes ∧
    e.fact check_5dacc0773899_5 i (words check_5dacc0773899_5 i) = .yes :=
  positive_iff check_5dacc0773899_5 e i
example : tests check_5dacc0773899_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第九条（节选）　土地管理部门的土地监察职责是：（一）监督检查土地管理法律、法规的实施情况；（二）受理对土地违法行为的检举、控告；
列举前两项归类核对
-/
def check_da4667a964d0_9 : Rule :=
  ⟨"土地管理部门的土地监察职责是", .member, "监督检查土地管理法律、法规的实施情况", "受理对土地违法行为的检举、控告"⟩
theorem rule_da4667a964d0_9 (e : Evidence) (i : Position) :
    review check_da4667a964d0_9 e i = .listed ↔
    e.applies check_da4667a964d0_9 i (words check_da4667a964d0_9 i) = .yes ∧
    e.fact check_da4667a964d0_9 i (words check_da4667a964d0_9 i) = .yes :=
  positive_iff check_da4667a964d0_9 e i
example : tests check_da4667a964d0_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十条（节选）　风险管控主要包括以下措施：（一）及时移除或者清理污染源；（二）采取污染隔离、阻断等措施，防止污染扩散；
列举前两项归类核对
-/
def check_e299141fd178_50 : Rule :=
  ⟨"风险管控主要包括以下措施", .member, "及时移除或者清理污染源", "采取污染隔离、阻断等措施，防止污染扩散"⟩
theorem rule_e299141fd178_50 (e : Evidence) (i : Position) :
    review check_e299141fd178_50 e i = .listed ↔
    e.applies check_e299141fd178_50 i (words check_e299141fd178_50 i) = .yes ∧
    e.fact check_e299141fd178_50 i (words check_e299141fd178_50 i) = .yes :=
  positive_iff check_e299141fd178_50 e i
example : tests check_e299141fd178_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十三条（节选）　立法规划和立法计划中的立法项目来源包括：（一）省人民代表大会代表提出的议案、建议；（二）有权提出地方性法规案的机关提出的立法建议项目；
列举前两项归类核对
-/
def check_8f72b9c1c125_13 : Rule :=
  ⟨"立法规划和立法计划中的立法项目来源包括", .member, "省人民代表大会代表提出的议案、建议", "有权提出地方性法规案的机关提出的立法建议项目"⟩
theorem rule_8f72b9c1c125_13 (e : Evidence) (i : Position) :
    review check_8f72b9c1c125_13 e i = .listed ↔
    e.applies check_8f72b9c1c125_13 i (words check_8f72b9c1c125_13 i) = .yes ∧
    e.fact check_8f72b9c1c125_13 i (words check_8f72b9c1c125_13 i) = .yes :=
  positive_iff check_8f72b9c1c125_13 e i
example : tests check_8f72b9c1c125_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第九条（节选）　地质环境保护规划主要包括以下内容：（一）地质环境现状与发展趋势；（二）地质环境保护的基本要求与规划目标；
列举前两项归类核对
-/
def check_c9dd69faef50_9 : Rule :=
  ⟨"地质环境保护规划主要包括以下内容", .member, "地质环境现状与发展趋势", "地质环境保护的基本要求与规划目标"⟩
theorem rule_c9dd69faef50_9 (e : Evidence) (i : Position) :
    review check_c9dd69faef50_9 e i = .listed ↔
    e.applies check_c9dd69faef50_9 i (words check_c9dd69faef50_9 i) = .yes ∧
    e.fact check_c9dd69faef50_9 i (words check_c9dd69faef50_9 i) = .yes :=
  positive_iff check_c9dd69faef50_9 e i
example : tests check_c9dd69faef50_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十二条（节选）　地质环境监测主要包括以下内容：（一）地质灾害监测；（二）矿山地质环境监测；
列举前两项归类核对
-/
def check_c9dd69faef50_12 : Rule :=
  ⟨"地质环境监测主要包括以下内容", .member, "地质灾害监测", "矿山地质环境监测"⟩
theorem rule_c9dd69faef50_12 (e : Evidence) (i : Position) :
    review check_c9dd69faef50_12 e i = .listed ↔
    e.applies check_c9dd69faef50_12 i (words check_c9dd69faef50_12 i) = .yes ∧
    e.fact check_c9dd69faef50_12 i (words check_c9dd69faef50_12 i) = .yes :=
  positive_iff check_c9dd69faef50_12 e i
example : tests check_c9dd69faef50_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第八条（节选）　房地产开发企业在取得资质证书后，应当按照核定的资质等级承担相应规模的房地产开发项目：（一）一级资质的房地产开发企业承担房地产项目的建筑规模不受限制；（二）二级资质的房地产开发企业可以承担建筑面积二十五万平方米以下的开发建设项目；
列举前两项分别核对
-/
def check_05959a896a9e_8 : Rule :=
  ⟨"房地产开发企业在取得资质证书后，应当按照核定的资质等级承担相应规模的房地产开发项目", .must, "一级资质的房地产开发企业承担房地产项目的建筑规模不受限制", "二级资质的房地产开发企业可以承担建筑面积二十五万平方米以下的开发建设项目"⟩
theorem rule_05959a896a9e_8 (e : Evidence) (i : Position) :
    review check_05959a896a9e_8 e i = .fulfilled ↔
    e.applies check_05959a896a9e_8 i (words check_05959a896a9e_8 i) = .yes ∧
    e.fact check_05959a896a9e_8 i (words check_05959a896a9e_8 i) = .yes :=
  positive_iff check_05959a896a9e_8 e i
example : tests check_05959a896a9e_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十四条（节选）　代表小组活动的主要内容包括：（一）学习宣传贯彻中国共产党的理论和路线、方针、政策，宪法、法律、法规，以及上级和本级人民代表大会及其常务委员会的决议、决定；（二）根据安排，开展视察和调查研究；
列举前两项归类核对
-/
def check_f1c7849e8b92_24 : Rule :=
  ⟨"代表小组活动的主要内容包括", .member, "学习宣传贯彻中国共产党的理论和路线、方针、政策，宪法、法律、法规，以及上级和本级人民代表大会及其常务委员会的决议、决定", "根据安排，开展视察和调查研究"⟩
theorem rule_f1c7849e8b92_24 (e : Evidence) (i : Position) :
    review check_f1c7849e8b92_24 e i = .listed ↔
    e.applies check_f1c7849e8b92_24 i (words check_f1c7849e8b92_24 i) = .yes ∧
    e.fact check_f1c7849e8b92_24 i (words check_f1c7849e8b92_24 i) = .yes :=
  positive_iff check_f1c7849e8b92_24 e i
example : tests check_f1c7849e8b92_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第七条（节选）　乡（镇）以上各级国家农业技术推广机构是国家事业单位，其职责是：（一）参与制定农业技术推广规划、计划和技术标准，并组织推广计划的实施；（二）组织农业技术的专业培训；
列举前两项归类核对
-/
def check_961dcc051eac_7 : Rule :=
  ⟨"乡（镇）以上各级国家农业技术推广机构是国家事业单位，其职责是", .member, "参与制定农业技术推广规划、计划和技术标准，并组织推广计划的实施", "组织农业技术的专业培训"⟩
theorem rule_961dcc051eac_7 (e : Evidence) (i : Position) :
    review check_961dcc051eac_7 e i = .listed ↔
    e.applies check_961dcc051eac_7 i (words check_961dcc051eac_7 i) = .yes ∧
    e.fact check_961dcc051eac_7 i (words check_961dcc051eac_7 i) = .yes :=
  positive_iff check_961dcc051eac_7 e i
example : tests check_961dcc051eac_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第六条（节选）　各级广播电视行政部门的主要职责是：（一）负责组织实施广播电视法律、法规和规章；（二）制定和实施广播电视事业发展规划和管理制度；
列举前两项归类核对
-/
def check_ea0cb3dc4372_6 : Rule :=
  ⟨"各级广播电视行政部门的主要职责是", .member, "负责组织实施广播电视法律、法规和规章", "制定和实施广播电视事业发展规划和管理制度"⟩
theorem rule_ea0cb3dc4372_6 (e : Evidence) (i : Position) :
    review check_ea0cb3dc4372_6 e i = .listed ↔
    e.applies check_ea0cb3dc4372_6 i (words check_ea0cb3dc4372_6 i) = .yes ∧
    e.fact check_ea0cb3dc4372_6 i (words check_ea0cb3dc4372_6 i) = .yes :=
  positive_iff check_ea0cb3dc4372_6 e i
example : tests check_ea0cb3dc4372_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第八条（节选）　工程质量监督机构和专业工程质量监督机构（以下统称工程质量监督机构）的主要职责：（一）按照法律、法规及有关工程建设技术标准、质量验评标准和设计文件实施工程质量监督；（二）核查受监督工程的勘察单位、设计单位、监理单位、检测单位、施工单位、建筑构配件及预拌混凝土生产单位资质等级，监督其在资质等级允许的业务范围内从事建设活动及其质量保证体系运行情况；
列举前两项归类核对
-/
def check_904001405ac8_8 : Rule :=
  ⟨"工程质量监督机构和专业工程质量监督机构（以下统称工程质量监督机构）的主要职责", .member, "按照法律、法规及有关工程建设技术标准、质量验评标准和设计文件实施工程质量监督", "核查受监督工程的勘察单位、设计单位、监理单位、检测单位、施工单位、建筑构配件及预拌混凝土生产单位资质等级，监督其在资质等级允许的业务范围内从事建设活动及其质量保证体系运行情况"⟩
theorem rule_904001405ac8_8 (e : Evidence) (i : Position) :
    review check_904001405ac8_8 e i = .listed ↔
    e.applies check_904001405ac8_8 i (words check_904001405ac8_8 i) = .yes ∧
    e.fact check_904001405ac8_8 i (words check_904001405ac8_8 i) = .yes :=
  positive_iff check_904001405ac8_8 e i
example : tests check_904001405ac8_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二十一条（节选）　开封城墙的维修和保护经费包括：（一）国家、省文物行政部门或其他部门划拨的专项资金；（二）开封市人民政府安排的专项经费；
列举前两项归类核对
-/
def check_56719b7be624_21 : Rule :=
  ⟨"开封城墙的维修和保护经费包括", .member, "国家、省文物行政部门或其他部门划拨的专项资金", "开封市人民政府安排的专项经费"⟩
theorem rule_56719b7be624_21 (e : Evidence) (i : Position) :
    review check_56719b7be624_21 e i = .listed ↔
    e.applies check_56719b7be624_21 i (words check_56719b7be624_21 i) = .yes ∧
    e.fact check_56719b7be624_21 i (words check_56719b7be624_21 i) = .yes :=
  positive_iff check_56719b7be624_21 e i
example : tests check_56719b7be624_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十四条（节选）　志愿服务组织和志愿服务活动的经费来源包括：（一）政府财政支持；（二）依法获得的社会捐赠、资助；
列举前两项归类核对
-/
def check_e57ef731a3a7_34 : Rule :=
  ⟨"志愿服务组织和志愿服务活动的经费来源包括", .member, "政府财政支持", "依法获得的社会捐赠、资助"⟩
theorem rule_e57ef731a3a7_34 (e : Evidence) (i : Position) :
    review check_e57ef731a3a7_34 e i = .listed ↔
    e.applies check_e57ef731a3a7_34 i (words check_e57ef731a3a7_34 i) = .yes ∧
    e.fact check_e57ef731a3a7_34 i (words check_e57ef731a3a7_34 i) = .yes :=
  positive_iff check_e57ef731a3a7_34 e i
example : tests check_e57ef731a3a7_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十九条（节选）　下列活动所依据的水文资料，应当由水文机构提供或者经其审查：（一）直接从江河、湖泊或者地下取水并需申请取水许可证的建设项目以及组织有关国民经济总体规划、城市规划水资源论证；（二）开展水资源评价、防洪影响评价和重大建设项目水资源论证；
列举前两项分别核对
-/
def check_458597ad7836_19 : Rule :=
  ⟨"下列活动所依据的水文资料，应当由水文机构提供或者经其审查", .must, "直接从江河、湖泊或者地下取水并需申请取水许可证的建设项目以及组织有关国民经济总体规划、城市规划水资源论证", "开展水资源评价、防洪影响评价和重大建设项目水资源论证"⟩
theorem rule_458597ad7836_19 (e : Evidence) (i : Position) :
    review check_458597ad7836_19 e i = .fulfilled ↔
    e.applies check_458597ad7836_19 i (words check_458597ad7836_19 i) = .yes ∧
    e.fact check_458597ad7836_19 i (words check_458597ad7836_19 i) = .yes :=
  positive_iff check_458597ad7836_19 e i
example : tests check_458597ad7836_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第七条（节选）　消费者享有以下权利：（一）自主选择商品和服务，有权拒绝经营者强制交易、搭售和提供服务；（二）了解商品和服务的质量、价格、计量、性能等真实情况；
列举前两项归类核对
-/
def check_c45a9b0f604d_7 : Rule :=
  ⟨"消费者享有以下权利", .member, "自主选择商品和服务，有权拒绝经营者强制交易、搭售和提供服务", "了解商品和服务的质量、价格、计量、性能等真实情况"⟩
theorem rule_c45a9b0f604d_7 (e : Evidence) (i : Position) :
    review check_c45a9b0f604d_7 e i = .listed ↔
    e.applies check_c45a9b0f604d_7 i (words check_c45a9b0f604d_7 i) = .yes ∧
    e.fact check_c45a9b0f604d_7 i (words check_c45a9b0f604d_7 i) = .yes :=
  positive_iff check_c45a9b0f604d_7 e i
example : tests check_c45a9b0f604d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十五条（节选）　消费者协会应当履行下列职能：（一）向消费者提供消费信息和咨询服务；（二）参与有关行政部门对商品和服务的监督、检查；
列举前两项分别核对
-/
def check_c45a9b0f604d_35 : Rule :=
  ⟨"消费者协会应当履行下列职能", .must, "向消费者提供消费信息和咨询服务", "参与有关行政部门对商品和服务的监督、检查"⟩
theorem rule_c45a9b0f604d_35 (e : Evidence) (i : Position) :
    review check_c45a9b0f604d_35 e i = .fulfilled ↔
    e.applies check_c45a9b0f604d_35 i (words check_c45a9b0f604d_35 i) = .yes ∧
    e.fact check_c45a9b0f604d_35 i (words check_c45a9b0f604d_35 i) = .yes :=
  positive_iff check_c45a9b0f604d_35 e i
example : tests check_c45a9b0f604d_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十三条（节选）　烟草专卖行政主管部门对下列物品，应当公开销毁：（一）假冒伪劣、无注册商标的烟草制品；（二）非法拼装的烟草专用机械；
列举前两项分别核对
-/
def check_c80d7d012819_33 : Rule :=
  ⟨"烟草专卖行政主管部门对下列物品，应当公开销毁", .must, "假冒伪劣、无注册商标的烟草制品", "非法拼装的烟草专用机械"⟩
theorem rule_c80d7d012819_33 (e : Evidence) (i : Position) :
    review check_c80d7d012819_33 e i = .fulfilled ↔
    e.applies check_c80d7d012819_33 i (words check_c80d7d012819_33 i) = .yes ∧
    e.fact check_c80d7d012819_33 i (words check_c80d7d012819_33 i) = .yes :=
  positive_iff check_c80d7d012819_33 e i
example : tests check_c80d7d012819_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十一条（节选）　物业服务企业应当承担下列义务：（一）依照物业服务合同约定，提供物业管理服务；（二）接受业主、业主大会、业主委员会的监督；
列举前两项分别核对
-/
def check_f97e84ca3def_41 : Rule :=
  ⟨"物业服务企业应当承担下列义务", .must, "依照物业服务合同约定，提供物业管理服务", "接受业主、业主大会、业主委员会的监督"⟩
theorem rule_f97e84ca3def_41 (e : Evidence) (i : Position) :
    review check_f97e84ca3def_41 e i = .fulfilled ↔
    e.applies check_f97e84ca3def_41 i (words check_f97e84ca3def_41 i) = .yes ∧
    e.fact check_f97e84ca3def_41 i (words check_f97e84ca3def_41 i) = .yes :=
  positive_iff check_f97e84ca3def_41 e i
example : tests check_f97e84ca3def_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十五条（节选）　各级国家机关、企业事业单位和组织及其工作人员不得有以下行为：（一）越权查询社会信用信息；（二）篡改、虚构、隐匿、违规删除社会信用信息；
列举前两项禁止核对
-/
def check_d26d6050f7b1_25 : Rule :=
  ⟨"各级国家机关、企业事业单位和组织及其工作人员不得有以下行为", .ban, "越权查询社会信用信息", "篡改、虚构、隐匿、违规删除社会信用信息"⟩
theorem rule_d26d6050f7b1_25 (e : Evidence) (i : Position) :
    review check_d26d6050f7b1_25 e i = .prohibited ↔
    e.applies check_d26d6050f7b1_25 i (words check_d26d6050f7b1_25 i) = .yes ∧
    e.fact check_d26d6050f7b1_25 i (words check_d26d6050f7b1_25 i) = .yes :=
  positive_iff check_d26d6050f7b1_25 e i
example : tests check_d26d6050f7b1_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十三条（节选）　有害作业单位应当对下列劳动者进行上岗前和离岗时的职业健康检查：（一）从事或接触职业危害因素作业的；（二）从事对身体条件有特殊要求作业的。
列举前两项分别核对
-/
def check_4b98b7353f48_23 : Rule :=
  ⟨"有害作业单位应当对下列劳动者进行上岗前和离岗时的职业健康检查", .must, "从事或接触职业危害因素作业的", "从事对身体条件有特殊要求作业的"⟩
theorem rule_4b98b7353f48_23 (e : Evidence) (i : Position) :
    review check_4b98b7353f48_23 e i = .fulfilled ↔
    e.applies check_4b98b7353f48_23 i (words check_4b98b7353f48_23 i) = .yes ∧
    e.fact check_4b98b7353f48_23 i (words check_4b98b7353f48_23 i) = .yes :=
  positive_iff check_4b98b7353f48_23 e i
example : tests check_4b98b7353f48_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十四条（节选）　有害作业单位应当对下列劳动者定期进行职业健康检查：（一）从事或接触职业危害因素作业的；（二）从事对身体条件有特殊要求作业的；
列举前两项分别核对
-/
def check_4b98b7353f48_24 : Rule :=
  ⟨"有害作业单位应当对下列劳动者定期进行职业健康检查", .must, "从事或接触职业危害因素作业的", "从事对身体条件有特殊要求作业的"⟩
theorem rule_4b98b7353f48_24 (e : Evidence) (i : Position) :
    review check_4b98b7353f48_24 e i = .fulfilled ↔
    e.applies check_4b98b7353f48_24 i (words check_4b98b7353f48_24 i) = .yes ∧
    e.fact check_4b98b7353f48_24 i (words check_4b98b7353f48_24 i) = .yes :=
  positive_iff check_4b98b7353f48_24 e i
example : tests check_4b98b7353f48_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十八条（节选）　行政执法监督主要包括下列内容：（一）行政执法主体和执法程序的合法性；（二）行政执法决定的合法性和适当性；
列举前两项归类核对
-/
def check_65b80b004d44_38 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "行政执法主体和执法程序的合法性", "行政执法决定的合法性和适当性"⟩
theorem rule_65b80b004d44_38 (e : Evidence) (i : Position) :
    review check_65b80b004d44_38 e i = .listed ↔
    e.applies check_65b80b004d44_38 i (words check_65b80b004d44_38 i) = .yes ∧
    e.fact check_65b80b004d44_38 i (words check_65b80b004d44_38 i) = .yes :=
  positive_iff check_65b80b004d44_38 e i
example : tests check_65b80b004d44_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十二条（节选）　不可移动革命文物应当按照下列产权归属情况明确保护管理责任人：（一）国家所有的，使用权人为保护管理责任人；（二）集体所有的，该集体组织为保护管理责任人；
列举前两项分别核对
-/
def check_79fafb9e3bc0_22 : Rule :=
  ⟨"不可移动革命文物应当按照下列产权归属情况明确保护管理责任人", .must, "国家所有的，使用权人为保护管理责任人", "集体所有的，该集体组织为保护管理责任人"⟩
theorem rule_79fafb9e3bc0_22 (e : Evidence) (i : Position) :
    review check_79fafb9e3bc0_22 e i = .fulfilled ↔
    e.applies check_79fafb9e3bc0_22 i (words check_79fafb9e3bc0_22 i) = .yes ∧
    e.fact check_79fafb9e3bc0_22 i (words check_79fafb9e3bc0_22 i) = .yes :=
  positive_iff check_79fafb9e3bc0_22 e i
example : tests check_79fafb9e3bc0_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十八条（节选）　本级预算草案初步方案主要包括以下内容：（一）一般公共预算收支表和政府性基金预算收支表、国有资本经营预算收支表和社会保险基金预算收支表；（二）部门预算草案；
列举前两项归类核对
-/
def check_cf2a0aa1c7dd_18 : Rule :=
  ⟨"本级预算草案初步方案主要包括以下内容", .member, "一般公共预算收支表和政府性基金预算收支表、国有资本经营预算收支表和社会保险基金预算收支表", "部门预算草案"⟩
theorem rule_cf2a0aa1c7dd_18 (e : Evidence) (i : Position) :
    review check_cf2a0aa1c7dd_18 e i = .listed ↔
    e.applies check_cf2a0aa1c7dd_18 i (words check_cf2a0aa1c7dd_18 i) = .yes ∧
    e.fact check_cf2a0aa1c7dd_18 i (words check_cf2a0aa1c7dd_18 i) = .yes :=
  positive_iff check_cf2a0aa1c7dd_18 e i
example : tests check_cf2a0aa1c7dd_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十九条（节选）　县级以上人民代表大会有关专门委员会对预算草案初步方案、上一年预算执行情况初步审查的主要内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合有关法律、法规的规定；
列举前两项归类核对
-/
def check_cf2a0aa1c7dd_19 : Rule :=
  ⟨"县级以上人民代表大会有关专门委员会对预算草案初步方案、上一年预算执行情况初步审查的主要内容", .member, "上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合有关法律、法规的规定"⟩
theorem rule_cf2a0aa1c7dd_19 (e : Evidence) (i : Position) :
    review check_cf2a0aa1c7dd_19 e i = .listed ↔
    e.applies check_cf2a0aa1c7dd_19 i (words check_cf2a0aa1c7dd_19 i) = .yes ∧
    e.fact check_cf2a0aa1c7dd_19 i (words check_cf2a0aa1c7dd_19 i) = .yes :=
  positive_iff check_cf2a0aa1c7dd_19 e i
example : tests check_cf2a0aa1c7dd_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会对预算执行情况进行监督的主要内容：（一）执行预算法等有关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定情况；（二）预算收入依法征缴情况；
列举前两项归类核对
-/
def check_cf2a0aa1c7dd_23 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对预算执行情况进行监督的主要内容", .member, "执行预算法等有关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定情况", "预算收入依法征缴情况"⟩
theorem rule_cf2a0aa1c7dd_23 (e : Evidence) (i : Position) :
    review check_cf2a0aa1c7dd_23 e i = .listed ↔
    e.applies check_cf2a0aa1c7dd_23 i (words check_cf2a0aa1c7dd_23 i) = .yes ∧
    e.fact check_cf2a0aa1c7dd_23 i (words check_cf2a0aa1c7dd_23 i) = .yes :=
  positive_iff check_cf2a0aa1c7dd_23 e i
example : tests check_cf2a0aa1c7dd_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十四条（节选）　县级以上人民代表大会常务委员会对预算调整方案审查的主要内容：（一）是否符合有关法律、法规的规定；（二）是否符合经济社会发展实际，调整的理由和依据是否充分；
列举前两项归类核对
-/
def check_cf2a0aa1c7dd_34 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对预算调整方案审查的主要内容", .member, "是否符合有关法律、法规的规定", "是否符合经济社会发展实际，调整的理由和依据是否充分"⟩
theorem rule_cf2a0aa1c7dd_34 (e : Evidence) (i : Position) :
    review check_cf2a0aa1c7dd_34 e i = .listed ↔
    e.applies check_cf2a0aa1c7dd_34 i (words check_cf2a0aa1c7dd_34 i) = .yes ∧
    e.fact check_cf2a0aa1c7dd_34 i (words check_cf2a0aa1c7dd_34 i) = .yes :=
  positive_iff check_cf2a0aa1c7dd_34 e i
example : tests check_cf2a0aa1c7dd_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
