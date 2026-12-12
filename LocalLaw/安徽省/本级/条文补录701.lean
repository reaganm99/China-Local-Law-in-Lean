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

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第二十六条（节选）　县级以上人民政府及有关部门应当支持人力资源服务业发展，集聚海内外科技人才，并按照规定给予人力资源服务机构奖补。
县级以上职责
-/
def check_409956503a72_26 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "支持人力资源服务业发展，集聚海内外科技人才，并按照规定给予人力资源服务机构奖补", false⟩
theorem rule_409956503a72_26 (xs : List Entry) :
    review check_409956503a72_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_409956503a72_26 x :=
  witness _ _
example : tests check_409956503a72_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第四十条（节选）　县级以上人民政府应当推动融资服务平台建设，为科技型企业提供投融资对接服务。
县级以上职责
-/
def check_409956503a72_40 : Rule := ⟨.countyUp, "县级以上人民政府", "推动融资服务平台建设，为科技型企业提供投融资对接服务", false⟩
theorem rule_409956503a72_40 (xs : List Entry) :
    review check_409956503a72_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_409956503a72_40 x :=
  witness _ _
example : tests check_409956503a72_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三条（节选）　县级以上人民政府应当大力发展中医药事业，贯彻中西医并重的方针，建立符合中医药特点的管理制度。
县级以上职责
-/
def check_bf5cddcf6d71_3 : Rule := ⟨.countyUp, "县级以上人民政府", "大力发展中医药事业，贯彻中西医并重的方针，建立符合中医药特点的管理制度", false⟩
theorem rule_bf5cddcf6d71_3 (xs : List Entry) :
    review check_bf5cddcf6d71_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf5cddcf6d71_3 x :=
  witness _ _
example : tests check_bf5cddcf6d71_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第四十九条（节选）　县级以上人民政府科学技术、市场监督管理等部门应当加强中医药科研成果、独特诊疗技术和工艺等中医药知识产权的保护，落实科技创新人员激励政策，完善成果转化与评价机制，推进中医药科技成果产出和转化应用。
县级以上职责
-/
def check_bf5cddcf6d71_49 : Rule := ⟨.countyUp, "县级以上人民政府科学技术、市场监督管理等部门", "加强中医药科研成果、独特诊疗技术和工艺等中医药知识产权的保护，落实科技创新人员激励政策，完善成果转化与评价机制，推进中医药科技成果产出和转化应用", false⟩
theorem rule_bf5cddcf6d71_49 (xs : List Entry) :
    review check_bf5cddcf6d71_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf5cddcf6d71_49 x :=
  witness _ _
example : tests check_bf5cddcf6d71_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第五条（节选）　县级以上人民政府发展改革、医疗保障、教育、卫生健康、交通运输等其他相关部门应当在各自的职责范围内做好价格管理有关工作。
县级以上职责
-/
def check_5ab207dc2548_5 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、医疗保障、教育、卫生健康、交通运输等其他相关部门", "在各自的职责范围内做好价格管理有关工作", false⟩
theorem rule_5ab207dc2548_5 (xs : List Entry) :
    review check_5ab207dc2548_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ab207dc2548_5 x :=
  witness _ _
example : tests check_5ab207dc2548_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十一条（节选）　县级以上人民政府工业和信息化主管部门、其他有关部门应当定期公布支持企业技术改造政策目录清单，加强政策宣传解读和动态更新，并按照规定做到优惠政策精准直达、免申即享、即申即享。
县级以上职责
-/
def check_df579f29d354_21 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化主管部门、其他有关部门", "定期公布支持企业技术改造政策目录清单，加强政策宣传解读和动态更新，并按照规定做到优惠政策精准直达、免申即享、即申即享", false⟩
theorem rule_df579f29d354_21 (xs : List Entry) :
    review check_df579f29d354_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df579f29d354_21 x :=
  witness _ _
example : tests check_df579f29d354_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十五条（节选）　县级以上人民政府应当鼓励、引导社会资本参与企业技术改造。
县级以上职责
-/
def check_df579f29d354_25 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励、引导社会资本参与企业技术改造", false⟩
theorem rule_df579f29d354_25 (xs : List Entry) :
    review check_df579f29d354_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df579f29d354_25 x :=
  witness _ _
example : tests check_df579f29d354_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十八条（节选）　县级以上人民政府应当根据企业发展需要强化职业教育，为企业技术改造和产业升级培养高素质的技能型人才。
县级以上职责
-/
def check_df579f29d354_28 : Rule := ⟨.countyUp, "县级以上人民政府", "根据企业发展需要强化职业教育，为企业技术改造和产业升级培养高素质的技能型人才", false⟩
theorem rule_df579f29d354_28 (xs : List Entry) :
    review check_df579f29d354_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df579f29d354_28 x :=
  witness _ _
example : tests check_df579f29d354_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第三条（节选）　县级以上地方人民政府监察、审计、财政、价格、法制等有关部门应当按照各自职责，做好企业负担监督管理工作。
县级以上职责
-/
def check_638c84fa5d80_3 : Rule := ⟨.countyUp, "县级以上地方人民政府监察、审计、财政、价格、法制等有关部门", "按照各自职责，做好企业负担监督管理工作", false⟩
theorem rule_638c84fa5d80_3 (xs : List Entry) :
    review check_638c84fa5d80_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_638c84fa5d80_3 x :=
  witness _ _
example : tests check_638c84fa5d80_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照职责分工，做好优化营商环境的相关工作。
县级以上职责
-/
def check_7582db11e014_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，做好优化营商环境的相关工作", false⟩
theorem rule_7582db11e014_5 (xs : List Entry) :
    review check_7582db11e014_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7582db11e014_5 x :=
  witness _ _
example : tests check_7582db11e014_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第七条（节选）　各级人民政府应当结合改革需要、承接条件和先行先试授权等情况，依法赋予或者调整有关单位管理权限。
各级职责
-/
def check_7582db11e014_7 : Rule := ⟨.localLevels, "各级人民政府", "结合改革需要、承接条件和先行先试授权等情况，依法赋予或者调整有关单位管理权限", false⟩
theorem rule_7582db11e014_7 (xs : List Entry) :
    review check_7582db11e014_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7582db11e014_7 x :=
  witness _ _
example : tests check_7582db11e014_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十七条（节选）　县级以上人民政府有关部门应当优化市场主体注销办理流程。
县级以上职责
-/
def check_7582db11e014_17 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "优化市场主体注销办理流程", false⟩
theorem rule_7582db11e014_17 (xs : List Entry) :
    review check_7582db11e014_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7582db11e014_17 x :=
  witness _ _
example : tests check_7582db11e014_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第二十九条（节选）　县级以上人民政府交通运输、市场监管等部门应当按照各自职责加强对货运收费的监管、指导，监督落实收费公示和明码标价制度，取消无依据、无实质服务内容的收费项目。
县级以上职责
-/
def check_7582db11e014_29 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、市场监管等部门", "按照各自职责加强对货运收费的监管、指导，监督落实收费公示和明码标价制度，取消无依据、无实质服务内容的收费项目", false⟩
theorem rule_7582db11e014_29 (xs : List Entry) :
    review check_7582db11e014_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7582db11e014_29 x :=
  witness _ _
example : tests check_7582db11e014_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十二条（节选）　各级人民政府和有关部门应当完善防范化解拖欠中小企业账款长效机制，建立拖欠账款定期披露、劝告指导、主动执法制度，健全拖欠账款清理与审计、督查、巡视等制度的常态化对接机制，完善拖欠账款投诉处理和信用监督机制，加强对恶意拖欠账款案例的曝光。
各级职责
-/
def check_7582db11e014_32 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善防范化解拖欠中小企业账款长效机制，建立拖欠账款定期披露、劝告指导、主动执法制度，健全拖欠账款清理与审计、督查、巡视等制度的常态化对接机制，完善拖欠账款投诉处理和信用监督机制，加强对恶意拖欠账款案例的曝光", false⟩
theorem rule_7582db11e014_32 (xs : List Entry) :
    review check_7582db11e014_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7582db11e014_32 x :=
  witness _ _
example : tests check_7582db11e014_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第九条（节选）　各级人民政府、有关部门应当加强传统村落保护传承利用的宣传，普及传统村落保护传承利用知识，增强全民保护传承利用传统村落意识。
各级职责
-/
def check_83b51928d353_9 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "加强传统村落保护传承利用的宣传，普及传统村落保护传承利用知识，增强全民保护传承利用传统村落意识", false⟩
theorem rule_83b51928d353_9 (xs : List Entry) :
    review check_83b51928d353_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83b51928d353_9 x :=
  witness _ _
example : tests check_83b51928d353_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十二条（节选）　县级以上人民政府应当支持具有较高保护价值的安徽省传统村落申报中国传统村落。
县级以上职责
-/
def check_83b51928d353_12 : Rule := ⟨.countyUp, "县级以上人民政府", "支持具有较高保护价值的安徽省传统村落申报中国传统村落", false⟩
theorem rule_83b51928d353_12 (xs : List Entry) :
    review check_83b51928d353_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83b51928d353_12 x :=
  witness _ _
example : tests check_83b51928d353_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十四条（节选）　任何单位和个人不得违反村庄规划、传统村落保护规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌。
普遍禁止
-/
def check_83b51928d353_24 : Rule := ⟨.publicActors, "任何单位和个人", "违反村庄规划、传统村落保护规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌", true⟩
theorem rule_83b51928d353_24 (xs : List Entry) :
    review check_83b51928d353_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83b51928d353_24 x :=
  witness _ _
