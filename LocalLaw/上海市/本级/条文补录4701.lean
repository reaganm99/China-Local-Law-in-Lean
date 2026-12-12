import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十四条（节选）　市和区人民政府应当完善生育调节政策，建立常住人口流入流出调控机制，合理控制人口机械增长。
层级履行核对
-/
def check_638d23623fa4_14 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "完善生育调节政策，建立常住人口流入流出调控机制，合理控制人口机械增长"⟩
theorem rule_638d23623fa4_14 (e : Evidence) :
    review check_638d23623fa4_14 e = .differentLevel ↔
    (e check_638d23623fa4_14).area = .yes ∧ ∃ k, (e check_638d23623fa4_14).category = some k ∧
      k ∉ check_638d23623fa4_14.named := other_level_iff check_638d23623fa4_14 e
example : tests check_638d23623fa4_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十四条（节选）　市、区人民政府及其有关部门应当对突发事件应急处置期间，人民群众反映较为集中、具有典型性的建议及时进行调查、核实、办理，加快人民建议转化为具体政策、措施的进程，切实回应社会关切。
层级履行核对
-/
def check_0235666387e4_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "对突发事件应急处置期间，人民群众反映较为集中、具有典型性的建议及时进行调查、核实、办理，加快人民建议转化为具体政策、措施的进程，切实回应社会关切"⟩
theorem rule_0235666387e4_14 (e : Evidence) :
    review check_0235666387e4_14 e = .differentLevel ↔
    (e check_0235666387e4_14).area = .yes ∧ ∃ k, (e check_0235666387e4_14).category = some k ∧
      k ∉ check_0235666387e4_14.named := other_level_iff check_0235666387e4_14 e
example : tests check_0235666387e4_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十条（节选）　市、区人民政府及其有关部门应当完善住房租赁相关政策措施，深化制度创新，加大资源统筹力度，综合运用规划、土地、财政、税收、金融等政策，加大对住房租赁的支持力度。
层级履行核对
-/
def check_c9246deba8e8_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "完善住房租赁相关政策措施，深化制度创新，加大资源统筹力度，综合运用规划、土地、财政、税收、金融等政策，加大对住房租赁的支持力度"⟩
theorem rule_c9246deba8e8_10 (e : Evidence) :
    review check_c9246deba8e8_10 e = .differentLevel ↔
    (e check_c9246deba8e8_10).area = .yes ∧ ∃ k, (e check_c9246deba8e8_10).category = some k ∧
      k ∉ check_c9246deba8e8_10.named := other_level_iff check_c9246deba8e8_10 e
example : tests check_c9246deba8e8_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十条（节选）　市、区人民政府及其有关部门应当遵循市场导向和政府引导相结合的原则，综合运用平台建设、政府购买服务、人才培养等措施，加强对科技成果转化专业服务机构的扶持。
层级履行核对
-/
def check_b064a02fb8d5_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "遵循市场导向和政府引导相结合的原则，综合运用平台建设、政府购买服务、人才培养等措施，加强对科技成果转化专业服务机构的扶持"⟩
theorem rule_b064a02fb8d5_20 (e : Evidence) :
    review check_b064a02fb8d5_20 e = .differentLevel ↔
    (e check_b064a02fb8d5_20).area = .yes ∧ ∃ k, (e check_b064a02fb8d5_20).category = some k ∧
      k ∉ check_b064a02fb8d5_20.named := other_level_iff check_b064a02fb8d5_20 e
example : tests check_b064a02fb8d5_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十三条（节选）　市人民政府及其有关部门可以根据示范区建设实际，依法将有关市级管理权限授权或者委托执委会行使。
层级权限核对
-/
def check_5179785fa92b_13 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), true, .power, "根据示范区建设实际，依法将有关市级管理权限授权或者委托执委会行使"⟩
theorem rule_5179785fa92b_13 (e : Evidence) :
    review check_5179785fa92b_13 e = .differentLevel ↔
    (e check_5179785fa92b_13).area = .yes ∧ ∃ k, (e check_5179785fa92b_13).category = some k ∧
      k ∉ check_5179785fa92b_13.named := other_level_iff check_5179785fa92b_13 e
