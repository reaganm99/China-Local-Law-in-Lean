import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二条（节选）　各级人民政府应当倡导、鼓励和支持全社会尊重教师。
各级职责
-/
def check_3ffcf0a7a46a_2 : Rule := ⟨.localLevels, "各级人民政府", "倡导、鼓励和支持全社会尊重教师", false⟩
theorem rule_3ffcf0a7a46a_2 (xs : List Entry) :
    review check_3ffcf0a7a46a_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ffcf0a7a46a_2 x :=
  witness _ _
example : tests check_3ffcf0a7a46a_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第二十条（节选）　县级以上人民政府应当支持道地、特色中药材品种申报地理标志产品，培育甘肃道地药材名优品牌。
县级以上职责
-/
def check_67c369af68a3_20 : Rule := ⟨.countyUp, "县级以上人民政府", "支持道地、特色中药材品种申报地理标志产品，培育甘肃道地药材名优品牌", false⟩
theorem rule_67c369af68a3_20 (xs : List Entry) :
    review check_67c369af68a3_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c369af68a3_20 x :=
  witness _ _
example : tests check_67c369af68a3_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第四十一条（节选）　县级以上人民政府科技、市场监管等部门应当加强中医药知识产权保护，完善成果转化与评价机制，推进中医药科技成果转化应用。
县级以上职责
-/
def check_67c369af68a3_41 : Rule := ⟨.countyUp, "县级以上人民政府科技、市场监管等部门", "加强中医药知识产权保护，完善成果转化与评价机制，推进中医药科技成果转化应用", false⟩
theorem rule_67c369af68a3_41 (xs : List Entry) :
    review check_67c369af68a3_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c369af68a3_41 x :=
  witness _ _
example : tests check_67c369af68a3_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十二条（节选）　县级以上人民政府中医药主管部门和农业农村、林业草原、市场监管、药品监管部门应当依照各自职责，加强中药材种源和种植养殖过程管理以及中药材质量监督管理。
县级以上职责
-/
def check_67c369af68a3_52 : Rule := ⟨.countyUp, "县级以上人民政府中医药主管部门和农业农村、林业草原、市场监管、药品监管部门", "依照各自职责，加强中药材种源和种植养殖过程管理以及中药材质量监督管理", false⟩
theorem rule_67c369af68a3_52 (xs : List Entry) :
    review check_67c369af68a3_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c369af68a3_52 x :=
  witness _ _
example : tests check_67c369af68a3_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第八条（节选）　县级以上人民政府教育督导机构应当加强对学校和其他教育机构的督导，重点督导学校落实立德树人情况。
县级以上职责
-/
def check_94d3dd12bdde_8 : Rule := ⟨.countyUp, "县级以上人民政府教育督导机构", "加强对学校和其他教育机构的督导，重点督导学校落实立德树人情况", false⟩
theorem rule_94d3dd12bdde_8 (xs : List Entry) :
    review check_94d3dd12bdde_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94d3dd12bdde_8 x :=
  witness _ _
example : tests check_94d3dd12bdde_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第四条（节选）　县级以上人民政府应当将乡村振兴工作纳入国民经济和社会发展规划，研究制定政策措施，统筹解决乡村振兴工作中的重大问题，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
县级以上职责
-/
def check_27fb002d2d23_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将乡村振兴工作纳入国民经济和社会发展规划，研究制定政策措施，统筹解决乡村振兴工作中的重大问题，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_27fb002d2d23_4 (xs : List Entry) :
    review check_27fb002d2d23_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27fb002d2d23_4 x :=
  witness _ _
example : tests check_27fb002d2d23_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第八条（节选）　县级以上人民政府有关部门应当根据本级乡村振兴规划，编制产业发展、人才培养、文化建设、生态保护、组织建设等专项规划或者实施方案。
县级以上职责
-/
def check_27fb002d2d23_8 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "根据本级乡村振兴规划，编制产业发展、人才培养、文化建设、生态保护、组织建设等专项规划或者实施方案", false⟩
theorem rule_27fb002d2d23_8 (xs : List Entry) :
    review check_27fb002d2d23_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27fb002d2d23_8 x :=
  witness _ _
example : tests check_27fb002d2d23_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第八条（节选）　县级以上人民政府发展改革、工信、公安、财政、住建、水利、应急、市场监管等相关部门应当按照各自职责，支持和配合交通运输综合行政执法工作。
县级以上职责
-/
def check_62c94517d1d2_8 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、工信、公安、财政、住建、水利、应急、市场监管等相关部门", "按照各自职责，支持和配合交通运输综合行政执法工作", false⟩
theorem rule_62c94517d1d2_8 (xs : List Entry) :
    review check_62c94517d1d2_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62c94517d1d2_8 x :=
  witness _ _
example : tests check_62c94517d1d2_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二十四条（节选）　县级以上人民政府应当组织有关部门编制并公布证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。
县级以上职责
-/
def check_b04f1925291a_24 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门编制并公布证明事项清单，列明设定依据、索要单位、开具单位、办理指南等", false⟩
theorem rule_b04f1925291a_24 (xs : List Entry) :
    review check_b04f1925291a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b04f1925291a_24 x :=
  witness _ _
example : tests check_b04f1925291a_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第三十四条（节选）　县级以上人民政府及其人力资源和社会保障等部门应当根据实际需求设置针对性人才引进政策，吸引高层次和高技能人才，在职称评定、薪酬分配、住房安置、子女入学等方面给予保障或者提供便利。
县级以上职责
-/
def check_b04f1925291a_34 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源和社会保障等部门", "根据实际需求设置针对性人才引进政策，吸引高层次和高技能人才，在职称评定、薪酬分配、住房安置、子女入学等方面给予保障或者提供便利", false⟩
theorem rule_b04f1925291a_34 (xs : List Entry) :
    review check_b04f1925291a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b04f1925291a_34 x :=
  witness _ _
example : tests check_b04f1925291a_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门和人民法院应当建立企业破产工作协调机制，统筹推进企业破产过程中的企业注销、财产接管与处置、职工安置与社保转移、税费办理、信用修复、风险防范、融资支持和信息查询等工作，依法支持市场化债务重组，及时协调解决企业破产过程中的有关问题。
县级以上职责
-/
def check_b04f1925291a_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门和人民法院", "建立企业破产工作协调机制，统筹推进企业破产过程中的企业注销、财产接管与处置、职工安置与社保转移、税费办理、信用修复、风险防范、融资支持和信息查询等工作，依法支持市场化债务重组，及时协调解决企业破产过程中的有关问题", false⟩
theorem rule_b04f1925291a_45 (xs : List Entry) :
    review check_b04f1925291a_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b04f1925291a_45 x :=
  witness _ _
example : tests check_b04f1925291a_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门应当健全营商环境问题投诉处理、回应及责任追究机制，按照规定时限直接办理或者按照职责转办，及时反馈结果，并依法为投诉人、举报人保密。
县级以上职责
-/
def check_b04f1925291a_53 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "健全营商环境问题投诉处理、回应及责任追究机制，按照规定时限直接办理或者按照职责转办，及时反馈结果，并依法为投诉人、举报人保密", false⟩
theorem rule_b04f1925291a_53 (xs : List Entry) :
    review check_b04f1925291a_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b04f1925291a_53 x :=
  witness _ _
example : tests check_b04f1925291a_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第五条（节选）　任何单位或者个人不得以任何方式授意、指使、强令会计机构、会计人员伪造、变造会计凭证、会计账簿和其他会计资料，提供虚假财务会计报告。
普遍禁止
-/
def check_e3ba323f7c05_5 : Rule := ⟨.publicActors, "任何单位或者个人", "以任何方式授意、指使、强令会计机构、会计人员伪造、变造会计凭证、会计账簿和其他会计资料，提供虚假财务会计报告", true⟩
theorem rule_e3ba323f7c05_5 (xs : List Entry) :
    review check_e3ba323f7c05_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3ba323f7c05_5 x :=
  witness _ _
example : tests check_e3ba323f7c05_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二十四条（节选）　县级以上人民政府应当加大工业厂房租售市场监管力度，完善工业厂房供需信息发布机制，促进租售信息公开透明。
县级以上职责
-/
def check_8feb23118829_24 : Rule := ⟨.countyUp, "县级以上人民政府", "加大工业厂房租售市场监管力度，完善工业厂房供需信息发布机制，促进租售信息公开透明", false⟩
theorem rule_8feb23118829_24 (xs : List Entry) :
    review check_8feb23118829_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8feb23118829_24 x :=
  witness _ _
example : tests check_8feb23118829_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第三十八条（节选）　县级以上人民政府有关部门应当对中小企业申请注册商标、申请地理标志保护产品和申报老字号等给予指导和帮助。
县级以上职责
-/
def check_8feb23118829_38 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "对中小企业申请注册商标、申请地理标志保护产品和申报老字号等给予指导和帮助", false⟩
theorem rule_8feb23118829_38 (xs : List Entry) :
    review check_8feb23118829_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8feb23118829_38 x :=
  witness _ _
example : tests check_8feb23118829_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四条（节选）　各级人民政府应当依法保障公民参加全民健身活动的权利，提供基本公共体育服务，为未成年人、老年人、残疾人等参加全民健身活动提供便利和保障。
各级职责
-/
def check_646e60b1800d_4 : Rule := ⟨.localLevels, "各级人民政府", "依法保障公民参加全民健身活动的权利，提供基本公共体育服务，为未成年人、老年人、残疾人等参加全民健身活动提供便利和保障", false⟩
theorem rule_646e60b1800d_4 (xs : List Entry) :
    review check_646e60b1800d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_646e60b1800d_4 x :=
  witness _ _