example : tests check_83b51928d353_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三十七条（节选）　县级以上人民政府应当在政策、资金、基础设施建设等方面，按照相关规定优先支持集中连片保护利用的传统村落。
县级以上职责
-/
def check_83b51928d353_37 : Rule := ⟨.countyUp, "县级以上人民政府", "在政策、资金、基础设施建设等方面，按照相关规定优先支持集中连片保护利用的传统村落", false⟩
theorem rule_83b51928d353_37 (xs : List Entry) :
    review check_83b51928d353_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83b51928d353_37 x :=
  witness _ _
example : tests check_83b51928d353_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照职责分工，做好促进革命老区振兴发展相关工作。
县级以上职责
-/
def check_29a923e2d56e_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照职责分工，做好促进革命老区振兴发展相关工作", false⟩
theorem rule_29a923e2d56e_5 (xs : List Entry) :
    review check_29a923e2d56e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29a923e2d56e_5 x :=
  witness _ _
example : tests check_29a923e2d56e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十九条（节选）　任何单位或者个人不得挪用、侵占、截留。
普遍禁止
-/
def check_7e7f5cd456b2_39 : Rule := ⟨.publicActors, "任何单位或者个人", "挪用、侵占、截留", true⟩
theorem rule_7e7f5cd456b2_39 (xs : List Entry) :
    review check_7e7f5cd456b2_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e7f5cd456b2_39 x :=
  witness _ _
example : tests check_7e7f5cd456b2_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十五条（节选）　县级以上人民政府有关部门应当提供便利。
县级以上职责
-/
def check_7e7f5cd456b2_45 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "提供便利", false⟩
theorem rule_7e7f5cd456b2_45 (xs : List Entry) :
    review check_7e7f5cd456b2_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e7f5cd456b2_45 x :=
  witness _ _
example : tests check_7e7f5cd456b2_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好发展散装水泥、预拌混凝土和预拌砂浆的有关工作。
县级以上职责
-/
def check_ac211aa3058c_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好发展散装水泥、预拌混凝土和预拌砂浆的有关工作", false⟩
theorem rule_ac211aa3058c_6 (xs : List Entry) :
    review check_ac211aa3058c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac211aa3058c_6 x :=
  witness _ _
example : tests check_ac211aa3058c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十七条（节选）　县级以上人民政府环境保护和市容卫生管理等部门应当加强对施工现场的监督检查。
县级以上职责
-/
def check_ac211aa3058c_27 : Rule := ⟨.countyUp, "县级以上人民政府环境保护和市容卫生管理等部门", "加强对施工现场的监督检查", false⟩
theorem rule_ac211aa3058c_27 (xs : List Entry) :
    review check_ac211aa3058c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac211aa3058c_27 x :=
  witness _ _
example : tests check_ac211aa3058c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四条（节选）　县级以上人民政府应当加强科技、教育、经济和信息化、财政、国有资产管理、审计、投资、税收、人才、产业、金融、知识产权、政府采购、环境保护、军民融合等政策协同，合理安排科技成果转化财政资金投入，鼓励、引导社会资金投入，推动科技成果转化资金投入的多元化。
县级以上职责
-/
def check_b856d81d772a_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强科技、教育、经济和信息化、财政、国有资产管理、审计、投资、税收、人才、产业、金融、知识产权、政府采购、环境保护、军民融合等政策协同，合理安排科技成果转化财政资金投入，鼓励、引导社会资金投入，推动科技成果转化资金投入的多元化", false⟩
theorem rule_b856d81d772a_4 (xs : List Entry) :
    review check_b856d81d772a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b856d81d772a_4 x :=
  witness _ _
example : tests check_b856d81d772a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三十四条（节选）　任何单位和个人不得侵占他人科技成果，侵犯他人合法权益。
普遍禁止
-/
def check_b856d81d772a_34 : Rule := ⟨.publicActors, "任何单位和个人", "侵占他人科技成果，侵犯他人合法权益", true⟩
theorem rule_b856d81d772a_34 (xs : List Entry) :
    review check_b856d81d772a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b856d81d772a_34 x :=
  witness _ _
example : tests check_b856d81d772a_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十一条（节选）　县级以上人民政府市场监管、农业农村部门应当指导茶叶生产经营者按照标准开展生产经营，提高茶产品整体质量。
县级以上职责
-/
def check_0bfba7b0e29b_31 : Rule := ⟨.countyUp, "县级以上人民政府市场监管、农业农村部门", "指导茶叶生产经营者按照标准开展生产经营，提高茶产品整体质量", false⟩
theorem rule_0bfba7b0e29b_31 (xs : List Entry) :
    review check_0bfba7b0e29b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_31 x :=
  witness _ _
example : tests check_0bfba7b0e29b_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十二条（节选）　县级以上人民政府及其农业农村、市场监管等部门应当建立健全茶品牌运营服务制度，完善茶叶区域公用品牌、企业品牌和产品品牌培育、推介、保护机制，鼓励传统名茶产区茶叶生产经营者统一规范使用品牌专用标识，增强茶品牌市场竞争力。
县级以上职责
-/
def check_0bfba7b0e29b_32 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、市场监管等部门", "建立健全茶品牌运营服务制度，完善茶叶区域公用品牌、企业品牌和产品品牌培育、推介、保护机制，鼓励传统名茶产区茶叶生产经营者统一规范使用品牌专用标识，增强茶品牌市场竞争力", false⟩
theorem rule_0bfba7b0e29b_32 (xs : List Entry) :
    review check_0bfba7b0e29b_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_32 x :=
  witness _ _
example : tests check_0bfba7b0e29b_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十五条（节选）　县级以上人民政府交通运输、文化和旅游等部门应当支持茶行业组织、茶叶生产经营者在机场、高铁站、高速公路服务区、酒店、商场、旅游景区等场所开设营销中心、茶空间、茶集市等，推广茶产品，宣传茶品牌。
县级以上职责
-/
def check_0bfba7b0e29b_35 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、文化和旅游等部门", "支持茶行业组织、茶叶生产经营者在机场、高铁站、高速公路服务区、酒店、商场、旅游景区等场所开设营销中心、茶空间、茶集市等，推广茶产品，宣传茶品牌", false⟩
theorem rule_0bfba7b0e29b_35 (xs : List Entry) :
    review check_0bfba7b0e29b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_35 x :=
  witness _ _
example : tests check_0bfba7b0e29b_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十六条（节选）　县级以上人民政府市场监管、农业农村、公安等部门应当加强茶品牌的保护，依法查处侵犯地理标志、注册商标等知识产权违法行为，推动开展区域执法协作和维权援助，维护茶叶市场秩序。
县级以上职责
-/
def check_0bfba7b0e29b_36 : Rule := ⟨.countyUp, "县级以上人民政府市场监管、农业农村、公安等部门", "加强茶品牌的保护，依法查处侵犯地理标志、注册商标等知识产权违法行为，推动开展区域执法协作和维权援助，维护茶叶市场秩序", false⟩
theorem rule_0bfba7b0e29b_36 (xs : List Entry) :
    review check_0bfba7b0e29b_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_36 x :=
  witness _ _
example : tests check_0bfba7b0e29b_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十一条（节选）　县级以上人民政府农业农村、人力资源社会保障等部门应当加强对茶产业科研人才、技术推广人才、技能人才的培养，建立健全科技成果转化收益分配机制，支持举办茶产业职业技能大赛。
县级以上职责
-/
def check_0bfba7b0e29b_41 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、人力资源社会保障等部门", "加强对茶产业科研人才、技术推广人才、技能人才的培养，建立健全科技成果转化收益分配机制，支持举办茶产业职业技能大赛", false⟩
theorem rule_0bfba7b0e29b_41 (xs : List Entry) :
    review check_0bfba7b0e29b_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_41 x :=
  witness _ _
example : tests check_0bfba7b0e29b_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十二条（节选）　县级以上人民政府工业和信息化、科技等部门应当支持符合条件的茶叶企业申报高新技术企业、专精特新中小企业。
县级以上职责
-/
def check_0bfba7b0e29b_42 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、科技等部门", "支持符合条件的茶叶企业申报高新技术企业、专精特新中小企业", false⟩
theorem rule_0bfba7b0e29b_42 (xs : List Entry) :
    review check_0bfba7b0e29b_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_42 x :=
  witness _ _
example : tests check_0bfba7b0e29b_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十三条（节选）　县级以上人民政府农业农村、文化和旅游等部门应当加强茶文化资源的保护利用，挖掘茶文化丰富内涵，传承茶艺、茶理、茶道等非物质文化遗产，讲好茶故事，弘扬茶文化。
县级以上职责
-/
def check_0bfba7b0e29b_43 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、文化和旅游等部门", "加强茶文化资源的保护利用，挖掘茶文化丰富内涵，传承茶艺、茶理、茶道等非物质文化遗产，讲好茶故事，弘扬茶文化", false⟩
theorem rule_0bfba7b0e29b_43 (xs : List Entry) :
    review check_0bfba7b0e29b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_43 x :=
  witness _ _