example : tests check_5179785fa92b_13 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第七条（节选）　市和区人民政府可以根据大型活动的需要，将其他公共场所的室外区域设立为临时禁止吸烟区域。
层级权限核对
-/
def check_e3130a318148_7 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .power, "根据大型活动的需要，将其他公共场所的室外区域设立为临时禁止吸烟区域"⟩
theorem rule_e3130a318148_7 (e : Evidence) :
    review check_e3130a318148_7 e = .differentLevel ↔
    (e check_e3130a318148_7).area = .yes ∧ ∃ k, (e check_e3130a318148_7).category = some k ∧
      k ∉ check_e3130a318148_7.named := other_level_iff check_e3130a318148_7 e
example : tests check_e3130a318148_7 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十三条（节选）　市、区人民政府及其有关部门应当完善相关政策措施，加强资源统筹，综合运用规划、土地、财政、金融等政策，加大对历史文化名镇保护工作的支持力度。
层级履行核对
-/
def check_7bb476508a3b_33 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "完善相关政策措施，加强资源统筹，综合运用规划、土地、财政、金融等政策，加大对历史文化名镇保护工作的支持力度"⟩
theorem rule_7bb476508a3b_33 (e : Evidence) :
    review check_7bb476508a3b_33 e = .differentLevel ↔
    (e check_7bb476508a3b_33).area = .yes ∧ ∃ k, (e check_7bb476508a3b_33).category = some k ∧
      k ∉ check_7bb476508a3b_33.named := other_level_iff check_7bb476508a3b_33 e
example : tests check_7bb476508a3b_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十六条（节选）　市、区人民政府及其有关部门应当发挥建筑、文物、规划、历史、文化、社会和经济等方面专家的作用，在历史文化名镇的申报批准、保护规划编制、标准规范制定、建设活动审批、文旅融合发展等事项的决策中，听取专家意见。
层级履行核对
-/
def check_7bb476508a3b_36 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "发挥建筑、文物、规划、历史、文化、社会和经济等方面专家的作用，在历史文化名镇的申报批准、保护规划编制、标准规范制定、建设活动审批、文旅融合发展等事项的决策中，听取专家意见"⟩
theorem rule_7bb476508a3b_36 (e : Evidence) :
    review check_7bb476508a3b_36 e = .differentLevel ↔
    (e check_7bb476508a3b_36).area = .yes ∧ ∃ k, (e check_7bb476508a3b_36).category = some k ∧
      k ∉ check_7bb476508a3b_36.named := other_level_iff check_7bb476508a3b_36 e
example : tests check_7bb476508a3b_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十五条（节选）　市、区人民政府应当将土壤污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_8b94bdea824c_45 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将土壤污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_8b94bdea824c_45 (e : Evidence) :
    review check_8b94bdea824c_45 e = .differentLevel ↔
    (e check_8b94bdea824c_45).area = .yes ∧ ∃ k, (e check_8b94bdea824c_45).category = some k ∧
      k ∉ check_8b94bdea824c_45.named := other_level_iff check_8b94bdea824c_45 e
example : tests check_8b94bdea824c_45 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十五条（节选）　市、区人民政府应当建立健全由政府主导，专业机构、商会、协会和企业等共同参与的外商投资促进服务体系，为外国投资者、外商投资企业提供全方位、精准化的投资促进服务。
层级履行核对
-/
def check_c9d2e14e3855_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立健全由政府主导，专业机构、商会、协会和企业等共同参与的外商投资促进服务体系，为外国投资者、外商投资企业提供全方位、精准化的投资促进服务"⟩
theorem rule_c9d2e14e3855_15 (e : Evidence) :
    review check_c9d2e14e3855_15 e = .differentLevel ↔
    (e check_c9d2e14e3855_15).area = .yes ∧ ∃ k, (e check_c9d2e14e3855_15).category = some k ∧
      k ∉ check_c9d2e14e3855_15.named := other_level_iff check_c9d2e14e3855_15 e
example : tests check_c9d2e14e3855_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七十一条（节选）　市人民政府应当会同长三角区域相关省，在防治机动车污染、禁止秸秆露天焚烧等领域，探索区域大气污染联动执法。
层级履行核对
-/
def check_8cf39f0bccc5_71 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "会同长三角区域相关省，在防治机动车污染、禁止秸秆露天焚烧等领域，探索区域大气污染联动执法"⟩
theorem rule_8cf39f0bccc5_71 (e : Evidence) :
    review check_8cf39f0bccc5_71 e = .differentLevel ↔
    (e check_8cf39f0bccc5_71).area = .yes ∧ ∃ k, (e check_8cf39f0bccc5_71).category = some k ∧
      k ∉ check_8cf39f0bccc5_71.named := other_level_iff check_8cf39f0bccc5_71 e