example : tests check_646e60b1800d_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十条（节选）　县级以上人民政府市场监督管理、体育行政等部门应当加强对体育经营活动的监督管理，支持体育活动经营者建立行业自律组织，促进体育市场主体自我约束、诚信经营。
县级以上职责
-/
def check_646e60b1800d_20 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、体育行政等部门", "加强对体育经营活动的监督管理，支持体育活动经营者建立行业自律组织，促进体育市场主体自我约束、诚信经营", false⟩
theorem rule_646e60b1800d_20 (xs : List Entry) :
    review check_646e60b1800d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_646e60b1800d_20 x :=
  witness _ _
example : tests check_646e60b1800d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十一条（节选）　乡（镇）人民政府、街道办事处应当建立健全文化体育指导站（室）等基层文化体育组织，配备专职或者兼职工作人员，建立体育健身骨干队伍，组织开展适合当地居民特点的全民健身活动。
乡镇和街道职责
-/
def check_646e60b1800d_41 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全文化体育指导站（室）等基层文化体育组织，配备专职或者兼职工作人员，建立体育健身骨干队伍，组织开展适合当地居民特点的全民健身活动", false⟩
theorem rule_646e60b1800d_41 (xs : List Entry) :
    review check_646e60b1800d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_646e60b1800d_41 x :=
  witness _ _
example : tests check_646e60b1800d_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十二条（节选）　县级以上人民政府应当向社会公布本行政区域内的公共文化设施目录以及有关信息。
县级以上职责
-/
def check_099eb5788a1e_12 : Rule := ⟨.countyUp, "县级以上人民政府", "向社会公布本行政区域内的公共文化设施目录以及有关信息", false⟩
theorem rule_099eb5788a1e_12 (xs : List Entry) :
    review check_099eb5788a1e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_099eb5788a1e_12 x :=
  witness _ _
example : tests check_099eb5788a1e_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十四条（节选）　县级以上人民政府公安机关应当根据岗位的危险性，为警务辅助人员办理人身意外伤害保险。
县级以上职责
-/
def check_0038ef84349d_24 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "根据岗位的危险性，为警务辅助人员办理人身意外伤害保险", false⟩
theorem rule_0038ef84349d_24 (xs : List Entry) :
    review check_0038ef84349d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0038ef84349d_24 x :=
  witness _ _
example : tests check_0038ef84349d_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十三条（节选）　县级以上人民政府公安机关应当将警务辅助人员的招聘、考核、晋升和监督管理等重要情况向社会公开。
县级以上职责
-/
def check_0038ef84349d_33 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "将警务辅助人员的招聘、考核、晋升和监督管理等重要情况向社会公开", false⟩
theorem rule_0038ef84349d_33 (xs : List Entry) :
    review check_0038ef84349d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0038ef84349d_33 x :=
  witness _ _
example : tests check_0038ef84349d_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七条（节选）　县级以上人民政府及其交通运输、发展和改革等有关部门应当加强公路与其他运输方式的衔接融合，推进区域内交通设施互联互通，增强对经济发展的支撑能力和城乡居民生活的保障能力，提高多元化服务品质和联动融合发展水平，实现区域间相互联动、资源共享、协调发展。
县级以上职责
-/
def check_85b302223cfa_7 : Rule := ⟨.countyUp, "县级以上人民政府及其交通运输、发展和改革等有关部门", "加强公路与其他运输方式的衔接融合，推进区域内交通设施互联互通，增强对经济发展的支撑能力和城乡居民生活的保障能力，提高多元化服务品质和联动融合发展水平，实现区域间相互联动、资源共享、协调发展", false⟩
theorem rule_85b302223cfa_7 (xs : List Entry) :
    review check_85b302223cfa_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_7 x :=
  witness _ _
example : tests check_85b302223cfa_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十三条（节选）　县级以上人民政府交通运输主管部门应当维护公路建设秩序，建立健全公路建设质量安全监督管理制度，加强对公路建设质量安全全方位的监督管理。
县级以上职责
-/
def check_85b302223cfa_13 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "维护公路建设秩序，建立健全公路建设质量安全监督管理制度，加强对公路建设质量安全全方位的监督管理", false⟩
theorem rule_85b302223cfa_13 (xs : List Entry) :
    review check_85b302223cfa_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_13 x :=
  witness _ _
example : tests check_85b302223cfa_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二十条（节选）　县级以上人民政府交通运输主管部门应当加强对有关公路工程质量和安全的法律法规以及强制性标准执行情况的监督检查。
县级以上职责
-/
def check_85b302223cfa_20 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "加强对有关公路工程质量和安全的法律法规以及强制性标准执行情况的监督检查", false⟩
theorem rule_85b302223cfa_20 (xs : List Entry) :
    review check_85b302223cfa_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_20 x :=
  witness _ _
example : tests check_85b302223cfa_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十二条（节选）　县级以上人民政府交通运输主管部门应当加强对公路养护的指导、检查和监督。
县级以上职责
-/
def check_85b302223cfa_32 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "加强对公路养护的指导、检查和监督", false⟩
theorem rule_85b302223cfa_32 (xs : List Entry) :
    review check_85b302223cfa_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_32 x :=
  witness _ _
example : tests check_85b302223cfa_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十三条（节选）　县级以上人民政府应当及时足额拨付由其承担的公路养护费用。
县级以上职责
-/
def check_85b302223cfa_33 : Rule := ⟨.countyUp, "县级以上人民政府", "及时足额拨付由其承担的公路养护费用", false⟩
theorem rule_85b302223cfa_33 (xs : List Entry) :
    review check_85b302223cfa_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_33 x :=
  witness _ _
example : tests check_85b302223cfa_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十二条（节选）　县级以上人民政府应当向社会公布重点货运源头单位名录。
县级以上职责
-/
def check_85b302223cfa_52 : Rule := ⟨.countyUp, "县级以上人民政府", "向社会公布重点货运源头单位名录", false⟩
theorem rule_85b302223cfa_52 (xs : List Entry) :
    review check_85b302223cfa_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_52 x :=
  witness _ _
example : tests check_85b302223cfa_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十三条（节选）　任何单位和个人不得故意堵塞公路超限检测站、高速公路入口检测车道和通行车道。
普遍禁止
-/
def check_85b302223cfa_53 : Rule := ⟨.publicActors, "任何单位和个人", "故意堵塞公路超限检测站、高速公路入口检测车道和通行车道", true⟩
theorem rule_85b302223cfa_53 (xs : List Entry) :
    review check_85b302223cfa_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85b302223cfa_53 x :=
  witness _ _
example : tests check_85b302223cfa_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十一条（节选）　村民委员会、居民委员会应当协助乡镇人民政府和街道办事处调查、登记本辖区内老年人的基本信息，收集、反映养老服务需求及意见建议。
村居委员会职责
-/
def check_cc23b9ca1c1b_21 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府和街道办事处调查、登记本辖区内老年人的基本信息，收集、反映养老服务需求及意见建议", false⟩
theorem rule_cc23b9ca1c1b_21 (xs : List Entry) :
    review check_cc23b9ca1c1b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc23b9ca1c1b_21 x :=
  witness _ _
example : tests check_cc23b9ca1c1b_21 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第三十四条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生和养老服务融合发展。
县级以上职责
-/
def check_cc23b9ca1c1b_34 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生和养老服务融合发展", false⟩
theorem rule_cc23b9ca1c1b_34 (xs : List Entry) :
    review check_cc23b9ca1c1b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc23b9ca1c1b_34 x :=
  witness _ _
example : tests check_cc23b9ca1c1b_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第三十九条（节选）　县级以上人民政府卫生健康、民政部门应当整合中医医疗、康复、养老和护理资源，提供具有中医药特色的健康养老服务。
县级以上职责
-/
def check_cc23b9ca1c1b_39 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政部门", "整合中医医疗、康复、养老和护理资源，提供具有中医药特色的健康养老服务", false⟩
theorem rule_cc23b9ca1c1b_39 (xs : List Entry) :
    review check_cc23b9ca1c1b_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc23b9ca1c1b_39 x :=
  witness _ _
example : tests check_cc23b9ca1c1b_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第二十条（节选）　任何单位和个人不得以区域化、标准化种植为借口，侵犯农民的土地承包经营权。
普遍禁止
-/
def check_34baffc9cf3a_20 : Rule := ⟨.publicActors, "任何单位和个人", "以区域化、标准化种植为借口，侵犯农民的土地承包经营权", true⟩
theorem rule_34baffc9cf3a_20 (xs : List Entry) :
    review check_34baffc9cf3a_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34baffc9cf3a_20 x :=
  witness _ _
example : tests check_34baffc9cf3a_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第五条（节选）　各级人民政府及县级以上人民政府有关部门应当采取措施，加强种子执法和监督，依法惩处侵害农民权益的种子违法行为。
县级以上职责
-/
def check_3f8c023d0159_5 : Rule := ⟨.countyUp, "各级人民政府及县级以上人民政府有关部门", "采取措施，加强种子执法和监督，依法惩处侵害农民权益的种子违法行为", false⟩
theorem rule_3f8c023d0159_5 (xs : List Entry) :
    review check_3f8c023d0159_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f8c023d0159_5 x :=
  witness _ _
example : tests check_3f8c023d0159_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十二条（节选）　任何单位或者个人不得接受无种子生产经营许可证的单位或者个人委托，为其生产或者代销种子。
普遍禁止
-/
def check_3f8c023d0159_22 : Rule := ⟨.publicActors, "任何单位或者个人", "接受无种子生产经营许可证的单位或者个人委托，为其生产或者代销种子", true⟩
theorem rule_3f8c023d0159_22 (xs : List Entry) :
    review check_3f8c023d0159_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f8c023d0159_22 x :=
  witness _ _