example : tests check_0bfba7b0e29b_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十四条（节选）　县级以上人民政府农业农村、文化和旅游等部门应当挖掘茶文化遗产资源及背后蕴含的历史典故、风土人情、茶俗礼仪，整理茶史、茶歌、茶技、茶人、茶学科等茶文化相关资料、遗存，修缮保护古茶园、古茶道、古茶坊、古茶号等茶文化遗址。
县级以上职责
-/
def check_0bfba7b0e29b_44 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、文化和旅游等部门", "挖掘茶文化遗产资源及背后蕴含的历史典故、风土人情、茶俗礼仪，整理茶史、茶歌、茶技、茶人、茶学科等茶文化相关资料、遗存，修缮保护古茶园、古茶道、古茶坊、古茶号等茶文化遗址", false⟩
theorem rule_0bfba7b0e29b_44 (xs : List Entry) :
    review check_0bfba7b0e29b_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_44 x :=
  witness _ _
example : tests check_0bfba7b0e29b_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十六条（节选）　县级以上人民政府农业农村、文化和旅游、教育等部门应当支持茶产业与乡村旅游、休闲度假、健康养生、研学旅行等产业融合发展，打造茶文旅精品线路、精品园区、特色小镇，培育茶文旅融合新业态，提升茶文旅服务品质和消费体验。
县级以上职责
-/
def check_0bfba7b0e29b_46 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、文化和旅游、教育等部门", "支持茶产业与乡村旅游、休闲度假、健康养生、研学旅行等产业融合发展，打造茶文旅精品线路、精品园区、特色小镇，培育茶文旅融合新业态，提升茶文旅服务品质和消费体验", false⟩
theorem rule_0bfba7b0e29b_46 (xs : List Entry) :
    review check_0bfba7b0e29b_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bfba7b0e29b_46 x :=
  witness _ _
example : tests check_0bfba7b0e29b_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十五条（节选）　任何单位和个人不得非法获取、披露、出售所采集的信息或者以其他非法方式将获取的信息提供给他人。
普遍禁止
-/
def check_37bd207a107a_55 : Rule := ⟨.publicActors, "任何单位和个人", "非法获取、披露、出售所采集的信息或者以其他非法方式将获取的信息提供给他人", true⟩
theorem rule_37bd207a107a_55 (xs : List Entry) :
    review check_37bd207a107a_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37bd207a107a_55 x :=
  witness _ _
example : tests check_37bd207a107a_55 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第四条（节选）　县级以上人民政府应当将公共文化服务纳入国民经济和社会发展规划。
县级以上职责
-/
def check_295adec6670b_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将公共文化服务纳入国民经济和社会发展规划", false⟩
theorem rule_295adec6670b_4 (xs : List Entry) :
    review check_295adec6670b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_295adec6670b_4 x :=
  witness _ _
example : tests check_295adec6670b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第八条（节选）　县级以上人民政府应当将公共文化设施建设纳入国土空间规划，根据国家和省基本公共文化服务标准，结合当地经济社会发展水平、人口分布和结构、环境条件、文化特色以及公共文化事业发展需要，合理确定本行政区域内公共文化设施的种类、数量、规模和布局，形成场馆服务、流动服务和数字服务相结合的公共文化设施网络。
县级以上职责
-/
def check_295adec6670b_8 : Rule := ⟨.countyUp, "县级以上人民政府", "将公共文化设施建设纳入国土空间规划，根据国家和省基本公共文化服务标准，结合当地经济社会发展水平、人口分布和结构、环境条件、文化特色以及公共文化事业发展需要，合理确定本行政区域内公共文化设施的种类、数量、规模和布局，形成场馆服务、流动服务和数字服务相结合的公共文化设施网络", false⟩
theorem rule_295adec6670b_8 (xs : List Entry) :
    review check_295adec6670b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_295adec6670b_8 x :=
  witness _ _
example : tests check_295adec6670b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第九条（节选）　各级人民政府应当在人员流动量较大的公共场所、务工人员较为集中的区域以及留守妇女儿童较为集中的农村地区，配备必要的公共文化设施。
各级职责
-/
def check_295adec6670b_9 : Rule := ⟨.localLevels, "各级人民政府", "在人员流动量较大的公共场所、务工人员较为集中的区域以及留守妇女儿童较为集中的农村地区，配备必要的公共文化设施", false⟩
theorem rule_295adec6670b_9 (xs : List Entry) :
    review check_295adec6670b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_295adec6670b_9 x :=
  witness _ _
example : tests check_295adec6670b_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十一条（节选）　任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。
普遍禁止
-/
def check_295adec6670b_11 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共文化设施建设用地或者擅自改变其用途", true⟩
theorem rule_295adec6670b_11 (xs : List Entry) :
    review check_295adec6670b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_295adec6670b_11 x :=
  witness _ _
example : tests check_295adec6670b_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十三条（节选）　任何单位和个人不得擅自改变公共文化设施的建设项目和功能。
普遍禁止
-/
def check_295adec6670b_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变公共文化设施的建设项目和功能", true⟩
theorem rule_295adec6670b_13 (xs : List Entry) :
    review check_295adec6670b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_295adec6670b_13 x :=
  witness _ _
example : tests check_295adec6670b_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十六条（节选）　县级以上人民政府应当推进政府部门信息公开工作，为公证机构网上查询核实有关信息提供方便。
县级以上职责
-/
def check_76c26e2caae5_16 : Rule := ⟨.countyUp, "县级以上人民政府", "推进政府部门信息公开工作，为公证机构网上查询核实有关信息提供方便", false⟩
theorem rule_76c26e2caae5_16 (xs : List Entry) :
    review check_76c26e2caae5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76c26e2caae5_16 x :=
  witness _ _
example : tests check_76c26e2caae5_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十六条（节选）　县级以上人民政府交通运输主管部门应当完善公路安全保护举报制度，公开举报电话、通信地址或者电子邮件信箱，依法调查处理举报事项，将调查处理结果向举报人反馈，并为其保密。
县级以上职责
-/
def check_1546c9175fe3_46 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "完善公路安全保护举报制度，公开举报电话、通信地址或者电子邮件信箱，依法调查处理举报事项，将调查处理结果向举报人反馈，并为其保密", false⟩
theorem rule_1546c9175fe3_46 (xs : List Entry) :
    review check_1546c9175fe3_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1546c9175fe3_46 x :=
  witness _ _
example : tests check_1546c9175fe3_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十六条（节选）　县级以上人民政府应当制定居家养老支持政策，鼓励开发老年宜居住宅，为老年人随配偶或者赡养人迁徙提供条件，为家庭成员照料老年人提供帮助。
县级以上职责
-/
def check_11ce53b2c413_16 : Rule := ⟨.countyUp, "县级以上人民政府", "制定居家养老支持政策，鼓励开发老年宜居住宅，为老年人随配偶或者赡养人迁徙提供条件，为家庭成员照料老年人提供帮助", false⟩
theorem rule_11ce53b2c413_16 (xs : List Entry) :
    review check_11ce53b2c413_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_16 x :=
  witness _ _
example : tests check_11ce53b2c413_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十八条（节选）　县级以上人民政府卫生健康、民政等部门应当推动医疗卫生服务向家庭延伸，支持医疗卫生机构为居家失能、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务。
县级以上职责
-/
def check_11ce53b2c413_18 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政等部门", "推动医疗卫生服务向家庭延伸，支持医疗卫生机构为居家失能、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务", false⟩
theorem rule_11ce53b2c413_18 (xs : List Entry) :
    review check_11ce53b2c413_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_18 x :=
  witness _ _
example : tests check_11ce53b2c413_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当依托乡镇（街道）养老服务中心、社区（村）养老服务站、配建的养老服务设施等，通过新建、改建、整合等方式，建设老年食堂、老年助餐点。
乡镇和街道职责
-/
def check_11ce53b2c413_22 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托乡镇（街道）养老服务中心、社区（村）养老服务站、配建的养老服务设施等，通过新建、改建、整合等方式，建设老年食堂、老年助餐点", false⟩
theorem rule_11ce53b2c413_22 (xs : List Entry) :
    review check_11ce53b2c413_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_22 x :=
  witness _ _
example : tests check_11ce53b2c413_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第三十八条（节选）　县级以上人民政府应当支持医疗卫生机构入驻养老机构，方便老年人获取医疗服务。
县级以上职责
-/
def check_11ce53b2c413_38 : Rule := ⟨.countyUp, "县级以上人民政府", "支持医疗卫生机构入驻养老机构，方便老年人获取医疗服务", false⟩
theorem rule_11ce53b2c413_38 (xs : List Entry) :
    review check_11ce53b2c413_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_38 x :=
  witness _ _
example : tests check_11ce53b2c413_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第三十九条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当推动养老机构与医疗卫生机构通过签约等形式开展双向合作，建立康复病床、预约就诊、急诊就诊等医疗服务绿色通道。
县级以上职责
-/
def check_11ce53b2c413_39 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "推动养老机构与医疗卫生机构通过签约等形式开展双向合作，建立康复病床、预约就诊、急诊就诊等医疗服务绿色通道", false⟩
theorem rule_11ce53b2c413_39 (xs : List Entry) :
    review check_11ce53b2c413_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_39 x :=
  witness _ _
example : tests check_11ce53b2c413_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第四十一条（节选）　县级以上人民政府卫生健康、医疗保障等部门应当完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便。
县级以上职责
-/
def check_11ce53b2c413_41 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、医疗保障等部门", "完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便", false⟩
theorem rule_11ce53b2c413_41 (xs : List Entry) :
    review check_11ce53b2c413_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11ce53b2c413_41 x :=
  witness _ _
example : tests check_11ce53b2c413_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第六条（节选）　县级以上人民政府其他有关行政主管部门应当在其职权范围内，加强对本行业、本系统内部审计工作的指导和监督。
县级以上职责
-/
def check_403083af73ea_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关行政主管部门", "在其职权范围内，加强对本行业、本系统内部审计工作的指导和监督", false⟩
theorem rule_403083af73ea_6 (xs : List Entry) :
    review check_403083af73ea_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_403083af73ea_6 x :=
  witness _ _
