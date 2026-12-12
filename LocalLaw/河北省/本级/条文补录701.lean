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

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十三条（节选）　各级人民政府应当为自贸试验区入驻企业提供与周边省市自贸试验区趋同的财政支持措施。
各级职责
-/
def check_655c23a0381a_43 : Rule := ⟨.localLevels, "各级人民政府", "为自贸试验区入驻企业提供与周边省市自贸试验区趋同的财政支持措施", false⟩
theorem rule_655c23a0381a_43 (xs : List Entry) :
    review check_655c23a0381a_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655c23a0381a_43 x :=
  witness _ _
example : tests check_655c23a0381a_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十六条（节选）　任何单位和个人都应当配合防火检查工作。
普遍义务
-/
def check_53829ec33b70_36 : Rule := ⟨.publicActors, "任何单位和个人都", "配合防火检查工作", false⟩
theorem rule_53829ec33b70_36 (xs : List Entry) :
    review check_53829ec33b70_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53829ec33b70_36 x :=
  witness _ _
example : tests check_53829ec33b70_36 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第四条（节选）　县级以上人民政府应当安排必要的经费，用于促进专利创造与运用、保护、服务与管理工作。
县级以上职责
-/
def check_d0d27f7af7c3_4 : Rule := ⟨.countyUp, "县级以上人民政府", "安排必要的经费，用于促进专利创造与运用、保护、服务与管理工作", false⟩
theorem rule_d0d27f7af7c3_4 (xs : List Entry) :
    review check_d0d27f7af7c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0d27f7af7c3_4 x :=
  witness _ _
example : tests check_d0d27f7af7c3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第四条（节选）　县级以上人民政府应当把促进中小企业发展纳入国民经济和社会发展规划，建立中小企业促进工作协调机制，依法制定促进中小企业发展的具体政策措施，协调解决中小企业发展中的重大问题。
县级以上职责
-/
def check_8d41e432a84e_4 : Rule := ⟨.countyUp, "县级以上人民政府", "把促进中小企业发展纳入国民经济和社会发展规划，建立中小企业促进工作协调机制，依法制定促进中小企业发展的具体政策措施，协调解决中小企业发展中的重大问题", false⟩
theorem rule_8d41e432a84e_4 (xs : List Entry) :
    review check_8d41e432a84e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d41e432a84e_4 x :=
  witness _ _
example : tests check_8d41e432a84e_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十二条（节选）　县级以上人民政府教育、人力资源社会保障、退役军人、税务等有关部门应当培育创业主体，鼓励和支持高等学校毕业生、退役军人、失业人员、残疾人员、返乡创业人员、归国和外籍人才等更多创业主体参与创业。
县级以上职责
-/
def check_8d41e432a84e_12 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障、退役军人、税务等有关部门", "培育创业主体，鼓励和支持高等学校毕业生、退役军人、失业人员、残疾人员、返乡创业人员、归国和外籍人才等更多创业主体参与创业", false⟩
theorem rule_8d41e432a84e_12 (xs : List Entry) :
    review check_8d41e432a84e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d41e432a84e_12 x :=
  witness _ _
example : tests check_8d41e432a84e_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十九条（节选）　县级以上人民政府市场监管、行政审批部门应当按照国家有关规定，创新中小企业商事服务和管理办法。
县级以上职责
-/
def check_8d41e432a84e_19 : Rule := ⟨.countyUp, "县级以上人民政府市场监管、行政审批部门", "按照国家有关规定，创新中小企业商事服务和管理办法", false⟩
theorem rule_8d41e432a84e_19 (xs : List Entry) :
    review check_8d41e432a84e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d41e432a84e_19 x :=
  witness _ _
example : tests check_8d41e432a84e_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第六条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_8d090338a9f8_6 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_8d090338a9f8_6 (xs : List Entry) :
    review check_8d090338a9f8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_6 x :=
  witness _ _
example : tests check_8d090338a9f8_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第二十七条（节选）　各级人民政府及有关部门应当加快良种繁育推广体系建设，推动种业科技成果转化和新品种推广。
各级职责
-/
def check_8d090338a9f8_27 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加快良种繁育推广体系建设，推动种业科技成果转化和新品种推广", false⟩
theorem rule_8d090338a9f8_27 (xs : List Entry) :
    review check_8d090338a9f8_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_27 x :=
  witness _ _
example : tests check_8d090338a9f8_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第三十条（节选）　县级以上人民政府及其农业农村、工业和信息化等部门应当支持适合本地实际的农机装备研发生产与推广应用，提高主要农作物生产全程机械化水平以及设施农业、林草业、畜牧业、渔业和农产品初加工的装备水平，推动农机农艺融合、机械化信息化融合。
县级以上职责
-/
def check_8d090338a9f8_30 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、工业和信息化等部门", "支持适合本地实际的农机装备研发生产与推广应用，提高主要农作物生产全程机械化水平以及设施农业、林草业、畜牧业、渔业和农产品初加工的装备水平，推动农机农艺融合、机械化信息化融合", false⟩
theorem rule_8d090338a9f8_30 (xs : List Entry) :
    review check_8d090338a9f8_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_30 x :=
  witness _ _
example : tests check_8d090338a9f8_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第三十二条（节选）　县级以上人民政府及其农业农村、市场监管等部门应当加强农产品质量安全的全过程监管，完善农产品质量安全监管、监测检测、追溯体系，严格农产品产地准出和市场准入，推行食用农产品承诺达标合格证制度。
县级以上职责
-/
def check_8d090338a9f8_32 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、市场监管等部门", "加强农产品质量安全的全过程监管，完善农产品质量安全监管、监测检测、追溯体系，严格农产品产地准出和市场准入，推行食用农产品承诺达标合格证制度", false⟩
theorem rule_8d090338a9f8_32 (xs : List Entry) :
    review check_8d090338a9f8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_32 x :=
  witness _ _
example : tests check_8d090338a9f8_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第三十六条（节选）　各级人民政府应当推进农民专业合作社、家庭农场、农业企业等新型农业经营主体与农民建立利益联结机制，支持通过股份合作、保底分红、订单收购、托管服务等形式，将农民融入农业全产业链，共享增值收益。
各级职责
-/
def check_8d090338a9f8_36 : Rule := ⟨.localLevels, "各级人民政府", "推进农民专业合作社、家庭农场、农业企业等新型农业经营主体与农民建立利益联结机制，支持通过股份合作、保底分红、订单收购、托管服务等形式，将农民融入农业全产业链，共享增值收益", false⟩
theorem rule_8d090338a9f8_36 (xs : List Entry) :
    review check_8d090338a9f8_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_36 x :=
  witness _ _
example : tests check_8d090338a9f8_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第四十五条（节选）　各级人民政府及有关部门应当加强美丽庭院示范创建，促进庭院内外整洁美观，引导鼓励村民开展庭院绿化。
各级职责
-/
def check_8d090338a9f8_45 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加强美丽庭院示范创建，促进庭院内外整洁美观，引导鼓励村民开展庭院绿化", false⟩
theorem rule_8d090338a9f8_45 (xs : List Entry) :
    review check_8d090338a9f8_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_45 x :=
  witness _ _
example : tests check_8d090338a9f8_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第四十九条（节选）　县级以上人民政府及其农业农村、水行政等部门应当推动节水农业和旱作农业发展，鼓励推广节水品种、发展滴灌喷灌等节水灌溉技术，支持供销合作社、农村集体经济组织、专业合作社、家庭农场和农户参与农业节水服务。
县级以上职责
-/
def check_8d090338a9f8_49 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、水行政等部门", "推动节水农业和旱作农业发展，鼓励推广节水品种、发展滴灌喷灌等节水灌溉技术，支持供销合作社、农村集体经济组织、专业合作社、家庭农场和农户参与农业节水服务", false⟩
theorem rule_8d090338a9f8_49 (xs : List Entry) :
    review check_8d090338a9f8_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_49 x :=
  witness _ _
example : tests check_8d090338a9f8_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第五十五条（节选）　各级人民政府应当科学设置乡镇机构，加强乡镇人民政府社会管理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心。
各级职责
-/
def check_8d090338a9f8_55 : Rule := ⟨.localLevels, "各级人民政府", "科学设置乡镇机构，加强乡镇人民政府社会管理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心", false⟩
theorem rule_8d090338a9f8_55 (xs : List Entry) :
    review check_8d090338a9f8_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_55 x :=
  witness _ _
example : tests check_8d090338a9f8_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第六十七条（节选）　县级以上人民政府及其有关部门、县级以上网信部门和省通信管理部门应当推进农村光纤宽带、移动互联网、数字电视网等新型数字基础设施建设，加快农村公路、电力、水利、物流、环保等传统基础设施数字化、智能化改造。
县级以上职责
-/
def check_8d090338a9f8_67 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、县级以上网信部门和省通信管理部门", "推进农村光纤宽带、移动互联网、数字电视网等新型数字基础设施建设，加快农村公路、电力、水利、物流、环保等传统基础设施数字化、智能化改造", false⟩
theorem rule_8d090338a9f8_67 (xs : List Entry) :
    review check_8d090338a9f8_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_67 x :=
  witness _ _
example : tests check_8d090338a9f8_67 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第七十一条（节选）　县级以上人民政府及其人力资源社会保障、医疗保障等部门应当建立健全城乡统筹的社会保障制度，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，鼓励具备条件的灵活就业人员和农业产业化从业人员参加职工基本养老保险、职工基本医疗保险等社会保险。
县级以上职责
-/
def check_8d090338a9f8_71 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源社会保障、医疗保障等部门", "建立健全城乡统筹的社会保障制度，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，鼓励具备条件的灵活就业人员和农业产业化从业人员参加职工基本养老保险、职工基本医疗保险等社会保险", false⟩
theorem rule_8d090338a9f8_71 (xs : List Entry) :
    review check_8d090338a9f8_71 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_71 x :=
  witness _ _