example : tests check_3f8c023d0159_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第四十四条（节选）　县级以上人民政府财政、审计、监察等部门应当按照各自职责，加强对农村扶贫规划和计划落实情况、农村扶贫开发资金管理使用情况、农村扶贫项目实施情况等的监督。
县级以上职责
-/
def check_d2f1038df957_44 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计、监察等部门", "按照各自职责，加强对农村扶贫规划和计划落实情况、农村扶贫开发资金管理使用情况、农村扶贫项目实施情况等的监督", false⟩
theorem rule_d2f1038df957_44 (xs : List Entry) :
    review check_d2f1038df957_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2f1038df957_44 x :=
  witness _ _
example : tests check_d2f1038df957_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当定期对当地农村能源工程的安全运行和使用情况进行监督检查。
县级以上职责
-/
def check_81a17cc5c82d_26 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "定期对当地农村能源工程的安全运行和使用情况进行监督检查", false⟩
theorem rule_81a17cc5c82d_26 (xs : List Entry) :
    review check_81a17cc5c82d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81a17cc5c82d_26 x :=
  witness _ _
example : tests check_81a17cc5c82d_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第七条（节选）　居民委员会、村民委员会应当协助相关部门和单位做好农村饮用水供水设施管护等工作，调处居民、村民供用水纠纷，落实相关措施，积极组织居民、村民和单位参与农村饮用水供水、节水等活动。
村居委员会职责
-/
def check_8a8a1fd97796_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助相关部门和单位做好农村饮用水供水设施管护等工作，调处居民、村民供用水纠纷，落实相关措施，积极组织居民、村民和单位参与农村饮用水供水、节水等活动", false⟩
theorem rule_8a8a1fd97796_7 (xs : List Entry) :
    review check_8a8a1fd97796_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a8a1fd97796_7 x :=
  witness _ _
example : tests check_8a8a1fd97796_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第八条（节选）　各级人民政府应当采取措施，加强在供水和用水中对节约用水的管理。
各级职责
-/
def check_8a8a1fd97796_8 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，加强在供水和用水中对节约用水的管理", false⟩
theorem rule_8a8a1fd97796_8 (xs : List Entry) :
    review check_8a8a1fd97796_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a8a1fd97796_8 x :=
  witness _ _
example : tests check_8a8a1fd97796_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第八条（节选）　县级以上人民政府农业农村、人社等有关部门和农民教育培训机构应当通过多种形式，加强农民教育培训相关法律、法规、政策的宣传。
县级以上职责
-/
def check_5eb2087f7e16_8 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、人社等有关部门和农民教育培训机构", "通过多种形式，加强农民教育培训相关法律、法规、政策的宣传", false⟩
theorem rule_5eb2087f7e16_8 (xs : List Entry) :
    review check_5eb2087f7e16_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5eb2087f7e16_8 x :=
  witness _ _
example : tests check_5eb2087f7e16_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十七条（节选）　任何单位和个人不得强迫农民参加教育培训和职业技能等级认定。
普遍禁止
-/
def check_5eb2087f7e16_27 : Rule := ⟨.publicActors, "任何单位和个人", "强迫农民参加教育培训和职业技能等级认定", true⟩
theorem rule_5eb2087f7e16_27 (xs : List Entry) :
    review check_5eb2087f7e16_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5eb2087f7e16_27 x :=
  witness _ _
example : tests check_5eb2087f7e16_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十八条（节选）　县级以上人民政府及其相关部门应当加强对餐厨废弃物的全程监管，防范通过餐厨废弃物传播动物疫病。
县级以上职责
-/
def check_d2738782f38e_18 : Rule := ⟨.countyUp, "县级以上人民政府及其相关部门", "加强对餐厨废弃物的全程监管，防范通过餐厨废弃物传播动物疫病", false⟩
theorem rule_d2738782f38e_18 (xs : List Entry) :
    review check_d2738782f38e_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2738782f38e_18 x :=
  witness _ _
example : tests check_d2738782f38e_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十七条（节选）　县级以上人民政府农业农村或者畜牧兽医主管部门应当制定计划，定期对官方兽医、执业兽医和乡村兽医进行培训。
县级以上职责
-/
def check_d2738782f38e_47 : Rule := ⟨.countyUp, "县级以上人民政府农业农村或者畜牧兽医主管部门", "制定计划，定期对官方兽医、执业兽医和乡村兽医进行培训", false⟩
theorem rule_d2738782f38e_47 (xs : List Entry) :
    review check_d2738782f38e_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2738782f38e_47 x :=
  witness _ _
example : tests check_d2738782f38e_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处应当将预防家庭暴力纳入基层社会治理网格化服务管理，建立家庭暴力专项档案和研判预警机制，及时排查家庭暴力隐患。
乡镇和街道职责
-/
def check_861fa29a8974_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将预防家庭暴力纳入基层社会治理网格化服务管理，建立家庭暴力专项档案和研判预警机制，及时排查家庭暴力隐患", false⟩
theorem rule_861fa29a8974_12 (xs : List Entry) :
    review check_861fa29a8974_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_861fa29a8974_12 x :=
  witness _ _
example : tests check_861fa29a8974_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第九条（节选）　村民委员会、居民委员会应当通过制定村规民约、居民公约等方式，倡导婚丧嫁娶从简用餐，反对餐饮浪费。
村居委员会职责
-/
def check_6576b4bf35c6_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "通过制定村规民约、居民公约等方式，倡导婚丧嫁娶从简用餐，反对餐饮浪费", false⟩
theorem rule_6576b4bf35c6_9 (xs : List Entry) :
    review check_6576b4bf35c6_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6576b4bf35c6_9 x :=
  witness _ _
example : tests check_6576b4bf35c6_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第四条（节选）　县级以上人民政府应当建立健全房地产规范管理长效机制，按照国家和本省有关规定，保障买受人的合法权益。
县级以上职责
-/
def check_bd49e22160c2_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全房地产规范管理长效机制，按照国家和本省有关规定，保障买受人的合法权益", false⟩
theorem rule_bd49e22160c2_4 (xs : List Entry) :
    review check_bd49e22160c2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd49e22160c2_4 x :=
  witness _ _
example : tests check_bd49e22160c2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第二十六条（节选）　县级以上人民政府自然资源、住房和城乡建设、房地产等主管部门应当对房地产开发项目各环节进行全过程监管，建立信息共享机制，优化工作流程，推行项目竣工联合验收。
县级以上职责
-/
def check_bd49e22160c2_26 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、住房和城乡建设、房地产等主管部门", "对房地产开发项目各环节进行全过程监管，建立信息共享机制，优化工作流程，推行项目竣工联合验收", false⟩
theorem rule_bd49e22160c2_26 (xs : List Entry) :
    review check_bd49e22160c2_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd49e22160c2_26 x :=
  witness _ _
example : tests check_bd49e22160c2_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第八条（节选）　县级以上人民政府教育行政部门应当加强对课程设置、教学过程的男女平等评估。
县级以上职责
-/
def check_572ccde5d809_8 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "加强对课程设置、教学过程的男女平等评估", false⟩
theorem rule_572ccde5d809_8 (xs : List Entry) :
    review check_572ccde5d809_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_572ccde5d809_8 x :=
  witness _ _
example : tests check_572ccde5d809_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第十三条（节选）　村民委员会、居民委员会应当为妇女参与村民自治、居民自治提供便利、创造条件。
村居委员会职责
-/
def check_572ccde5d809_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "为妇女参与村民自治、居民自治提供便利、创造条件", false⟩
theorem rule_572ccde5d809_13 (xs : List Entry) :
    review check_572ccde5d809_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_572ccde5d809_13 x :=
  witness _ _
example : tests check_572ccde5d809_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十二条（节选）　任何组织和个人不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
普遍禁止
-/
def check_572ccde5d809_32 : Rule := ⟨.publicActors, "任何组织和个人", "以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益", true⟩
theorem rule_572ccde5d809_32 (xs : List Entry) :
    review check_572ccde5d809_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_572ccde5d809_32 x :=
  witness _ _
example : tests check_572ccde5d809_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五条（节选）　县级以上人民政府应当加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级财政预算。
县级以上职责
-/
def check_2c9bd9d35166_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级财政预算", false⟩
theorem rule_2c9bd9d35166_5 (xs : List Entry) :
    review check_2c9bd9d35166_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c9bd9d35166_5 x :=
  witness _ _
example : tests check_2c9bd9d35166_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十五条（节选）　任何组织或者个人不得擅自开展藏传佛教活佛传承继位的有关活动。
普遍禁止
-/
def check_4bc68c1b298e_45 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自开展藏传佛教活佛传承继位的有关活动", true⟩
theorem rule_4bc68c1b298e_45 (xs : List Entry) :
    review check_4bc68c1b298e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bc68c1b298e_45 x :=
  witness _ _
example : tests check_4bc68c1b298e_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十九条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_4bc68c1b298e_69 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_4bc68c1b298e_69 (xs : List Entry) :
    review check_4bc68c1b298e_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bc68c1b298e_69 x :=
  witness _ _
example : tests check_4bc68c1b298e_69 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十二条（节选）　各级人民政府应当采取切实措施，保障教师合法权益，逐步提高教师社会地位和物质待遇，鼓励教师长期从事教育事业。
各级职责
-/
def check_8ea3a0226edc_22 : Rule := ⟨.localLevels, "各级人民政府", "采取切实措施，保障教师合法权益，逐步提高教师社会地位和物质待遇，鼓励教师长期从事教育事业", false⟩
theorem rule_8ea3a0226edc_22 (xs : List Entry) :
    review check_8ea3a0226edc_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ea3a0226edc_22 x :=
  witness _ _
