import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三条（节选）　本条例所称企业职工民主权利，是指企业职工依照法律、法规的规定，行使民主选举、民主决策、民主管理和民主监督的权利。
定义的属类与限定语核对
-/
def check_f0fc8ef0cdff_3 : Rule :=
  ⟨"企业职工民主权利", "企业职工依照法律、法规的规定，行使民主选举、民主决策、民主管理和民主监督", "权利", []⟩
theorem rule_f0fc8ef0cdff_3 (e : Evidence) :
    review check_f0fc8ef0cdff_3 e = .matched ↔ fits check_f0fc8ef0cdff_3 e :=
  matched_iff check_f0fc8ef0cdff_3 e
example : tests check_f0fc8ef0cdff_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第三条（节选）　本条例所称劳动保障监察，是指县级以上人民政府劳动保障行政部门依法对用人单位遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为依法作出处理的行政执法行为。
定义的属类与限定语核对
-/
def check_693524add130_3 : Rule :=
  ⟨"劳动保障监察", "县级以上人民政府劳动保障行政部门依法对用人单位遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为依法作出处理", "行政执法行为", []⟩
theorem rule_693524add130_3 (e : Evidence) :
    review check_693524add130_3 e = .matched ↔ fits check_693524add130_3 e :=
  matched_iff check_693524add130_3 e
example : tests check_693524add130_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第三条（节选）　本条例所称历史文化名城，是指由国务院核定公布的保存文物特别丰富并且具有重大历史价值或者革命纪念意义的城市。
定义的属类与限定语核对
-/
def check_053fc9e6f8cb_3 : Rule :=
  ⟨"历史文化名城", "由国务院核定公布的保存文物特别丰富并且具有重大历史价值或者革命纪念意义", "城市", []⟩
theorem rule_053fc9e6f8cb_3 (e : Evidence) :
    review check_053fc9e6f8cb_3 e = .matched ↔ fits check_053fc9e6f8cb_3 e :=
  matched_iff check_053fc9e6f8cb_3 e
example : tests check_053fc9e6f8cb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二条（节选）　本条例所称司法鉴定，是指鉴定机构和鉴定人依法对诉讼案件所涉及的专门性问题进行分析、研究、鉴别并作出结论的活动。
定义的属类与限定语核对
-/
def check_d3a4547c00b5_2 : Rule :=
  ⟨"司法鉴定", "鉴定机构和鉴定人依法对诉讼案件所涉及的专门性问题进行分析、研究、鉴别并作出结论", "活动", []⟩
theorem rule_d3a4547c00b5_2 (e : Evidence) :
    review check_d3a4547c00b5_2 e = .matched ↔ fits check_d3a4547c00b5_2 e :=
  matched_iff check_d3a4547c00b5_2 e
example : tests check_d3a4547c00b5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三条（节选）　本条例所称规范性文件，是指人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关（以下统称制定机关）按照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、反复适用的文件。
定义的属类与限定语核对
-/
def check_d76a9909748f_3 : Rule :=
  ⟨"规范性文件", "人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关（以下统称制定机关）按照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、反复适用", "文件", []⟩
theorem rule_d76a9909748f_3 (e : Evidence) :
    review check_d76a9909748f_3 e = .matched ↔ fits check_d76a9909748f_3 e :=
  matched_iff check_d76a9909748f_3 e
example : tests check_d76a9909748f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二条（节选）　本条例所称土地监察，是指县级以上人民政府及其土地管理部门，依法对单位和个人执行和遵守土地管理法律、法规情况进行监督检查和对土地违法行为进行处罚的行政执法活动。
定义的属类与限定语核对
-/
def check_da4667a964d0_2 : Rule :=
  ⟨"土地监察", "县级以上人民政府及其土地管理部门，依法对单位和个人执行和遵守土地管理法律、法规情况进行监督检查和对土地违法行为进行处罚", "行政执法活动", []⟩
theorem rule_da4667a964d0_2 (e : Evidence) :
    review check_da4667a964d0_2 e = .matched ↔ fits check_da4667a964d0_2 e :=
  matched_iff check_da4667a964d0_2 e
example : tests check_da4667a964d0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二条（节选）　本条例所称房地产开发经营，是指房地产开发企业在城市规划区内国有土地上进行基础设施建设、房屋建设以及转让房地产开发项目或者销售、出租商品房的行为。
定义的属类与限定语核对
-/
def check_05959a896a9e_2 : Rule :=
  ⟨"房地产开发经营", "房地产开发企业在城市规划区内国有土地上进行基础设施建设、房屋建设以及转让房地产开发项目或者销售、出租商品房", "行为", []⟩