example : tests check_8d090338a9f8_71 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第八十二条（节选）　县级以上人民政府应当优化乡村营商环境，发挥财政资金引导作用，鼓励投融资方式创新，通过政府与社会资本合作、融资贷款、社会捐助以及农民投工投劳等渠道，吸引社会资本参与乡村振兴。
县级以上职责
-/
def check_8d090338a9f8_82 : Rule := ⟨.countyUp, "县级以上人民政府", "优化乡村营商环境，发挥财政资金引导作用，鼓励投融资方式创新，通过政府与社会资本合作、融资贷款、社会捐助以及农民投工投劳等渠道，吸引社会资本参与乡村振兴", false⟩
theorem rule_8d090338a9f8_82 (xs : List Entry) :
    review check_8d090338a9f8_82 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_82 x :=
  witness _ _
example : tests check_8d090338a9f8_82 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第八十六条（节选）　县级以上人民政府自然资源、农业农村等部门应当完善乡村产业用地保障制度，在符合国土空间规划前提下，通过村庄整治、土地整理等方式将节余的农村集体建设用地优先用于乡村产业发展。
县级以上职责
-/
def check_8d090338a9f8_86 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、农业农村等部门", "完善乡村产业用地保障制度，在符合国土空间规划前提下，通过村庄整治、土地整理等方式将节余的农村集体建设用地优先用于乡村产业发展", false⟩
theorem rule_8d090338a9f8_86 (xs : List Entry) :
    review check_8d090338a9f8_86 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_86 x :=
  witness _ _
example : tests check_8d090338a9f8_86 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第九十一条（节选）　县级以上人民政府住房城乡建设部门应当对农村住房建设、历史文化名镇名村、传统村落保护等情况实施监督。
县级以上职责
-/
def check_8d090338a9f8_91 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设部门", "对农村住房建设、历史文化名镇名村、传统村落保护等情况实施监督", false⟩
theorem rule_8d090338a9f8_91 (xs : List Entry) :
    review check_8d090338a9f8_91 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d090338a9f8_91 x :=
  witness _ _
example : tests check_8d090338a9f8_91 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第十一条（节选）　县级以上人民政府生态环境、农业农村、林业草原、水利等部门应当加强乡村环境质量监测工作，按照规定的职责对乡村环境质量和污染源进行动态监测，并向社会公开监测信息。
县级以上职责
-/
def check_7b6cd4d00a7e_11 : Rule := ⟨.countyUp, "县级以上人民政府生态环境、农业农村、林业草原、水利等部门", "加强乡村环境质量监测工作，按照规定的职责对乡村环境质量和污染源进行动态监测，并向社会公开监测信息", false⟩
theorem rule_7b6cd4d00a7e_11 (xs : List Entry) :
    review check_7b6cd4d00a7e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b6cd4d00a7e_11 x :=
  witness _ _
example : tests check_7b6cd4d00a7e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第四十九条（节选）　县级以上人民政府人力资源社会保障主管部门应当畅通对用人单位和人力资源服务机构的举报投诉渠道，依法及时处理有关举报投诉。
县级以上职责
-/
def check_5e84e09d7002_49 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障主管部门", "畅通对用人单位和人力资源服务机构的举报投诉渠道，依法及时处理有关举报投诉", false⟩
theorem rule_5e84e09d7002_49 (xs : List Entry) :
    review check_5e84e09d7002_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e84e09d7002_49 x :=
  witness _ _
example : tests check_5e84e09d7002_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十六条（节选）　县级以上人民政府应当向本级人民代表大会或者人民代表大会常务委员会报告厉行节约、反对餐饮浪费工作情况，依法接受监督。
县级以上职责
-/
def check_18b160e79133_26 : Rule := ⟨.countyUp, "县级以上人民政府", "向本级人民代表大会或者人民代表大会常务委员会报告厉行节约、反对餐饮浪费工作情况，依法接受监督", false⟩
theorem rule_18b160e79133_26 (xs : List Entry) :
    review check_18b160e79133_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b160e79133_26 x :=
  witness _ _
example : tests check_18b160e79133_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十八条（节选）　县级以上人民政府商务、文化和旅游、市场监督管理等部门应当建立餐饮浪费行为投诉举报制度，公布联系方式，依法受理和查处有关投诉举报，为投诉举报人保密。
县级以上职责
-/
def check_18b160e79133_28 : Rule := ⟨.countyUp, "县级以上人民政府商务、文化和旅游、市场监督管理等部门", "建立餐饮浪费行为投诉举报制度，公布联系方式，依法受理和查处有关投诉举报，为投诉举报人保密", false⟩
theorem rule_18b160e79133_28 (xs : List Entry) :
    review check_18b160e79133_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b160e79133_28 x :=
  witness _ _
example : tests check_18b160e79133_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第七条（节选）　县级以上人民政府人力资源社会保障部门应当对本行政区域内的企业实行民主管理的情况进行监督检查。
县级以上职责
-/
def check_0137303619b7_7 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "对本行政区域内的企业实行民主管理的情况进行监督检查", false⟩
theorem rule_0137303619b7_7 (xs : List Entry) :
    review check_0137303619b7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0137303619b7_7 x :=
  witness _ _
example : tests check_0137303619b7_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第四条（节选）　县级以上人民政府应当将企业职工职业技能竞赛作为发展壮大实体经济、推进制造业高质量发展的重要举措，建立政府、企业和社会多方参与的竞赛投入保障机制，通过政府与工会联席会议制度，及时协调解决竞赛工作中的重大问题，促进竞赛有序有效开展。
县级以上职责
-/
def check_a2bb8f6914d8_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将企业职工职业技能竞赛作为发展壮大实体经济、推进制造业高质量发展的重要举措，建立政府、企业和社会多方参与的竞赛投入保障机制，通过政府与工会联席会议制度，及时协调解决竞赛工作中的重大问题，促进竞赛有序有效开展", false⟩
theorem rule_a2bb8f6914d8_4 (xs : List Entry) :
    review check_a2bb8f6914d8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2bb8f6914d8_4 x :=
  witness _ _
example : tests check_a2bb8f6914d8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六条（节选）　县级以上人民政府有关部门应当按照各自职责做好优化营商环境相关工作。
县级以上职责
-/
def check_3fa898fd068d_6 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责做好优化营商环境相关工作", false⟩
theorem rule_3fa898fd068d_6 (xs : List Entry) :
    review check_3fa898fd068d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fa898fd068d_6 x :=
  witness _ _
example : tests check_3fa898fd068d_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十一条（节选）　县级以上人民政府有关部门应当加强招标投标和政府采购监管，依法纠正和查处违法违规行为。
县级以上职责
-/
def check_3fa898fd068d_21 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强招标投标和政府采购监管，依法纠正和查处违法违规行为", false⟩
theorem rule_3fa898fd068d_21 (xs : List Entry) :
    review check_3fa898fd068d_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fa898fd068d_21 x :=
  witness _ _
example : tests check_3fa898fd068d_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十六条（节选）　县级以上人民政府应当组织有关部门编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等。
县级以上职责
-/
def check_3fa898fd068d_26 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等", false⟩
theorem rule_3fa898fd068d_26 (xs : List Entry) :
    review check_3fa898fd068d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fa898fd068d_26 x :=
  witness _ _
example : tests check_3fa898fd068d_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第三十四条（节选）　县级以上人民政府自然资源部门和有关部门应当实行产业用地全周期管理机制，优化对用地规划、项目招商、土地供应、供后管理和退出等各环节的协同监管和服务。
县级以上职责
-/
def check_3fa898fd068d_34 : Rule := ⟨.countyUp, "县级以上人民政府自然资源部门和有关部门", "实行产业用地全周期管理机制，优化对用地规划、项目招商、土地供应、供后管理和退出等各环节的协同监管和服务", false⟩
theorem rule_3fa898fd068d_34 (xs : List Entry) :
    review check_3fa898fd068d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fa898fd068d_34 x :=
  witness _ _
example : tests check_3fa898fd068d_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第四十八条（节选）　各级人民政府和有关部门应当维护经营主体正常生产经营秩序。
各级职责
-/
def check_3fa898fd068d_48 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "维护经营主体正常生产经营秩序", false⟩
theorem rule_3fa898fd068d_48 (xs : List Entry) :
    review check_3fa898fd068d_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fa898fd068d_48 x :=
  witness _ _
example : tests check_3fa898fd068d_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十四条（节选）　各级人民政府及有关部门应当依托一体化政务服务平台办理行政审批业务。
各级职责
-/
def check_cf896130120c_34 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "依托一体化政务服务平台办理行政审批业务", false⟩
theorem rule_cf896130120c_34 (xs : List Entry) :
    review check_cf896130120c_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf896130120c_34 x :=
  witness _ _
example : tests check_cf896130120c_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十三条（节选）　各级人民政府财政部门应当对国家投资建设的体育设施的维修费用给予补助。
各级职责
-/
def check_d0ae82183e88_23 : Rule := ⟨.localLevels, "各级人民政府财政部门", "对国家投资建设的体育设施的维修费用给予补助", false⟩
theorem rule_d0ae82183e88_23 (xs : List Entry) :
    review check_d0ae82183e88_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0ae82183e88_23 x :=
  witness _ _