example : tests check_8ea3a0226edc_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十条（节选）　任何单位或个人不得侵占、克扣、挪作他用。
普遍禁止
-/
def check_8ea3a0226edc_30 : Rule := ⟨.publicActors, "任何单位或个人", "侵占、克扣、挪作他用", true⟩
theorem rule_8ea3a0226edc_30 (xs : List Entry) :
    review check_8ea3a0226edc_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ea3a0226edc_30 x :=
  witness _ _
example : tests check_8ea3a0226edc_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第四条（节选）　各级人民政府应当创造条件，扶持和促进民族地区体育事业的发展，重视培养少数民族体育人才。
各级职责
-/
def check_a6347e270ec6_4 : Rule := ⟨.localLevels, "各级人民政府", "创造条件，扶持和促进民族地区体育事业的发展，重视培养少数民族体育人才", false⟩
theorem rule_a6347e270ec6_4 (xs : List Entry) :
    review check_a6347e270ec6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6347e270ec6_4 x :=
  witness _ _
example : tests check_a6347e270ec6_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二十六条（节选）　县级以上人民政府及其发展和改革、人力资源和社会保障、教育等部门应当引导、支持退役运动员进入高等院校、中等职业学校学习和培训，提高综合素质和就业能力，为其就业、创业提供指导和服务，帮助退役运动员实现职业转换。
县级以上职责
-/
def check_a6347e270ec6_26 : Rule := ⟨.countyUp, "县级以上人民政府及其发展和改革、人力资源和社会保障、教育等部门", "引导、支持退役运动员进入高等院校、中等职业学校学习和培训，提高综合素质和就业能力，为其就业、创业提供指导和服务，帮助退役运动员实现职业转换", false⟩
theorem rule_a6347e270ec6_26 (xs : List Entry) :
    review check_a6347e270ec6_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6347e270ec6_26 x :=
  witness _ _
example : tests check_a6347e270ec6_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第四十条（节选）　县级以上人民政府市场监督管理、体育行政等部门应当按照各自职责对体育市场进行监督管理，完善体育企业信息公示制度，强化体育企业信息归集机制，健全信用约束和失信联合惩戒机制。
县级以上职责
-/
def check_a6347e270ec6_40 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、体育行政等部门", "按照各自职责对体育市场进行监督管理，完善体育企业信息公示制度，强化体育企业信息归集机制，健全信用约束和失信联合惩戒机制", false⟩
theorem rule_a6347e270ec6_40 (xs : List Entry) :
    review check_a6347e270ec6_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6347e270ec6_40 x :=
  witness _ _
example : tests check_a6347e270ec6_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第七条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当尊重代表的民主权利，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_261e897a005c_7 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "尊重代表的民主权利，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_261e897a005c_7 (xs : List Entry) :
    review check_261e897a005c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_261e897a005c_7 x :=
  witness _ _
example : tests check_261e897a005c_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三十五条（节选）　县级以上人民政府发展改革、财政、自然资源、审计、国有资产管理、统计等有关部门应当定期向本级人民代表大会有关专门委员会或者常务委员会有关工作机构报送经济运行、财政收支、预算执行、审计、统计等相关资料。
县级以上职责
-/
def check_e774851a4655_35 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、自然资源、审计、国有资产管理、统计等有关部门", "定期向本级人民代表大会有关专门委员会或者常务委员会有关工作机构报送经济运行、财政收支、预算执行、审计、统计等相关资料", false⟩
theorem rule_e774851a4655_35 (xs : List Entry) :
    review check_e774851a4655_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e774851a4655_35 x :=
  witness _ _
example : tests check_e774851a4655_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十五条（节选）　县级以上人民政府自然资源主管部门应当在国土空间规划中统筹安排宅基地用地规模和布局，满足合理的宅基地需求，依法办理农用地转用审批和规划许可等相关手续。
县级以上职责
-/
def check_b31370d62281_35 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "在国土空间规划中统筹安排宅基地用地规模和布局，满足合理的宅基地需求，依法办理农用地转用审批和规划许可等相关手续", false⟩
theorem rule_b31370d62281_35 (xs : List Entry) :
    review check_b31370d62281_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b31370d62281_35 x :=
  witness _ _
example : tests check_b31370d62281_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第五条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_78619d819541_5 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_78619d819541_5 (xs : List Entry) :
    review check_78619d819541_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78619d819541_5 x :=
  witness _ _
example : tests check_78619d819541_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十四条（节选）　任何组织或个人不得以任何借口侵占、冒领、克扣、摊派、强行借贷或者非法冻结、没收。
普遍禁止
-/
def check_0bada2df6129_14 : Rule := ⟨.publicActors, "任何组织或个人", "以任何借口侵占、冒领、克扣、摊派、强行借贷或者非法冻结、没收", true⟩
theorem rule_0bada2df6129_14 (xs : List Entry) :
    review check_0bada2df6129_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bada2df6129_14 x :=
  witness _ _
example : tests check_0bada2df6129_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十四条（节选）　各级人民政府应当组织、发动机关、企业事业单位、社会团体和城乡居民开展全民义务植树活动。
各级职责
-/
def check_f705b04fed9c_34 : Rule := ⟨.localLevels, "各级人民政府", "组织、发动机关、企业事业单位、社会团体和城乡居民开展全民义务植树活动", false⟩
theorem rule_f705b04fed9c_34 (xs : List Entry) :
    review check_f705b04fed9c_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f705b04fed9c_34 x :=
  witness _ _
example : tests check_f705b04fed9c_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十九条（节选）　县级以上人民政府林业主管部门应当有计划地组织公益林经营者对公益林中生态功能低下的疏林、残次林等低质低效林，采取林分改造、森林抚育等措施，提高公益林的质量和生态保护功能。
县级以上职责
-/
def check_f705b04fed9c_39 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "有计划地组织公益林经营者对公益林中生态功能低下的疏林、残次林等低质低效林，采取林分改造、森林抚育等措施，提高公益林的质量和生态保护功能", false⟩
theorem rule_f705b04fed9c_39 (xs : List Entry) :
    review check_f705b04fed9c_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f705b04fed9c_39 x :=
  witness _ _
example : tests check_f705b04fed9c_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十二条（节选）　县级以上人民政府应当按照国家标准支持、引导其他林业经营者编制森林经营方案。
县级以上职责
-/
def check_f705b04fed9c_42 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家标准支持、引导其他林业经营者编制森林经营方案", false⟩
theorem rule_f705b04fed9c_42 (xs : List Entry) :
    review check_f705b04fed9c_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f705b04fed9c_42 x :=
  witness _ _
example : tests check_f705b04fed9c_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十六条（节选）　县级以上人民政府林业主管部门应当采取措施，方便申请人办理采伐许可证。
县级以上职责
-/
def check_f705b04fed9c_46 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "采取措施，方便申请人办理采伐许可证", false⟩
theorem rule_f705b04fed9c_46 (xs : List Entry) :
    review check_f705b04fed9c_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f705b04fed9c_46 x :=
  witness _ _
example : tests check_f705b04fed9c_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第七条（节选）　县级以上人民政府应当根据民族工作需要健全民族工作机构，充分发挥其职能作用。
县级以上职责
-/
def check_7db03e26753f_7 : Rule := ⟨.countyUp, "县级以上人民政府", "根据民族工作需要健全民族工作机构，充分发挥其职能作用", false⟩
theorem rule_7db03e26753f_7 (xs : List Entry) :
    review check_7db03e26753f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7db03e26753f_7 x :=
  witness _ _
example : tests check_7db03e26753f_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第十二条（节选）　各级人民政府应当支持引导民营经济组织完善治理结构和管理制度，建立健全内部审计、财务管理、责任追究、激励约束等管理制度。
各级职责
-/
def check_81029a0064d7_12 : Rule := ⟨.localLevels, "各级人民政府", "支持引导民营经济组织完善治理结构和管理制度，建立健全内部审计、财务管理、责任追究、激励约束等管理制度", false⟩
theorem rule_81029a0064d7_12 (xs : List Entry) :
    review check_81029a0064d7_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81029a0064d7_12 x :=
  witness _ _
example : tests check_81029a0064d7_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第十九条（节选）　各级人民政府及其有关部门应当建立健全行政执法违法行为投诉举报处理机制，及时受理并依法处理投诉举报，保护民营经济组织及其经营者合法权益。
各级职责
-/
def check_81029a0064d7_19 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "建立健全行政执法违法行为投诉举报处理机制，及时受理并依法处理投诉举报，保护民营经济组织及其经营者合法权益", false⟩
theorem rule_81029a0064d7_19 (xs : List Entry) :
    review check_81029a0064d7_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81029a0064d7_19 x :=
  witness _ _
example : tests check_81029a0064d7_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十二条（节选）　县级以上人民政府水行政主管部门应当会同同级有关部门组织开展水资源综合科学考察和调查评价。
县级以上职责
-/
def check_0c3c655e3f95_12 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "会同同级有关部门组织开展水资源综合科学考察和调查评价", false⟩
theorem rule_0c3c655e3f95_12 (xs : List Entry) :
    review check_0c3c655e3f95_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3c655e3f95_12 x :=
  witness _ _
example : tests check_0c3c655e3f95_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十条（节选）　任何单位和个人不得侵占、毁坏堤防、护岸、防汛、水文监测、水文地质监测等工程设施。
普遍禁止
-/
def check_0c3c655e3f95_30 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁坏堤防、护岸、防汛、水文监测、水文地质监测等工程设施", true⟩
theorem rule_0c3c655e3f95_30 (xs : List Entry) :
    review check_0c3c655e3f95_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3c655e3f95_30 x :=
  witness _ _