theorem rule_05959a896a9e_2 (e : Evidence) :
    review check_05959a896a9e_2 e = .matched ↔ fits check_05959a896a9e_2 e :=
  matched_iff check_05959a896a9e_2 e
example : tests check_05959a896a9e_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_e57ef731a3a7_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_e57ef731a3a7_2 (e : Evidence) :
    review check_e57ef731a3a7_2 e = .matched ↔ fits check_e57ef731a3a7_2 e :=
  matched_iff check_e57ef731a3a7_2 e
example : tests check_e57ef731a3a7_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，倡导绿色环保，体现社会文明进步的行为。
定义的属类与限定语核对
-/
def check_ac54bbdeaf28_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，倡导绿色环保，体现社会文明进步", "行为", []⟩
theorem rule_ac54bbdeaf28_3 (e : Evidence) :
    review check_ac54bbdeaf28_3 e = .matched ↔ fits check_ac54bbdeaf28_3 e :=
  matched_iff check_ac54bbdeaf28_3 e
example : tests check_ac54bbdeaf28_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三条（节选）　本条例所称机关运行保障，是指对机关运行所需经费、资产、服务、能源、资源等进行统筹配置和监督管理，为机关履行职责提供保障的活动。
定义的属类与限定语核对
-/
def check_adac27b83a11_3 : Rule :=
  ⟨"机关运行保障", "对机关运行所需经费、资产、服务、能源、资源等进行统筹配置和监督管理，为机关履行职责提供保障", "活动", []⟩
theorem rule_adac27b83a11_3 (e : Evidence) :
    review check_adac27b83a11_3 e = .matched ↔ fits check_adac27b83a11_3 e :=
  matched_iff check_adac27b83a11_3 e
example : tests check_adac27b83a11_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三条（节选）　本条例所称社会科学普及，是指采取公众易于理解、接受和参与的方式，普及社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神和人文精神的活动。
定义的属类与限定语核对
-/
def check_6dc7fcfb8e83_3 : Rule :=
  ⟨"社会科学普及", "采取公众易于理解、接受和参与的方式，普及社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神和人文精神", "活动", []⟩
theorem rule_6dc7fcfb8e83_3 (e : Evidence) :
    review check_6dc7fcfb8e83_3 e = .matched ↔ fits check_6dc7fcfb8e83_3 e :=
  matched_iff check_6dc7fcfb8e83_3 e
example : tests check_6dc7fcfb8e83_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三条（节选）　本条例所称行政执法，是指行政执法机关在对公民、法人和其他组织实施行政管理活动中，执行法律、法规、规章的行为。
定义的属类与限定语核对
-/
def check_65b80b004d44_3 : Rule :=
  ⟨"行政执法", "行政执法机关在对公民、法人和其他组织实施行政管理活动中，执行法律、法规、规章", "行为", []⟩
theorem rule_65b80b004d44_3 (e : Evidence) :
    review check_65b80b004d44_3 e = .matched ↔ fits check_65b80b004d44_3 e :=
  matched_iff check_65b80b004d44_3 e
example : tests check_65b80b004d44_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二条（节选）　本条例所称的进城务工人员，是指农村劳动者到城市务工的人员。
定义的属类与限定语核对
-/
def check_22cf6d0080c0_2 : Rule :=
  ⟨"进城务工人员", "农村劳动者到城市务工", "人员", []⟩
theorem rule_22cf6d0080c0_2 (e : Evidence) :
    review check_22cf6d0080c0_2 e = .matched ↔ fits check_22cf6d0080c0_2 e :=
  matched_iff check_22cf6d0080c0_2 e
example : tests check_22cf6d0080c0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三条（节选）　本条例所称食品小摊点（以下称小摊点），是指无固定店铺，在批准的地点和规定的时间内摆摊设点,从事食品销售、提供餐饮服务的个体经营者。
定义的属类与限定语核对
-/
def check_a3d89c95c867_3 : Rule :=
  ⟨"食品小摊点（以下称小摊点）", "无固定店铺，在批准的地点和规定的时间内摆摊设点,从事食品销售、提供餐饮服务", "个体经营者", []⟩
theorem rule_a3d89c95c867_3 (e : Evidence) :
    review check_a3d89c95c867_3 e = .matched ↔ fits check_a3d89c95c867_3 e :=
  matched_iff check_a3d89c95c867_3 e
example : tests check_a3d89c95c867_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