example : tests check_d0ae82183e88_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十七条（节选）　县级以上人民政府应当采取措施，逐步推进供热计量和按照供热量收费。
县级以上职责
-/
def check_cd7fc4f3f073_17 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，逐步推进供热计量和按照供热量收费", false⟩
theorem rule_cd7fc4f3f073_17 (xs : List Entry) :
    review check_cd7fc4f3f073_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd7fc4f3f073_17 x :=
  witness _ _
example : tests check_cd7fc4f3f073_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第二十九条（节选）　县级以上人民政府供热主管部门应当建立供热用热投诉和举报制度，公开投诉和举报电话、信箱、电子邮件地址等，畅通投诉、举报渠道，及时、有效处理投诉、举报。
县级以上职责
-/
def check_cd7fc4f3f073_29 : Rule := ⟨.countyUp, "县级以上人民政府供热主管部门", "建立供热用热投诉和举报制度，公开投诉和举报电话、信箱、电子邮件地址等，畅通投诉、举报渠道，及时、有效处理投诉、举报", false⟩
theorem rule_cd7fc4f3f073_29 (xs : List Entry) :
    review check_cd7fc4f3f073_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd7fc4f3f073_29 x :=
  witness _ _
example : tests check_cd7fc4f3f073_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当鼓励、引导企业开发和应用新产品新技术。
县级以上职责
-/
def check_7f143edc13b5_17 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "鼓励、引导企业开发和应用新产品新技术", false⟩
theorem rule_7f143edc13b5_17 (xs : List Entry) :
    review check_7f143edc13b5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f143edc13b5_17 x :=
  witness _ _
example : tests check_7f143edc13b5_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十二条（节选）　县级以上人民政府住房和城乡建设行政主管部门应当加强对建设项目使用预拌混凝土和预拌砂浆的质量监督。
县级以上职责
-/
def check_9a942f8bab6c_22 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设行政主管部门", "加强对建设项目使用预拌混凝土和预拌砂浆的质量监督", false⟩
theorem rule_9a942f8bab6c_22 (xs : List Entry) :
    review check_9a942f8bab6c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a942f8bab6c_22 x :=
  witness _ _
example : tests check_9a942f8bab6c_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十三条（节选）　县级以上人民政府及其有关部门、通信主管部门应当综合考虑通信网络基础设施、算力基础设施、融合与创新基础设施、网络安全基础设施等信息基础设施建设的空间布局和建设时序，促进公共信息基础设施开放共享。
县级以上职责
-/
def check_c9b994ca9f88_13 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、通信主管部门", "综合考虑通信网络基础设施、算力基础设施、融合与创新基础设施、网络安全基础设施等信息基础设施建设的空间布局和建设时序，促进公共信息基础设施开放共享", false⟩
theorem rule_c9b994ca9f88_13 (xs : List Entry) :
    review check_c9b994ca9f88_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9b994ca9f88_13 x :=
  witness _ _
example : tests check_c9b994ca9f88_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第二十一条（节选）　县级以上人民政府应当从本地实际出发，确定信息产业发展重点，引导和促进产业整合，延伸产业链，构建特色突出、优势互补的产业格局。
县级以上职责
-/
def check_c9b994ca9f88_21 : Rule := ⟨.countyUp, "县级以上人民政府", "从本地实际出发，确定信息产业发展重点，引导和促进产业整合，延伸产业链，构建特色突出、优势互补的产业格局", false⟩
theorem rule_c9b994ca9f88_21 (xs : List Entry) :
    review check_c9b994ca9f88_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9b994ca9f88_21 x :=
  witness _ _
example : tests check_c9b994ca9f88_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第二十六条（节选）　县级以上人民政府工业和信息化、通信主管部门等有关部门应当加强对电子信息产品制造、软件和信息技术服务、信息通信等产业领域的指导。
县级以上职责
-/
def check_c9b994ca9f88_26 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、通信主管部门等有关部门", "加强对电子信息产品制造、软件和信息技术服务、信息通信等产业领域的指导", false⟩
theorem rule_c9b994ca9f88_26 (xs : List Entry) :
    review check_c9b994ca9f88_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9b994ca9f88_26 x :=
  witness _ _
example : tests check_c9b994ca9f88_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当推进信息无障碍建设，坚持传统服务与智能创新相结合，提供适用于老年人、残障人士等的智能化产品和服务，为社会成员平等参与社会生活提供保障。
县级以上职责
-/
def check_c9b994ca9f88_41 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推进信息无障碍建设，坚持传统服务与智能创新相结合，提供适用于老年人、残障人士等的智能化产品和服务，为社会成员平等参与社会生活提供保障", false⟩
theorem rule_c9b994ca9f88_41 (xs : List Entry) :
    review check_c9b994ca9f88_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9b994ca9f88_41 x :=
  witness _ _
example : tests check_c9b994ca9f88_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十条（节选）　县级以上人民政府市场监督管理、工业和信息化等部门应当加强质量基础设施建设，完善质量管理体系，支持国家级专业检验检测和认证组织在本地设立机构，推行企业首席质量官制度。
县级以上职责
-/
def check_094226f769fc_30 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、工业和信息化等部门", "加强质量基础设施建设，完善质量管理体系，支持国家级专业检验检测和认证组织在本地设立机构，推行企业首席质量官制度", false⟩
theorem rule_094226f769fc_30 (xs : List Entry) :
    review check_094226f769fc_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094226f769fc_30 x :=
  witness _ _
example : tests check_094226f769fc_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当鼓励和支持制造业企业开展低碳、零碳、负碳、碳捕集利用与封存等先进技术的研发攻关和示范应用。
县级以上职责
-/
def check_094226f769fc_33 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "鼓励和支持制造业企业开展低碳、零碳、负碳、碳捕集利用与封存等先进技术的研发攻关和示范应用", false⟩
theorem rule_094226f769fc_33 (xs : List Entry) :
    review check_094226f769fc_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094226f769fc_33 x :=
  witness _ _
example : tests check_094226f769fc_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门、省通信管理部门应当加强新一代移动通信网络、光纤网络、工业互联网等基础设施建设，支持在集群和开发区优先布局新型工业网络。
县级以上职责
-/
def check_094226f769fc_36 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、省通信管理部门", "加强新一代移动通信网络、光纤网络、工业互联网等基础设施建设，支持在集群和开发区优先布局新型工业网络", false⟩
theorem rule_094226f769fc_36 (xs : List Entry) :
    review check_094226f769fc_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094226f769fc_36 x :=
  witness _ _
example : tests check_094226f769fc_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第五十条（节选）　县级以上人民政府自然资源、工业和信息化、发展改革等有关部门应当对制造业项目用地强度、利用结构、投入产出等指标进行监测评价，完善闲置低效用地再开发机制，支持工业用地集中成片改造开发，提高土地集约利用水平。
县级以上职责
-/
def check_094226f769fc_50 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、工业和信息化、发展改革等有关部门", "对制造业项目用地强度、利用结构、投入产出等指标进行监测评价，完善闲置低效用地再开发机制，支持工业用地集中成片改造开发，提高土地集约利用水平", false⟩
theorem rule_094226f769fc_50 (xs : List Entry) :
    review check_094226f769fc_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094226f769fc_50 x :=
  witness _ _
example : tests check_094226f769fc_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第四条（节选）　各级人民政府应当依法保障公民参加全民健身活动的权利。
各级职责
-/
def check_0ddd2fef7141_4 : Rule := ⟨.localLevels, "各级人民政府", "依法保障公民参加全民健身活动的权利", false⟩
theorem rule_0ddd2fef7141_4 (xs : List Entry) :
    review check_0ddd2fef7141_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ddd2fef7141_4 x :=
  witness _ _
example : tests check_0ddd2fef7141_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当在全民健身日加强全民健身宣传。
县级以上职责
-/
def check_0ddd2fef7141_18 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "在全民健身日加强全民健身宣传", false⟩
theorem rule_0ddd2fef7141_18 (xs : List Entry) :
    review check_0ddd2fef7141_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ddd2fef7141_18 x :=
  witness _ _
example : tests check_0ddd2fef7141_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十七条（节选）　县级以上人民政府教育、体育主管部门应当科学规划青少年体育比赛，定期组织综合性学生运动会或者单项学生体育比赛。
县级以上职责
-/
def check_0ddd2fef7141_37 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育主管部门", "科学规划青少年体育比赛，定期组织综合性学生运动会或者单项学生体育比赛", false⟩
theorem rule_0ddd2fef7141_37 (xs : List Entry) :
    review check_0ddd2fef7141_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ddd2fef7141_37 x :=
  witness _ _
example : tests check_0ddd2fef7141_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十八条（节选）　县级以上人民政府教育、体育主管部门应当加强体育传统项目学校建设，指导和扶持体育传统项目学校合理布局重点项目、优势项目和民族特色项目。
县级以上职责
-/
def check_0ddd2fef7141_38 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育主管部门", "加强体育传统项目学校建设，指导和扶持体育传统项目学校合理布局重点项目、优势项目和民族特色项目", false⟩
theorem rule_0ddd2fef7141_38 (xs : List Entry) :
    review check_0ddd2fef7141_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ddd2fef7141_38 x :=
  witness _ _
example : tests check_0ddd2fef7141_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第四十四条（节选）　县级以上人民政府体育主管部门应当会同有关部门，加强对高危险性体育项目经营活动、场地条件和设施器材等的监督检查。
县级以上职责
-/
def check_0ddd2fef7141_44 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "会同有关部门，加强对高危险性体育项目经营活动、场地条件和设施器材等的监督检查", false⟩
theorem rule_0ddd2fef7141_44 (xs : List Entry) :
    review check_0ddd2fef7141_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ddd2fef7141_44 x :=
  witness _ _