example : tests check_0c3c655e3f95_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门应当根据批准的水量分配方案和年度预测来水量，制定年度水量分配方案。
县级以上职责
-/
def check_0c3c655e3f95_33 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "根据批准的水量分配方案和年度预测来水量，制定年度水量分配方案", false⟩
theorem rule_0c3c655e3f95_33 (xs : List Entry) :
    review check_0c3c655e3f95_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3c655e3f95_33 x :=
  witness _ _
example : tests check_0c3c655e3f95_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十六条（节选）　县级以上人民政府水行政主管部门应当依照用水定额，审批许可水量。
县级以上职责
-/
def check_0c3c655e3f95_36 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "依照用水定额，审批许可水量", false⟩
theorem rule_0c3c655e3f95_36 (xs : List Entry) :
    review check_0c3c655e3f95_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3c655e3f95_36 x :=
  witness _ _
example : tests check_0c3c655e3f95_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十八条（节选）　各级人民政府应当建立健全政府引导、市场调节、公众参与的节约用水机制。
各级职责
-/
def check_0c3c655e3f95_38 : Rule := ⟨.localLevels, "各级人民政府", "建立健全政府引导、市场调节、公众参与的节约用水机制", false⟩
theorem rule_0c3c655e3f95_38 (xs : List Entry) :
    review check_0c3c655e3f95_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3c655e3f95_38 x :=
  witness _ _
example : tests check_0c3c655e3f95_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第六条（节选）　县级以上人民政府及其林业草原、教育、科技等部门应当加强湿地保护专业技术人才培养，支持开展湿地保护、监测、修复相关科学技术研究以及科研成果转化应用，推广应用智能化监测等技术，提高湿地保护科学技术水平。
县级以上职责
-/
def check_33c0bf768101_6 : Rule := ⟨.countyUp, "县级以上人民政府及其林业草原、教育、科技等部门", "加强湿地保护专业技术人才培养，支持开展湿地保护、监测、修复相关科学技术研究以及科研成果转化应用，推广应用智能化监测等技术，提高湿地保护科学技术水平", false⟩
theorem rule_33c0bf768101_6 (xs : List Entry) :
    review check_33c0bf768101_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33c0bf768101_6 x :=
  witness _ _
example : tests check_33c0bf768101_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十一条（节选）　任何单位和个人不得损毁、涂改、擅自移动湿地保护标志。
普遍禁止
-/
def check_33c0bf768101_11 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改、擅自移动湿地保护标志", true⟩
theorem rule_33c0bf768101_11 (xs : List Entry) :
    review check_33c0bf768101_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33c0bf768101_11 x :=
  witness _ _
example : tests check_33c0bf768101_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当做好所辖区域突发事件的有关应对工作。
乡镇和街道职责
-/
def check_3d2631f4608e_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好所辖区域突发事件的有关应对工作", false⟩
theorem rule_3d2631f4608e_6 (xs : List Entry) :
    review check_3d2631f4608e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d2631f4608e_6 x :=
  witness _ _
example : tests check_3d2631f4608e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第二十四条（节选）　县级以上人民政府应当建立本行政区域应急平台和统一的数据库，并纳入全省应急平台体系。
县级以上职责
-/
def check_3d2631f4608e_24 : Rule := ⟨.countyUp, "县级以上人民政府", "建立本行政区域应急平台和统一的数据库，并纳入全省应急平台体系", false⟩
theorem rule_3d2631f4608e_24 (xs : List Entry) :
    review check_3d2631f4608e_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d2631f4608e_24 x :=
  witness _ _
example : tests check_3d2631f4608e_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十二条（节选）　县级以上人民政府林业和草原主管部门或者其他有关主管部门应当为公益性治沙活动提供治理地点和无偿技术指导。
县级以上职责
-/
def check_1355fee6d584_12 : Rule := ⟨.countyUp, "县级以上人民政府林业和草原主管部门或者其他有关主管部门", "为公益性治沙活动提供治理地点和无偿技术指导", false⟩
theorem rule_1355fee6d584_12 (xs : List Entry) :
    review check_1355fee6d584_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1355fee6d584_12 x :=
  witness _ _
example : tests check_1355fee6d584_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第三十条（节选）　县级以上人民政府林业和草原主管部门、农业农村主管部门应当做好沙化土地所在地区苗木品种选育和林业有害生物的防治工作，加强对林业有害生物的监测预警。
县级以上职责
-/
def check_1355fee6d584_30 : Rule := ⟨.countyUp, "县级以上人民政府林业和草原主管部门、农业农村主管部门", "做好沙化土地所在地区苗木品种选育和林业有害生物的防治工作，加强对林业有害生物的监测预警", false⟩
theorem rule_1355fee6d584_30 (xs : List Entry) :
    review check_1355fee6d584_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1355fee6d584_30 x :=
  witness _ _
example : tests check_1355fee6d584_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门应当按照管理权限编制河道清淤疏浚方案，并组织实施，保持行洪畅通。
县级以上职责
-/
def check_1f2c3ed51a00_30 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照管理权限编制河道清淤疏浚方案，并组织实施，保持行洪畅通", false⟩
theorem rule_1f2c3ed51a00_30 (xs : List Entry) :
    review check_1f2c3ed51a00_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f2c3ed51a00_30 x :=
  witness _ _
example : tests check_1f2c3ed51a00_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十三条（节选）　各级人民政府应当根据防汛抢险任务的需要，储备必要的防汛抢险物资和资金。
各级职责
-/
def check_1f2c3ed51a00_33 : Rule := ⟨.localLevels, "各级人民政府", "根据防汛抢险任务的需要，储备必要的防汛抢险物资和资金", false⟩
theorem rule_1f2c3ed51a00_33 (xs : List Entry) :
    review check_1f2c3ed51a00_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f2c3ed51a00_33 x :=
  witness _ _
example : tests check_1f2c3ed51a00_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十八条（节选）　县级以上人民政府审计机关和财政部门应当加强对防洪资金使用情况的监督。
县级以上职责
-/
def check_1f2c3ed51a00_38 : Rule := ⟨.countyUp, "县级以上人民政府审计机关和财政部门", "加强对防洪资金使用情况的监督", false⟩
theorem rule_1f2c3ed51a00_38 (xs : List Entry) :
    review check_1f2c3ed51a00_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f2c3ed51a00_38 x :=
  witness _ _
example : tests check_1f2c3ed51a00_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三条（节选）　县级以上人民政府应当将扩大就业放在经济社会发展的突出位置，实施就业优先政策，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，多渠道扩大就业。
县级以上职责
-/
def check_dfe0c77d9a1e_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将扩大就业放在经济社会发展的突出位置，实施就业优先政策，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，多渠道扩大就业", false⟩
theorem rule_dfe0c77d9a1e_3 (xs : List Entry) :
    review check_dfe0c77d9a1e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfe0c77d9a1e_3 x :=
  witness _ _
example : tests check_dfe0c77d9a1e_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十四条（节选）　县级以上人民政府人力资源和社会保障部门应当加强对见习工作的管理，定期进行评估。
县级以上职责
-/
def check_dfe0c77d9a1e_14 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门", "加强对见习工作的管理，定期进行评估", false⟩
theorem rule_dfe0c77d9a1e_14 (xs : List Entry) :
    review check_dfe0c77d9a1e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfe0c77d9a1e_14 x :=
  witness _ _
example : tests check_dfe0c77d9a1e_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十九条（节选）　县级以上人民政府应当将公共就业服务经费纳入同级财政预算，保障公共就业服务机构向劳动者提供免费的就业服务。
县级以上职责
-/
def check_dfe0c77d9a1e_19 : Rule := ⟨.countyUp, "县级以上人民政府", "将公共就业服务经费纳入同级财政预算，保障公共就业服务机构向劳动者提供免费的就业服务", false⟩
theorem rule_dfe0c77d9a1e_19 (xs : List Entry) :
    review check_dfe0c77d9a1e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfe0c77d9a1e_19 x :=
  witness _ _
example : tests check_dfe0c77d9a1e_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十条（节选）　县级以上人民政府人力资源和社会保障部门应当加强对企业裁员行为的监管。
县级以上职责
-/
def check_dfe0c77d9a1e_30 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门", "加强对企业裁员行为的监管", false⟩
theorem rule_dfe0c77d9a1e_30 (xs : List Entry) :
    review check_dfe0c77d9a1e_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfe0c77d9a1e_30 x :=
  witness _ _
example : tests check_dfe0c77d9a1e_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第六条（节选）　任何组织或者个人不得指定、委派或者撤换居民委员会成员。
普遍禁止
-/
def check_844369fb9bf6_6 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换居民委员会成员", true⟩
theorem rule_844369fb9bf6_6 (xs : List Entry) :
    review check_844369fb9bf6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_844369fb9bf6_6 x :=
  witness _ _
example : tests check_844369fb9bf6_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十七条（节选）　各级人民政府及有关部门、监察机关、人民法院、人民检察院应当依法组织开展有组织犯罪预防和治理工作，建立健全常态化扫黑除恶工作机制，完善司法机关与监察机关涉黑涉恶案件和线索双向移送制度，依法惩处涉黑涉恶违法犯罪行为。
各级职责
-/
def check_977271dc10d2_27 : Rule := ⟨.localLevels, "各级人民政府及有关部门、监察机关、人民法院、人民检察院", "依法组织开展有组织犯罪预防和治理工作，建立健全常态化扫黑除恶工作机制，完善司法机关与监察机关涉黑涉恶案件和线索双向移送制度，依法惩处涉黑涉恶违法犯罪行为", false⟩
theorem rule_977271dc10d2_27 (xs : List Entry) :
    review check_977271dc10d2_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_977271dc10d2_27 x :=
  witness _ _