example : tests check_403083af73ea_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十七条（节选）　任何单位和个人不得拒绝、阻碍农机监理机构执法人员依法执行职务。
普遍禁止
-/
def check_ad99656251ee_37 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍农机监理机构执法人员依法执行职务", true⟩
theorem rule_ad99656251ee_37 (xs : List Entry) :
    review check_ad99656251ee_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad99656251ee_37 x :=
  witness _ _
example : tests check_ad99656251ee_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十八条（节选）　县级以上人民政府林业、农业、水利等有关部门应当因地制宜组织种植乔木、灌木和草，增加绿色植被，涵养水源。
县级以上职责
-/
def check_41386f0ad75b_18 : Rule := ⟨.countyUp, "县级以上人民政府林业、农业、水利等有关部门", "因地制宜组织种植乔木、灌木和草，增加绿色植被，涵养水源", false⟩
theorem rule_41386f0ad75b_18 (xs : List Entry) :
    review check_41386f0ad75b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41386f0ad75b_18 x :=
  witness _ _
example : tests check_41386f0ad75b_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十条（节选）　任何单位和个人不得擅自移动和损毁标示牌。
普遍禁止
-/
def check_a962fe5dc407_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动和损毁标示牌", true⟩
theorem rule_a962fe5dc407_10 (xs : List Entry) :
    review check_a962fe5dc407_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a962fe5dc407_10 x :=
  witness _ _
example : tests check_a962fe5dc407_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十条（节选）　县级以上人民政府农业农村主管部门应当会同有关部门组织实施农产品质量安全标准。
县级以上职责
-/
def check_a962fe5dc407_20 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "会同有关部门组织实施农产品质量安全标准", false⟩
theorem rule_a962fe5dc407_20 (xs : List Entry) :
    review check_a962fe5dc407_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a962fe5dc407_20 x :=
  witness _ _
example : tests check_a962fe5dc407_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十一条（节选）　县级以上人民政府交通运输行政主管部门和农村公路管理机构应当加强农村公路建设和养护资金的管理，提高资金的使用效益。
县级以上职责
-/
def check_77511b143c63_31 : Rule := ⟨.countyUp, "县级以上人民政府交通运输行政主管部门和农村公路管理机构", "加强农村公路建设和养护资金的管理，提高资金的使用效益", false⟩
theorem rule_77511b143c63_31 (xs : List Entry) :
    review check_77511b143c63_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77511b143c63_31 x :=
  witness _ _
example : tests check_77511b143c63_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十五条（节选）　县级以上人民政府应当健全、完善农村能源技术推广机构。
县级以上职责
-/
def check_4d620c48defe_25 : Rule := ⟨.countyUp, "县级以上人民政府", "健全、完善农村能源技术推广机构", false⟩
theorem rule_4d620c48defe_25 (xs : List Entry) :
    review check_4d620c48defe_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d620c48defe_25 x :=
  witness _ _
example : tests check_4d620c48defe_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十六条（节选）　县级以上人民政府人力资源社会保障行政部门应当与人民法院建立定期联席会议、案件信息交流、联合业务培训等制度。
县级以上职责
-/
def check_5546a2343297_36 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障行政部门", "与人民法院建立定期联席会议、案件信息交流、联合业务培训等制度", false⟩
theorem rule_5546a2343297_36 (xs : List Entry) :
    review check_5546a2343297_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5546a2343297_36 x :=
  witness _ _
example : tests check_5546a2343297_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十七条（节选）　县级以上人民政府人力资源社会保障行政部门、司法行政部门以及仲裁院、法律援助机构应当建立完善调解仲裁法律援助协作工作机制。
县级以上职责
-/
def check_5546a2343297_37 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障行政部门、司法行政部门以及仲裁院、法律援助机构", "建立完善调解仲裁法律援助协作工作机制", false⟩
theorem rule_5546a2343297_37 (xs : List Entry) :
    review check_5546a2343297_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5546a2343297_37 x :=
  witness _ _
example : tests check_5546a2343297_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第六条（节选）　各级人民政府及有关部门应当表彰和奖励在改善劳动条件和减少职业危害方面取得显著成绩的单位和个人。
各级职责
-/
def check_4c8391f57392_6 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "表彰和奖励在改善劳动条件和减少职业危害方面取得显著成绩的单位和个人", false⟩
theorem rule_4c8391f57392_6 (xs : List Entry) :
    review check_4c8391f57392_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c8391f57392_6 x :=
  witness _ _
example : tests check_4c8391f57392_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十条（节选）　县级以上人民政府经济和信息化、住房和城乡建设等部门应当推广新型建筑结构体系，支持建设应用新型墙体材料的示范工程，拓宽新型墙体材料的应用范围。
县级以上职责
-/
def check_f331111242ed_10 : Rule := ⟨.countyUp, "县级以上人民政府经济和信息化、住房和城乡建设等部门", "推广新型建筑结构体系，支持建设应用新型墙体材料的示范工程，拓宽新型墙体材料的应用范围", false⟩
theorem rule_f331111242ed_10 (xs : List Entry) :
    review check_f331111242ed_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f331111242ed_10 x :=
  witness _ _
example : tests check_f331111242ed_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第六条（节选）　各级人民政府应当对捐献古树名木以及保护古树名木成绩显著的单位或者个人，给予表彰和奖励。
各级职责
-/
def check_9b05e902156a_6 : Rule := ⟨.localLevels, "各级人民政府", "对捐献古树名木以及保护古树名木成绩显著的单位或者个人，给予表彰和奖励", false⟩
theorem rule_9b05e902156a_6 (xs : List Entry) :
    review check_9b05e902156a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b05e902156a_6 x :=
  witness _ _
example : tests check_9b05e902156a_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十四条（节选）　县级以上人民政府林业、城市绿化行政主管部门应当制定预防重大灾害损害古树名木的应急预案。
县级以上职责
-/
def check_9b05e902156a_14 : Rule := ⟨.countyUp, "县级以上人民政府林业、城市绿化行政主管部门", "制定预防重大灾害损害古树名木的应急预案", false⟩
theorem rule_9b05e902156a_14 (xs : List Entry) :
    review check_9b05e902156a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b05e902156a_14 x :=
  witness _ _
example : tests check_9b05e902156a_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十六条（节选）　县级以上人民政府林业、城市绿化行政主管部门应当加强对古树名木保护的监督管理，每年至少组织一次对古树名木工作的检查。
县级以上职责
-/
def check_9b05e902156a_16 : Rule := ⟨.countyUp, "县级以上人民政府林业、城市绿化行政主管部门", "加强对古树名木保护的监督管理，每年至少组织一次对古树名木工作的检查", false⟩
theorem rule_9b05e902156a_16 (xs : List Entry) :
    review check_9b05e902156a_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b05e902156a_16 x :=
  witness _ _
example : tests check_9b05e902156a_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十七条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌及保护设施。
普遍禁止
-/
def check_9b05e902156a_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌及保护设施", true⟩
theorem rule_9b05e902156a_17 (xs : List Entry) :
    review check_9b05e902156a_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b05e902156a_17 x :=
  witness _ _
example : tests check_9b05e902156a_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十三条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_8238333422ae_33 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_8238333422ae_33 (xs : List Entry) :
    review check_8238333422ae_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8238333422ae_33 x :=
  witness _ _
example : tests check_8238333422ae_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第三条（节选）　县级以上人民政府发展改革、财政、税务、人力资源社会保障、市场监督管理、金融管理等部门应当按照各自职责，依法对商会提供支持和服务，进行指导和监督。
县级以上职责
-/
def check_9a2f85d84462_3 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、税务、人力资源社会保障、市场监督管理、金融管理等部门", "按照各自职责，依法对商会提供支持和服务，进行指导和监督", false⟩
theorem rule_9a2f85d84462_3 (xs : List Entry) :
    review check_9a2f85d84462_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a2f85d84462_3 x :=
  witness _ _
example : tests check_9a2f85d84462_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门应当加强耕地保护执法监督，严格查处耕地违法行为，坚决遏制非农建设占用耕地，守住耕地保护红线。
县级以上职责
-/
def check_6cdff15f2dab_6 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "加强耕地保护执法监督，严格查处耕地违法行为，坚决遏制非农建设占用耕地，守住耕地保护红线", false⟩
theorem rule_6cdff15f2dab_6 (xs : List Entry) :
    review check_6cdff15f2dab_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6cdff15f2dab_6 x :=
  witness _ _
example : tests check_6cdff15f2dab_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第九条（节选）　县级以上人民政府水行政、自然资源、生态环境等部门应当根据地下水状况调查评价成果，统筹经济社会发展需要、地下水资源状况、污染防治等因素，依法编制地下水保护利用和污染防治等规划并向社会公布。
县级以上职责
-/
def check_49950c55d872_9 : Rule := ⟨.countyUp, "县级以上人民政府水行政、自然资源、生态环境等部门", "根据地下水状况调查评价成果，统筹经济社会发展需要、地下水资源状况、污染防治等因素，依法编制地下水保护利用和污染防治等规划并向社会公布", false⟩
theorem rule_49950c55d872_9 (xs : List Entry) :
    review check_49950c55d872_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49950c55d872_9 x :=
  witness _ _