example : tests check_8cf39f0bccc5_71 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十条（节选）　市、区人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，支持社会力量举办托育机构，支持普惠性托育机构和社区托育点的发展。
层级履行核对
-/
def check_c1af9d7fab8a_50 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "综合采取规划、土地、住房、财政、金融、人才等措施，支持社会力量举办托育机构，支持普惠性托育机构和社区托育点的发展"⟩
theorem rule_c1af9d7fab8a_50 (e : Evidence) :
    review check_c1af9d7fab8a_50 e = .differentLevel ↔
    (e check_c1af9d7fab8a_50).area = .yes ∧ ∃ k, (e check_c1af9d7fab8a_50).category = some k ∧
      k ∉ check_c1af9d7fab8a_50.named := other_level_iff check_c1af9d7fab8a_50 e
example : tests check_c1af9d7fab8a_50 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十九条（节选）　市和区人民政府负责组织编制无障碍环境建设发展规划，并组织实施。
层级职责核对
-/
def check_017a46b6a220_49 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .assignment, "组织编制无障碍环境建设发展规划，并组织实施"⟩
theorem rule_017a46b6a220_49 (e : Evidence) :
    review check_017a46b6a220_49 e = .differentLevel ↔
    (e check_017a46b6a220_49).area = .yes ∧ ∃ k, (e check_017a46b6a220_49).category = some k ∧
      k ∉ check_017a46b6a220_49.named := other_level_iff check_017a46b6a220_49 e
example : tests check_017a46b6a220_49 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第二十五条（节选）　乡镇人民政府应当根据区人民政府地震应急预案，制定本行政区域内的地震应急预案，报区地震工作管理部门或者机构备案。
层级履行核对
-/
def check_5883591698f6_25 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "根据区人民政府地震应急预案，制定本行政区域内的地震应急预案，报区地震工作管理部门或者机构备案"⟩
theorem rule_5883591698f6_25 (e : Evidence) :
    review check_5883591698f6_25 e = .differentLevel ↔
    (e check_5883591698f6_25).area = .yes ∧ ∃ k, (e check_5883591698f6_25).category = some k ∧
      k ∉ check_5883591698f6_25.named := other_level_iff check_5883591698f6_25 e
example : tests check_5883591698f6_25 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十二条（节选）　市、区人民政府应当根据市场需求和产业发展方向，通过共建共享等方式，合理规划并支持建设公共实训基地和开放实训中心，面向用人单位、高等学校、职业学校（含技工学校）和职业技能培训机构等提供职业技能培训实训、竞赛评价、师资培训等服务。
层级履行核对
-/
def check_cec54cbf2876_52 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据市场需求和产业发展方向，通过共建共享等方式，合理规划并支持建设公共实训基地和开放实训中心，面向用人单位、高等学校、职业学校（含技工学校）和职业技能培训机构等提供职业技能培训实训、竞赛评价、师资培训等服务"⟩
theorem rule_cec54cbf2876_52 (e : Evidence) :
    review check_cec54cbf2876_52 e = .differentLevel ↔
    (e check_cec54cbf2876_52).area = .yes ∧ ∃ k, (e check_cec54cbf2876_52).category = some k ∧
      k ∉ check_cec54cbf2876_52.named := other_level_iff check_cec54cbf2876_52 e
example : tests check_cec54cbf2876_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十二条（节选）　市、区人民政府应当落实就业优先战略和促进就业工作责任，根据就业形势和就业工作需要，合理设定促进就业工作目标任务，强化对下一级人民政府及有关部门促进就业工作成效的考核，并将考核结果作为年度绩效考核和领导干部综合考核评价的重要依据。
层级履行核对
-/
def check_cec54cbf2876_72 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "落实就业优先战略和促进就业工作责任，根据就业形势和就业工作需要，合理设定促进就业工作目标任务，强化对下一级人民政府及有关部门促进就业工作成效的考核，并将考核结果作为年度绩效考核和领导干部综合考核评价的重要依据"⟩
theorem rule_cec54cbf2876_72 (e : Evidence) :
    review check_cec54cbf2876_72 e = .differentLevel ↔
    (e check_cec54cbf2876_72).area = .yes ∧ ∃ k, (e check_cec54cbf2876_72).category = some k ∧
      k ∉ check_cec54cbf2876_72.named := other_level_iff check_cec54cbf2876_72 e