example : tests check_977271dc10d2_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第三十三条（节选）　各级人民政府及有关部门应当加强专门学校建设和专门教育，做好有严重不良行为的青少年、未成年社区服刑人员的矫治教育和违法犯罪预防工作。
各级职责
-/
def check_977271dc10d2_33 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加强专门学校建设和专门教育，做好有严重不良行为的青少年、未成年社区服刑人员的矫治教育和违法犯罪预防工作", false⟩
theorem rule_977271dc10d2_33 (xs : List Entry) :
    review check_977271dc10d2_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_977271dc10d2_33 x :=
  witness _ _
example : tests check_977271dc10d2_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四十三条（节选）　乡镇人民政府、街道办事处应当做好本辖区内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域的排查工作，发现异常情况采取必要处置措施，并依法履行报告职责。
乡镇和街道职责
-/
def check_977271dc10d2_43 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域的排查工作，发现异常情况采取必要处置措施，并依法履行报告职责", false⟩
theorem rule_977271dc10d2_43 (xs : List Entry) :
    review check_977271dc10d2_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_977271dc10d2_43 x :=
  witness _ _
example : tests check_977271dc10d2_43 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十五条（节选）　县级以上人民政府应当将废旧农膜回收机械纳入农机具购置补贴范围。
县级以上职责
-/
def check_ca489e241d4b_15 : Rule := ⟨.countyUp, "县级以上人民政府", "将废旧农膜回收机械纳入农机具购置补贴范围", false⟩
theorem rule_ca489e241d4b_15 (xs : List Entry) :
    review check_ca489e241d4b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca489e241d4b_15 x :=
  witness _ _
example : tests check_ca489e241d4b_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十六条（节选）　任何单位和个人不得明示或者暗示检测、监测机构出具虚假检测、监测报告或者伪造、篡改检测、监测报告。
普遍禁止
-/
def check_40eb5e28222a_36 : Rule := ⟨.publicActors, "任何单位和个人", "明示或者暗示检测、监测机构出具虚假检测、监测报告或者伪造、篡改检测、监测报告", true⟩
theorem rule_40eb5e28222a_36 (xs : List Entry) :
    review check_40eb5e28222a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40eb5e28222a_36 x :=
  witness _ _
example : tests check_40eb5e28222a_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十五条（节选）　县级以上人民政府住房和城乡建设、交通运输、水利等主管部门应当建立建设工程监督管理信息系统和诚信档案，记载建设活动各参与单位和注册执业人员的信用信息。
县级以上职责
-/
def check_40eb5e28222a_45 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、交通运输、水利等主管部门", "建立建设工程监督管理信息系统和诚信档案，记载建设活动各参与单位和注册执业人员的信用信息", false⟩
theorem rule_40eb5e28222a_45 (xs : List Entry) :
    review check_40eb5e28222a_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40eb5e28222a_45 x :=
  witness _ _
example : tests check_40eb5e28222a_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三条（节选）　任何单位和个人不得干预依法进行的建设工程造价活动。
普遍禁止
-/
def check_e2086a87a87f_3 : Rule := ⟨.publicActors, "任何单位和个人", "干预依法进行的建设工程造价活动", true⟩
theorem rule_e2086a87a87f_3 (xs : List Entry) :
    review check_e2086a87a87f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2086a87a87f_3 x :=
  witness _ _
example : tests check_e2086a87a87f_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三十二条（节选）　县级以上人民政府住房和城乡建设主管部门应当定期开展计价软件评估检查，加强计价依据和相关标准执行监管，鼓励计价软件编制企业加大技术投入和创新。
县级以上职责
-/
def check_e2086a87a87f_32 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门", "定期开展计价软件评估检查，加强计价依据和相关标准执行监管，鼓励计价软件编制企业加大技术投入和创新", false⟩
theorem rule_e2086a87a87f_32 (xs : List Entry) :
    review check_e2086a87a87f_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2086a87a87f_32 x :=
  witness _ _
example : tests check_e2086a87a87f_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十七条（节选）　县级以上人民政府征兵办公室应当按照国家有关规定，组织公安、教育、人社等部门对预定征集对象进行政治考核，并在政治考核前对考核工作人员进行考核内容、方式、程序等业务培训。
县级以上职责
-/
def check_f9888a05829f_17 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "按照国家有关规定，组织公安、教育、人社等部门对预定征集对象进行政治考核，并在政治考核前对考核工作人员进行考核内容、方式、程序等业务培训", false⟩
theorem rule_f9888a05829f_17 (xs : List Entry) :
    review check_f9888a05829f_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9888a05829f_17 x :=
  witness _ _
example : tests check_f9888a05829f_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三十四条（节选）　县级以上人民政府文物行政部门或者有关部门应当向社会公开投诉举报电话、地址、电子邮箱等，及时受理并处理涉及文物保护的投诉、举报。
县级以上职责
-/
def check_a7cee6142817_34 : Rule := ⟨.countyUp, "县级以上人民政府文物行政部门或者有关部门", "向社会公开投诉举报电话、地址、电子邮箱等，及时受理并处理涉及文物保护的投诉、举报", false⟩
theorem rule_a7cee6142817_34 (xs : List Entry) :
    review check_a7cee6142817_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7cee6142817_34 x :=
  witness _ _
example : tests check_a7cee6142817_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十七条（节选）　县级以上人民政府旅游主管部门应当加强对旅游景区（点）讲解人员的指导、管理和监督。
县级以上职责
-/
def check_00a1e21648f1_37 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "加强对旅游景区（点）讲解人员的指导、管理和监督", false⟩
theorem rule_00a1e21648f1_37 (xs : List Entry) :
    review check_00a1e21648f1_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00a1e21648f1_37 x :=
  witness _ _
example : tests check_00a1e21648f1_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五十四条（节选）　县级以上人民政府应当组织旅游主管部门、有关主管部门和市场监管、交通运输等执法部门对相关旅游经营行为实施监督检查。
县级以上职责
-/
def check_00a1e21648f1_54 : Rule := ⟨.countyUp, "县级以上人民政府", "组织旅游主管部门、有关主管部门和市场监管、交通运输等执法部门对相关旅游经营行为实施监督检查", false⟩
theorem rule_00a1e21648f1_54 (xs : List Entry) :
    review check_00a1e21648f1_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00a1e21648f1_54 x :=
  witness _ _
example : tests check_00a1e21648f1_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第六条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_6171613955d9_6 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_6171613955d9_6 (xs : List Entry) :
    review check_6171613955d9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6171613955d9_6 x :=
  witness _ _
example : tests check_6171613955d9_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十二条（节选）　任何单位和个人不得非法干预林木种苗生产经营者的生产经营自主权。
普遍禁止
-/
def check_72699bfb0296_22 : Rule := ⟨.publicActors, "任何单位和个人", "非法干预林木种苗生产经营者的生产经营自主权", true⟩
theorem rule_72699bfb0296_22 (xs : List Entry) :
    review check_72699bfb0296_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72699bfb0296_22 x :=
  witness _ _
example : tests check_72699bfb0296_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第四十一条（节选）　县级以上人民政府标准化行政主管部门、有关行政主管部门应当向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉。
县级以上职责
-/
def check_b3cc62ac21d0_41 : Rule := ⟨.countyUp, "县级以上人民政府标准化行政主管部门、有关行政主管部门", "向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉", false⟩
theorem rule_b3cc62ac21d0_41 (xs : List Entry) :
    review check_b3cc62ac21d0_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3cc62ac21d0_41 x :=
  witness _ _
example : tests check_b3cc62ac21d0_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第八条（节选）　各级人民政府以及档案、教育、文旅等部门应当采取措施，加强档案宣传教育，普及档案知识，传播档案文化，增强全社会档案意识。
各级职责
-/
def check_bc9a48e43f00_8 : Rule := ⟨.localLevels, "各级人民政府以及档案、教育、文旅等部门", "采取措施，加强档案宣传教育，普及档案知识，传播档案文化，增强全社会档案意识", false⟩
theorem rule_bc9a48e43f00_8 (xs : List Entry) :
    review check_bc9a48e43f00_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc9a48e43f00_8 x :=
  witness _ _
example : tests check_bc9a48e43f00_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当指定人员负责管理本机关档案，并对所属单位和辖区内基层群众性自治组织的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_bc9a48e43f00_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员负责管理本机关档案，并对所属单位和辖区内基层群众性自治组织的档案工作实行监督和指导", false⟩
theorem rule_bc9a48e43f00_12 (xs : List Entry) :
    review check_bc9a48e43f00_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc9a48e43f00_12 x :=
  witness _ _
example : tests check_bc9a48e43f00_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十四条（节选）　县级以上人民政府应当将预备役部队、民兵组织的应急队伍和国防动员专业队伍纳入本级应急力量体系统一建设，并参照现役部队建设标准和要求，加强市（州）和县（市、区）直属民兵应急队伍建设，提高常态化、专业化、规范化水平。
县级以上职责
-/
def check_42a50e4b00ba_24 : Rule := ⟨.countyUp, "县级以上人民政府", "将预备役部队、民兵组织的应急队伍和国防动员专业队伍纳入本级应急力量体系统一建设，并参照现役部队建设标准和要求，加强市（州）和县（市、区）直属民兵应急队伍建设，提高常态化、专业化、规范化水平", false⟩
theorem rule_42a50e4b00ba_24 (xs : List Entry) :
    review check_42a50e4b00ba_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42a50e4b00ba_24 x :=
  witness _ _