example : tests check_0ddd2fef7141_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十六条（节选）　县级以上人民政府公安机关应当为一线协助执法执勤以及高危险岗位的辅警办理人身意外伤害保险。
县级以上职责
-/
def check_b4cb86695b0f_26 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "为一线协助执法执勤以及高危险岗位的辅警办理人身意外伤害保险", false⟩
theorem rule_b4cb86695b0f_26 (xs : List Entry) :
    review check_b4cb86695b0f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4cb86695b0f_26 x :=
  witness _ _
example : tests check_b4cb86695b0f_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十七条（节选）　县级以上人民政府公安机关应当定期组织辅警参加健康检查。
县级以上职责
-/
def check_b4cb86695b0f_27 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "定期组织辅警参加健康检查", false⟩
theorem rule_b4cb86695b0f_27 (xs : List Entry) :
    review check_b4cb86695b0f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4cb86695b0f_27 x :=
  witness _ _
example : tests check_b4cb86695b0f_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第六条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_12d8829bab6e_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能和优势，协助做好养老服务工作", false⟩
theorem rule_12d8829bab6e_6 (xs : List Entry) :
    review check_12d8829bab6e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_6 x :=
  witness _ _
example : tests check_12d8829bab6e_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第十一条（节选）　县级以上人民政府应当将民政部门纳入国土空间规划委员会成员单位。
县级以上职责
-/
def check_12d8829bab6e_11 : Rule := ⟨.countyUp, "县级以上人民政府", "将民政部门纳入国土空间规划委员会成员单位", false⟩
theorem rule_12d8829bab6e_11 (xs : List Entry) :
    review check_12d8829bab6e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_11 x :=
  witness _ _
example : tests check_12d8829bab6e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第二十一条（节选）　县级以上人民政府卫生健康、民政、医疗保障部门应当按照各自职责，推动医疗卫生服务向社区、家庭延伸，完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便。
县级以上职责
-/
def check_12d8829bab6e_21 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障部门", "按照各自职责，推动医疗卫生服务向社区、家庭延伸，完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便", false⟩
theorem rule_12d8829bab6e_21 (xs : List Entry) :
    review check_12d8829bab6e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_21 x :=
  witness _ _
example : tests check_12d8829bab6e_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第二十三条（节选）　各级人民政府及其有关部门应当支持和引导机构、社会组织、行业协会等，为家庭照料护理老年人提供指导服务。
各级职责
-/
def check_12d8829bab6e_23 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "支持和引导机构、社会组织、行业协会等，为家庭照料护理老年人提供指导服务", false⟩
theorem rule_12d8829bab6e_23 (xs : List Entry) :
    review check_12d8829bab6e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_23 x :=
  witness _ _
example : tests check_12d8829bab6e_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三十三条（节选）　县级以上人民政府卫生健康、民政、医疗保障、体育等部门应当建立健全医养结合工作机制，统筹医疗卫生和养老服务资源布局，引导和支持医疗机构与养老服务机构建立医养联合体，促进医疗卫生与养老服务融合发展。
县级以上职责
-/
def check_12d8829bab6e_33 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障、体育等部门", "建立健全医养结合工作机制，统筹医疗卫生和养老服务资源布局，引导和支持医疗机构与养老服务机构建立医养联合体，促进医疗卫生与养老服务融合发展", false⟩
theorem rule_12d8829bab6e_33 (xs : List Entry) :
    review check_12d8829bab6e_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_33 x :=
  witness _ _
example : tests check_12d8829bab6e_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三十五条（节选）　县级以上人民政府卫生健康、民政等部门应当支持医疗卫生机构按照规定设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等服务。
县级以上职责
-/
def check_12d8829bab6e_35 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政等部门", "支持医疗卫生机构按照规定设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等服务", false⟩
theorem rule_12d8829bab6e_35 (xs : List Entry) :
    review check_12d8829bab6e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12d8829bab6e_35 x :=
  witness _ _
example : tests check_12d8829bab6e_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二十三条（节选）　县级以上人民政府农业机械主管部门应当组织、协调农业机械跨区作业，提供有关技术和信息服务，并实施安全监督管理。
县级以上职责
-/
def check_f7dd40b06231_23 : Rule := ⟨.countyUp, "县级以上人民政府农业机械主管部门", "组织、协调农业机械跨区作业，提供有关技术和信息服务，并实施安全监督管理", false⟩
theorem rule_f7dd40b06231_23 (xs : List Entry) :
    review check_f7dd40b06231_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7dd40b06231_23 x :=
  witness _ _
example : tests check_f7dd40b06231_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十四条（节选）　任何单位或者个人不得擅自将原农业机械发动机更换为大功率发动机。
普遍禁止
-/
def check_f7dd40b06231_34 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自将原农业机械发动机更换为大功率发动机", true⟩
theorem rule_f7dd40b06231_34 (xs : List Entry) :
    review check_f7dd40b06231_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7dd40b06231_34 x :=
  witness _ _
example : tests check_f7dd40b06231_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当对农民合作社开展信用合作进行指导和监督。
县级以上职责
-/
def check_93c79d4d222c_13 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对农民合作社开展信用合作进行指导和监督", false⟩
theorem rule_93c79d4d222c_13 (xs : List Entry) :
    review check_93c79d4d222c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93c79d4d222c_13 x :=
  witness _ _
example : tests check_93c79d4d222c_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十五条（节选）　县级以上人民政府应当支持农民合作社兴办农产品加工业、农产品专营店，建设产销平台。
县级以上职责
-/
def check_93c79d4d222c_35 : Rule := ⟨.countyUp, "县级以上人民政府", "支持农民合作社兴办农产品加工业、农产品专营店，建设产销平台", false⟩
theorem rule_93c79d4d222c_35 (xs : List Entry) :
    review check_93c79d4d222c_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93c79d4d222c_35 x :=
  witness _ _
example : tests check_93c79d4d222c_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十九条（节选）　任何组织和个人不得将危房、违法建筑、超过许可期限的临时建筑提供或者出租给农民工居住。
普遍禁止
-/
def check_452f45bcf5e9_39 : Rule := ⟨.publicActors, "任何组织和个人", "将危房、违法建筑、超过许可期限的临时建筑提供或者出租给农民工居住", true⟩
theorem rule_452f45bcf5e9_39 (xs : List Entry) :
    review check_452f45bcf5e9_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452f45bcf5e9_39 x :=
  witness _ _
example : tests check_452f45bcf5e9_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当按照动物疫病强制免疫方案的规定，组织本辖区饲养动物的单位和个人做好动物疫病强制免疫，协助做好监督检查。
乡镇和街道职责
-/
def check_91cccdceef71_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照动物疫病强制免疫方案的规定，组织本辖区饲养动物的单位和个人做好动物疫病强制免疫，协助做好监督检查", false⟩
theorem rule_91cccdceef71_9 (xs : List Entry) :
    review check_91cccdceef71_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91cccdceef71_9 x :=
  witness _ _
example : tests check_91cccdceef71_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第四条（节选）　县级以上人民政府劳动和社会保障行政部门应当建立专门从事劳动和社会保障监察的工作机构，负责劳动和社会保障监察执法的具体工作，所需经费列入同级财政预算，专款专用。
县级以上职责
-/
def check_d625ad9909b8_4 : Rule := ⟨.countyUp, "县级以上人民政府劳动和社会保障行政部门", "建立专门从事劳动和社会保障监察的工作机构，负责劳动和社会保障监察执法的具体工作，所需经费列入同级财政预算，专款专用", false⟩
theorem rule_d625ad9909b8_4 (xs : List Entry) :
    review check_d625ad9909b8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d625ad9909b8_4 x :=
  witness _ _
example : tests check_d625ad9909b8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第八条（节选）　各级人民政府应当加强对医务人员的人文关怀，支持医务人员工作，营造全社会尊重医务人员的良好社会氛围。
各级职责
-/
def check_fe38963de0b1_8 : Rule := ⟨.localLevels, "各级人民政府", "加强对医务人员的人文关怀，支持医务人员工作，营造全社会尊重医务人员的良好社会氛围", false⟩
theorem rule_fe38963de0b1_8 (xs : List Entry) :
    review check_fe38963de0b1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe38963de0b1_8 x :=
  witness _ _
example : tests check_fe38963de0b1_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十四条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_8cc259167bfe_34 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_8cc259167bfe_34 (xs : List Entry) :
    review check_8cc259167bfe_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8cc259167bfe_34 x :=
  witness _ _
example : tests check_8cc259167bfe_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第六条（节选）　县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院应当在各自职责范围内依法做好反家庭暴力工作。
县级以上职责
-/
def check_5afa12e380ba_6 : Rule := ⟨.countyUp, "县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院", "在各自职责范围内依法做好反家庭暴力工作", false⟩
theorem rule_5afa12e380ba_6 (xs : List Entry) :
    review check_5afa12e380ba_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5afa12e380ba_6 x :=
  witness _ _
example : tests check_5afa12e380ba_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当组织开展家庭暴力预防工作，将反家庭暴力纳入社会治理网格化管理，及时排查家庭暴力隐患。
乡镇和街道职责
-/
def check_5afa12e380ba_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织开展家庭暴力预防工作，将反家庭暴力纳入社会治理网格化管理，及时排查家庭暴力隐患", false⟩
theorem rule_5afa12e380ba_12 (xs : List Entry) :
    review check_5afa12e380ba_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5afa12e380ba_12 x :=
  witness _ _