example : tests check_cec54cbf2876_72 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十三条（节选）　市、区人民政府及其有关部门应当完善无废城市建设相关政策措施，加强资源统筹，综合运用规划、土地、财政、金融、价格等政策，加大对无废城市建设的支持力度。
层级履行核对
-/
def check_041a6a6c507b_43 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "完善无废城市建设相关政策措施，加强资源统筹，综合运用规划、土地、财政、金融、价格等政策，加大对无废城市建设的支持力度"⟩
theorem rule_041a6a6c507b_43 (e : Evidence) :
    review check_041a6a6c507b_43 e = .differentLevel ↔
    (e check_041a6a6c507b_43).area = .yes ∧ ∃ k, (e check_041a6a6c507b_43).category = some k ∧
      k ∉ check_041a6a6c507b_43.named := other_level_iff check_041a6a6c507b_43 e
example : tests check_041a6a6c507b_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十二条（节选）　市、区人民政府应当将无废城市建设情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_041a6a6c507b_52 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将无废城市建设情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_041a6a6c507b_52 (e : Evidence) :
    review check_041a6a6c507b_52 e = .differentLevel ↔
    (e check_041a6a6c507b_52).area = .yes ∧ ∃ k, (e check_041a6a6c507b_52).category = some k ∧
      k ∉ check_041a6a6c507b_52.named := other_level_iff check_041a6a6c507b_52 e
example : tests check_041a6a6c507b_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第二条（节选）　市、区人民政府应当将水资源的保护、利用，以及生活、生产和生态用水安全等纳入本级国民经济和社会发展规划，严格实行用水总量控制制度、用水效率控制制度、水功能区限制纳污制度、水资源管理责任和考核制度，保证水资源可持续利用。
层级履行核对
-/
def check_fd9a52212196_2 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将水资源的保护、利用，以及生活、生产和生态用水安全等纳入本级国民经济和社会发展规划，严格实行用水总量控制制度、用水效率控制制度、水功能区限制纳污制度、水资源管理责任和考核制度，保证水资源可持续利用"⟩
theorem rule_fd9a52212196_2 (e : Evidence) :
    review check_fd9a52212196_2 e = .differentLevel ↔
    (e check_fd9a52212196_2).area = .yes ∧ ∃ k, (e check_fd9a52212196_2).category = some k ∧
      k ∉ check_fd9a52212196_2.named := other_level_iff check_fd9a52212196_2 e
example : tests check_fd9a52212196_2 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第七条（节选）　区、县人民政府应当根据全市清真食品网点、基本供应点的规划，结合本地区的实际情况，设置清真食品供应点；
层级履行核对
-/
def check_75d74e810280_7 : Rule :=
  ⟨"区、县人民政府", [.county, .district], none, false, .duty, "根据全市清真食品网点、基本供应点的规划，结合本地区的实际情况，设置清真食品供应点"⟩
theorem rule_75d74e810280_7 (e : Evidence) :
    review check_75d74e810280_7 e = .differentLevel ↔
    (e check_75d74e810280_7).area = .yes ∧ ∃ k, (e check_75d74e810280_7).category = some k ∧
      k ∉ check_75d74e810280_7.named := other_level_iff check_75d74e810280_7 e
example : tests check_75d74e810280_7 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十四条（节选）　市、区人民政府应当在重大产业规划、高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的专利等知识产权状况进行分析、评估，防范知识产权风险。
层级履行核对
-/
def check_e20ebd3c05f8_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在重大产业规划、高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的专利等知识产权状况进行分析、评估，防范知识产权风险"⟩
theorem rule_e20ebd3c05f8_14 (e : Evidence) :
    review check_e20ebd3c05f8_14 e = .differentLevel ↔
    (e check_e20ebd3c05f8_14).area = .yes ∧ ∃ k, (e check_e20ebd3c05f8_14).category = some k ∧
      k ∉ check_e20ebd3c05f8_14.named := other_level_iff check_e20ebd3c05f8_14 e