example : tests check_49950c55d872_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第九条（节选）　任何单位和个人不得要求编纂人员在地方志中作虚假记述。
普遍禁止
-/
def check_bb83bd2a6dde_9 : Rule := ⟨.publicActors, "任何单位和个人", "要求编纂人员在地方志中作虚假记述", true⟩
theorem rule_bb83bd2a6dde_9 (xs : List Entry) :
    review check_bb83bd2a6dde_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb83bd2a6dde_9 x :=
  witness _ _
example : tests check_bb83bd2a6dde_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十七条（节选）　县级以上人民政府地方志工作机构应当提供业务指导。
县级以上职责
-/
def check_bb83bd2a6dde_17 : Rule := ⟨.countyUp, "县级以上人民政府地方志工作机构", "提供业务指导", false⟩
theorem rule_bb83bd2a6dde_17 (xs : List Entry) :
    review check_bb83bd2a6dde_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb83bd2a6dde_17 x :=
  witness _ _
example : tests check_bb83bd2a6dde_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十五条（节选）　任何组织和个人不得未经依法许可或者违反国家金融管理规定，擅自从事金融业务活动。
普遍禁止
-/
def check_1397b993d278_35 : Rule := ⟨.publicActors, "任何组织和个人", "未经依法许可或者违反国家金融管理规定，擅自从事金融业务活动", true⟩
theorem rule_1397b993d278_35 (xs : List Entry) :
    review check_1397b993d278_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1397b993d278_35 x :=
  witness _ _
example : tests check_1397b993d278_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十条（节选）　县级以上人民政府其他有关部门应当按照各自职责,做好城乡规划管理的相关工作。
县级以上职责
-/
def check_c6e0413dde15_10 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责,做好城乡规划管理的相关工作", false⟩
theorem rule_c6e0413dde15_10 (xs : List Entry) :
    review check_c6e0413dde15_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6e0413dde15_10 x :=
  witness _ _
example : tests check_c6e0413dde15_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第四十四条（节选）　县级以上人民政府及其城乡规划主管部门应当依法加强对城乡规划编制、审批、实施、修改的监督检查，及时查处违反城乡规划法律、法规的行为。
县级以上职责
-/
def check_c6e0413dde15_44 : Rule := ⟨.countyUp, "县级以上人民政府及其城乡规划主管部门", "依法加强对城乡规划编制、审批、实施、修改的监督检查，及时查处违反城乡规划法律、法规的行为", false⟩
theorem rule_c6e0413dde15_44 (xs : List Entry) :
    review check_c6e0413dde15_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6e0413dde15_44 x :=
  witness _ _
example : tests check_c6e0413dde15_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四条（节选）　各级人民政府应当根据经济社会发展需要，推进城乡公共汽车客运一体化。
各级职责
-/
def check_6a7ae0dcc4db_4 : Rule := ⟨.localLevels, "各级人民政府", "根据经济社会发展需要，推进城乡公共汽车客运一体化", false⟩
theorem rule_6a7ae0dcc4db_4 (xs : List Entry) :
    review check_6a7ae0dcc4db_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a7ae0dcc4db_4 x :=
  witness _ _
example : tests check_6a7ae0dcc4db_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第五条（节选）　县级以上人民政府有关部门应当依据各自职责，共同做好城市公共汽车客运管理工作。
县级以上职责
-/
def check_6a7ae0dcc4db_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "依据各自职责，共同做好城市公共汽车客运管理工作", false⟩
theorem rule_6a7ae0dcc4db_5 (xs : List Entry) :
    review check_6a7ae0dcc4db_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a7ae0dcc4db_5 x :=
  witness _ _
example : tests check_6a7ae0dcc4db_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第四条（节选）　任何组织或者个人不得指定、委派或者撤换居民委员会成员。
普遍禁止
-/
def check_3dc27f4d1066_4 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换居民委员会成员", true⟩
theorem rule_3dc27f4d1066_4 (xs : List Entry) :
    review check_3dc27f4d1066_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc27f4d1066_4 x :=
  witness _ _
example : tests check_3dc27f4d1066_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十七条（节选）　任何单位和个人都不得侵占、损坏或者擅自拆除、迁移环境卫生设施。
普遍禁止
-/
def check_1c86b9f9bc44_37 : Rule := ⟨.publicActors, "任何单位和个人都", "侵占、损坏或者擅自拆除、迁移环境卫生设施", true⟩
theorem rule_1c86b9f9bc44_37 (xs : List Entry) :
    review check_1c86b9f9bc44_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c86b9f9bc44_37 x :=
  witness _ _
example : tests check_1c86b9f9bc44_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十八条（节选）　村民委员会、居民委员会应当健全人民调解委员会，探索村（居）民议事会、理事会、恳谈会等协商形式，预防和化解纠纷。
村居委员会职责
-/
def check_45e59abc919f_18 : Rule := ⟨.committees, "村民委员会、居民委员会", "健全人民调解委员会，探索村（居）民议事会、理事会、恳谈会等协商形式，预防和化解纠纷", false⟩
theorem rule_45e59abc919f_18 (xs : List Entry) :
    review check_45e59abc919f_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45e59abc919f_18 x :=
  witness _ _
example : tests check_45e59abc919f_18 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十四条（节选）　各级人民政府和有关部门、人民法院、人民检察院应当加强信息化建设，推进大数据运用，完善信息共享平台，实现在线咨询、协商、调解、监督以及联网核查，促进多元化解纠纷工作的信息化发展。
各级职责
-/
def check_45e59abc919f_44 : Rule := ⟨.localLevels, "各级人民政府和有关部门、人民法院、人民检察院", "加强信息化建设，推进大数据运用，完善信息共享平台，实现在线咨询、协商、调解、监督以及联网核查，促进多元化解纠纷工作的信息化发展", false⟩
theorem rule_45e59abc919f_44 (xs : List Entry) :
    review check_45e59abc919f_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45e59abc919f_44 x :=
  witness _ _
example : tests check_45e59abc919f_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十六条（节选）　各级人民政府和有关部门、人民法院、人民检察院应当制定和执行化解纠纷工作责任制度与奖惩机制。
各级职责
-/
def check_45e59abc919f_46 : Rule := ⟨.localLevels, "各级人民政府和有关部门、人民法院、人民检察院", "制定和执行化解纠纷工作责任制度与奖惩机制", false⟩
theorem rule_45e59abc919f_46 (xs : List Entry) :
    review check_45e59abc919f_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45e59abc919f_46 x :=
  witness _ _
example : tests check_45e59abc919f_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当采取措施，保障幼儿接受学前教育。
乡镇和街道职责
-/
def check_4a2203e96636_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "采取措施，保障幼儿接受学前教育", false⟩
theorem rule_4a2203e96636_6 (xs : List Entry) :
    review check_4a2203e96636_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2203e96636_6 x :=
  witness _ _
example : tests check_4a2203e96636_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十六条（节选）　任何单位和个人不得违反国家和省有关规定向幼儿园收取费用。
普遍禁止
-/
def check_4a2203e96636_16 : Rule := ⟨.publicActors, "任何单位和个人", "违反国家和省有关规定向幼儿园收取费用", true⟩
theorem rule_4a2203e96636_16 (xs : List Entry) :
    review check_4a2203e96636_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2203e96636_16 x :=
  witness _ _
example : tests check_4a2203e96636_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三十八条（节选）　县级以上人民政府教育行政部门应当加强对农村地区和贫困地区幼儿园的师资培训和业务指导。
县级以上职责
-/
def check_4a2203e96636_38 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "加强对农村地区和贫困地区幼儿园的师资培训和业务指导", false⟩
theorem rule_4a2203e96636_38 (xs : List Entry) :
    review check_4a2203e96636_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2203e96636_38 x :=
  witness _ _
example : tests check_4a2203e96636_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十二条（节选）　各级人民政府、有关部门应当采取措施，保障进城务工人员留守子女在户籍所在地接受学前教育，保障进城务工人员随迁子女在居住地接受学前教育。
各级职责
-/
def check_4a2203e96636_42 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取措施，保障进城务工人员留守子女在户籍所在地接受学前教育，保障进城务工人员随迁子女在居住地接受学前教育", false⟩
theorem rule_4a2203e96636_42 (xs : List Entry) :
    review check_4a2203e96636_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2203e96636_42 x :=
  witness _ _
example : tests check_4a2203e96636_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当落实国家规定的税收等相关优惠政策。
县级以上职责
-/
def check_4a2203e96636_47 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "落实国家规定的税收等相关优惠政策", false⟩
theorem rule_4a2203e96636_47 (xs : List Entry) :
    review check_4a2203e96636_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2203e96636_47 x :=
  witness _ _
example : tests check_4a2203e96636_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好学校安全工作。
村居委员会职责
-/
def check_1e50f183f091_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好学校安全工作", false⟩
theorem rule_1e50f183f091_4 (xs : List Entry) :
    review check_1e50f183f091_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e50f183f091_4 x :=
  witness _ _
example : tests check_1e50f183f091_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第十三条（节选）　县级以上人民政府市场监督管理、城市管理等部门应当及时制止并依法查处违法经营、占道等行为。
县级以上职责
-/
def check_1e50f183f091_13 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、城市管理等部门", "及时制止并依法查处违法经营、占道等行为", false⟩
theorem rule_1e50f183f091_13 (xs : List Entry) :
    review check_1e50f183f091_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e50f183f091_13 x :=
  witness _ _