example : tests check_42a50e4b00ba_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第八条（节选）　县级以上人民政府及其有关部门、县级以上气象主管机构应当组织开展气候资源保护和开发利用法律法规及相关知识的宣传，增强社会公众对气候资源保护和开发利用的意识。
县级以上职责
-/
def check_b51748c5ba90_8 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、县级以上气象主管机构", "组织开展气候资源保护和开发利用法律法规及相关知识的宣传，增强社会公众对气候资源保护和开发利用的意识", false⟩
theorem rule_b51748c5ba90_8 (xs : List Entry) :
    review check_b51748c5ba90_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b51748c5ba90_8 x :=
  witness _ _
example : tests check_b51748c5ba90_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第九条（节选）　县级以上人民政府及其有关部门、县级以上气象主管机构应当加强气候资源保护与开发利用的监督管理，畅通投诉举报渠道，依法查处破坏气候资源的违法行为。
县级以上职责
-/
def check_b51748c5ba90_9 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、县级以上气象主管机构", "加强气候资源保护与开发利用的监督管理，畅通投诉举报渠道，依法查处破坏气候资源的违法行为", false⟩
theorem rule_b51748c5ba90_9 (xs : List Entry) :
    review check_b51748c5ba90_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b51748c5ba90_9 x :=
  witness _ _
example : tests check_b51748c5ba90_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第十三条（节选）　任何组织和个人不得向未经批准的境外组织和个人提供气候资源探测场所和气候资源资料。
普遍禁止
-/
def check_b51748c5ba90_13 : Rule := ⟨.publicActors, "任何组织和个人", "向未经批准的境外组织和个人提供气候资源探测场所和气候资源资料", true⟩
theorem rule_b51748c5ba90_13 (xs : List Entry) :
    review check_b51748c5ba90_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b51748c5ba90_13 x :=
  witness _ _
example : tests check_b51748c5ba90_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第三十条（节选）　县级以上人民政府及其发展改革、能源等有关部门应当结合气候资源区划，科学规划和合理布局大中型太阳能、风能项目，推动多元化开发，促进太阳能、风能规范有序利用。
县级以上职责
-/
def check_b51748c5ba90_30 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、能源等有关部门", "结合气候资源区划，科学规划和合理布局大中型太阳能、风能项目，推动多元化开发，促进太阳能、风能规范有序利用", false⟩
theorem rule_b51748c5ba90_30 (xs : List Entry) :
    review check_b51748c5ba90_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b51748c5ba90_30 x :=
  witness _ _
example : tests check_b51748c5ba90_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十二条（节选）　任何组织或者个人不得干扰和挤占。
普遍禁止
-/
def check_5b1655f14cd9_12 : Rule := ⟨.publicActors, "任何组织或者个人", "干扰和挤占", true⟩
theorem rule_5b1655f14cd9_12 (xs : List Entry) :
    review check_5b1655f14cd9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b1655f14cd9_12 x :=
  witness _ _
example : tests check_5b1655f14cd9_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十八条（节选）　县级以上人民政府、有关部门应当根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案。
县级以上职责
-/
def check_fbe069d32dbf_28 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案", false⟩
theorem rule_fbe069d32dbf_28 (xs : List Entry) :
    review check_fbe069d32dbf_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbe069d32dbf_28 x :=
  witness _ _
example : tests check_fbe069d32dbf_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第八条（节选）　县级以上人民政府交通运输主管部门应当及时发布航道变迁、航标位移、航道尺度和水情以及航道施工作业等航道通告。
县级以上职责
-/
def check_644bd831af48_8 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "及时发布航道变迁、航标位移、航道尺度和水情以及航道施工作业等航道通告", false⟩
theorem rule_644bd831af48_8 (xs : List Entry) :
    review check_644bd831af48_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_644bd831af48_8 x :=
  witness _ _
example : tests check_644bd831af48_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的河道管理保护工作，加强河道管理的宣传教育，普及河道保护的相关知识。
乡镇和街道职责
-/
def check_e2029201b2bb_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的河道管理保护工作，加强河道管理的宣传教育，普及河道保护的相关知识", false⟩
theorem rule_e2029201b2bb_9 (xs : List Entry) :
    review check_e2029201b2bb_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2029201b2bb_9 x :=
  witness _ _
example : tests check_e2029201b2bb_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第四条（节选）　县级以上人民政府司法行政部门应当设立法律援助机构。
县级以上职责
-/
def check_a6b504e9dcdb_4 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "设立法律援助机构", false⟩
theorem rule_a6b504e9dcdb_4 (xs : List Entry) :
    review check_a6b504e9dcdb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6b504e9dcdb_4 x :=
  witness _ _
example : tests check_a6b504e9dcdb_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门应当依法对设置在本行政区域内的永久性测量标志定期进行检查、维护。
县级以上职责
-/
def check_7426b1d4b6c0_10 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "依法对设置在本行政区域内的永久性测量标志定期进行检查、维护", false⟩
theorem rule_7426b1d4b6c0_10 (xs : List Entry) :
    review check_7426b1d4b6c0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7426b1d4b6c0_10 x :=
  witness _ _
example : tests check_7426b1d4b6c0_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十二条（节选）　任何单位或者个人不得伪造、变造、涂改、转借、转让测绘资质证书。
普遍禁止
-/
def check_7426b1d4b6c0_22 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造、涂改、转借、转让测绘资质证书", true⟩
theorem rule_7426b1d4b6c0_22 (xs : List Entry) :
    review check_7426b1d4b6c0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7426b1d4b6c0_22 x :=
  witness _ _
example : tests check_7426b1d4b6c0_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第三十四条（节选）　县级以上人民政府和自然资源主管部门及其他有关部门应当加强对地图编制、出版、展示、登载和互联网地图服务的监督管理，保证地图质量，维护国家主权、安全和利益。
县级以上职责
-/
def check_7426b1d4b6c0_34 : Rule := ⟨.countyUp, "县级以上人民政府和自然资源主管部门及其他有关部门", "加强对地图编制、出版、展示、登载和互联网地图服务的监督管理，保证地图质量，维护国家主权、安全和利益", false⟩
theorem rule_7426b1d4b6c0_34 (xs : List Entry) :
    review check_7426b1d4b6c0_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7426b1d4b6c0_34 x :=
  witness _ _
example : tests check_7426b1d4b6c0_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第四条（节选）　任何单位和个人都不得歧视和干涉食用清真食品的少数民族的饮食习俗。
普遍禁止
-/
def check_feaacc421ac2_4 : Rule := ⟨.publicActors, "任何单位和个人都", "歧视和干涉食用清真食品的少数民族的饮食习俗", true⟩
theorem rule_feaacc421ac2_4 (xs : List Entry) :
    review check_feaacc421ac2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_feaacc421ac2_4 x :=
  witness _ _
example : tests check_feaacc421ac2_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第十条（节选）　县级以上人民政府农业农村、市场监管、商务、林草、公安等部门应当建立联动机制，加强对甘味农产品品牌的保护，依法查处侵犯注册商标专用权、假冒地理标志等违法行为。
县级以上职责
-/
def check_8507c6f5107d_10 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监管、商务、林草、公安等部门", "建立联动机制，加强对甘味农产品品牌的保护，依法查处侵犯注册商标专用权、假冒地理标志等违法行为", false⟩
theorem rule_8507c6f5107d_10 (xs : List Entry) :
    review check_8507c6f5107d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8507c6f5107d_10 x :=
  witness _ _
example : tests check_8507c6f5107d_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第五条（节选）　县级以上人民政府应当将生活饮用水卫生安全保障纳入本级国民经济和社会发展规划，将生活饮用水卫生监督管理工作所需经费纳入本级财政预算。
县级以上职责
-/
def check_793aa82f8cb6_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将生活饮用水卫生安全保障纳入本级国民经济和社会发展规划，将生活饮用水卫生监督管理工作所需经费纳入本级财政预算", false⟩
theorem rule_793aa82f8cb6_5 (xs : List Entry) :
    review check_793aa82f8cb6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_793aa82f8cb6_5 x :=
  witness _ _
example : tests check_793aa82f8cb6_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第七条（节选）　县级以上人民政府及其疾病预防控制、生态环境、住建、水行政等部门应当加强生活饮用水卫生安全宣传教育，普及相关法律法规和卫生知识，提高公众卫生安全意识和健康素养。
县级以上职责
-/
def check_793aa82f8cb6_7 : Rule := ⟨.countyUp, "县级以上人民政府及其疾病预防控制、生态环境、住建、水行政等部门", "加强生活饮用水卫生安全宣传教育，普及相关法律法规和卫生知识，提高公众卫生安全意识和健康素养", false⟩
theorem rule_793aa82f8cb6_7 (xs : List Entry) :
    review check_793aa82f8cb6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_793aa82f8cb6_7 x :=
  witness _ _
example : tests check_793aa82f8cb6_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十四条（节选）　县级以上人民政府应当采取有效措施，保护本行政区域内森林、草原、河湖、湿地、荒漠、冰川等具有代表性的自然生态系统，维护生态平衡。
县级以上职责
-/
def check_85c5596222b0_14 : Rule := ⟨.countyUp, "县级以上人民政府", "采取有效措施，保护本行政区域内森林、草原、河湖、湿地、荒漠、冰川等具有代表性的自然生态系统，维护生态平衡", false⟩
theorem rule_85c5596222b0_14 (xs : List Entry) :
    review check_85c5596222b0_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c5596222b0_14 x :=
  witness _ _
example : tests check_85c5596222b0_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第二十三条（节选）　县级以上人民政府农业农村、林草等部门应当会同有关部门加强对野生动物放生活动的规范和引导。
县级以上职责
-/
def check_85c5596222b0_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林草等部门", "会同有关部门加强对野生动物放生活动的规范和引导", false⟩
theorem rule_85c5596222b0_23 (xs : List Entry) :
    review check_85c5596222b0_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c5596222b0_23 x :=
  witness _ _