example : tests check_5afa12e380ba_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十条（节选）　县级以上人民政府统计部门应当对反家庭暴力统计工作给予指导。
县级以上职责
-/
def check_5afa12e380ba_20 : Rule := ⟨.countyUp, "县级以上人民政府统计部门", "对反家庭暴力统计工作给予指导", false⟩
theorem rule_5afa12e380ba_20 (xs : List Entry) :
    review check_5afa12e380ba_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5afa12e380ba_20 x :=
  witness _ _
example : tests check_5afa12e380ba_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十二条（节选）　县级以上人民政府及其农业农村、林业草原等主管部门应当依法加强对化肥、农药、农用薄膜等农业投入品的管理，推广资源循环利用的生态种植、养殖和节水、节肥、节药、节种、节能等技术，延长农业产品产业链，发展生态农业。
县级以上职责
-/
def check_7403c2f65118_22 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业草原等主管部门", "依法加强对化肥、农药、农用薄膜等农业投入品的管理，推广资源循环利用的生态种植、养殖和节水、节肥、节药、节种、节能等技术，延长农业产品产业链，发展生态农业", false⟩
theorem rule_7403c2f65118_22 (xs : List Entry) :
    review check_7403c2f65118_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7403c2f65118_22 x :=
  witness _ _
example : tests check_7403c2f65118_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十三条（节选）　县级以上人民政府农业农村、林业草原等主管部门和水行政主管部门应当加强水利基础设施建设。
县级以上职责
-/
def check_7403c2f65118_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原等主管部门和水行政主管部门", "加强水利基础设施建设", false⟩
theorem rule_7403c2f65118_23 (xs : List Entry) :
    review check_7403c2f65118_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7403c2f65118_23 x :=
  witness _ _
example : tests check_7403c2f65118_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第四条（节选）　县级以上人民政府应当将哲学社会科学工作纳入本级国民经济和社会发展规划，将哲学社会科学工作所需经费列入本级财政预算，支持哲学社会科学事业发展。
县级以上职责
-/
def check_c6ceb3512dff_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将哲学社会科学工作纳入本级国民经济和社会发展规划，将哲学社会科学工作所需经费列入本级财政预算，支持哲学社会科学事业发展", false⟩
theorem rule_c6ceb3512dff_4 (xs : List Entry) :
    review check_c6ceb3512dff_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6ceb3512dff_4 x :=
  witness _ _
example : tests check_c6ceb3512dff_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第六条（节选）　县级以上人民政府应当建立健全固体废物污染环境防治工作机制，组织、协调、督促有关部门依法履行固体废物污染环境防治的监督管理职责，将固体废物污染环境防治工作纳入国民经济和社会发展规划，制定和实施有利于固体废物污染环境防治的经济、技术政策和措施。
县级以上职责
-/
def check_9283ed4b6456_6 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全固体废物污染环境防治工作机制，组织、协调、督促有关部门依法履行固体废物污染环境防治的监督管理职责，将固体废物污染环境防治工作纳入国民经济和社会发展规划，制定和实施有利于固体废物污染环境防治的经济、技术政策和措施", false⟩
theorem rule_9283ed4b6456_6 (xs : List Entry) :
    review check_9283ed4b6456_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9283ed4b6456_6 x :=
  witness _ _
example : tests check_9283ed4b6456_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二十八条（节选）　县级以上人民政府应当加快建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，建立生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖。
县级以上职责
-/
def check_9283ed4b6456_28 : Rule := ⟨.countyUp, "县级以上人民政府", "加快建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，建立生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖", false⟩
theorem rule_9283ed4b6456_28 (xs : List Entry) :
    review check_9283ed4b6456_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9283ed4b6456_28 x :=
  witness _ _
example : tests check_9283ed4b6456_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十条（节选）　县级以上人民政府城镇排水主管部门应当将污泥处理设施建设纳入城镇污水处理规划，推动同步建设污泥处理设施与污水处理设施。
县级以上职责
-/
def check_9283ed4b6456_40 : Rule := ⟨.countyUp, "县级以上人民政府城镇排水主管部门", "将污泥处理设施建设纳入城镇污水处理规划，推动同步建设污泥处理设施与污水处理设施", false⟩
theorem rule_9283ed4b6456_40 (xs : List Entry) :
    review check_9283ed4b6456_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9283ed4b6456_40 x :=
  witness _ _
example : tests check_9283ed4b6456_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第七条（节选）　任何单位和个人不得虚报、冒领、截留、挪用国土保护和治理资金。
普遍禁止
-/
def check_205d0eab00a0_7 : Rule := ⟨.publicActors, "任何单位和个人", "虚报、冒领、截留、挪用国土保护和治理资金", true⟩
theorem rule_205d0eab00a0_7 (xs : List Entry) :
    review check_205d0eab00a0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_205d0eab00a0_7 x :=
  witness _ _
example : tests check_205d0eab00a0_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当为公众参与、监督国土保护和治理提供便利。
县级以上职责
-/
def check_205d0eab00a0_39 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为公众参与、监督国土保护和治理提供便利", false⟩
theorem rule_205d0eab00a0_39 (xs : List Entry) :
    review check_205d0eab00a0_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_205d0eab00a0_39 x :=
  witness _ _
example : tests check_205d0eab00a0_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五十一条（节选）　县级以上人民政府应当按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求。
县级以上职责
-/
def check_ee9f3207d4c1_51 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求", false⟩
theorem rule_ee9f3207d4c1_51 (xs : List Entry) :
    review check_ee9f3207d4c1_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee9f3207d4c1_51 x :=
  witness _ _
example : tests check_ee9f3207d4c1_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十七条（节选）　县级以上人民政府应当加强对河湖、坑塘、沟渠的污染治理，消除黑臭水体。
县级以上职责
-/
def check_81c1a6dd6b79_27 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对河湖、坑塘、沟渠的污染治理，消除黑臭水体", false⟩
theorem rule_81c1a6dd6b79_27 (xs : List Entry) :
    review check_81c1a6dd6b79_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c1a6dd6b79_27 x :=
  witness _ _
example : tests check_81c1a6dd6b79_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十一条（节选）　各级人民政府及其有关部门应当对后期管理情况加强监督管理。
各级职责
-/
def check_81c1a6dd6b79_41 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "对后期管理情况加强监督管理", false⟩
theorem rule_81c1a6dd6b79_41 (xs : List Entry) :
    review check_81c1a6dd6b79_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c1a6dd6b79_41 x :=
  witness _ _
example : tests check_81c1a6dd6b79_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第三十七条（节选）　县级以上人民政府水行政主管部门应当加强用水定额管理，将用水定额作为水资源论证、取水许可、计划用水、节水评价考核的重要依据。
县级以上职责
-/
def check_128de23a49b2_37 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "加强用水定额管理，将用水定额作为水资源论证、取水许可、计划用水、节水评价考核的重要依据", false⟩
theorem rule_128de23a49b2_37 (xs : List Entry) :
    review check_128de23a49b2_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_128de23a49b2_37 x :=
  witness _ _
example : tests check_128de23a49b2_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当为地方金融组织开展相关抵（质）押物融资业务提供便利。
县级以上职责
-/
def check_62e00ae2e86d_23 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为地方金融组织开展相关抵（质）押物融资业务提供便利", false⟩
theorem rule_62e00ae2e86d_23 (xs : List Entry) :
    review check_62e00ae2e86d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62e00ae2e86d_23 x :=
  witness _ _
example : tests check_62e00ae2e86d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十一条（节选）　县级以上人民政府地质矿产行政主管部门应当在每年年初会同有关主管部门，根据地热资源勘查利用开发规划和地热资源开发利用情况，确定当地的热水型地热资源年度开采限额。
县级以上职责
-/
def check_a3371e1abf57_11 : Rule := ⟨.countyUp, "县级以上人民政府地质矿产行政主管部门", "在每年年初会同有关主管部门，根据地热资源勘查利用开发规划和地热资源开发利用情况，确定当地的热水型地热资源年度开采限额", false⟩
theorem rule_a3371e1abf57_11 (xs : List Entry) :
    review check_a3371e1abf57_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3371e1abf57_11 x :=
  witness _ _
example : tests check_a3371e1abf57_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十七条（节选）　县级以上人民政府地质矿产行政主管部门应当对地热资源的开采利用情况进行检查。
县级以上职责
-/
def check_a3371e1abf57_17 : Rule := ⟨.countyUp, "县级以上人民政府地质矿产行政主管部门", "对地热资源的开采利用情况进行检查", false⟩
theorem rule_a3371e1abf57_17 (xs : List Entry) :
    review check_a3371e1abf57_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3371e1abf57_17 x :=
  witness _ _
example : tests check_a3371e1abf57_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第八条（节选）　任何单位或者个人不得为建设单位指定从事地震安全性评价的单位或者专业技术人员。
普遍禁止
-/
def check_55fbc00c655a_8 : Rule := ⟨.publicActors, "任何单位或者个人", "为建设单位指定从事地震安全性评价的单位或者专业技术人员", true⟩
theorem rule_55fbc00c655a_8 (xs : List Entry) :
    review check_55fbc00c655a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55fbc00c655a_8 x :=
  witness _ _
example : tests check_55fbc00c655a_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第十四条（节选）　县级以上人民政府发展和改革、建设、规划、国土资源等有关部门应当将建设工程的抗震设防要求纳入建设项目管理程序。
县级以上职责
-/
def check_55fbc00c655a_14 : Rule := ⟨.countyUp, "县级以上人民政府发展和改革、建设、规划、国土资源等有关部门", "将建设工程的抗震设防要求纳入建设项目管理程序", false⟩
theorem rule_55fbc00c655a_14 (xs : List Entry) :
    review check_55fbc00c655a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55fbc00c655a_14 x :=
  witness _ _
