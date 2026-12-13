import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二条（节选）　本条例所称人才，是指具有一定的知识、技能或者特长并能够进行创造性劳动、为社会做出积极贡献的人。
定义的属类与限定语核对
-/
def check_e0cc60f4ad96_2 : Rule :=
  ⟨"人才", "具有一定的知识、技能或者特长并能够进行创造性劳动、为社会做出积极贡献", "人", []⟩
theorem rule_e0cc60f4ad96_2 (e : Evidence) :
    review check_e0cc60f4ad96_2 e = .matched ↔ fits check_e0cc60f4ad96_2 e :=
  matched_iff check_e0cc60f4ad96_2 e
example : tests check_e0cc60f4ad96_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十三条（节选）　本条例所称人才交流会，是指人才中介服务机构举办的面向各类人才和用人单位的集市型的双向选择活动。
定义的属类与限定语核对
-/
def check_e0cc60f4ad96_23 : Rule :=
  ⟨"人才交流会", "人才中介服务机构举办的面向各类人才和用人单位的集市型", "双向选择活动", []⟩
theorem rule_e0cc60f4ad96_23 (e : Evidence) :
    review check_e0cc60f4ad96_23 e = .matched ↔ fits check_e0cc60f4ad96_23 e :=
  matched_iff check_e0cc60f4ad96_23 e
example : tests check_e0cc60f4ad96_23 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第二条（节选）　本规定所称重大事项，是指在一定时期本省政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等方面带有根本性、全局性、长远性以及涉及人民群众切身利益或者人民群众普遍关心的重要事项。
定义的属类与限定语核对
-/
def check_d67a9f2765f5_2 : Rule :=
  ⟨"重大事项", "在一定时期本省政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等方面带有根本性、全局性、长远性以及涉及人民群众切身利益或者人民群众普遍关心", "重要事项", []⟩
theorem rule_d67a9f2765f5_2 (e : Evidence) :
    review check_d67a9f2765f5_2 e = .matched ↔ fits check_d67a9f2765f5_2 e :=
  matched_iff check_d67a9f2765f5_2 e
example : tests check_d67a9f2765f5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二条（节选）　本条例所称体育设施管理单位，是指负责体育设施维护管理，为公众开展体育活动提供服务的组织。
定义的属类与限定语核对
-/
def check_abbdf6758f1d_2 : Rule :=
  ⟨"体育设施管理单位", "负责体育设施维护管理，为公众开展体育活动提供服务", "组织", []⟩
theorem rule_abbdf6758f1d_2 (e : Evidence) :
    review check_abbdf6758f1d_2 e = .matched ↔ fits check_abbdf6758f1d_2 e :=
  matched_iff check_abbdf6758f1d_2 e
example : tests check_abbdf6758f1d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_b56e1dea9421_2 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益", "过程", []⟩
theorem rule_b56e1dea9421_2 (e : Evidence) :
    review check_b56e1dea9421_2 e = .matched ↔ fits check_b56e1dea9421_2 e :=
  matched_iff check_b56e1dea9421_2 e
example : tests check_b56e1dea9421_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二条（节选）　本条例所称城乡环境综合治理，是指政府领导、部门协作、社会参与，对城镇和乡村的环境卫生、容貌与秩序、设施建设、公共服务和绿化生态等进行规划、实施、管理和监督的活动。
定义的属类与限定语核对
-/
def check_6a364033d690_2 : Rule :=
  ⟨"城乡环境综合治理", "政府领导、部门协作、社会参与，对城镇和乡村的环境卫生、容貌与秩序、设施建设、公共服务和绿化生态等进行规划、实施、管理和监督", "活动", []⟩
theorem rule_6a364033d690_2 (e : Evidence) :
    review check_6a364033d690_2 e = .matched ↔ fits check_6a364033d690_2 e :=
  matched_iff check_6a364033d690_2 e
example : tests check_6a364033d690_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_d192356ce639_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_d192356ce639_2 (e : Evidence) :
    review check_d192356ce639_2 e = .matched ↔ fits check_d192356ce639_2 e :=
  matched_iff check_d192356ce639_2 e
example : tests check_d192356ce639_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十条（节选）　本条例所称技术贸易机构，是指以促进技术成果商品化，从事技术经营的组织。
定义的属类与限定语核对
-/
def check_6dd7ebcc7278_10 : Rule :=
  ⟨"技术贸易机构", "以促进技术成果商品化，从事技术经营", "组织", []⟩
theorem rule_6dd7ebcc7278_10 (e : Evidence) :
    review check_6dd7ebcc7278_10 e = .matched ↔ fits check_6dd7ebcc7278_10 e :=
  matched_iff check_6dd7ebcc7278_10 e