example : tests check_e20ebd3c05f8_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十三条（节选）　市、区人民政府应当对本区域科普资源建设、开发和利用进行整体规划，根据区域特色和题材特征，优化布局，推进科普资源与产业、科技创新、文化教育、自然生态等特色资源融合发展。
层级履行核对
-/
def check_0001d21d3106_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对本区域科普资源建设、开发和利用进行整体规划，根据区域特色和题材特征，优化布局，推进科普资源与产业、科技创新、文化教育、自然生态等特色资源融合发展"⟩
theorem rule_0001d21d3106_23 (e : Evidence) :
    review check_0001d21d3106_23 e = .differentLevel ↔
    (e check_0001d21d3106_23).area = .yes ∧ ∃ k, (e check_0001d21d3106_23).category = some k ∧
      k ∉ check_0001d21d3106_23.named := other_level_iff check_0001d21d3106_23 e
example : tests check_0001d21d3106_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第四十条（节选）　市、区人民政府应当对科普工作中做出重要贡献的组织和个人，按照有关规定给予表彰和奖励。
层级履行核对
-/
def check_0001d21d3106_40 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对科普工作中做出重要贡献的组织和个人，按照有关规定给予表彰和奖励"⟩
theorem rule_0001d21d3106_40 (e : Evidence) :
    review check_0001d21d3106_40 e = .differentLevel ↔
    (e check_0001d21d3106_40).area = .yes ∧ ∃ k, (e check_0001d21d3106_40).category = some k ∧
      k ∉ check_0001d21d3106_40.named := other_level_iff check_0001d21d3106_40 e
example : tests check_0001d21d3106_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十五条（节选）　市、区人民政府应当因地制宜推进盐碱地改良和综合利用，采取灌排洗盐、有机质提升、农艺改良、生化改良等措施，挖掘盐碱地农业生产潜力，提升生态利用价值和粮食产能。
层级履行核对
-/
def check_184b7bdb6999_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "因地制宜推进盐碱地改良和综合利用，采取灌排洗盐、有机质提升、农艺改良、生化改良等措施，挖掘盐碱地农业生产潜力，提升生态利用价值和粮食产能"⟩
theorem rule_184b7bdb6999_15 (e : Evidence) :
    review check_184b7bdb6999_15 e = .differentLevel ↔
    (e check_184b7bdb6999_15).area = .yes ∧ ∃ k, (e check_184b7bdb6999_15).category = some k ∧
      k ∉ check_184b7bdb6999_15.named := other_level_iff check_184b7bdb6999_15 e
example : tests check_184b7bdb6999_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十七条（节选）　市、区人民政府应当贯彻执行国家粮食宏观调控政策，加强粮食流通管理，规范粮食流通秩序。
层级履行核对
-/
def check_184b7bdb6999_27 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "贯彻执行国家粮食宏观调控政策，加强粮食流通管理，规范粮食流通秩序"⟩
theorem rule_184b7bdb6999_27 (e : Evidence) :
    review check_184b7bdb6999_27 e = .differentLevel ↔
    (e check_184b7bdb6999_27).area = .yes ∧ ∃ k, (e check_184b7bdb6999_27).category = some k ∧
      k ∉ check_184b7bdb6999_27.named := other_level_iff check_184b7bdb6999_27 e
example : tests check_184b7bdb6999_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十二条（节选）　市、区人民政府应当加强粮食应急体系建设，健全布局合理、运转高效协调的粮食储存、运输、加工、供应网络，保障粮食流通基础设施安全，增强粮食供应体系韧性，必要时建立粮食紧急疏运机制，确保本行政区域具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训。
层级履行核对
-/
def check_184b7bdb6999_42 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "加强粮食应急体系建设，健全布局合理、运转高效协调的粮食储存、运输、加工、供应网络，保障粮食流通基础设施安全，增强粮食供应体系韧性，必要时建立粮食紧急疏运机制，确保本行政区域具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训"⟩
theorem rule_184b7bdb6999_42 (e : Evidence) :
    review check_184b7bdb6999_42 e = .differentLevel ↔
    (e check_184b7bdb6999_42).area = .yes ∧ ∃ k, (e check_184b7bdb6999_42).category = some k ∧
      k ∉ check_184b7bdb6999_42.named := other_level_iff check_184b7bdb6999_42 e