example : tests check_55fbc00c655a_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第六条（节选）　县级以上人民政府应当建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系，按照省人民政府有关规定分地域、场所和单位，有序推进生活垃圾分类管理。
县级以上职责
-/
def check_8b9a2175b1ed_6 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系，按照省人民政府有关规定分地域、场所和单位，有序推进生活垃圾分类管理", false⟩
theorem rule_8b9a2175b1ed_6 (xs : List Entry) :
    review check_8b9a2175b1ed_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_6 x :=
  witness _ _
example : tests check_8b9a2175b1ed_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第九条（节选）　县级以上人民政府应当支持开展生活垃圾分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广，运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平。
县级以上职责
-/
def check_8b9a2175b1ed_9 : Rule := ⟨.countyUp, "县级以上人民政府", "支持开展生活垃圾分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广，运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平", false⟩
theorem rule_8b9a2175b1ed_9 (xs : List Entry) :
    review check_8b9a2175b1ed_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_9 x :=
  witness _ _
example : tests check_8b9a2175b1ed_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十九条（节选）　县级以上人民政府市场监督管理部门和有关部门应当按照各自职责，加强对过度包装的监督管理。
县级以上职责
-/
def check_8b9a2175b1ed_19 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门和有关部门", "按照各自职责，加强对过度包装的监督管理", false⟩
theorem rule_8b9a2175b1ed_19 (xs : List Entry) :
    review check_8b9a2175b1ed_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_19 x :=
  witness _ _
example : tests check_8b9a2175b1ed_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十一条（节选）　县级以上人民政府农业农村、商务等主管部门应当加强对果蔬生产基地、农贸市场、标准化菜市场和超市的管理，推行净菜上市。
县级以上职责
-/
def check_8b9a2175b1ed_21 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、商务等主管部门", "加强对果蔬生产基地、农贸市场、标准化菜市场和超市的管理，推行净菜上市", false⟩
theorem rule_8b9a2175b1ed_21 (xs : List Entry) :
    review check_8b9a2175b1ed_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_21 x :=
  witness _ _
example : tests check_8b9a2175b1ed_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当加强对生活垃圾分类投放管理责任人履行管理责任情况的监督。
乡镇和街道职责
-/
def check_8b9a2175b1ed_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对生活垃圾分类投放管理责任人履行管理责任情况的监督", false⟩
theorem rule_8b9a2175b1ed_28 (xs : List Entry) :
    review check_8b9a2175b1ed_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_28 x :=
  witness _ _
example : tests check_8b9a2175b1ed_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十八条（节选）　县级以上人民政府应当对农村生活垃圾的转运给予财政补助和支持。
县级以上职责
-/
def check_8b9a2175b1ed_38 : Rule := ⟨.countyUp, "县级以上人民政府", "对农村生活垃圾的转运给予财政补助和支持", false⟩
theorem rule_8b9a2175b1ed_38 (xs : List Entry) :
    review check_8b9a2175b1ed_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b9a2175b1ed_38 x :=
  witness _ _
example : tests check_8b9a2175b1ed_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第九条（节选）　各级人民政府应当设立城乡规划委员会，作为本级人民政府城乡规划决策的议事机构。
各级职责
-/
def check_0713ee63705a_9 : Rule := ⟨.localLevels, "各级人民政府", "设立城乡规划委员会，作为本级人民政府城乡规划决策的议事机构", false⟩
theorem rule_0713ee63705a_9 (xs : List Entry) :
    review check_0713ee63705a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0713ee63705a_9 x :=
  witness _ _
example : tests check_0713ee63705a_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十一条（节选）　县级以上人民政府城乡规划主管部门应当健全相关制度，畅通信息渠道，按照政府信息公开的有关规定提供相关信息，认真研究和采纳公众意见、建议。
县级以上职责
-/
def check_0713ee63705a_11 : Rule := ⟨.countyUp, "县级以上人民政府城乡规划主管部门", "健全相关制度，畅通信息渠道，按照政府信息公开的有关规定提供相关信息，认真研究和采纳公众意见、建议", false⟩
theorem rule_0713ee63705a_11 (xs : List Entry) :
    review check_0713ee63705a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0713ee63705a_11 x :=
  witness _ _
example : tests check_0713ee63705a_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十四条（节选）　任何单位和个人不得擅自改变建筑物、构筑物以及其他设施的用途。
普遍禁止
-/
def check_0713ee63705a_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变建筑物、构筑物以及其他设施的用途", true⟩
theorem rule_0713ee63705a_34 (xs : List Entry) :
    review check_0713ee63705a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0713ee63705a_34 x :=
  witness _ _
example : tests check_0713ee63705a_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第八条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当坚持源头预防，将预防纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，减少纠纷的产生。
各级职责
-/
def check_e8c1c5396bf2_8 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、人民法院、人民检察院", "坚持源头预防，将预防纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，减少纠纷的产生", false⟩
theorem rule_e8c1c5396bf2_8 (xs : List Entry) :
    review check_e8c1c5396bf2_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c1c5396bf2_8 x :=
  witness _ _
example : tests check_e8c1c5396bf2_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第九条（节选）　各级人民政府及其有关部门应当结合实际，制定社会稳定风险评估办法并组织实施。
各级职责
-/
def check_e8c1c5396bf2_9 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "结合实际，制定社会稳定风险评估办法并组织实施", false⟩
theorem rule_e8c1c5396bf2_9 (xs : List Entry) :
    review check_e8c1c5396bf2_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c1c5396bf2_9 x :=
  witness _ _
example : tests check_e8c1c5396bf2_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十一条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当加强基层治理，促进多元化解纠纷资源向基层倾斜，充分发挥基层单位和基层群众性自治组织在预防纠纷中的作用。
各级职责
-/
def check_e8c1c5396bf2_11 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、人民法院、人民检察院", "加强基层治理，促进多元化解纠纷资源向基层倾斜，充分发挥基层单位和基层群众性自治组织在预防纠纷中的作用", false⟩
theorem rule_e8c1c5396bf2_11 (xs : List Entry) :
    review check_e8c1c5396bf2_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c1c5396bf2_11 x :=
  witness _ _
example : tests check_e8c1c5396bf2_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十二条（节选）　乡（镇）人民政府、街道办事处应当组织或者协调辖区内公安派出所、司法所、人民法庭、村（居）民委员会和调解组织等化解纠纷力量，开展纠纷预防、排查和化解。
乡镇和街道职责
-/
def check_e8c1c5396bf2_22 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织或者协调辖区内公安派出所、司法所、人民法庭、村（居）民委员会和调解组织等化解纠纷力量，开展纠纷预防、排查和化解", false⟩
theorem rule_e8c1c5396bf2_22 (xs : List Entry) :
    review check_e8c1c5396bf2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c1c5396bf2_22 x :=
  witness _ _
example : tests check_e8c1c5396bf2_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十七条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当运用互联网、大数据、人工智能等技术手段，加强信息化建设，实现在线咨询协商、纠纷化解、监督和信息共享、联网核查，促进多元化解纠纷工作的信息化发展。
各级职责
-/
def check_e8c1c5396bf2_57 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、人民法院、人民检察院", "运用互联网、大数据、人工智能等技术手段，加强信息化建设，实现在线咨询协商、纠纷化解、监督和信息共享、联网核查，促进多元化解纠纷工作的信息化发展", false⟩
theorem rule_e8c1c5396bf2_57 (xs : List Entry) :
    review check_e8c1c5396bf2_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c1c5396bf2_57 x :=
  witness _ _
example : tests check_e8c1c5396bf2_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四条（节选）　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，合理规划城镇布局和工业发展布局，优化产业结构和能源结构，加强生态建设，改善大气环境质量。
县级以上职责
-/
def check_72943cdb3206_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将大气污染防治工作纳入国民经济和社会发展规划，合理规划城镇布局和工业发展布局，优化产业结构和能源结构，加强生态建设，改善大气环境质量", false⟩
theorem rule_72943cdb3206_4 (xs : List Entry) :
    review check_72943cdb3206_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72943cdb3206_4 x :=
  witness _ _
example : tests check_72943cdb3206_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第八条（节选）　县级以上人民政府有关部门应当引导、服务企业事业单位和其他生产经营者，增强大气环境保护意识，采取有效措施，防止和减少大气污染。
县级以上职责
-/
def check_72943cdb3206_8 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "引导、服务企业事业单位和其他生产经营者，增强大气环境保护意识，采取有效措施，防止和减少大气污染", false⟩
theorem rule_72943cdb3206_8 (xs : List Entry) :
    review check_72943cdb3206_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72943cdb3206_8 x :=
  witness _ _
example : tests check_72943cdb3206_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十五条（节选）　县级以上人民政府应当加强城市步行和自行车交通系统建设，引导公众绿色、低碳出行。
县级以上职责
-/
def check_72943cdb3206_45 : Rule := ⟨.countyUp, "县级以上人民政府", "加强城市步行和自行车交通系统建设，引导公众绿色、低碳出行", false⟩
theorem rule_72943cdb3206_45 (xs : List Entry) :
    review check_72943cdb3206_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72943cdb3206_45 x :=
  witness _ _
example : tests check_72943cdb3206_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十三条（节选）　各级人民政府应当引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少燃放烟花爆竹和祭祀烧纸产生的污染。
各级职责
-/
def check_72943cdb3206_53 : Rule := ⟨.localLevels, "各级人民政府", "引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少燃放烟花爆竹和祭祀烧纸产生的污染", false⟩
theorem rule_72943cdb3206_53 (xs : List Entry) :
    review check_72943cdb3206_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72943cdb3206_53 x :=
  witness _ _