example : tests check_6dd7ebcc7278_10 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三条（节选）　本条例所称旅游业，是指利用旅游资源和旅游设施，为旅游者提供游览、交通、食宿、购物、文化娱乐等服务的行业。
定义的属类与限定语核对
-/
def check_d1eefdaebe9d_3 : Rule :=
  ⟨"旅游业", "利用旅游资源和旅游设施，为旅游者提供游览、交通、食宿、购物、文化娱乐等服务", "行业", []⟩
theorem rule_d1eefdaebe9d_3 (e : Evidence) :
    review check_d1eefdaebe9d_3 e = .matched ↔ fits check_d1eefdaebe9d_3 e :=
  matched_iff check_d1eefdaebe9d_3 e
example : tests check_d1eefdaebe9d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三条（节选）　本条例所称民用建筑节能，是指在民用建筑的建设、改造和使用过程中，按照国家和省民用建筑节能标准，采用节能型的建筑结构、技术、工艺、材料、设备，加强用能系统运行节能管理，降低建筑能耗的活动。
定义的属类与限定语核对
-/
def check_fe8bf1208709_3 : Rule :=
  ⟨"民用建筑节能", "在民用建筑的建设、改造和使用过程中，按照国家和省民用建筑节能标准，采用节能型的建筑结构、技术、工艺、材料、设备，加强用能系统运行节能管理，降低建筑能耗", "活动", []⟩
theorem rule_fe8bf1208709_3 (e : Evidence) :
    review check_fe8bf1208709_3 e = .matched ↔ fits check_fe8bf1208709_3 e :=
  matched_iff check_fe8bf1208709_3 e
example : tests check_fe8bf1208709_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第五十六条（节选）　本条例所称大型公共建筑，是指单体建筑面积在2万平方米以上的公共建筑。
定义的属类与限定语核对
-/
def check_fe8bf1208709_56 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积在2万平方米以上", "公共建筑", []⟩
theorem rule_fe8bf1208709_56 (e : Evidence) :
    review check_fe8bf1208709_56 e = .matched ↔ fits check_fe8bf1208709_56 e :=
  matched_iff check_fe8bf1208709_56 e
example : tests check_fe8bf1208709_56 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第三条（节选）　本条例所称科学技术协会，是指省科学技术协会、市（地）科学技术协会、县（市、区）科学技术协会及企业、事业单位和乡（镇）、街道建立的科学技术协会基层组织。
定义的属类与限定语核对
-/
def check_07071f8c04c6_3 : Rule :=
  ⟨"科学技术协会", "省科学技术协会、市（地）科学技术协会、县（市、区）科学技术协会及企业、事业单位和乡（镇）、街道建立", "科学技术协会基层组织", []⟩
theorem rule_07071f8c04c6_3 (e : Evidence) :
    review check_07071f8c04c6_3 e = .matched ↔ fits check_07071f8c04c6_3 e :=
  matched_iff check_07071f8c04c6_3 e
example : tests check_07071f8c04c6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四十六条（节选）　本条例所称大型公共建筑，是指单体建筑面积二万平方米以上的公共建筑。
定义的属类与限定语核对
-/
def check_604cbc00275b_46 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积二万平方米以上", "公共建筑", []⟩
theorem rule_604cbc00275b_46 (e : Evidence) :
    review check_604cbc00275b_46 e = .matched ↔ fits check_604cbc00275b_46 e :=
  matched_iff check_604cbc00275b_46 e
example : tests check_604cbc00275b_46 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三条（节选）　本条例所称食品小作坊，是指有固定生产经营场所，从业人员较少，生产规模小，工艺技术简单，生产加工传统、特色食品的食品生产经营者。
定义的属类与限定语核对
-/
def check_e87f9fb5337d_3 : Rule :=
  ⟨"食品小作坊", "有固定生产经营场所，从业人员较少，生产规模小，工艺技术简单，生产加工传统、特色食品", "食品生产经营者", []⟩
theorem rule_e87f9fb5337d_3 (e : Evidence) :
    review check_e87f9fb5337d_3 e = .matched ↔ fits check_e87f9fb5337d_3 e :=
  matched_iff check_e87f9fb5337d_3 e
example : tests check_e87f9fb5337d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五条（节选）　本条例所称高速公路经营者，是指经授权经营政府还贷高速公路以及依法取得经营性高速公路收费权的企业。
定义的属类与限定语核对
-/
def check_bc3d1024eb4a_5 : Rule :=
  ⟨"高速公路经营者", "经授权经营政府还贷高速公路以及依法取得经营性高速公路收费权", "企业", []⟩
theorem rule_bc3d1024eb4a_5 (e : Evidence) :
    review check_bc3d1024eb4a_5 e = .matched ↔ fits check_bc3d1024eb4a_5 e :=
  matched_iff check_bc3d1024eb4a_5 e
example : tests check_bc3d1024eb4a_5 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