example : tests check_184b7bdb6999_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十七条（节选）　市和区人民政府统计机构及有关部门应当对从事统计工作的人员开展业务培训和职业道德教育。
层级履行核对
-/
def check_09241ef1afe9_17 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "统计机构及有关部门"), false, .duty, "对从事统计工作的人员开展业务培训和职业道德教育"⟩
theorem rule_09241ef1afe9_17 (e : Evidence) :
    review check_09241ef1afe9_17 e = .differentLevel ↔
    (e check_09241ef1afe9_17).area = .yes ∧ ∃ k, (e check_09241ef1afe9_17).category = some k ∧
      k ∉ check_09241ef1afe9_17.named := other_level_iff check_09241ef1afe9_17 e
example : tests check_09241ef1afe9_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十二条（节选）　市、区人民政府及其有关部门应当制定和完善支持绿色建筑发展的相关政策措施，综合运用规划、土地、财政、金融、价格等政策，加大对绿色建筑的支持力度。
层级履行核对
-/
def check_83b95ecc25f1_32 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "制定和完善支持绿色建筑发展的相关政策措施，综合运用规划、土地、财政、金融、价格等政策，加大对绿色建筑的支持力度"⟩
theorem rule_83b95ecc25f1_32 (e : Evidence) :
    review check_83b95ecc25f1_32 e = .differentLevel ↔
    (e check_83b95ecc25f1_32).area = .yes ∧ ∃ k, (e check_83b95ecc25f1_32).category = some k ∧
      k ∉ check_83b95ecc25f1_32.named := other_level_iff check_83b95ecc25f1_32 e
example : tests check_83b95ecc25f1_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第七条（节选）　市、区人民政府应当按照支出责任和财政事权相适应原则，在财政预算中合理安排航道建设和养护资金。
层级履行核对
-/
def check_3b2b686147cd_7 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照支出责任和财政事权相适应原则，在财政预算中合理安排航道建设和养护资金"⟩
theorem rule_3b2b686147cd_7 (e : Evidence) :
    review check_3b2b686147cd_7 e = .differentLevel ↔
    (e check_3b2b686147cd_7).area = .yes ∧ ∃ k, (e check_3b2b686147cd_7).category = some k ∧
      k ∉ check_3b2b686147cd_7.named := other_level_iff check_3b2b686147cd_7 e
example : tests check_3b2b686147cd_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十九条（节选）　市、区人民政府及其有关部门应当制定和完善相关政策措施，综合运用财政、金融、价格等政策，加大对节水技术改造和创新、供水管网设施漏损检测与改造、非常规水使用、节水产品绿色消费等的支持力度。
层级履行核对
-/
def check_00e95d6e8d64_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "制定和完善相关政策措施，综合运用财政、金融、价格等政策，加大对节水技术改造和创新、供水管网设施漏损检测与改造、非常规水使用、节水产品绿色消费等的支持力度"⟩
theorem rule_00e95d6e8d64_29 (e : Evidence) :
    review check_00e95d6e8d64_29 e = .differentLevel ↔
    (e check_00e95d6e8d64_29).area = .yes ∧ ∃ k, (e check_00e95d6e8d64_29).category = some k ∧
      k ∉ check_00e95d6e8d64_29.named := other_level_iff check_00e95d6e8d64_29 e
example : tests check_00e95d6e8d64_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十五条（节选）　市人民政府应当向重点用能单位下达节能降碳目标；
层级履行核对
-/
def check_0ed908e1adff_15 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "向重点用能单位下达节能降碳目标"⟩
theorem rule_0ed908e1adff_15 (e : Evidence) :
    review check_0ed908e1adff_15 e = .differentLevel ↔
    (e check_0ed908e1adff_15).area = .yes ∧ ∃ k, (e check_0ed908e1adff_15).category = some k ∧
      k ∉ check_0ed908e1adff_15.named := other_level_iff check_0ed908e1adff_15 e
example : tests check_0ed908e1adff_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十五条（节选）　市、区人民政府职能部门应当按照推动基本公共服务均等化的要求，通过制定标准、组织业务培训、合理配置资源等方式，为街道办事处开展公共服务提供支持和保障。
层级履行核对
-/
def check_bc3d8a37042e_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "职能部门"), false, .duty, "按照推动基本公共服务均等化的要求，通过制定标准、组织业务培训、合理配置资源等方式，为街道办事处开展公共服务提供支持和保障"⟩
theorem rule_bc3d8a37042e_15 (e : Evidence) :
    review check_bc3d8a37042e_15 e = .differentLevel ↔
    (e check_bc3d8a37042e_15).area = .yes ∧ ∃ k, (e check_bc3d8a37042e_15).category = some k ∧
      k ∉ check_bc3d8a37042e_15.named := other_level_iff check_bc3d8a37042e_15 e