example : tests check_72943cdb3206_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第七条（节选）　村（居）民委员会应当依法协助当地人民政府开展学校安全工作。
村居委员会职责
-/
def check_e731cc5329d4_7 : Rule := ⟨.committees, "村（居）民委员会", "依法协助当地人民政府开展学校安全工作", false⟩
theorem rule_e731cc5329d4_7 (xs : List Entry) :
    review check_e731cc5329d4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e731cc5329d4_7 x :=
  witness _ _
example : tests check_e731cc5329d4_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十二条（节选）　乡镇人民政府、街道办事处应当建立学校安全事故调解工作机制，支持、帮助学校处理学校安全事故纠纷。
乡镇和街道职责
-/
def check_e731cc5329d4_62 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立学校安全事故调解工作机制，支持、帮助学校处理学校安全事故纠纷", false⟩
theorem rule_e731cc5329d4_62 (xs : List Entry) :
    review check_e731cc5329d4_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e731cc5329d4_62 x :=
  witness _ _
example : tests check_e731cc5329d4_62 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十一条（节选）　县级以上人民政府教育行政、人力资源社会保障部门应当将安全知识普及纳入国民教育，建立完善中小学安全教育和高危行业职业安全教育体系，将安全生产纳入相关技能考核和就业培训内容。
县级以上职责
-/
def check_16c5d607e5bb_11 : Rule := ⟨.countyUp, "县级以上人民政府教育行政、人力资源社会保障部门", "将安全知识普及纳入国民教育，建立完善中小学安全教育和高危行业职业安全教育体系，将安全生产纳入相关技能考核和就业培训内容", false⟩
theorem rule_16c5d607e5bb_11 (xs : List Entry) :
    review check_16c5d607e5bb_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c5d607e5bb_11 x :=
  witness _ _
example : tests check_16c5d607e5bb_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第五十七条（节选）　县级以上人民政府应当统筹加强安全监管力量，重点充实县（市、区）安全监管执法队伍。
县级以上职责
-/
def check_16c5d607e5bb_57 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹加强安全监管力量，重点充实县（市、区）安全监管执法队伍", false⟩
theorem rule_16c5d607e5bb_57 (xs : List Entry) :
    review check_16c5d607e5bb_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c5d607e5bb_57 x :=
  witness _ _
example : tests check_16c5d607e5bb_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第六十八条（节选）　县级以上人民政府应当推进完善社会化服务体系，建立政府购买安全生产服务制度，支持发展专业化行业组织，为安全生产提供技术支持。
县级以上职责
-/
def check_16c5d607e5bb_68 : Rule := ⟨.countyUp, "县级以上人民政府", "推进完善社会化服务体系，建立政府购买安全生产服务制度，支持发展专业化行业组织，为安全生产提供技术支持", false⟩
theorem rule_16c5d607e5bb_68 (xs : List Entry) :
    review check_16c5d607e5bb_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c5d607e5bb_68 x :=
  witness _ _
example : tests check_16c5d607e5bb_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七十一条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当公布举报电话、信箱、电子邮箱等，建立统一接报、分类处置的举报机制，方便公民、法人和其他组织举报。
县级以上职责
-/
def check_16c5d607e5bb_71 : Rule := ⟨.countyUp, "县级以上人民政府负有安全生产监督管理职责的部门", "公布举报电话、信箱、电子邮箱等，建立统一接报、分类处置的举报机制，方便公民、法人和其他组织举报", false⟩
theorem rule_16c5d607e5bb_71 (xs : List Entry) :
    review check_16c5d607e5bb_71 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c5d607e5bb_71 x :=
  witness _ _
example : tests check_16c5d607e5bb_71 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七十九条（节选）　任何单位和个人不得阻挠和干涉对生产安全事故的依法调查处理。
普遍禁止
-/
def check_16c5d607e5bb_79 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠和干涉对生产安全事故的依法调查处理", true⟩
theorem rule_16c5d607e5bb_79 (xs : List Entry) :
    review check_16c5d607e5bb_79 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c5d607e5bb_79 x :=
  witness _ _
example : tests check_16c5d607e5bb_79 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_111af4b3a8ea_50 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_111af4b3a8ea_50 (xs : List Entry) :
    review check_111af4b3a8ea_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_111af4b3a8ea_50 x :=
  witness _ _
example : tests check_111af4b3a8ea_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二条（节选）　县级以上人民政府应当依法建立义务教育经费保障机制。
县级以上职责
-/
def check_f9114d1f9da8_2 : Rule := ⟨.countyUp, "县级以上人民政府", "依法建立义务教育经费保障机制", false⟩
theorem rule_f9114d1f9da8_2 (xs : List Entry) :
    review check_f9114d1f9da8_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9114d1f9da8_2 x :=
  witness _ _
example : tests check_f9114d1f9da8_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十九条（节选）　任何单位和个人不得在学校周围设置营业性娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所。
普遍禁止
-/
def check_f9114d1f9da8_19 : Rule := ⟨.publicActors, "任何单位和个人", "在学校周围设置营业性娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所", true⟩
theorem rule_f9114d1f9da8_19 (xs : List Entry) :
    review check_f9114d1f9da8_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9114d1f9da8_19 x :=
  witness _ _
example : tests check_f9114d1f9da8_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_ba99343dfed8_10 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_ba99343dfed8_10 (xs : List Entry) :
    review check_ba99343dfed8_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba99343dfed8_10 x :=
  witness _ _
example : tests check_ba99343dfed8_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第五条（节选）　各级人民政府应当按照国家和本省有关规定，建立健全农业技术推广机构。
各级职责
-/
def check_f2771b2e03d4_5 : Rule := ⟨.localLevels, "各级人民政府", "按照国家和本省有关规定，建立健全农业技术推广机构", false⟩
theorem rule_f2771b2e03d4_5 (xs : List Entry) :
    review check_f2771b2e03d4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2771b2e03d4_5 x :=
  witness _ _
example : tests check_f2771b2e03d4_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第三条（节选）　任何组织和个人不得干涉他人学习和使用国家通用语言文字。
普遍禁止
-/
def check_e8c2bda906c2_3 : Rule := ⟨.publicActors, "任何组织和个人", "干涉他人学习和使用国家通用语言文字", true⟩
theorem rule_e8c2bda906c2_3 (xs : List Entry) :
    review check_e8c2bda906c2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8c2bda906c2_3 x :=
  witness _ _
example : tests check_e8c2bda906c2_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第二十五条（节选）　县级以上人民政府人力资源和社会保障、教育等行政部门应当发挥人力资源市场信息网络作用，为高等学校毕业生提供综合就业指导服务。
县级以上职责
-/
def check_72cbf271705b_25 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障、教育等行政部门", "发挥人力资源市场信息网络作用，为高等学校毕业生提供综合就业指导服务", false⟩
theorem rule_72cbf271705b_25 (xs : List Entry) :
    review check_72cbf271705b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72cbf271705b_25 x :=
  witness _ _
example : tests check_72cbf271705b_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十九条（节选）　任何组织和个人不得非法注销工会依法开立的银行账户。
普遍禁止
-/
def check_a3679e52960b_39 : Rule := ⟨.publicActors, "任何组织和个人", "非法注销工会依法开立的银行账户", true⟩
theorem rule_a3679e52960b_39 (xs : List Entry) :
    review check_a3679e52960b_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3679e52960b_39 x :=
  witness _ _
example : tests check_a3679e52960b_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当鼓励、扶持归侨、侨眷自主创业或者自谋职业。
县级以上职责
-/
def check_5f2a07c0d2c5_9 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "鼓励、扶持归侨、侨眷自主创业或者自谋职业", false⟩
theorem rule_5f2a07c0d2c5_9 (xs : List Entry) :
    review check_5f2a07c0d2c5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f2a07c0d2c5_9 x :=
  witness _ _
example : tests check_5f2a07c0d2c5_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十五条（节选）　任何单位或者个人不得涂改、伪造、变造或者转让文物销售专用标识。
普遍禁止
-/
def check_b2b559d2d279_45 : Rule := ⟨.publicActors, "任何单位或者个人", "涂改、伪造、变造或者转让文物销售专用标识", true⟩
theorem rule_b2b559d2d279_45 (xs : List Entry) :
    review check_b2b559d2d279_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2b559d2d279_45 x :=
  witness _ _
example : tests check_b2b559d2d279_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第四条（节选）　各级人民政府应当采取组织措施，协调有关部门做好未成年人的保护工作。
各级职责
-/
def check_49adac10ca29_4 : Rule := ⟨.localLevels, "各级人民政府", "采取组织措施，协调有关部门做好未成年人的保护工作", false⟩
theorem rule_49adac10ca29_4 (xs : List Entry) :
    review check_49adac10ca29_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49adac10ca29_4 x :=
  witness _ _
example : tests check_49adac10ca29_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第八条（节选）　任何单位和个人不得以任何形式和借口让未成年学生参与计划生育、征购粮棉、收提留款等行政工作。
普遍禁止
-/
def check_49adac10ca29_8 : Rule := ⟨.publicActors, "任何单位和个人", "以任何形式和借口让未成年学生参与计划生育、征购粮棉、收提留款等行政工作", true⟩
theorem rule_49adac10ca29_8 (xs : List Entry) :
    review check_49adac10ca29_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49adac10ca29_8 x :=
  witness _ _