example : tests check_85c5596222b0_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十三条（节选）　县级以上人民政府应当加强生物多样性保护相关组织建设、队伍建设和制度建设，并将生物多样性保护有关工作纳入考核内容，实行目标责任制，加强协调配合，推动工作落实。
县级以上职责
-/
def check_85c5596222b0_33 : Rule := ⟨.countyUp, "县级以上人民政府", "加强生物多样性保护相关组织建设、队伍建设和制度建设，并将生物多样性保护有关工作纳入考核内容，实行目标责任制，加强协调配合，推动工作落实", false⟩
theorem rule_85c5596222b0_33 (xs : List Entry) :
    review check_85c5596222b0_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c5596222b0_33 x :=
  witness _ _
example : tests check_85c5596222b0_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十七条（节选）　县级以上人民政府教育、民政、人社、住建、卫生健康等部门应当落实教育、就业、养老、住房、医疗等民生政策，加强对最低生活保障家庭、特困人员、生活无着的流散人员、困境妇女儿童、残疾人等群体的帮扶救助，解决其现实困难。
县级以上职责
-/
def check_0a64da2d4846_17 : Rule := ⟨.countyUp, "县级以上人民政府教育、民政、人社、住建、卫生健康等部门", "落实教育、就业、养老、住房、医疗等民生政策，加强对最低生活保障家庭、特困人员、生活无着的流散人员、困境妇女儿童、残疾人等群体的帮扶救助，解决其现实困难", false⟩
theorem rule_0a64da2d4846_17 (xs : List Entry) :
    review check_0a64da2d4846_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a64da2d4846_17 x :=
  witness _ _
example : tests check_0a64da2d4846_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当全面、公平落实利民惠民政策，推动纠治婚丧大操大办、高额彩礼、酗酒滋事和封建迷信等不文明行为，营造健康和谐社会环境。
乡镇和街道职责
-/
def check_0a64da2d4846_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "全面、公平落实利民惠民政策，推动纠治婚丧大操大办、高额彩礼、酗酒滋事和封建迷信等不文明行为，营造健康和谐社会环境", false⟩
theorem rule_0a64da2d4846_20 (xs : List Entry) :
    review check_0a64da2d4846_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a64da2d4846_20 x :=
  witness _ _
example : tests check_0a64da2d4846_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第二十三条（节选）　县级以上人民政府有关部门应当以金融、劳动、房地产、婚姻家事、道路交通、知识产权等领域为重点，加强矛盾纠纷排查、传导链条梳理和主要风险指标监测，强化信息共享，实现精准预测、精细预警。
县级以上职责
-/
def check_0a64da2d4846_23 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "以金融、劳动、房地产、婚姻家事、道路交通、知识产权等领域为重点，加强矛盾纠纷排查、传导链条梳理和主要风险指标监测，强化信息共享，实现精准预测、精细预警", false⟩
theorem rule_0a64da2d4846_23 (xs : List Entry) :
    review check_0a64da2d4846_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a64da2d4846_23 x :=
  witness _ _
example : tests check_0a64da2d4846_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当组织协调辖区公安派出所、司法所、人民法庭、派驻检察室、调解组织等开展矛盾纠纷化解工作。
乡镇和街道职责
-/
def check_0a64da2d4846_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调辖区公安派出所、司法所、人民法庭、派驻检察室、调解组织等开展矛盾纠纷化解工作", false⟩
theorem rule_0a64da2d4846_35 (xs : List Entry) :
    review check_0a64da2d4846_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a64da2d4846_35 x :=
  witness _ _
example : tests check_0a64da2d4846_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责，做好社会信用体系建设相关工作。
县级以上职责
-/
def check_8569de9331d4_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好社会信用体系建设相关工作", false⟩
theorem rule_8569de9331d4_5 (xs : List Entry) :
    review check_8569de9331d4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8569de9331d4_5 x :=
  witness _ _
example : tests check_8569de9331d4_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十六条（节选）　县级以上人民政府应当制定并公布社会救助政府购买服务目录，建立社会救助项目社会化运作的评估、考核、退出机制。
县级以上职责
-/
def check_341d47226214_56 : Rule := ⟨.countyUp, "县级以上人民政府", "制定并公布社会救助政府购买服务目录，建立社会救助项目社会化运作的评估、考核、退出机制", false⟩
theorem rule_341d47226214_56 (xs : List Entry) :
    review check_341d47226214_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_341d47226214_56 x :=
  witness _ _
example : tests check_341d47226214_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十条（节选）　县级以上人民政府民政部门应当建立社会救助家庭经济状况信息核对平台，为审核认定社会救助对象提供依据。
县级以上职责
-/
def check_341d47226214_60 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "建立社会救助家庭经济状况信息核对平台，为审核认定社会救助对象提供依据", false⟩
theorem rule_341d47226214_60 (xs : List Entry) :
    review check_341d47226214_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_341d47226214_60 x :=
  witness _ _
example : tests check_341d47226214_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第四条（节选）　县级以上人民政府人口和计划生育行政部门、卫生行政部门应当建立健全信息监管系统，实行动态管理，信息共享，提供咨询和服务。
县级以上职责
-/
def check_53e39423bf9b_4 : Rule := ⟨.countyUp, "县级以上人民政府人口和计划生育行政部门、卫生行政部门", "建立健全信息监管系统，实行动态管理，信息共享，提供咨询和服务", false⟩
theorem rule_53e39423bf9b_4 (xs : List Entry) :
    review check_53e39423bf9b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53e39423bf9b_4 x :=
  witness _ _
example : tests check_53e39423bf9b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三十条（节选）　县级以上人民政府应当对社会力量依法开办的公益性戒毒康复场所给予扶持，提供必要的便利和帮助。
县级以上职责
-/
def check_1856cfe5cbc9_30 : Rule := ⟨.countyUp, "县级以上人民政府", "对社会力量依法开办的公益性戒毒康复场所给予扶持，提供必要的便利和帮助", false⟩
theorem rule_1856cfe5cbc9_30 (xs : List Entry) :
    review check_1856cfe5cbc9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1856cfe5cbc9_30 x :=
  witness _ _
example : tests check_1856cfe5cbc9_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第五十条（节选）　县级以上人民政府及其公安、司法行政、卫生健康、人力资源和社会保障、财政等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
县级以上职责
-/
def check_1856cfe5cbc9_50 : Rule := ⟨.countyUp, "县级以上人民政府及其公安、司法行政、卫生健康、人力资源和社会保障、财政等部门", "采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险", false⟩
theorem rule_1856cfe5cbc9_50 (xs : List Entry) :
    review check_1856cfe5cbc9_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1856cfe5cbc9_50 x :=
  witness _ _
example : tests check_1856cfe5cbc9_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第五条（节选）　任何单位和个人不得以科普为名实施违反法律法规、损害社会公共利益和他人合法权益的行为。
普遍禁止
-/
def check_2745e50a0608_5 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名实施违反法律法规、损害社会公共利益和他人合法权益的行为", true⟩
theorem rule_2745e50a0608_5 (xs : List Entry) :
    review check_2745e50a0608_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2745e50a0608_5 x :=
  witness _ _
example : tests check_2745e50a0608_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当结合实际，组织开展辖区内的科普活动。
乡镇和街道职责
-/
def check_2745e50a0608_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合实际，组织开展辖区内的科普活动", false⟩
theorem rule_2745e50a0608_8 (xs : List Entry) :
    review check_2745e50a0608_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2745e50a0608_8 x :=
  witness _ _
example : tests check_2745e50a0608_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当按照有关规定在资金、职称评定、人才引进、建设用地、投资融资等方面给予支持。
县级以上职责
-/
def check_f2dfcc3c08bb_35 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照有关规定在资金、职称评定、人才引进、建设用地、投资融资等方面给予支持", false⟩
theorem rule_f2dfcc3c08bb_35 (xs : List Entry) :
    review check_f2dfcc3c08bb_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2dfcc3c08bb_35 x :=
  witness _ _
example : tests check_f2dfcc3c08bb_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五十条（节选）　县级以上人民政府应当健全财政资金用于科学技术经费的体制机制，按照相关规定落实各项支出责任。
县级以上职责
-/
def check_f2dfcc3c08bb_50 : Rule := ⟨.countyUp, "县级以上人民政府", "健全财政资金用于科学技术经费的体制机制，按照相关规定落实各项支出责任", false⟩
theorem rule_f2dfcc3c08bb_50 (xs : List Entry) :
    review check_f2dfcc3c08bb_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2dfcc3c08bb_50 x :=
  witness _ _
example : tests check_f2dfcc3c08bb_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五十一条（节选）　县级以上人民政府应当依法支持各类科创基金、产业发展基金服务科技创新工作、科技型企业上市培育，发挥政府出资的产业投资类基金、创业投资类基金的引导和放大作用，引导社会资本对本省重点领域创新型初创期企业实施股权投资。
县级以上职责
-/
def check_f2dfcc3c08bb_51 : Rule := ⟨.countyUp, "县级以上人民政府", "依法支持各类科创基金、产业发展基金服务科技创新工作、科技型企业上市培育，发挥政府出资的产业投资类基金、创业投资类基金的引导和放大作用，引导社会资本对本省重点领域创新型初创期企业实施股权投资", false⟩
theorem rule_f2dfcc3c08bb_51 (xs : List Entry) :
    review check_f2dfcc3c08bb_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2dfcc3c08bb_51 x :=
  witness _ _
example : tests check_f2dfcc3c08bb_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