example : tests check_1e50f183f091_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十条（节选）　县级以上人民政府应当依法保障有关农村地区接受义务教育的学生获得校车服务。
县级以上职责
-/
def check_1e50f183f091_30 : Rule := ⟨.countyUp, "县级以上人民政府", "依法保障有关农村地区接受义务教育的学生获得校车服务", false⟩
theorem rule_1e50f183f091_30 (xs : List Entry) :
    review check_1e50f183f091_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e50f183f091_30 x :=
  witness _ _
example : tests check_1e50f183f091_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五十二条（节选）　任何单位和个人不得故意破坏事故现场、毁灭有关证据。
普遍禁止
-/
def check_685a58746ce8_52 : Rule := ⟨.publicActors, "任何单位和个人", "故意破坏事故现场、毁灭有关证据", true⟩
theorem rule_685a58746ce8_52 (xs : List Entry) :
    review check_685a58746ce8_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_685a58746ce8_52 x :=
  witness _ _
example : tests check_685a58746ce8_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第八条（节选）　各级人民政府应当加强宗教工作，建立健全宗教行政执法等工作机制，保障工作力量和必要的工作条件。
各级职责
-/
def check_761811f510b9_8 : Rule := ⟨.localLevels, "各级人民政府", "加强宗教工作，建立健全宗教行政执法等工作机制，保障工作力量和必要的工作条件", false⟩
theorem rule_761811f510b9_8 (xs : List Entry) :
    review check_761811f510b9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_761811f510b9_8 x :=
  witness _ _
example : tests check_761811f510b9_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第九条（节选）　乡镇人民政府和街道办事处应当明确工作人员，依法做好本辖区的宗教事务管理工作。
乡镇和街道职责
-/
def check_761811f510b9_9 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "明确工作人员，依法做好本辖区的宗教事务管理工作", false⟩
theorem rule_761811f510b9_9 (xs : List Entry) :
    review check_761811f510b9_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_761811f510b9_9 x :=
  witness _ _
example : tests check_761811f510b9_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_761811f510b9_40 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_761811f510b9_40 (xs : List Entry) :
    review check_761811f510b9_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_761811f510b9_40 x :=
  witness _ _
example : tests check_761811f510b9_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第二条（节选）　县级以上人民政府应当按照国家规定建立义务教育经费保障机制。
县级以上职责
-/
def check_32660792da83_2 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定建立义务教育经费保障机制", false⟩
theorem rule_32660792da83_2 (xs : List Entry) :
    review check_32660792da83_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32660792da83_2 x :=
  witness _ _
example : tests check_32660792da83_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第九条（节选）　县级以上人民政府应当建立关爱农村留守儿童工作制度，保障农村留守儿童接受义务教育。
县级以上职责
-/
def check_32660792da83_9 : Rule := ⟨.countyUp, "县级以上人民政府", "建立关爱农村留守儿童工作制度，保障农村留守儿童接受义务教育", false⟩
theorem rule_32660792da83_9 (xs : List Entry) :
    review check_32660792da83_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32660792da83_9 x :=
  witness _ _
example : tests check_32660792da83_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十一条（节选）　县级以上人民政府教育行政部门应当建立学籍管理制度，实行学籍信息化管理。
县级以上职责
-/
def check_32660792da83_11 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "建立学籍管理制度，实行学籍信息化管理", false⟩
theorem rule_32660792da83_11 (xs : List Entry) :
    review check_32660792da83_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32660792da83_11 x :=
  witness _ _
example : tests check_32660792da83_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第三十条（节选）　县级以上人民政府及其教育行政部门应当为学校配齐音乐、美术、体育、实验等学科教师和相应的教育教学设备。
县级以上职责
-/
def check_32660792da83_30 : Rule := ⟨.countyUp, "县级以上人民政府及其教育行政部门", "为学校配齐音乐、美术、体育、实验等学科教师和相应的教育教学设备", false⟩
theorem rule_32660792da83_30 (xs : List Entry) :
    review check_32660792da83_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32660792da83_30 x :=
  witness _ _
example : tests check_32660792da83_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第五条（节选）　县级以上人民政府有关部门应当协同配合，在各自职责范围内依法做好乡村振兴促进工作。
县级以上职责
-/
def check_2a24444358fe_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "协同配合，在各自职责范围内依法做好乡村振兴促进工作", false⟩
theorem rule_2a24444358fe_5 (xs : List Entry) :
    review check_2a24444358fe_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a24444358fe_5 x :=
  witness _ _
example : tests check_2a24444358fe_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第六条（节选）　各级人民政府及有关部门应当鼓励和支持人民团体、社会组织、企事业单位等社会各方面参与乡村振兴促进相关工作。
各级职责
-/
def check_2a24444358fe_6 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "鼓励和支持人民团体、社会组织、企事业单位等社会各方面参与乡村振兴促进相关工作", false⟩
theorem rule_2a24444358fe_6 (xs : List Entry) :
    review check_2a24444358fe_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a24444358fe_6 x :=
  witness _ _
example : tests check_2a24444358fe_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第四十四条（节选）　县级以上人民政府应当落实城乡居民基本养老保险待遇确定和正常调整机制，支持农民按照规定参加城乡居民基本养老保险。
县级以上职责
-/
def check_2a24444358fe_44 : Rule := ⟨.countyUp, "县级以上人民政府", "落实城乡居民基本养老保险待遇确定和正常调整机制，支持农民按照规定参加城乡居民基本养老保险", false⟩
theorem rule_2a24444358fe_44 (xs : List Entry) :
    review check_2a24444358fe_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a24444358fe_44 x :=
  witness _ _
example : tests check_2a24444358fe_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第四十六条（节选）　县级以上人民政府应当设立专项资金或者乡村振兴基金，引导社会资本增加对乡村振兴的投入，重点支持乡村产业发展和公共基础设施建设。
县级以上职责
-/
def check_2a24444358fe_46 : Rule := ⟨.countyUp, "县级以上人民政府", "设立专项资金或者乡村振兴基金，引导社会资本增加对乡村振兴的投入，重点支持乡村产业发展和公共基础设施建设", false⟩
theorem rule_2a24444358fe_46 (xs : List Entry) :
    review check_2a24444358fe_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a24444358fe_46 x :=
  witness _ _
example : tests check_2a24444358fe_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十二条（节选）　县级以上人民政府发展改革部门、人民防空主管部门和行业管理部门应当依法履行重要经济目标防护建设管理职能，监督指导重要经济目标所在单位开展防护建设等工作。
县级以上职责
-/
def check_13a30ea78c84_12 : Rule := ⟨.countyUp, "县级以上人民政府发展改革部门、人民防空主管部门和行业管理部门", "依法履行重要经济目标防护建设管理职能，监督指导重要经济目标所在单位开展防护建设等工作", false⟩
theorem rule_13a30ea78c84_12 (xs : List Entry) :
    review check_13a30ea78c84_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13a30ea78c84_12 x :=
  witness _ _
example : tests check_13a30ea78c84_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十六条（节选）　任何单位和个人不得挤占、截留或者挪用。
普遍禁止
-/
def check_13a30ea78c84_26 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、截留或者挪用", true⟩
theorem rule_13a30ea78c84_26 (xs : List Entry) :
    review check_13a30ea78c84_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13a30ea78c84_26 x :=
  witness _ _
example : tests check_13a30ea78c84_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第四十二条（节选）　各级人民政府应当结合国防教育采取多种形式进行人民防空教育，使公民增强国防观念和人民防空意识，掌握人民防空的基本知识和技能。
各级职责
-/
def check_13a30ea78c84_42 : Rule := ⟨.localLevels, "各级人民政府", "结合国防教育采取多种形式进行人民防空教育，使公民增强国防观念和人民防空意识，掌握人民防空的基本知识和技能", false⟩
theorem rule_13a30ea78c84_42 (xs : List Entry) :
    review check_13a30ea78c84_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13a30ea78c84_42 x :=
  witness _ _
example : tests check_13a30ea78c84_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第十五条（节选）　县级以上人民政府体育行政部门、教育行政部门应当落实国家青少年和学校体育活动促进计划，加强对青少年和学校体育工作的管理、指导和监督。
县级以上职责
-/
def check_e178674ad6ff_15 : Rule := ⟨.countyUp, "县级以上人民政府体育行政部门、教育行政部门", "落实国家青少年和学校体育活动促进计划，加强对青少年和学校体育工作的管理、指导和监督", false⟩
theorem rule_e178674ad6ff_15 (xs : List Entry) :
    review check_e178674ad6ff_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e178674ad6ff_15 x :=
  witness _ _
example : tests check_e178674ad6ff_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第十八条（节选）　县级以上人民政府教育、体育、卫生健康和疾病预防控制部门应当加强对学生体质的监测、评估和结果应用。
县级以上职责
-/
def check_e178674ad6ff_18 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育、卫生健康和疾病预防控制部门", "加强对学生体质的监测、评估和结果应用", false⟩
theorem rule_e178674ad6ff_18 (xs : List Entry) :
    review check_e178674ad6ff_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e178674ad6ff_18 x :=
  witness _ _
example : tests check_e178674ad6ff_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十五条（节选）　县级以上人民政府应当优化配置社区公共体育场地设施，充分考虑未成年人、老年人、残疾人等不同群体的健身需求。
县级以上职责
-/
def check_e178674ad6ff_45 : Rule := ⟨.countyUp, "县级以上人民政府", "优化配置社区公共体育场地设施，充分考虑未成年人、老年人、残疾人等不同群体的健身需求", false⟩
theorem rule_e178674ad6ff_45 (xs : List Entry) :
    review check_e178674ad6ff_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e178674ad6ff_45 x :=
  witness _ _