example : tests check_bc3d8a37042e_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十八条（节选）　市和区、县人民政府及其有关部门应当根据非物质文化遗产的不同状况和特点，实行分类保护，对濒临消失的或者本市特有且历史文化价值较高的非物质文化遗产代表性项目，予以重点保护。
层级履行核对
-/
def check_866ab8169fa6_18 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据非物质文化遗产的不同状况和特点，实行分类保护，对濒临消失的或者本市特有且历史文化价值较高的非物质文化遗产代表性项目，予以重点保护"⟩
theorem rule_866ab8169fa6_18 (e : Evidence) :
    review check_866ab8169fa6_18 e = .differentLevel ↔
    (e check_866ab8169fa6_18).area = .yes ∧ ∃ k, (e check_866ab8169fa6_18).category = some k ∧
      k ∉ check_866ab8169fa6_18.named := other_level_iff check_866ab8169fa6_18 e
example : tests check_866ab8169fa6_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十三条（节选）　市和区、县人民政府应当将符合条件的中华老字号和上海老字号企业的传统技艺，优先列入本级非物质文化遗产代表性项目名录，加大保护和扶持力度，促进本市工商业文化的传承与发展。
层级履行核对
-/
def check_866ab8169fa6_23 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "将符合条件的中华老字号和上海老字号企业的传统技艺，优先列入本级非物质文化遗产代表性项目名录，加大保护和扶持力度，促进本市工商业文化的传承与发展"⟩
theorem rule_866ab8169fa6_23 (e : Evidence) :
    review check_866ab8169fa6_23 e = .differentLevel ↔
    (e check_866ab8169fa6_23).area = .yes ∧ ∃ k, (e check_866ab8169fa6_23).category = some k ∧
      k ∉ check_866ab8169fa6_23.named := other_level_iff check_866ab8169fa6_23 e
example : tests check_866ab8169fa6_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十九条（节选）　市和区、县人民政府应当根据需要，建立非物质文化遗产专题公共文化设施，或者在公共文化机构内设立专门展室，加强非物质文化遗产展示、传承、交流场所和传承基地建设。
层级履行核对
-/
def check_866ab8169fa6_39 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "根据需要，建立非物质文化遗产专题公共文化设施，或者在公共文化机构内设立专门展室，加强非物质文化遗产展示、传承、交流场所和传承基地建设"⟩
theorem rule_866ab8169fa6_39 (e : Evidence) :
    review check_866ab8169fa6_39 e = .differentLevel ↔
    (e check_866ab8169fa6_39).area = .yes ∧ ∃ k, (e check_866ab8169fa6_39).category = some k ∧
      k ∉ check_866ab8169fa6_39.named := other_level_iff check_866ab8169fa6_39 e
example : tests check_866ab8169fa6_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十三条（节选）　市和区、县人民政府应当将相关部门履行非物质文化遗产保护工作职责情况，纳入对其绩效考核的内容。
层级履行核对
-/
def check_866ab8169fa6_43 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "将相关部门履行非物质文化遗产保护工作职责情况，纳入对其绩效考核的内容"⟩
theorem rule_866ab8169fa6_43 (e : Evidence) :
    review check_866ab8169fa6_43 e = .differentLevel ↔
    (e check_866ab8169fa6_43).area = .yes ∧ ∃ k, (e check_866ab8169fa6_43).category = some k ∧
      k ∉ check_866ab8169fa6_43.named := other_level_iff check_866ab8169fa6_43 e
example : tests check_866ab8169fa6_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十七条（节选）　市和区、县人民政府应当保证必要的资金投入，用于港口公用基础设施的建设和维护。
层级履行核对
-/
def check_f3a39d0f87f2_17 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "保证必要的资金投入，用于港口公用基础设施的建设和维护"⟩
theorem rule_f3a39d0f87f2_17 (e : Evidence) :
    review check_f3a39d0f87f2_17 e = .differentLevel ↔
    (e check_f3a39d0f87f2_17).area = .yes ∧ ∃ k, (e check_f3a39d0f87f2_17).category = some k ∧
      k ∉ check_f3a39d0f87f2_17.named := other_level_iff check_f3a39d0f87f2_17 e
example : tests check_f3a39d0f87f2_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