example : tests check_49adac10ca29_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第四十条（节选）　各级人民政府和有关部门应当将投资少、销路稳定、适合残疾人生产、经营的产品和项目，优先安排或者调剂给残疾人福利企业生产或者经营，并确定某些产品由其专产。
各级职责
-/
def check_cfdf99c13294_40 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "将投资少、销路稳定、适合残疾人生产、经营的产品和项目，优先安排或者调剂给残疾人福利企业生产或者经营，并确定某些产品由其专产", false⟩
theorem rule_cfdf99c13294_40 (xs : List Entry) :
    review check_cfdf99c13294_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfdf99c13294_40 x :=
  witness _ _
example : tests check_cfdf99c13294_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第五十四条（节选）　县级以上人民政府应当对缴纳社会保险个人承担部分有困难的残疾职工给予社会保险补贴。
县级以上职责
-/
def check_cfdf99c13294_54 : Rule := ⟨.countyUp, "县级以上人民政府", "对缴纳社会保险个人承担部分有困难的残疾职工给予社会保险补贴", false⟩
theorem rule_cfdf99c13294_54 (xs : List Entry) :
    review check_cfdf99c13294_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfdf99c13294_54 x :=
  witness _ _
example : tests check_cfdf99c13294_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第六条（节选）　任何组织或者个人不得侵占、损毁或者擅自移动气象探测设施、气象信息专用传输设施以及气象专用技术装备等气象设施。
普遍禁止
-/
def check_39d6bb55eb58_6 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、损毁或者擅自移动气象探测设施、气象信息专用传输设施以及气象专用技术装备等气象设施", true⟩
theorem rule_39d6bb55eb58_6 (xs : List Entry) :
    review check_39d6bb55eb58_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39d6bb55eb58_6 x :=
  witness _ _
example : tests check_39d6bb55eb58_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十八条（节选）　县级以上人民政府应当加强水源、水环境的保护，并根据划定的饮用水水源保护区范围，采取措施，防止水源枯竭和水体污染，保证居民饮用水安全。
县级以上职责
-/
def check_68cbbe0d7045_18 : Rule := ⟨.countyUp, "县级以上人民政府", "加强水源、水环境的保护，并根据划定的饮用水水源保护区范围，采取措施，防止水源枯竭和水体污染，保证居民饮用水安全", false⟩
theorem rule_68cbbe0d7045_18 (xs : List Entry) :
    review check_68cbbe0d7045_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68cbbe0d7045_18 x :=
  witness _ _
example : tests check_68cbbe0d7045_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第三条（节选）　县级以上人民政府必须加强对矿山安全工作的领导，督促有关部门和矿山企业贯彻实施矿山安全法律、法规。
县级以上职责
-/
def check_c27ae4528192_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对矿山安全工作的领导，督促有关部门和矿山企业贯彻实施矿山安全法律、法规", false⟩
theorem rule_c27ae4528192_3 (xs : List Entry) :
    review check_c27ae4528192_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c27ae4528192_3 x :=
  witness _ _
example : tests check_c27ae4528192_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十九条（节选）　任何单位和个人不得拒绝、阻碍矿山安全监督员依法行使职权。
普遍禁止
-/
def check_c27ae4528192_19 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍矿山安全监督员依法行使职权", true⟩
theorem rule_c27ae4528192_19 (xs : List Entry) :
    review check_c27ae4528192_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c27ae4528192_19 x :=
  witness _ _
example : tests check_c27ae4528192_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第八条（节选）　任何组织和个人不得私分、挪用、截留或者侵占红十字会的财产。
普遍禁止
-/
def check_a338067dce67_8 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占红十字会的财产", true⟩
theorem rule_a338067dce67_8 (xs : List Entry) :
    review check_a338067dce67_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a338067dce67_8 x :=
  witness _ _
example : tests check_a338067dce67_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十条（节选）　各级人民政府应当保证实施防洪规划和防洪工程、水毁工程修复年度计划所需的资金。
各级职责
-/
def check_b1dc87ef592f_40 : Rule := ⟨.localLevels, "各级人民政府", "保证实施防洪规划和防洪工程、水毁工程修复年度计划所需的资金", false⟩
theorem rule_b1dc87ef592f_40 (xs : List Entry) :
    review check_b1dc87ef592f_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1dc87ef592f_40 x :=
  witness _ _
example : tests check_b1dc87ef592f_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第五条（节选）　县级以上人民政府及其人力资源和社会保障部门、安全生产主管部门以及其他有关部门应当支持工会开展劳动法律监督。
县级以上职责
-/
def check_2d720dfe8d41_5 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源和社会保障部门、安全生产主管部门以及其他有关部门", "支持工会开展劳动法律监督", false⟩
theorem rule_2d720dfe8d41_5 (xs : List Entry) :
    review check_2d720dfe8d41_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d720dfe8d41_5 x :=
  witness _ _
example : tests check_2d720dfe8d41_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第二十七条（节选）　县级以上人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门应当与同级工会建立劳动法律监督协作机制，通报情况，定期会商，开展合作。
县级以上职责
-/
def check_2d720dfe8d41_27 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门", "与同级工会建立劳动法律监督协作机制，通报情况，定期会商，开展合作", false⟩
theorem rule_2d720dfe8d41_27 (xs : List Entry) :
    review check_2d720dfe8d41_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d720dfe8d41_27 x :=
  witness _ _
example : tests check_2d720dfe8d41_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第二十九条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当推动建立健全家庭、学校、社会、网络、政府、司法相结合的未成年人综合保护体系，构筑良好社会环境，保护未成年人身心健康。
各级职责
-/
def check_64f30e7d3c81_29 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "推动建立健全家庭、学校、社会、网络、政府、司法相结合的未成年人综合保护体系，构筑良好社会环境，保护未成年人身心健康", false⟩
theorem rule_64f30e7d3c81_29 (xs : List Entry) :
    review check_64f30e7d3c81_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64f30e7d3c81_29 x :=
  witness _ _
example : tests check_64f30e7d3c81_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十一条（节选）　各级人民政府及有关部门、平安建设主管机关应当建立健全城乡基层治理体系，加强市域社会治理能力建设，推进建设平安校园、平安医院、平安企业、平安小区、平安家庭，组织动员社会力量参与平安建设工作。
各级职责
-/
def check_64f30e7d3c81_51 : Rule := ⟨.localLevels, "各级人民政府及有关部门、平安建设主管机关", "建立健全城乡基层治理体系，加强市域社会治理能力建设，推进建设平安校园、平安医院、平安企业、平安小区、平安家庭，组织动员社会力量参与平安建设工作", false⟩
theorem rule_64f30e7d3c81_51 (xs : List Entry) :
    review check_64f30e7d3c81_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64f30e7d3c81_51 x :=
  witness _ _
example : tests check_64f30e7d3c81_51 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十二条（节选）　县级以上人民政府征兵办公室应当组织公安机关对负责政治考核的工作人员进行业务培训。
县级以上职责
-/
def check_e6db9c955604_32 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "组织公安机关对负责政治考核的工作人员进行业务培训", false⟩
theorem rule_e6db9c955604_32 (xs : List Entry) :
    review check_e6db9c955604_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6db9c955604_32 x :=
  witness _ _
example : tests check_e6db9c955604_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十一条（节选）　县级以上人民政府征兵办公室应当严格执行廉洁征兵制度，落实公开公示要求，发挥廉洁征兵监督员作用，畅通投诉、举报渠道，及时发现、受理违规违纪问题。
县级以上职责
-/
def check_e6db9c955604_41 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "严格执行廉洁征兵制度，落实公开公示要求，发挥廉洁征兵监督员作用，畅通投诉、举报渠道，及时发现、受理违规违纪问题", false⟩
theorem rule_e6db9c955604_41 (xs : List Entry) :
    review check_e6db9c955604_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6db9c955604_41 x :=
  witness _ _
example : tests check_e6db9c955604_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十条（节选）　县级以上人民政府应当建立政府购买法律服务机制，将律师担任党政机关和人民团体法律顾问、办理涉法涉诉信访等事项列入政府购买服务目录，并列入年度财政预算。
县级以上职责
-/
def check_bc4e25ffa328_30 : Rule := ⟨.countyUp, "县级以上人民政府", "建立政府购买法律服务机制，将律师担任党政机关和人民团体法律顾问、办理涉法涉诉信访等事项列入政府购买服务目录，并列入年度财政预算", false⟩
theorem rule_bc4e25ffa328_30 (xs : List Entry) :
    review check_bc4e25ffa328_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc4e25ffa328_30 x :=
  witness _ _
example : tests check_bc4e25ffa328_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第七条（节选）　任何组织和个人不得侵犯散居少数民族公民的合法权利。
普遍禁止
-/
def check_3a2385d78f22_7 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯散居少数民族公民的合法权利", true⟩
theorem rule_3a2385d78f22_7 (xs : List Entry) :
    review check_3a2385d78f22_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2385d78f22_7 x :=
  witness _ _
example : tests check_3a2385d78f22_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第九条（节选）　县级以上人民政府及其有关部门、县级以上网信部门和省通信管理部门应当按照技术先进、适度超前、安全可靠、覆盖城乡、服务便捷的原则，建立和完善数字基础设施体系，重点统筹通信网络基础设施、新技术基础设施、算力基础设施等建设，推进传统基础设施的数字化改造。
县级以上职责
-/
def check_85c95cf21135_9 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、县级以上网信部门和省通信管理部门", "按照技术先进、适度超前、安全可靠、覆盖城乡、服务便捷的原则，建立和完善数字基础设施体系，重点统筹通信网络基础设施、新技术基础设施、算力基础设施等建设，推进传统基础设施的数字化改造", false⟩
theorem rule_85c95cf21135_9 (xs : List Entry) :
    review check_85c95cf21135_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_9 x :=
  witness _ _
example : tests check_85c95cf21135_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