example : tests check_e178674ad6ff_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第五十条（节选）　县级以上人民政府体育、市场监管等部门应当按照各自职责，加强高危险性体育项目、体育赛事的监督管理，强化信息共享和执法协作。
县级以上职责
-/
def check_e178674ad6ff_50 : Rule := ⟨.countyUp, "县级以上人民政府体育、市场监管等部门", "按照各自职责，加强高危险性体育项目、体育赛事的监督管理，强化信息共享和执法协作", false⟩
theorem rule_e178674ad6ff_50 (xs : List Entry) :
    review check_e178674ad6ff_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e178674ad6ff_50 x :=
  witness _ _
example : tests check_e178674ad6ff_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第五十一条（节选）　县级以上人民政府体育行政部门应当加强反兴奋剂宣传教育工作，提高体育活动参与者和公众的反兴奋剂意识。
县级以上职责
-/
def check_e178674ad6ff_51 : Rule := ⟨.countyUp, "县级以上人民政府体育行政部门", "加强反兴奋剂宣传教育工作，提高体育活动参与者和公众的反兴奋剂意识", false⟩
theorem rule_e178674ad6ff_51 (xs : List Entry) :
    review check_e178674ad6ff_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e178674ad6ff_51 x :=
  witness _ _
example : tests check_e178674ad6ff_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第五条（节选）　县级以上人民政府应当引导社会力量参与公共图书馆建设，推动社会力量参与公共图书馆运营、活动项目打造、服务资源配送等管理服务工作，并按照有关规定给予政策扶持。
县级以上职责
-/
def check_497408186716_5 : Rule := ⟨.countyUp, "县级以上人民政府", "引导社会力量参与公共图书馆建设，推动社会力量参与公共图书馆运营、活动项目打造、服务资源配送等管理服务工作，并按照有关规定给予政策扶持", false⟩
theorem rule_497408186716_5 (xs : List Entry) :
    review check_497408186716_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_497408186716_5 x :=
  witness _ _
example : tests check_497408186716_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第十四条（节选）　县级以上人民政府应当支持公共图书馆改善古籍存藏条件，传承古籍修复技艺，培养古籍保护人才，推进古籍数字化建设。
县级以上职责
-/
def check_497408186716_14 : Rule := ⟨.countyUp, "县级以上人民政府", "支持公共图书馆改善古籍存藏条件，传承古籍修复技艺，培养古籍保护人才，推进古籍数字化建设", false⟩
theorem rule_497408186716_14 (xs : List Entry) :
    review check_497408186716_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_497408186716_14 x :=
  witness _ _
example : tests check_497408186716_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第八条（节选）　县级以上人民政府应当鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，开展农业技术推广服务。
县级以上职责
-/
def check_071f394fdd6b_8 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，开展农业技术推广服务", false⟩
theorem rule_071f394fdd6b_8 (xs : List Entry) :
    review check_071f394fdd6b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_071f394fdd6b_8 x :=
  witness _ _
example : tests check_071f394fdd6b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第十七条（节选）　各级人民政府应当鼓励和支持农业科研单位和有关学校开展公益性农业技术推广服务。
各级职责
-/
def check_071f394fdd6b_17 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和支持农业科研单位和有关学校开展公益性农业技术推广服务", false⟩
theorem rule_071f394fdd6b_17 (xs : List Entry) :
    review check_071f394fdd6b_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_071f394fdd6b_17 x :=
  witness _ _
example : tests check_071f394fdd6b_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第二十三条（节选）　各级人民政府应当通过财政拨款以及从农业发展基金中提取一定比例的资金的渠道，筹集农业技术推广专项资金，用于实施农业技术推广项目。
各级职责
-/
def check_071f394fdd6b_23 : Rule := ⟨.localLevels, "各级人民政府", "通过财政拨款以及从农业发展基金中提取一定比例的资金的渠道，筹集农业技术推广专项资金，用于实施农业技术推广项目", false⟩
theorem rule_071f394fdd6b_23 (xs : List Entry) :
    review check_071f394fdd6b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_071f394fdd6b_23 x :=
  witness _ _
example : tests check_071f394fdd6b_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当支持农业科研单位、有关学校开展有关农业技术推广的职业技术教育和技术培训。
县级以上职责
-/
def check_071f394fdd6b_28 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "支持农业科研单位、有关学校开展有关农业技术推广的职业技术教育和技术培训", false⟩
theorem rule_071f394fdd6b_28 (xs : List Entry) :
    review check_071f394fdd6b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_071f394fdd6b_28 x :=
  witness _ _
example : tests check_071f394fdd6b_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十七条（节选）　县级以上人民政府应当根据动物和动物产品集中无害化处理场所建设规划，以及本地区畜禽养殖、疫病发生和畜禽死亡等情况，统筹规划病死动物和病害动物产品无害化收集处理体系，组织建设覆盖饲养、屠宰、经营、运输等环节的动物和动物产品集中无害化处理场所。
县级以上职责
-/
def check_5c36008aaeb7_17 : Rule := ⟨.countyUp, "县级以上人民政府", "根据动物和动物产品集中无害化处理场所建设规划，以及本地区畜禽养殖、疫病发生和畜禽死亡等情况，统筹规划病死动物和病害动物产品无害化收集处理体系，组织建设覆盖饲养、屠宰、经营、运输等环节的动物和动物产品集中无害化处理场所", false⟩
theorem rule_5c36008aaeb7_17 (xs : List Entry) :
    review check_5c36008aaeb7_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c36008aaeb7_17 x :=
  witness _ _
example : tests check_5c36008aaeb7_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十九条（节选）　任何单位和个人不得接收未经指定通道运入本省的动物。
普遍禁止
-/
def check_5c36008aaeb7_19 : Rule := ⟨.publicActors, "任何单位和个人", "接收未经指定通道运入本省的动物", true⟩
theorem rule_5c36008aaeb7_19 (xs : List Entry) :
    review check_5c36008aaeb7_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c36008aaeb7_19 x :=
  witness _ _
example : tests check_5c36008aaeb7_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当组织开展家庭暴力预防工作，将反家庭暴力工作纳入网格化管理。
乡镇和街道职责
-/
def check_d3fa09ece13e_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织开展家庭暴力预防工作，将反家庭暴力工作纳入网格化管理", false⟩
theorem rule_d3fa09ece13e_7 (xs : List Entry) :
    review check_d3fa09ece13e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3fa09ece13e_7 x :=
  witness _ _
example : tests check_d3fa09ece13e_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四条（节选）　任何单位和个人都应当采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性。
普遍义务
-/
def check_0f9032ecef29_4 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性", false⟩
theorem rule_0f9032ecef29_4 (xs : List Entry) :
    review check_0f9032ecef29_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f9032ecef29_4 x :=
  witness _ _
example : tests check_0f9032ecef29_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当督促辖区内单位和个人做好固体废物污染环境的防治工作，定期组织排查巡查，协助配合调查处理固体废物污染环境违法行为。
乡镇和街道职责
-/
def check_0f9032ecef29_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促辖区内单位和个人做好固体废物污染环境的防治工作，定期组织排查巡查，协助配合调查处理固体废物污染环境违法行为", false⟩
theorem rule_0f9032ecef29_9 (xs : List Entry) :
    review check_0f9032ecef29_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f9032ecef29_9 x :=
  witness _ _
example : tests check_0f9032ecef29_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十一条（节选）　县级以上人民政府应当加强医疗废物集中处置能力建设。
县级以上职责
-/
def check_0f9032ecef29_51 : Rule := ⟨.countyUp, "县级以上人民政府", "加强医疗废物集中处置能力建设", false⟩
theorem rule_0f9032ecef29_51 (xs : List Entry) :
    review check_0f9032ecef29_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f9032ecef29_51 x :=
  witness _ _
example : tests check_0f9032ecef29_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三条（节选）　各级人民政府应当加强对土地管理工作的领导，制止非法占用土地和破坏土地资源的行为。
各级职责
-/
def check_9f8569187095_3 : Rule := ⟨.localLevels, "各级人民政府", "加强对土地管理工作的领导，制止非法占用土地和破坏土地资源的行为", false⟩
theorem rule_9f8569187095_3 (xs : List Entry) :
    review check_9f8569187095_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f8569187095_3 x :=
  witness _ _
example : tests check_9f8569187095_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十七条（节选）　县级以上人民政府农业农村部门应当采取措施引导农村集体经济组织及其成员，通过土地托管、代耕代种等模式，恢复闲置、荒芜耕地耕种。
县级以上职责
-/
def check_9f8569187095_27 : Rule := ⟨.countyUp, "县级以上人民政府农业农村部门", "采取措施引导农村集体经济组织及其成员，通过土地托管、代耕代种等模式，恢复闲置、荒芜耕地耕种", false⟩
theorem rule_9f8569187095_27 (xs : List Entry) :
    review check_9f8569187095_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f8569187095_27 x :=
  witness _ _
example : tests check_9f8569187095_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十二条（节选）　县级以上人民政府应当按照国家和省有关规定合理安排宅基地用地，保障农村村民宅基地需求，实现户有所居。
县级以上职责
-/
def check_9f8569187095_52 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定合理安排宅基地用地，保障农村村民宅基地需求，实现户有所居", false⟩
theorem rule_9f8569187095_52 (xs : List Entry) :
    review check_9f8569187095_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f8569187095_52 x :=
  witness _ _
example : tests check_9f8569187095_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好土壤污染防治工作，协助配合上级人民政府及其有关部门做好土壤污染防治相关工作。
乡镇和街道职责
-/
def check_f81f171ae96c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好土壤污染防治工作，协助配合上级人民政府及其有关部门做好土壤污染防治相关工作", false⟩
theorem rule_f81f171ae96c_4 (xs : List Entry) :
    review check_f81f171ae96c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f81f171ae96c_4 x :=
  witness _ _
example : tests check_f81f171ae96c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十二条（节选）　县级以上人民政府农业农村、林业部门应当会同生态环境、自然资源等部门对《中华人民共和国土壤污染防治法》第十六条规定的农用地地块进行重点监测。
县级以上职责
-/
def check_f81f171ae96c_12 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业部门", "会同生态环境、自然资源等部门对《中华人民共和国土壤污染防治法》第十六条规定的农用地地块进行重点监测", false⟩
theorem rule_f81f171ae96c_12 (xs : List Entry) :
    review check_f81f171ae96c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f81f171ae96c_12 x :=
  witness _ _
example : tests check_f81f171ae96c_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十二条（节选）　县级以上人民政府农业农村、林业等部门应当指导农业生产者科学合理使用农药、兽药、肥料、饲料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
县级以上职责
-/
def check_f81f171ae96c_22 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业等部门", "指导农业生产者科学合理使用农药、兽药、肥料、饲料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", false⟩
theorem rule_f81f171ae96c_22 (xs : List Entry) :
    review check_f81f171ae96c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f81f171ae96c_22 x :=
  witness _ _
example : tests check_f81f171ae96c_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十三条（节选）　村民委员会、居民委员会应当为妇女参与村民自治、居民自治提供便利、创造条件。
村居委员会职责
-/
def check_a8e4bc7c704c_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "为妇女参与村民自治、居民自治提供便利、创造条件", false⟩
theorem rule_a8e4bc7c704c_13 (xs : List Entry) :
    review check_a8e4bc7c704c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8e4bc7c704c_13 x :=
  witness _ _
example : tests check_a8e4bc7c704c_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五条（节选）　县级以上人民政府应当制定和完善促进高校毕业生、就业困难人员、进城就业的农村劳动者等群体就业的政策和措施。
县级以上职责
-/
def check_f70dffa541a2_5 : Rule := ⟨.countyUp, "县级以上人民政府", "制定和完善促进高校毕业生、就业困难人员、进城就业的农村劳动者等群体就业的政策和措施", false⟩
theorem rule_f70dffa541a2_5 (xs : List Entry) :
    review check_f70dffa541a2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70dffa541a2_5 x :=
  witness _ _
example : tests check_f70dffa541a2_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十三条（节选）　县级以上人民政府应当完善、落实进城就业的农村劳动者户籍管理、住房租购、子女就学和社会保障等方面的政策措施，方便农村劳动者进城就业。
县级以上职责
-/
def check_f70dffa541a2_13 : Rule := ⟨.countyUp, "县级以上人民政府", "完善、落实进城就业的农村劳动者户籍管理、住房租购、子女就学和社会保障等方面的政策措施，方便农村劳动者进城就业", false⟩
theorem rule_f70dffa541a2_13 (xs : List Entry) :
    review check_f70dffa541a2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70dffa541a2_13 x :=
  witness _ _
example : tests check_f70dffa541a2_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十条（节选）　县级以上人民政府应当加强农村劳动者创业园区建设，为其创业提供扶持。
县级以上职责
-/
def check_f70dffa541a2_20 : Rule := ⟨.countyUp, "县级以上人民政府", "加强农村劳动者创业园区建设，为其创业提供扶持", false⟩
theorem rule_f70dffa541a2_20 (xs : List Entry) :
    review check_f70dffa541a2_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70dffa541a2_20 x :=
  witness _ _
example : tests check_f70dffa541a2_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五十一条（节选）　县级以上人民政府审计机关、财政部门应当依法对就业专项资金、创业扶持专项资金的管理和使用情况进行监督检查。
县级以上职责
-/
def check_f70dffa541a2_51 : Rule := ⟨.countyUp, "县级以上人民政府审计机关、财政部门", "依法对就业专项资金、创业扶持专项资金的管理和使用情况进行监督检查", false⟩
theorem rule_f70dffa541a2_51 (xs : List Entry) :
    review check_f70dffa541a2_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70dffa541a2_51 x :=
  witness _ _
example : tests check_f70dffa541a2_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五十二条（节选）　县级以上人民政府财政部门、人力资源和社会保障行政部门以及金融监督管理部门应当加强对小额担保贷款业务的指导，督促小额担保贷款工作的落实。
县级以上职责
-/
def check_f70dffa541a2_52 : Rule := ⟨.countyUp, "县级以上人民政府财政部门、人力资源和社会保障行政部门以及金融监督管理部门", "加强对小额担保贷款业务的指导，督促小额担保贷款工作的落实", false⟩
theorem rule_f70dffa541a2_52 (xs : List Entry) :
    review check_f70dffa541a2_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70dffa541a2_52 x :=
  witness _ _
example : tests check_f70dffa541a2_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二条（节选）　任何组织和个人不得以职工的户籍、就业期限、就业形式等为由，以解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠、限制职工依法参加和组织工会。
普遍禁止
-/
def check_62a0a78be093_2 : Rule := ⟨.publicActors, "任何组织和个人", "以职工的户籍、就业期限、就业形式等为由，以解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠、限制职工依法参加和组织工会", true⟩
theorem rule_62a0a78be093_2 (xs : List Entry) :
    review check_62a0a78be093_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62a0a78be093_2 x :=
  witness _ _
example : tests check_62a0a78be093_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十六条（节选）　任何单位或个人不得非法开拆和毁弃、隐匿、盗窃归侨、侨眷的邮件。
普遍禁止
-/
def check_e5efa481b26e_26 : Rule := ⟨.publicActors, "任何单位或个人", "非法开拆和毁弃、隐匿、盗窃归侨、侨眷的邮件", true⟩
theorem rule_e5efa481b26e_26 (xs : List Entry) :
    review check_e5efa481b26e_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5efa481b26e_26 x :=
  witness _ _
example : tests check_e5efa481b26e_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持基层慈善组织建设，指导和监督本区域内开展的慈善活动。
乡镇和街道职责
-/
def check_60c3ae8f77e9_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持基层慈善组织建设，指导和监督本区域内开展的慈善活动", false⟩
theorem rule_60c3ae8f77e9_4 (xs : List Entry) :
    review check_60c3ae8f77e9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60c3ae8f77e9_4 x :=
  witness _ _
example : tests check_60c3ae8f77e9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十七条（节选）　县级以上人民政府民政部门应当通过购买服务等方式，引导、支持慈善组织吸纳社会工作专业人才开展慈善服务。
县级以上职责
-/
def check_60c3ae8f77e9_17 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "通过购买服务等方式，引导、支持慈善组织吸纳社会工作专业人才开展慈善服务", false⟩
theorem rule_60c3ae8f77e9_17 (xs : List Entry) :
    review check_60c3ae8f77e9_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60c3ae8f77e9_17 x :=
  witness _ _
example : tests check_60c3ae8f77e9_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十一条（节选）　县级以上人民政府应当加大对扶贫济困类慈善活动的支持。
县级以上职责
-/
def check_60c3ae8f77e9_21 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对扶贫济困类慈善活动的支持", false⟩
theorem rule_60c3ae8f77e9_21 (xs : List Entry) :
    review check_60c3ae8f77e9_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60c3ae8f77e9_21 x :=
  witness _ _
example : tests check_60c3ae8f77e9_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十一条（节选）　任何单位或者个人不得侵占、损毁考古发掘的文物和考古发掘资料。
普遍禁止
-/
def check_13b2d9a92c3e_21 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、损毁考古发掘的文物和考古发掘资料", true⟩
theorem rule_13b2d9a92c3e_21 (xs : List Entry) :
    review check_13b2d9a92c3e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b2d9a92c3e_21 x :=
  witness _ _
example : tests check_13b2d9a92c3e_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第十六条（节选）　县级以上人民政府标准化主管部门和有关部门应当推动取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准。
县级以上职责
-/
def check_bf4738d333a2_16 : Rule := ⟨.countyUp, "县级以上人民政府标准化主管部门和有关部门", "推动取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准", false⟩
theorem rule_bf4738d333a2_16 (xs : List Entry) :
    review check_bf4738d333a2_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf4738d333a2_16 x :=
  witness _ _
example : tests check_bf4738d333a2_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第四十一条（节选）　县级以上人民政府标准化主管部门和有关部门应当向社会公开受理举报、投诉的渠道，依法及时核实、处理和答复。
县级以上职责
-/
def check_bf4738d333a2_41 : Rule := ⟨.countyUp, "县级以上人民政府标准化主管部门和有关部门", "向社会公开受理举报、投诉的渠道，依法及时核实、处理和答复", false⟩
theorem rule_bf4738d333a2_41 (xs : List Entry) :
    review check_bf4738d333a2_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf4738d333a2_41 x :=
  witness _ _
example : tests check_bf4738d333a2_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三条（节选）　县级以上人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，加强国家档案馆建设，将档案事业发展经费列入本级预算，确保档案事业发展与国民经济和社会发展水平相适应。
县级以上职责
-/
def check_2e0a6486a30a_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，加强国家档案馆建设，将档案事业发展经费列入本级预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_2e0a6486a30a_3 (xs : List Entry) :
    review check_2e0a6486a30a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e0a6486a30a_3 x :=
  witness _ _
example : tests check_2e0a6486a30a_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
