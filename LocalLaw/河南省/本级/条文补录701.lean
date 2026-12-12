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

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第十一条（节选）　县级以上人民政府专利管理部门应当建立健全专利导航机制，定期发布导航成果，促进成果应用。
县级以上职责
-/
def check_7c9c807c1a6a_11 : Rule := ⟨.countyUp, "县级以上人民政府专利管理部门", "建立健全专利导航机制，定期发布导航成果，促进成果应用", false⟩
theorem rule_7c9c807c1a6a_11 (xs : List Entry) :
    review check_7c9c807c1a6a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c9c807c1a6a_11 x :=
  witness _ _
example : tests check_7c9c807c1a6a_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当为辖区内中医药的推广、应用提供支持，发挥中医药在基层健康服务中的作用。
乡镇和街道职责
-/
def check_43f39eac41b4_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "为辖区内中医药的推广、应用提供支持，发挥中医药在基层健康服务中的作用", false⟩
theorem rule_43f39eac41b4_6 (xs : List Entry) :
    review check_43f39eac41b4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f39eac41b4_6 x :=
  witness _ _
example : tests check_43f39eac41b4_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第二十七条（节选）　县级以上人民政府自然资源、农业农村、商务和药品监督管理等部门应当按照各自职责，建立健全中药材流通追溯体系，规范中药材种植养殖种源及生产流通过程管理。
县级以上职责
-/
def check_43f39eac41b4_27 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、农业农村、商务和药品监督管理等部门", "按照各自职责，建立健全中药材流通追溯体系，规范中药材种植养殖种源及生产流通过程管理", false⟩
theorem rule_43f39eac41b4_27 (xs : List Entry) :
    review check_43f39eac41b4_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f39eac41b4_27 x :=
  witness _ _
example : tests check_43f39eac41b4_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十条（节选）　县级以上人民政府中医药主管部门、人力资源社会保障部门应当组织中医药人员参加毕业后教育和中医药继续教育，加强中医药临床人才和学术人才的培养。
县级以上职责
-/
def check_43f39eac41b4_40 : Rule := ⟨.countyUp, "县级以上人民政府中医药主管部门、人力资源社会保障部门", "组织中医药人员参加毕业后教育和中医药继续教育，加强中医药临床人才和学术人才的培养", false⟩
theorem rule_43f39eac41b4_40 (xs : List Entry) :
    review check_43f39eac41b4_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f39eac41b4_40 x :=
  witness _ _
example : tests check_43f39eac41b4_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十五条（节选）　县级以上人民政府科技、市场监督管理等部门应当加强中医药科研成果、独特诊疗技术和炮制与制药工艺等中医药知识产权保护，落实科技创新人员激励政策，完善成果转化与评价机制，推进中医药科技成果产出和转化应用。
县级以上职责
-/
def check_43f39eac41b4_45 : Rule := ⟨.countyUp, "县级以上人民政府科技、市场监督管理等部门", "加强中医药科研成果、独特诊疗技术和炮制与制药工艺等中医药知识产权保护，落实科技创新人员激励政策，完善成果转化与评价机制，推进中医药科技成果产出和转化应用", false⟩
theorem rule_43f39eac41b4_45 (xs : List Entry) :
    review check_43f39eac41b4_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f39eac41b4_45 x :=
  witness _ _
example : tests check_43f39eac41b4_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当培育中小微企业上市资源，支持中小微企业规范化股份制改造，推荐优质企业申报加入省定重点上市后备企业资源库，鼓励和引导证券、会计、法律等专业服务机构为中小微企业直接融资提供指导和服务。
县级以上职责
-/
def check_5c94361fb9ef_19 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "培育中小微企业上市资源，支持中小微企业规范化股份制改造，推荐优质企业申报加入省定重点上市后备企业资源库，鼓励和引导证券、会计、法律等专业服务机构为中小微企业直接融资提供指导和服务", false⟩
theorem rule_5c94361fb9ef_19 (xs : List Entry) :
    review check_5c94361fb9ef_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c94361fb9ef_19 x :=
  witness _ _
example : tests check_5c94361fb9ef_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三十二条（节选）　县级以上人民政府有关部门应当在境外投资、法律咨询、知识产权保护、技术性贸易措施、产品认证、海外维权等方面为中小微企业产品和服务出口提供指导和帮助。
县级以上职责
-/
def check_5c94361fb9ef_32 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在境外投资、法律咨询、知识产权保护、技术性贸易措施、产品认证、海外维权等方面为中小微企业产品和服务出口提供指导和帮助", false⟩
theorem rule_5c94361fb9ef_32 (xs : List Entry) :
    review check_5c94361fb9ef_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c94361fb9ef_32 x :=
  witness _ _
example : tests check_5c94361fb9ef_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十七条（节选）　县级以上人民政府应当根据本级人民代表大会常务委员会工作安排，定期报告本行政区域中小微企业发展促进工作情况。
县级以上职责
-/
def check_5c94361fb9ef_47 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本级人民代表大会常务委员会工作安排，定期报告本行政区域中小微企业发展促进工作情况", false⟩
theorem rule_5c94361fb9ef_47 (xs : List Entry) :
    review check_5c94361fb9ef_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c94361fb9ef_47 x :=
  witness _ _
example : tests check_5c94361fb9ef_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第六条（节选）　各级人民政府应当加强对本行政区域内乡村振兴促进工作的领导，协调解决乡村振兴促进工作中的重大问题，将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_5f8b6588fa94_6 : Rule := ⟨.localLevels, "各级人民政府", "加强对本行政区域内乡村振兴促进工作的领导，协调解决乡村振兴促进工作中的重大问题，将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_5f8b6588fa94_6 (xs : List Entry) :
    review check_5f8b6588fa94_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f8b6588fa94_6 x :=
  witness _ _
example : tests check_5f8b6588fa94_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第五十九条（节选）　县级以上人民政府应当优化营商环境，建立多元化投融资渠道，鼓励社会资本采取设立基金或者直接投资等方式，发展特色主导产业，支持小城镇、特色小镇和中心村发展。
县级以上职责
-/
def check_5f8b6588fa94_59 : Rule := ⟨.countyUp, "县级以上人民政府", "优化营商环境，建立多元化投融资渠道，鼓励社会资本采取设立基金或者直接投资等方式，发展特色主导产业，支持小城镇、特色小镇和中心村发展", false⟩
theorem rule_5f8b6588fa94_59 (xs : List Entry) :
    review check_5f8b6588fa94_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f8b6588fa94_59 x :=
  witness _ _
example : tests check_5f8b6588fa94_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第六十八条（节选）　县级以上人民政府应当定期对所属有关部门和下级人民政府落实乡村振兴政策、开展乡村振兴工作情况进行考核。
县级以上职责
-/
def check_5f8b6588fa94_68 : Rule := ⟨.countyUp, "县级以上人民政府", "定期对所属有关部门和下级人民政府落实乡村振兴政策、开展乡村振兴工作情况进行考核", false⟩
theorem rule_5f8b6588fa94_68 (xs : List Entry) :
    review check_5f8b6588fa94_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f8b6588fa94_68 x :=
  witness _ _
example : tests check_5f8b6588fa94_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当统筹利用现有资金渠道支持人力资源服务业发展。
县级以上职责
-/
def check_60274f72c4ac_34 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "统筹利用现有资金渠道支持人力资源服务业发展", false⟩
theorem rule_60274f72c4ac_34 (xs : List Entry) :
    review check_60274f72c4ac_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60274f72c4ac_34 x :=
  witness _ _
example : tests check_60274f72c4ac_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第四十条（节选）　县级以上人民政府人力资源社会保障部门应当加强人力资源服务标准的推广与应用，发挥人力资源服务标准在行业引导、服务规范、市场监管等方面的作用。
县级以上职责
-/
def check_60274f72c4ac_40 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "加强人力资源服务标准的推广与应用，发挥人力资源服务标准在行业引导、服务规范、市场监管等方面的作用", false⟩
theorem rule_60274f72c4ac_40 (xs : List Entry) :
    review check_60274f72c4ac_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60274f72c4ac_40 x :=
  witness _ _
example : tests check_60274f72c4ac_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第四十三条（节选）　县级以上人民政府人力资源社会保障、发展改革、市场监督管理、公安、医疗保障等有关部门应当按照职责分工，建立健全部门协同、区域协同机制，加强对用人单位以及互联网平台企业等新就业形态企业的监管，督促其落实保障劳动者合法权益各项法律、法规规定。
县级以上职责
-/
def check_60274f72c4ac_43 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、发展改革、市场监督管理、公安、医疗保障等有关部门", "按照职责分工，建立健全部门协同、区域协同机制，加强对用人单位以及互联网平台企业等新就业形态企业的监管，督促其落实保障劳动者合法权益各项法律、法规规定", false⟩
theorem rule_60274f72c4ac_43 (xs : List Entry) :
    review check_60274f72c4ac_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60274f72c4ac_43 x :=
  witness _ _
example : tests check_60274f72c4ac_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第三十八条（节选）　任何单位和个人不得以任何方式为招标人指定招标代理机构。
普遍禁止
-/
def check_691b26ad3739_38 : Rule := ⟨.publicActors, "任何单位和个人", "以任何方式为招标人指定招标代理机构", true⟩
theorem rule_691b26ad3739_38 (xs : List Entry) :
    review check_691b26ad3739_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_38 x :=
  witness _ _
example : tests check_691b26ad3739_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当建立审批服务协调机制，协调解决新产业、新业态、新模式发展中的涉企审批问题。
县级以上职责
-/
def check_691b26ad3739_42 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立审批服务协调机制，协调解决新产业、新业态、新模式发展中的涉企审批问题", false⟩
theorem rule_691b26ad3739_42 (xs : List Entry) :
    review check_691b26ad3739_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_42 x :=
  witness _ _
example : tests check_691b26ad3739_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当加强电子签名、电子印章、电子证照和电子档案在政务服务、社区事务受理等领域的互信互认和推广应用。
县级以上职责
-/
def check_691b26ad3739_47 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强电子签名、电子印章、电子证照和电子档案在政务服务、社区事务受理等领域的互信互认和推广应用", false⟩
theorem rule_691b26ad3739_47 (xs : List Entry) :
    review check_691b26ad3739_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_47 x :=
  witness _ _
example : tests check_691b26ad3739_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十七条（节选）　县级以上人民政府优化营商环境工作主管部门应当在政府门户网站开设专栏，收集整理、及时更新涉及营商环境建设的法律、法规、规章、规范性文件和各类政策措施。
县级以上职责
-/
def check_691b26ad3739_57 : Rule := ⟨.countyUp, "县级以上人民政府优化营商环境工作主管部门", "在政府门户网站开设专栏，收集整理、及时更新涉及营商环境建设的法律、法规、规章、规范性文件和各类政策措施", false⟩
theorem rule_691b26ad3739_57 (xs : List Entry) :
    review check_691b26ad3739_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_57 x :=
  witness _ _
example : tests check_691b26ad3739_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十八条（节选）　县级以上人民政府知识产权等有关部门应当健全知识产权保护的举报、投诉、维权快速通道，建立知识产权纠纷多元化解决机制，推进知识产权纠纷快速调解，充分保障知识产权权利人的合法权益。
县级以上职责
-/
def check_691b26ad3739_68 : Rule := ⟨.countyUp, "县级以上人民政府知识产权等有关部门", "健全知识产权保护的举报、投诉、维权快速通道，建立知识产权纠纷多元化解决机制，推进知识产权纠纷快速调解，充分保障知识产权权利人的合法权益", false⟩
theorem rule_691b26ad3739_68 (xs : List Entry) :
    review check_691b26ad3739_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_68 x :=
  witness _ _
example : tests check_691b26ad3739_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十六条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当配合联动，建立涉及经营主体案件的线索通报、案件移送、查处配合、快速办理工作协调机制，及时解决经营主体的矛盾纠纷案件和相关问题，营造良好的法治环境。
各级职责
-/
def check_691b26ad3739_76 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "配合联动，建立涉及经营主体案件的线索通报、案件移送、查处配合、快速办理工作协调机制，及时解决经营主体的矛盾纠纷案件和相关问题，营造良好的法治环境", false⟩
theorem rule_691b26ad3739_76 (xs : List Entry) :
    review check_691b26ad3739_76 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691b26ad3739_76 x :=
  witness _ _
example : tests check_691b26ad3739_76 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配备专职或者兼职人员负责做好本辖区的体育工作。
乡镇和街道职责
-/
def check_4568346432a9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配备专职或者兼职人员负责做好本辖区的体育工作", false⟩
theorem rule_4568346432a9_5 (xs : List Entry) :
    review check_4568346432a9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4568346432a9_5 x :=
  witness _ _
example : tests check_4568346432a9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十四条（节选）　任何单位和个人不得擅自变更经批准的电网发展专项规划。
普遍禁止
-/
def check_257d9f1ff3e6_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更经批准的电网发展专项规划", true⟩
theorem rule_257d9f1ff3e6_24 (xs : List Entry) :
    review check_257d9f1ff3e6_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_257d9f1ff3e6_24 x :=
  witness _ _
example : tests check_257d9f1ff3e6_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十条（节选）　任何单位或者个人不得涂改、移动、拆除或者毁损安全警示标志。
普遍禁止
-/
def check_257d9f1ff3e6_30 : Rule := ⟨.publicActors, "任何单位或者个人", "涂改、移动、拆除或者毁损安全警示标志", true⟩
theorem rule_257d9f1ff3e6_30 (xs : List Entry) :
    review check_257d9f1ff3e6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_257d9f1ff3e6_30 x :=
  witness _ _
example : tests check_257d9f1ff3e6_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十八条（节选）　任何单位或者个人不得以任何方式窃电。
普遍禁止
-/
def check_257d9f1ff3e6_48 : Rule := ⟨.publicActors, "任何单位或者个人", "以任何方式窃电", true⟩
theorem rule_257d9f1ff3e6_48 (xs : List Entry) :
    review check_257d9f1ff3e6_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_257d9f1ff3e6_48 x :=
  witness _ _
example : tests check_257d9f1ff3e6_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十五条（节选）　任何组织和个人不得擅自使用中国供销合作社标识或者以其他方式侵犯中国供销合作社标识专用权。
普遍禁止
-/
def check_c61d383ebe2d_35 : Rule := ⟨.publicActors, "任何组织和个人", "擅自使用中国供销合作社标识或者以其他方式侵犯中国供销合作社标识专用权", true⟩
theorem rule_c61d383ebe2d_35 (xs : List Entry) :
    review check_c61d383ebe2d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61d383ebe2d_35 x :=
  witness _ _
example : tests check_c61d383ebe2d_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第十二条（节选）　县级以上人民政府及其市场监督管理、科学技术等部门应当鼓励和支持企业对新技术、新工艺、新材料、新产品制定企业标准，鼓励和支持社会团体开展团体标准的制定，鼓励和支持企业、研究开发机构、高等院校参与国家标准、行业标准、地方标准以及国际标准的制定。
县级以上职责
-/
def check_42ea0b1b1720_12 : Rule := ⟨.countyUp, "县级以上人民政府及其市场监督管理、科学技术等部门", "鼓励和支持企业对新技术、新工艺、新材料、新产品制定企业标准，鼓励和支持社会团体开展团体标准的制定，鼓励和支持企业、研究开发机构、高等院校参与国家标准、行业标准、地方标准以及国际标准的制定", false⟩
theorem rule_42ea0b1b1720_12 (xs : List Entry) :
    review check_42ea0b1b1720_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42ea0b1b1720_12 x :=
  witness _ _
example : tests check_42ea0b1b1720_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第十七条（节选）　各级人民政府应当对促成省内外技术成果在本省转移转化成效显著的科技中介服务机构给予补助或者奖励。
各级职责
-/
def check_42ea0b1b1720_17 : Rule := ⟨.localLevels, "各级人民政府", "对促成省内外技术成果在本省转移转化成效显著的科技中介服务机构给予补助或者奖励", false⟩
theorem rule_42ea0b1b1720_17 (xs : List Entry) :
    review check_42ea0b1b1720_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42ea0b1b1720_17 x :=
  witness _ _
example : tests check_42ea0b1b1720_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十条（节选）　县级以上人民政府及有关部门应当在项目、资金等方面给予支持。
县级以上职责
-/
def check_5e5278600723_10 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "在项目、资金等方面给予支持", false⟩
theorem rule_5e5278600723_10 (xs : List Entry) :
    review check_5e5278600723_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e5278600723_10 x :=
  witness _ _
example : tests check_5e5278600723_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十三条（节选）　县级以上人民政府应当鼓励企业加大对高新技术研究开发和产业化的投入，并把科技开发费用投入和技术创新能力作为企业申请政府科技经费支持和认定高新技术企业的条件，作为国有企业及其法定代表人绩效考核的重要指标。
县级以上职责
-/
def check_5e5278600723_43 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励企业加大对高新技术研究开发和产业化的投入，并把科技开发费用投入和技术创新能力作为企业申请政府科技经费支持和认定高新技术企业的条件，作为国有企业及其法定代表人绩效考核的重要指标", false⟩
theorem rule_5e5278600723_43 (xs : List Entry) :
    review check_5e5278600723_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e5278600723_43 x :=
  witness _ _
example : tests check_5e5278600723_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门、产业集聚区管理机构应当建立健全行政服务中心运行、管理机制，完善联审联批、绿色通道、全程代办等服务措施，简化对高新技术产业化有关的审批、核准、备案、登记等事项的手续。
县级以上职责
-/
def check_5e5278600723_53 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、产业集聚区管理机构", "建立健全行政服务中心运行、管理机制，完善联审联批、绿色通道、全程代办等服务措施，简化对高新技术产业化有关的审批、核准、备案、登记等事项的手续", false⟩
theorem rule_5e5278600723_53 (xs : List Entry) :
    review check_5e5278600723_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e5278600723_53 x :=
  witness _ _
example : tests check_5e5278600723_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、公安、科技、通信、广播电视等有关部门应当在各自的职责范围内协同做好信息化工作。
县级以上职责
-/
def check_87e005b3f4a7_5 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、公安、科技、通信、广播电视等有关部门", "在各自的职责范围内协同做好信息化工作", false⟩
theorem rule_87e005b3f4a7_5 (xs : List Entry) :
    review check_87e005b3f4a7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e005b3f4a7_5 x :=
  witness _ _
example : tests check_87e005b3f4a7_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第十三条（节选）　任何组织或者个人不得侵占公共文化设施建设用地或者擅自改变其用途。
普遍禁止
-/
def check_b66457cdcfc8_13 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占公共文化设施建设用地或者擅自改变其用途", true⟩
theorem rule_b66457cdcfc8_13 (xs : List Entry) :
    review check_b66457cdcfc8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b66457cdcfc8_13 x :=
  witness _ _
example : tests check_b66457cdcfc8_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第三十条（节选）　县级以上人民政府应当为流动文化服务活动配置和更新必要的设备。
县级以上职责
-/
def check_b66457cdcfc8_30 : Rule := ⟨.countyUp, "县级以上人民政府", "为流动文化服务活动配置和更新必要的设备", false⟩
theorem rule_b66457cdcfc8_30 (xs : List Entry) :
    review check_b66457cdcfc8_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b66457cdcfc8_30 x :=
  witness _ _
example : tests check_b66457cdcfc8_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第三十二条（节选）　各级人民政府应当按照规定给予乡镇、街道和村（社区）综合性文化服务中心必要的经费支持。
各级职责
-/
def check_b66457cdcfc8_32 : Rule := ⟨.localLevels, "各级人民政府", "按照规定给予乡镇、街道和村（社区）综合性文化服务中心必要的经费支持", false⟩
theorem rule_b66457cdcfc8_32 (xs : List Entry) :
    review check_b66457cdcfc8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b66457cdcfc8_32 x :=
  witness _ _
example : tests check_b66457cdcfc8_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十条（节选）　任何单位和个人不得以任何借口阻挠、破坏公路抢修。
普遍禁止
-/
def check_23b4da955db5_20 : Rule := ⟨.publicActors, "任何单位和个人", "以任何借口阻挠、破坏公路抢修", true⟩
theorem rule_23b4da955db5_20 (xs : List Entry) :
    review check_23b4da955db5_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23b4da955db5_20 x :=
  witness _ _
example : tests check_23b4da955db5_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十一条（节选）　任何单位和个人不得干扰养护作业。
普遍禁止
-/
def check_23b4da955db5_21 : Rule := ⟨.publicActors, "任何单位和个人", "干扰养护作业", true⟩
theorem rule_23b4da955db5_21 (xs : List Entry) :
    review check_23b4da955db5_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23b4da955db5_21 x :=
  witness _ _
example : tests check_23b4da955db5_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第八条（节选）　村（居）民委员会应当发挥基层群众性自治组织功能，做好养老服务工作。
村居委员会职责
-/
def check_6c7ad6bbc85f_8 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织功能，做好养老服务工作", false⟩
theorem rule_6c7ad6bbc85f_8 (xs : List Entry) :
    review check_6c7ad6bbc85f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_8 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十七条（节选）　任何组织、个人不得强制老年人接受养老服务。
普遍禁止
-/
def check_6c7ad6bbc85f_27 : Rule := ⟨.publicActors, "任何组织、个人", "强制老年人接受养老服务", true⟩
theorem rule_6c7ad6bbc85f_27 (xs : List Entry) :
    review check_6c7ad6bbc85f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_27 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当引导村（居）民委员会、老年人组织发挥积极作用，将老有所为同老有所养相结合，发展邻里互助、亲友相助、老年志愿服务等互助养老服务模式，鼓励有条件的集体经济组织资助发展农村互助养老。
乡镇和街道职责
-/
def check_6c7ad6bbc85f_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "引导村（居）民委员会、老年人组织发挥积极作用，将老有所为同老有所养相结合，发展邻里互助、亲友相助、老年志愿服务等互助养老服务模式，鼓励有条件的集体经济组织资助发展农村互助养老", false⟩
theorem rule_6c7ad6bbc85f_34 (xs : List Entry) :
    review check_6c7ad6bbc85f_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_34 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第四十六条（节选）　县级以上人民政府卫生健康、民政等部门应当支持医疗卫生机构与养老服务机构按照方便就近、互惠互利的原则，在疾病预防、医疗诊治、康复护理、健康管理、技术支持、人员培训、资源共享等方面建立合作关系。
县级以上职责
-/
def check_6c7ad6bbc85f_46 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政等部门", "支持医疗卫生机构与养老服务机构按照方便就近、互惠互利的原则，在疾病预防、医疗诊治、康复护理、健康管理、技术支持、人员培训、资源共享等方面建立合作关系", false⟩
theorem rule_6c7ad6bbc85f_46 (xs : List Entry) :
    review check_6c7ad6bbc85f_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_46 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五十一条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当推动医疗卫生服务向家庭、社区延伸，鼓励医疗机构上门为老年人提供医疗、康复等服务。
县级以上职责
-/
def check_6c7ad6bbc85f_51 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "推动医疗卫生服务向家庭、社区延伸，鼓励医疗机构上门为老年人提供医疗、康复等服务", false⟩
theorem rule_6c7ad6bbc85f_51 (xs : List Entry) :
    review check_6c7ad6bbc85f_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_51 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五十九条（节选）　县级以上人民政府民政部门应当培育和扶持各类为老年人服务的志愿服务组织，建立健全服务时间记录、储蓄、回馈等激励机制。
县级以上职责
-/
def check_6c7ad6bbc85f_59 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "培育和扶持各类为老年人服务的志愿服务组织，建立健全服务时间记录、储蓄、回馈等激励机制", false⟩
theorem rule_6c7ad6bbc85f_59 (xs : List Entry) :
    review check_6c7ad6bbc85f_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_59 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第七十五条（节选）　县级以上人民政府民政、卫生健康等有关部门应当建立养老服务举报投诉制度，公布举报电话、信箱等，依法受理并处理有关举报和投诉。
县级以上职责
-/
def check_6c7ad6bbc85f_75 : Rule := ⟨.countyUp, "县级以上人民政府民政、卫生健康等有关部门", "建立养老服务举报投诉制度，公布举报电话、信箱等，依法受理并处理有关举报和投诉", false⟩
theorem rule_6c7ad6bbc85f_75 (xs : List Entry) :
    review check_6c7ad6bbc85f_75 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c7ad6bbc85f_75 x :=
  witness _ _
example : tests check_6c7ad6bbc85f_75 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十一条（节选）　县级以上人民政府有关部门应当及时高效地为军人家属随军落户办理相关手续。
县级以上职责
-/
def check_8de74ae6bae2_21 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "及时高效地为军人家属随军落户办理相关手续", false⟩
theorem rule_8de74ae6bae2_21 (xs : List Entry) :
    review check_8de74ae6bae2_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8de74ae6bae2_21 x :=
  witness _ _
example : tests check_8de74ae6bae2_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十六条（节选）　各级人民政府和有关部门应当依法对残疾军人的医疗给予特别保障。
各级职责
-/
def check_8de74ae6bae2_26 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "依法对残疾军人的医疗给予特别保障", false⟩
theorem rule_8de74ae6bae2_26 (xs : List Entry) :
    review check_8de74ae6bae2_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8de74ae6bae2_26 x :=
  witness _ _
example : tests check_8de74ae6bae2_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十一条（节选）　县级以上人民政府农业农村、财政、市场监管等部门应当充分发挥职能作用，指导农民专业合作社制定章程、执行专门的财务制度和会计制度、建立健全内部运行和生产经营等管理制度，组织开展农民专业合作社培训等工作，促进农民专业合作社规范发展。
县级以上职责
-/
def check_7d6005b5c16f_31 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、财政、市场监管等部门", "充分发挥职能作用，指导农民专业合作社制定章程、执行专门的财务制度和会计制度、建立健全内部运行和生产经营等管理制度，组织开展农民专业合作社培训等工作，促进农民专业合作社规范发展", false⟩
theorem rule_7d6005b5c16f_31 (xs : List Entry) :
    review check_7d6005b5c16f_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d6005b5c16f_31 x :=
  witness _ _
example : tests check_7d6005b5c16f_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第五条（节选）　县级以上人民政府应当采取措施，引导社会资金加大对科技、产业创新的投入。
县级以上职责
-/
def check_10eb2a81027e_5 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，引导社会资金加大对科技、产业创新的投入", false⟩
theorem rule_10eb2a81027e_5 (xs : List Entry) :
    review check_10eb2a81027e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10eb2a81027e_5 x :=
  witness _ _
example : tests check_10eb2a81027e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十二条（节选）　任何单位和个人不得损毁、涂改或者擅自移动地理界标和警示标志。
普遍禁止
-/
def check_8c4887704ab6_12 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动地理界标和警示标志", true⟩
theorem rule_8c4887704ab6_12 (xs : List Entry) :
    review check_8c4887704ab6_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c4887704ab6_12 x :=
  witness _ _
example : tests check_8c4887704ab6_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十二条（节选）　县级以上人民政府应当做好工程设施安全保护工作。
县级以上职责
-/
def check_8c4887704ab6_22 : Rule := ⟨.countyUp, "县级以上人民政府", "做好工程设施安全保护工作", false⟩
theorem rule_8c4887704ab6_22 (xs : List Entry) :
    review check_8c4887704ab6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c4887704ab6_22 x :=
  witness _ _
example : tests check_8c4887704ab6_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四条（节选）　任何单位和个人不得支持、包庇不正当竞争行为。
普遍禁止
-/
def check_3f887d66067d_4 : Rule := ⟨.publicActors, "任何单位和个人", "支持、包庇不正当竞争行为", true⟩
theorem rule_3f887d66067d_4 (xs : List Entry) :
    review check_3f887d66067d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f887d66067d_4 x :=
  witness _ _
example : tests check_3f887d66067d_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十五条（节选）　村（居）民委员会应当引导村（居）民在村规民约、居民公约中规定家庭美德与反家庭暴力内容，加强家庭暴力预防宣传教育，开展文明家庭创建活动，弘扬文明新风，协助乡镇人民政府、街道办事处开展家庭纠纷调解、化解等工作。
村居委员会职责
-/
def check_88c8522c2377_15 : Rule := ⟨.committees, "村（居）民委员会", "引导村（居）民在村规民约、居民公约中规定家庭美德与反家庭暴力内容，加强家庭暴力预防宣传教育，开展文明家庭创建活动，弘扬文明新风，协助乡镇人民政府、街道办事处开展家庭纠纷调解、化解等工作", false⟩
theorem rule_88c8522c2377_15 (xs : List Entry) :
    review check_88c8522c2377_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88c8522c2377_15 x :=
  witness _ _
example : tests check_88c8522c2377_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第三条（节选）　各级人民政府应当将发展民营科技企业纳入国民经济和社会发展计划，促使民营科技企业按照国家产业政策和技术政策进行研究开发和生产经营，鼓励、扶持、引导和保障民营科技企业发展。
各级职责
-/
def check_dbcb42a5546b_3 : Rule := ⟨.localLevels, "各级人民政府", "将发展民营科技企业纳入国民经济和社会发展计划，促使民营科技企业按照国家产业政策和技术政策进行研究开发和生产经营，鼓励、扶持、引导和保障民营科技企业发展", false⟩
theorem rule_dbcb42a5546b_3 (xs : List Entry) :
    review check_dbcb42a5546b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcb42a5546b_3 x :=
  witness _ _
example : tests check_dbcb42a5546b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第五条（节选）　村（居）民委员会应当发挥基层群众性自治组织功能，做好老年助餐服务相关工作。
村居委员会职责
-/
def check_29f7a5152ef7_5 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织功能，做好老年助餐服务相关工作", false⟩
theorem rule_29f7a5152ef7_5 (xs : List Entry) :
    review check_29f7a5152ef7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29f7a5152ef7_5 x :=
  witness _ _
example : tests check_29f7a5152ef7_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十五条（节选）　各级人民政府应当根据上一级发展规划及其实施意见，明确涉及本行政区域的具体工作安排和推进措施。
各级职责
-/
def check_d8803f276de1_25 : Rule := ⟨.localLevels, "各级人民政府", "根据上一级发展规划及其实施意见，明确涉及本行政区域的具体工作安排和推进措施", false⟩
theorem rule_d8803f276de1_25 (xs : List Entry) :
    review check_d8803f276de1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8803f276de1_25 x :=
  witness _ _
example : tests check_d8803f276de1_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四条（节选）　任何单位和个人都应当采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性。
普遍义务
-/
def check_044d9136fc0b_4 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性", false⟩
theorem rule_044d9136fc0b_4 (xs : List Entry) :
    review check_044d9136fc0b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_044d9136fc0b_4 x :=
  witness _ _
example : tests check_044d9136fc0b_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，协同土地管理部门做好土地监察工作。
县级以上职责
-/
def check_da4667a964d0_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，协同土地管理部门做好土地监察工作", false⟩
theorem rule_da4667a964d0_5 (xs : List Entry) :
    review check_da4667a964d0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da4667a964d0_5 x :=
  witness _ _
example : tests check_da4667a964d0_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十六条（节选）　县级以上人民政府农业农村、林业主管部门应当开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产经营者科学合理安全使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
县级以上职责
-/
def check_e299141fd178_26 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产经营者科学合理安全使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", false⟩
theorem rule_e299141fd178_26 (xs : List Entry) :
    review check_e299141fd178_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e299141fd178_26 x :=
  witness _ _
example : tests check_e299141fd178_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十七条（节选）　县级以上人民政府应当优化集中处置畜禽养殖粪污等相关设施布局，引导、支持、促进、加快相关设施的建设。
县级以上职责
-/
def check_e299141fd178_27 : Rule := ⟨.countyUp, "县级以上人民政府", "优化集中处置畜禽养殖粪污等相关设施布局，引导、支持、促进、加快相关设施的建设", false⟩
theorem rule_e299141fd178_27 (xs : List Entry) :
    review check_e299141fd178_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e299141fd178_27 x :=
  witness _ _
example : tests check_e299141fd178_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十八条（节选）　县级以上人民政府农业农村主管部门应当会同有关部门加强对农业投入品包装废弃物、农用薄膜的回收、贮运、综合利用的监督管理，具体办法按照国家有关规定执行。
县级以上职责
-/
def check_e299141fd178_28 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "会同有关部门加强对农业投入品包装废弃物、农用薄膜的回收、贮运、综合利用的监督管理，具体办法按照国家有关规定执行", false⟩
theorem rule_e299141fd178_28 (xs : List Entry) :
    review check_e299141fd178_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e299141fd178_28 x :=
  witness _ _
example : tests check_e299141fd178_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十三条（节选）　任何单位和个人均不得妨碍线路开通和列车运行。
普遍禁止
-/
def check_0a94fb1f6351_33 : Rule := ⟨.publicActors, "任何单位和个人均", "妨碍线路开通和列车运行", true⟩
theorem rule_0a94fb1f6351_33 (xs : List Entry) :
    review check_0a94fb1f6351_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a94fb1f6351_33 x :=
  witness _ _
example : tests check_0a94fb1f6351_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自的职责，做好地质环境保护的相关工作。
县级以上职责
-/
def check_c9dd69faef50_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自的职责，做好地质环境保护的相关工作", false⟩
theorem rule_c9dd69faef50_4 (xs : List Entry) :
    review check_c9dd69faef50_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9dd69faef50_4 x :=
  witness _ _
example : tests check_c9dd69faef50_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十一条（节选）　任何单位和个人不得侵占、损毁、非法移动地质环境监测和保护设施及标志。
普遍禁止
-/
def check_c9dd69faef50_11 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、非法移动地质环境监测和保护设施及标志", true⟩
theorem rule_c9dd69faef50_11 (xs : List Entry) :
    review check_c9dd69faef50_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9dd69faef50_11 x :=
  witness _ _
example : tests check_c9dd69faef50_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十五条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。
普遍禁止
-/
def check_3cca5c803ff5_45 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥", true⟩
theorem rule_3cca5c803ff5_45 (xs : List Entry) :
    review check_3cca5c803ff5_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3cca5c803ff5_45 x :=
  witness _ _
example : tests check_3cca5c803ff5_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十一条（节选）　县级以上人民政府应当针对本行政区域重大疾病和主要健康危险因素开展专项防控工作。
县级以上职责
-/
def check_d03b0556b916_21 : Rule := ⟨.countyUp, "县级以上人民政府", "针对本行政区域重大疾病和主要健康危险因素开展专项防控工作", false⟩
theorem rule_d03b0556b916_21 (xs : List Entry) :
    review check_d03b0556b916_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_21 x :=
  witness _ _
example : tests check_d03b0556b916_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十九条（节选）　县级以上人民政府公安、消防、交通等有关部门应当在各自职责范围内协助做好院前急救工作。
县级以上职责
-/
def check_d03b0556b916_29 : Rule := ⟨.countyUp, "县级以上人民政府公安、消防、交通等有关部门", "在各自职责范围内协助做好院前急救工作", false⟩
theorem rule_d03b0556b916_29 (xs : List Entry) :
    review check_d03b0556b916_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_29 x :=
  witness _ _
example : tests check_d03b0556b916_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第三十八条（节选）　县级以上人民政府药品监督管理、市场监督管理、卫生健康等部门应当依法实施药品研制、生产、流通、使用全过程追溯制度，加强药品管理，保证药品质量。
县级以上职责
-/
def check_d03b0556b916_38 : Rule := ⟨.countyUp, "县级以上人民政府药品监督管理、市场监督管理、卫生健康等部门", "依法实施药品研制、生产、流通、使用全过程追溯制度，加强药品管理，保证药品质量", false⟩
theorem rule_d03b0556b916_38 (xs : List Entry) :
    review check_d03b0556b916_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_38 x :=
  witness _ _
example : tests check_d03b0556b916_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五十六条（节选）　县级以上人民政府应当建立健全医疗保险经办机构与协议定点医疗卫生机构之间的协商谈判机制，促进医疗机构集体协商，科学制定区域总额预算，与医疗质量、协议履行绩效考核结果相挂钩。
县级以上职责
-/
def check_d03b0556b916_56 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全医疗保险经办机构与协议定点医疗卫生机构之间的协商谈判机制，促进医疗机构集体协商，科学制定区域总额预算，与医疗质量、协议履行绩效考核结果相挂钩", false⟩
theorem rule_d03b0556b916_56 (xs : List Entry) :
    review check_d03b0556b916_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_56 x :=
  witness _ _
example : tests check_d03b0556b916_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第六十一条（节选）　县级以上人民政府人力资源社会保障、财政、卫生健康等部门应当加大公立医疗卫生机构薪酬制度改革力度，推动薪酬总量核定常态化。
县级以上职责
-/
def check_d03b0556b916_61 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、财政、卫生健康等部门", "加大公立医疗卫生机构薪酬制度改革力度，推动薪酬总量核定常态化", false⟩
theorem rule_d03b0556b916_61 (xs : List Entry) :
    review check_d03b0556b916_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_61 x :=
  witness _ _
example : tests check_d03b0556b916_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第六十九条（节选）　县级以上人民政府应当建立警医数据共享与警医联动处置机制，加强医疗纠纷等涉医事件的风险评估、预警、信息通报和协同处置。
县级以上职责
-/
def check_d03b0556b916_69 : Rule := ⟨.countyUp, "县级以上人民政府", "建立警医数据共享与警医联动处置机制，加强医疗纠纷等涉医事件的风险评估、预警、信息通报和协同处置", false⟩
theorem rule_d03b0556b916_69 (xs : List Entry) :
    review check_d03b0556b916_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d03b0556b916_69 x :=
  witness _ _
example : tests check_d03b0556b916_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十五条（节选）　县级以上人民政府应当加强大气污染防治监测、预警能力建设，协调有关部门做好监测站点选址工作。
县级以上职责
-/
def check_770015c23e98_15 : Rule := ⟨.countyUp, "县级以上人民政府", "加强大气污染防治监测、预警能力建设，协调有关部门做好监测站点选址工作", false⟩
theorem rule_770015c23e98_15 (xs : List Entry) :
    review check_770015c23e98_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770015c23e98_15 x :=
  witness _ _
example : tests check_770015c23e98_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十三条（节选）　县级以上人民政府有关部门应当制定高排放在用机动车船、非道路移动机械治理方案并组织实施。
县级以上职责
-/
def check_770015c23e98_43 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "制定高排放在用机动车船、非道路移动机械治理方案并组织实施", false⟩
theorem rule_770015c23e98_43 (xs : List Entry) :
    review check_770015c23e98_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770015c23e98_43 x :=
  witness _ _
example : tests check_770015c23e98_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四十四条（节选）　县级以上人民政府及其负有安全生产监督管理职责的部门应当统筹推进本地区、本行业、本领域的安全生产监督管理数字化建设，依托政务服务网建立和完善安全生产综合信息系统，加强行政执法、法律咨询、重大危险源管理、隐患排查治理、应急救援、事故调查以及生产经营单位安全生产违法行为记录等安全生产数据共享和业务协同，提升安全生产监督管理的数字化水平。
县级以上职责
-/
def check_7112b0c8b543_44 : Rule := ⟨.countyUp, "县级以上人民政府及其负有安全生产监督管理职责的部门", "统筹推进本地区、本行业、本领域的安全生产监督管理数字化建设，依托政务服务网建立和完善安全生产综合信息系统，加强行政执法、法律咨询、重大危险源管理、隐患排查治理、应急救援、事故调查以及生产经营单位安全生产违法行为记录等安全生产数据共享和业务协同，提升安全生产监督管理的数字化水平", false⟩
theorem rule_7112b0c8b543_44 (xs : List Entry) :
    review check_7112b0c8b543_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7112b0c8b543_44 x :=
  witness _ _
example : tests check_7112b0c8b543_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当做好本辖区的宗教事务管理工作，保障必要的宗教工作经费，配备宗教工作助理员，明确村（社区）宗教工作协理员。
乡镇和街道职责
-/
def check_8ac7202f8442_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区的宗教事务管理工作，保障必要的宗教工作经费，配备宗教工作助理员，明确村（社区）宗教工作协理员", false⟩
theorem rule_8ac7202f8442_7 (xs : List Entry) :
    review check_8ac7202f8442_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ac7202f8442_7 x :=
  witness _ _
example : tests check_8ac7202f8442_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十六条（节选）　任何组织和个人不得运送、销售、散发和张贴非法印制或者非法入境的宗教出版物和宗教用品。
普遍禁止
-/
def check_8ac7202f8442_46 : Rule := ⟨.publicActors, "任何组织和个人", "运送、销售、散发和张贴非法印制或者非法入境的宗教出版物和宗教用品", true⟩
theorem rule_8ac7202f8442_46 (xs : List Entry) :
    review check_8ac7202f8442_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ac7202f8442_46 x :=
  witness _ _
example : tests check_8ac7202f8442_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第二条（节选）　县级以上人民政府应当按照国家规定建立和完善义务教育经费保障机制，保证义务教育制度的实施。
县级以上职责
-/
def check_4f5560a58513_2 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定建立和完善义务教育经费保障机制，保证义务教育制度的实施", false⟩
theorem rule_4f5560a58513_2 (xs : List Entry) :
    review check_4f5560a58513_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5560a58513_2 x :=
  witness _ _
example : tests check_4f5560a58513_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照规定的职责做好义务教育实施工作。
乡镇和街道职责
-/
def check_4f5560a58513_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定的职责做好义务教育实施工作", false⟩
theorem rule_4f5560a58513_4 (xs : List Entry) :
    review check_4f5560a58513_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5560a58513_4 x :=
  witness _ _
example : tests check_4f5560a58513_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十二条（节选）　县级以上人民政府应当根据实际需要设立专项资金，扶持农村地区、民族地区实施义务教育。
县级以上职责
-/
def check_4f5560a58513_52 : Rule := ⟨.countyUp, "县级以上人民政府", "根据实际需要设立专项资金，扶持农村地区、民族地区实施义务教育", false⟩
theorem rule_4f5560a58513_52 (xs : List Entry) :
    review check_4f5560a58513_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5560a58513_52 x :=
  witness _ _
example : tests check_4f5560a58513_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十四条（节选）　县级以上人民政府审计机关应当加强对义务教育经费收支管理情况的审计监督。
县级以上职责
-/
def check_4f5560a58513_54 : Rule := ⟨.countyUp, "县级以上人民政府审计机关", "加强对义务教育经费收支管理情况的审计监督", false⟩
theorem rule_4f5560a58513_54 (xs : List Entry) :
    review check_4f5560a58513_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5560a58513_54 x :=
  witness _ _
example : tests check_4f5560a58513_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十一条（节选）　任何单位和个人不得利用职权非法干预乡镇企业负责人的任免。
普遍禁止
-/
def check_40d2b33f9872_11 : Rule := ⟨.publicActors, "任何单位和个人", "利用职权非法干预乡镇企业负责人的任免", true⟩
theorem rule_40d2b33f9872_11 (xs : List Entry) :
    review check_40d2b33f9872_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40d2b33f9872_11 x :=
  witness _ _
example : tests check_40d2b33f9872_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十九条（节选）　各级人民政府应当鼓励新建企业进入小城镇举办，鼓励和扶持偏远地区和贫困山区集体和个人异地进入小城镇办企业。
各级职责
-/
def check_40d2b33f9872_19 : Rule := ⟨.localLevels, "各级人民政府", "鼓励新建企业进入小城镇举办，鼓励和扶持偏远地区和贫困山区集体和个人异地进入小城镇办企业", false⟩
theorem rule_40d2b33f9872_19 (xs : List Entry) :
    review check_40d2b33f9872_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40d2b33f9872_19 x :=
  witness _ _
example : tests check_40d2b33f9872_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第九条（节选）　本省各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，建立常态化联系代表制度，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_f1c7849e8b92_9 : Rule := ⟨.localLevels, "本省各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，建立常态化联系代表制度，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_f1c7849e8b92_9 (xs : List Entry) :
    review check_f1c7849e8b92_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1c7849e8b92_9 x :=
  witness _ _
example : tests check_f1c7849e8b92_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_e172c3ca7463_40 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_e172c3ca7463_40 (xs : List Entry) :
    review check_e172c3ca7463_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e172c3ca7463_40 x :=
  witness _ _
example : tests check_e172c3ca7463_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十六条（节选）　任何组织和个人不得强制农业劳动者应用农业技术。
普遍禁止
-/
def check_961dcc051eac_16 : Rule := ⟨.publicActors, "任何组织和个人", "强制农业劳动者应用农业技术", true⟩
theorem rule_961dcc051eac_16 (xs : List Entry) :
    review check_961dcc051eac_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_961dcc051eac_16 x :=
  witness _ _
example : tests check_961dcc051eac_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十七条（节选）　任何单位和个人都不得以任何借口摊派或充抵农业技术推广事业费。
普遍禁止
-/
def check_961dcc051eac_17 : Rule := ⟨.publicActors, "任何单位和个人都", "以任何借口摊派或充抵农业技术推广事业费", true⟩
theorem rule_961dcc051eac_17 (xs : List Entry) :
    review check_961dcc051eac_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_961dcc051eac_17 x :=
  witness _ _
example : tests check_961dcc051eac_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第六条（节选）　各级人民政府、农产品质量安全监督管理部门及有关部门应当加强农产品质量安全法律、法规的宣传，提高公众的农产品质量安全意识，引导农产品生产经营者加强质量安全管理，保障农产品生产消费安全。
各级职责
-/
def check_b94ffa642ef2_6 : Rule := ⟨.localLevels, "各级人民政府、农产品质量安全监督管理部门及有关部门", "加强农产品质量安全法律、法规的宣传，提高公众的农产品质量安全意识，引导农产品生产经营者加强质量安全管理，保障农产品生产消费安全", false⟩
theorem rule_b94ffa642ef2_6 (xs : List Entry) :
    review check_b94ffa642ef2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b94ffa642ef2_6 x :=
  witness _ _
example : tests check_b94ffa642ef2_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十三条（节选）　任何单位和个人不得擅自移动和损毁标示牌。
普遍禁止
-/
def check_b94ffa642ef2_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动和损毁标示牌", true⟩
theorem rule_b94ffa642ef2_13 (xs : List Entry) :
    review check_b94ffa642ef2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b94ffa642ef2_13 x :=
  witness _ _
example : tests check_b94ffa642ef2_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十九条（节选）　县级以上人民政府农业、畜牧、工商、质监等部门应当加强对农业投入品生产、经营和使用的监督管理。
县级以上职责
-/
def check_b94ffa642ef2_19 : Rule := ⟨.countyUp, "县级以上人民政府农业、畜牧、工商、质监等部门", "加强对农业投入品生产、经营和使用的监督管理", false⟩
theorem rule_b94ffa642ef2_19 (xs : List Entry) :
    review check_b94ffa642ef2_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b94ffa642ef2_19 x :=
  witness _ _
example : tests check_b94ffa642ef2_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十六条（节选）　任何单位和个人不得编造、传播或者向社会发布虚假农产品质量安全信息。
普遍禁止
-/
def check_b94ffa642ef2_36 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播或者向社会发布虚假农产品质量安全信息", true⟩
theorem rule_b94ffa642ef2_36 (xs : List Entry) :
    review check_b94ffa642ef2_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b94ffa642ef2_36 x :=
  witness _ _
example : tests check_b94ffa642ef2_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十三条（节选）　任何单位和个人应当按照国家和本省规定实施民用无人驾驶航空器飞行活动。
普遍义务
-/
def check_0534e4eb8b9b_23 : Rule := ⟨.publicActors, "任何单位和个人", "按照国家和本省规定实施民用无人驾驶航空器飞行活动", false⟩
theorem rule_0534e4eb8b9b_23 (xs : List Entry) :
    review check_0534e4eb8b9b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0534e4eb8b9b_23 x :=
  witness _ _
example : tests check_0534e4eb8b9b_23 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六条（节选）　本省各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_139da42093eb_6 : Rule := ⟨.localLevels, "本省各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_139da42093eb_6 (xs : List Entry) :
    review check_139da42093eb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_139da42093eb_6 x :=
  witness _ _
example : tests check_139da42093eb_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十六条（节选）　县级以上人民政府应当每年对下一级人民政府耕地保护责任目标落实情况进行考核。
县级以上职责
-/
def check_c587b7d92cc5_16 : Rule := ⟨.countyUp, "县级以上人民政府", "每年对下一级人民政府耕地保护责任目标落实情况进行考核", false⟩
theorem rule_c587b7d92cc5_16 (xs : List Entry) :
    review check_c587b7d92cc5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c587b7d92cc5_16 x :=
  witness _ _
example : tests check_c587b7d92cc5_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十八条（节选）　县级以上人民政府自然资源主管部门应当组织开展建设用地利用情况普查，根据普查情况开展区域、城市和开发区节约集约用地评价，并将评价成果应用于低效用地再开发、开发区调区扩区等工作。
县级以上职责
-/
def check_c587b7d92cc5_48 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "组织开展建设用地利用情况普查，根据普查情况开展区域、城市和开发区节约集约用地评价，并将评价成果应用于低效用地再开发、开发区调区扩区等工作", false⟩
theorem rule_c587b7d92cc5_48 (xs : List Entry) :
    review check_c587b7d92cc5_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c587b7d92cc5_48 x :=
  witness _ _
example : tests check_c587b7d92cc5_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十四条（节选）　县级以上人民政府应当按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求。
县级以上职责
-/
def check_c587b7d92cc5_54 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求", false⟩
theorem rule_c587b7d92cc5_54 (xs : List Entry) :
    review check_c587b7d92cc5_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c587b7d92cc5_54 x :=
  witness _ _
example : tests check_c587b7d92cc5_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四十二条（节选）　县级以上人民政府应当对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民。
县级以上职责
-/
def check_d2dd28b37cc8_42 : Rule := ⟨.countyUp, "县级以上人民政府", "对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民", false⟩
theorem rule_d2dd28b37cc8_42 (xs : List Entry) :
    review check_d2dd28b37cc8_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2dd28b37cc8_42 x :=
  witness _ _
example : tests check_d2dd28b37cc8_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第九条（节选）　各级人民政府应当将流动人口同住子女教育纳入当地教育规划，保证流动人口同住适龄女性未成年人就近入学。
各级职责
-/
def check_cdbfca7e26ee_9 : Rule := ⟨.localLevels, "各级人民政府", "将流动人口同住子女教育纳入当地教育规划，保证流动人口同住适龄女性未成年人就近入学", false⟩
theorem rule_cdbfca7e26ee_9 (xs : List Entry) :
    review check_cdbfca7e26ee_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdbfca7e26ee_9 x :=
  witness _ _
example : tests check_cdbfca7e26ee_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十六条（节选）　各级人民政府应当为困难妇女提供必要的卫生保健条件，预防、治疗常见病、多发病和传染性疾病。
各级职责
-/
def check_cdbfca7e26ee_16 : Rule := ⟨.localLevels, "各级人民政府", "为困难妇女提供必要的卫生保健条件，预防、治疗常见病、多发病和传染性疾病", false⟩
theorem rule_cdbfca7e26ee_16 (xs : List Entry) :
    review check_cdbfca7e26ee_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdbfca7e26ee_16 x :=
  witness _ _
example : tests check_cdbfca7e26ee_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十一条（节选）　任何单位和个人不得剥夺丧偶妇女的财产继承权。
普遍禁止
-/
def check_cdbfca7e26ee_21 : Rule := ⟨.publicActors, "任何单位和个人", "剥夺丧偶妇女的财产继承权", true⟩
theorem rule_cdbfca7e26ee_21 (xs : List Entry) :
    review check_cdbfca7e26ee_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdbfca7e26ee_21 x :=
  witness _ _
example : tests check_cdbfca7e26ee_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十二条（节选）　任何组织或者个人不得非法限制和干涉。
普遍禁止
-/
def check_89606e9ec8ea_22 : Rule := ⟨.publicActors, "任何组织或者个人", "非法限制和干涉", true⟩
theorem rule_89606e9ec8ea_22 (xs : List Entry) :
    review check_89606e9ec8ea_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89606e9ec8ea_22 x :=
  witness _ _
example : tests check_89606e9ec8ea_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四十五条（节选）　县级以上人民政府有关行政部门应当加强对文物仿制品和文物工艺品行业的规范和指导，促进行业健康发展。
县级以上职责
-/
def check_25ba3f7da0ea_45 : Rule := ⟨.countyUp, "县级以上人民政府有关行政部门", "加强对文物仿制品和文物工艺品行业的规范和指导，促进行业健康发展", false⟩
theorem rule_25ba3f7da0ea_45 (xs : List Entry) :
    review check_25ba3f7da0ea_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25ba3f7da0ea_45 x :=
  witness _ _
example : tests check_25ba3f7da0ea_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十七条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_d0c5150030bb_17 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_d0c5150030bb_17 (xs : List Entry) :
    review check_d0c5150030bb_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0c5150030bb_17 x :=
  witness _ _
example : tests check_d0c5150030bb_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五十三条（节选）　县级以上人民政府应当对村级综合服务设施建设给予支持。
县级以上职责
-/
def check_d0c5150030bb_53 : Rule := ⟨.countyUp, "县级以上人民政府", "对村级综合服务设施建设给予支持", false⟩
theorem rule_d0c5150030bb_53 (xs : List Entry) :
    review check_d0c5150030bb_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0c5150030bb_53 x :=
  witness _ _
example : tests check_d0c5150030bb_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十五条（节选）　县级以上人民政府和有关部门应当对残疾人劳动就业统筹规划，通过多渠道、多层次、多种形式，为残疾人劳动就业创造条件，使残疾人劳动就业逐步普及、稳定、合理。
县级以上职责
-/
def check_69a281abd2c7_25 : Rule := ⟨.countyUp, "县级以上人民政府和有关部门", "对残疾人劳动就业统筹规划，通过多渠道、多层次、多种形式，为残疾人劳动就业创造条件，使残疾人劳动就业逐步普及、稳定、合理", false⟩
theorem rule_69a281abd2c7_25 (xs : List Entry) :
    review check_69a281abd2c7_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69a281abd2c7_25 x :=
  witness _ _
example : tests check_69a281abd2c7_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十一条（节选）　县级以上人民政府应当按照国家有关规定，划定饮用水水源保护区并予以公告。
县级以上职责
-/
def check_3241d34b8d9a_21 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家有关规定，划定饮用水水源保护区并予以公告", false⟩
theorem rule_3241d34b8d9a_21 (xs : List Entry) :
    review check_3241d34b8d9a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3241d34b8d9a_21 x :=
  witness _ _
example : tests check_3241d34b8d9a_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四条（节选）　各级人民政府应当重视和做好民族工作，坚持民族平等原则，促进少数民族经济文化等项事业的发展。
各级职责
-/
def check_07f843d22685_4 : Rule := ⟨.localLevels, "各级人民政府", "重视和做好民族工作，坚持民族平等原则，促进少数民族经济文化等项事业的发展", false⟩
theorem rule_07f843d22685_4 (xs : List Entry) :
    review check_07f843d22685_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07f843d22685_4 x :=
  witness _ _
example : tests check_07f843d22685_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第二条（节选）　各级人民政府应当实行积极的就业政策，按照劳动者自主择业、市场调节就业和政府促进就业相结合的方针，统筹做好城乡就业促进工作。
各级职责
-/
def check_c4e74e50d9c5_2 : Rule := ⟨.localLevels, "各级人民政府", "实行积极的就业政策，按照劳动者自主择业、市场调节就业和政府促进就业相结合的方针，统筹做好城乡就业促进工作", false⟩
theorem rule_c4e74e50d9c5_2 (xs : List Entry) :
    review check_c4e74e50d9c5_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4e74e50d9c5_2 x :=
  witness _ _
example : tests check_c4e74e50d9c5_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三条（节选）　任何组织和个人不得侵犯工会的合法权益。
普遍禁止
-/
def check_7ed7c9915be5_3 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯工会的合法权益", true⟩
theorem rule_7ed7c9915be5_3 (xs : List Entry) :
    review check_7ed7c9915be5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ed7c9915be5_3 x :=
  witness _ _
example : tests check_7ed7c9915be5_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十六条（节选）　任何组织和个人不得随意撤销、分立、合并工会组织或者把工会组织所属的机构撤销、合并、归属其他部门。
普遍禁止
-/
def check_7ed7c9915be5_16 : Rule := ⟨.publicActors, "任何组织和个人", "随意撤销、分立、合并工会组织或者把工会组织所属的机构撤销、合并、归属其他部门", true⟩
theorem rule_7ed7c9915be5_16 (xs : List Entry) :
    review check_7ed7c9915be5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ed7c9915be5_16 x :=
  witness _ _
example : tests check_7ed7c9915be5_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好工伤保险相关工作。
县级以上职责
-/
def check_8c347c7af640_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好工伤保险相关工作", false⟩
theorem rule_8c347c7af640_4 (xs : List Entry) :
    review check_8c347c7af640_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c347c7af640_4 x :=
  witness _ _
example : tests check_8c347c7af640_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第五十六条（节选）　县级以上人民政府和开发区管理机构应当建立健全与金融机构的沟通协调机制，促进金融机构为开发区建设提供优质高效服务。
县级以上职责
-/
def check_1674a4dea68b_56 : Rule := ⟨.countyUp, "县级以上人民政府和开发区管理机构", "建立健全与金融机构的沟通协调机制，促进金融机构为开发区建设提供优质高效服务", false⟩
theorem rule_1674a4dea68b_56 (xs : List Entry) :
    review check_1674a4dea68b_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1674a4dea68b_56 x :=
  witness _ _
example : tests check_1674a4dea68b_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十二条（节选）　县级以上人民政府征兵办公室应当组织对体格检查、政治考核工作人员进行业务培训、考核和廉洁教育。
县级以上职责
-/
def check_84b20201eed3_22 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "组织对体格检查、政治考核工作人员进行业务培训、考核和廉洁教育", false⟩
theorem rule_84b20201eed3_22 (xs : List Entry) :
    review check_84b20201eed3_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84b20201eed3_22 x :=
  witness _ _
example : tests check_84b20201eed3_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五条（节选）　各级人民政府应当为社会各界参与扶贫开发活动搭建平台，畅通渠道，提供服务。
各级职责
-/
def check_67d22869f36d_5 : Rule := ⟨.localLevels, "各级人民政府", "为社会各界参与扶贫开发活动搭建平台，畅通渠道，提供服务", false⟩
theorem rule_67d22869f36d_5 (xs : List Entry) :
    review check_67d22869f36d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67d22869f36d_5 x :=
  witness _ _
example : tests check_67d22869f36d_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十条（节选）　县级以上人民政府应当为贫困村、贫困户参与涉农项目投资入股、委托经营、土地流转等提供指导和服务，建立健全风险防控机制，依法保护贫困村、贫困户的合法权益。
县级以上职责
-/
def check_67d22869f36d_30 : Rule := ⟨.countyUp, "县级以上人民政府", "为贫困村、贫困户参与涉农项目投资入股、委托经营、土地流转等提供指导和服务，建立健全风险防控机制，依法保护贫困村、贫困户的合法权益", false⟩
theorem rule_67d22869f36d_30 (xs : List Entry) :
    review check_67d22869f36d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67d22869f36d_30 x :=
  witness _ _
example : tests check_67d22869f36d_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十八条（节选）　任何单位和个人不得滞留、截留、挤占、挪用、冒领和贪污扶贫资金。
普遍禁止
-/
def check_67d22869f36d_58 : Rule := ⟨.publicActors, "任何单位和个人", "滞留、截留、挤占、挪用、冒领和贪污扶贫资金", true⟩
theorem rule_67d22869f36d_58 (xs : List Entry) :
    review check_67d22869f36d_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67d22869f36d_58 x :=
  witness _ _
example : tests check_67d22869f36d_58 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第九条（节选）　任何单位和个人不得违反规定设定政府非税收入。
普遍禁止
-/
def check_f9862573d194_9 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定设定政府非税收入", true⟩
theorem rule_f9862573d194_9 (xs : List Entry) :
    review check_f9862573d194_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9862573d194_9 x :=
  witness _ _
example : tests check_f9862573d194_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十三条（节选）　县级以上人民政府及有关部门、省通信管理部门应当支持新一代移动通信网络建设、光纤宽带网络优化布局和卫星互联网络、量子通信网络发展，推进互联网骨干网、城域网、接入网等信息通信网络建设。
县级以上职责
-/
def check_377cd21f679c_13 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门、省通信管理部门", "支持新一代移动通信网络建设、光纤宽带网络优化布局和卫星互联网络、量子通信网络发展，推进互联网骨干网、城域网、接入网等信息通信网络建设", false⟩
theorem rule_377cd21f679c_13 (xs : List Entry) :
    review check_377cd21f679c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_13 x :=
  witness _ _
example : tests check_377cd21f679c_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当规范数据交易行为，做好流转动态管理，按照包容审慎的原则建立完善数据资源交易监管体制。
县级以上职责
-/
def check_377cd21f679c_25 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "规范数据交易行为，做好流转动态管理，按照包容审慎的原则建立完善数据资源交易监管体制", false⟩
theorem rule_377cd21f679c_25 (xs : List Entry) :
    review check_377cd21f679c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_25 x :=
  witness _ _
example : tests check_377cd21f679c_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十七条（节选）　县级以上人民政府及有关部门应当结合本地实际，规划本行政区域的数字产业化发展，做强电子信息制造业、软件和信息技术服务业，重点培育新型显示和智能终端、物联网、软件、网络安全、先进计算、网络通信、集成电路、人工智能、区块链等数字产业集群。
县级以上职责
-/
def check_377cd21f679c_27 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "结合本地实际，规划本行政区域的数字产业化发展，做强电子信息制造业、软件和信息技术服务业，重点培育新型显示和智能终端、物联网、软件、网络安全、先进计算、网络通信、集成电路、人工智能、区块链等数字产业集群", false⟩
theorem rule_377cd21f679c_27 (xs : List Entry) :
    review check_377cd21f679c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_27 x :=
  witness _ _
example : tests check_377cd21f679c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三十八条（节选）　县级以上人民政府农业农村部门应当推进网络通信、物联网、云计算、大数据、人工智能、区块链等数字技术在农业生产、经营、管理、服务等方面的创新应用，支持智慧农（牧）场、农产品仓储保鲜冷链物流设施信息化、农业生产服务信息网络平台等建设，推广智能农机，推进精准种植养殖，提升农业数字化、智能化、精细化水平。
县级以上职责
-/
def check_377cd21f679c_38 : Rule := ⟨.countyUp, "县级以上人民政府农业农村部门", "推进网络通信、物联网、云计算、大数据、人工智能、区块链等数字技术在农业生产、经营、管理、服务等方面的创新应用，支持智慧农（牧）场、农产品仓储保鲜冷链物流设施信息化、农业生产服务信息网络平台等建设，推广智能农机，推进精准种植养殖，提升农业数字化、智能化、精细化水平", false⟩
theorem rule_377cd21f679c_38 (xs : List Entry) :
    review check_377cd21f679c_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_38 x :=
  witness _ _
example : tests check_377cd21f679c_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第四十三条（节选）　县级以上人民政府商务、工业和信息化等有关部门应当引导和支持电子商务平台、电子商务服务体系发展，促进跨境电商综合试验区、跨境电子商务产业园、公共海外仓等建设，支持工业、农业、物流、商务等领域的垂直电商平台建设，培育社交电商、直播电商等业态和模式。
县级以上职责
-/
def check_377cd21f679c_43 : Rule := ⟨.countyUp, "县级以上人民政府商务、工业和信息化等有关部门", "引导和支持电子商务平台、电子商务服务体系发展，促进跨境电商综合试验区、跨境电子商务产业园、公共海外仓等建设，支持工业、农业、物流、商务等领域的垂直电商平台建设，培育社交电商、直播电商等业态和模式", false⟩
theorem rule_377cd21f679c_43 (xs : List Entry) :
    review check_377cd21f679c_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_43 x :=
  witness _ _
example : tests check_377cd21f679c_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第五十八条（节选）　县级以上人民政府人力资源社会保障部门应当按照有关规定，加强对数字经济新业态用工服务的指导，制定和完善数字经济新业态的劳动保障政策，维护数字经济新业态劳动者的合法权益。
县级以上职责
-/
def check_377cd21f679c_58 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "按照有关规定，加强对数字经济新业态用工服务的指导，制定和完善数字经济新业态的劳动保障政策，维护数字经济新业态劳动者的合法权益", false⟩
theorem rule_377cd21f679c_58 (xs : List Entry) :
    review check_377cd21f679c_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_58 x :=
  witness _ _
example : tests check_377cd21f679c_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第六十八条（节选）　县级以上人民政府网信、公安等部门应当加强对个人信息数据采集和流通各环节的监督管理，依法查处危害个人信息数据安全的违法活动。
县级以上职责
-/
def check_377cd21f679c_68 : Rule := ⟨.countyUp, "县级以上人民政府网信、公安等部门", "加强对个人信息数据采集和流通各环节的监督管理，依法查处危害个人信息数据安全的违法活动", false⟩
theorem rule_377cd21f679c_68 (xs : List Entry) :
    review check_377cd21f679c_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_377cd21f679c_68 x :=
  witness _ _
example : tests check_377cd21f679c_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第三十三条（节选）　县级以上人民政府教育、文化和旅游等有关部门应当支持大中专院校、科研机构等开展旅游学科建设、旅游科研和培训，鼓励和支持社会资金投入旅游职业教育，开展继续教育和旅游人才交流活动，培养和引进高端旅游专业人才，提高旅游从业人员的素质。
县级以上职责
-/
def check_3a12a0ee0679_33 : Rule := ⟨.countyUp, "县级以上人民政府教育、文化和旅游等有关部门", "支持大中专院校、科研机构等开展旅游学科建设、旅游科研和培训，鼓励和支持社会资金投入旅游职业教育，开展继续教育和旅游人才交流活动，培养和引进高端旅游专业人才，提高旅游从业人员的素质", false⟩
theorem rule_3a12a0ee0679_33 (xs : List Entry) :
    review check_3a12a0ee0679_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a12a0ee0679_33 x :=
  witness _ _
example : tests check_3a12a0ee0679_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六十条（节选）　县级以上人民政府教育、文化和旅游等有关部门应当鼓励和支持学校组织学生开展研学旅游。
县级以上职责
-/
def check_3a12a0ee0679_60 : Rule := ⟨.countyUp, "县级以上人民政府教育、文化和旅游等有关部门", "鼓励和支持学校组织学生开展研学旅游", false⟩
theorem rule_3a12a0ee0679_60 (xs : List Entry) :
    review check_3a12a0ee0679_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a12a0ee0679_60 x :=
  witness _ _
example : tests check_3a12a0ee0679_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第六条（节选）　县级以上人民政府应当将林地保护利用规划纳入国土空间总体规划。
县级以上职责
-/
def check_d27e3fa95473_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将林地保护利用规划纳入国土空间总体规划", false⟩
theorem rule_d27e3fa95473_6 (xs : List Entry) :
    review check_d27e3fa95473_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d27e3fa95473_6 x :=
  witness _ _
example : tests check_d27e3fa95473_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十一条（节选）　县级以上人民政府林业主管部门应当将审核情况逐级报省人民政府林业主管部门备案。
县级以上职责
-/
def check_d27e3fa95473_31 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "将审核情况逐级报省人民政府林业主管部门备案", false⟩
theorem rule_d27e3fa95473_31 (xs : List Entry) :
    review check_d27e3fa95473_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d27e3fa95473_31 x :=
  witness _ _
example : tests check_d27e3fa95473_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十三条（节选）　县级以上人民政府及其相关部门应当引导、服务、保障企业对自主技术创新研发成果依法申请专利进行保护。
县级以上职责
-/
def check_e1751eec006a_33 : Rule := ⟨.countyUp, "县级以上人民政府及其相关部门", "引导、服务、保障企业对自主技术创新研发成果依法申请专利进行保护", false⟩
theorem rule_e1751eec006a_33 (xs : List Entry) :
    review check_e1751eec006a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1751eec006a_33 x :=
  witness _ _
example : tests check_e1751eec006a_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十五条（节选）　县级以上人民政府标准化行政主管部门、有关行政主管部门应当向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，依法受理投诉、举报，并及时予以处理。
县级以上职责
-/
def check_e1751eec006a_45 : Rule := ⟨.countyUp, "县级以上人民政府标准化行政主管部门、有关行政主管部门", "向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，依法受理投诉、举报，并及时予以处理", false⟩
theorem rule_e1751eec006a_45 (xs : List Entry) :
    review check_e1751eec006a_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1751eec006a_45 x :=
  witness _ _
example : tests check_e1751eec006a_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三条（节选）　各级人民政府应当加强档案工作，将档案事业纳入国民经济和社会发展规划，把档案事业发展经费列入同级财政预算，加强档案基础设施建设、信息化建设以及档案的保护利用，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_072672fd3846_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，将档案事业纳入国民经济和社会发展规划，把档案事业发展经费列入同级财政预算，加强档案基础设施建设、信息化建设以及档案的保护利用，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_072672fd3846_3 (xs : List Entry) :
    review check_072672fd3846_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072672fd3846_3 x :=
  witness _ _
example : tests check_072672fd3846_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第八条（节选）　县级以上人民政府、档案主管部门应当鼓励和支持开展档案工作交流与合作。
县级以上职责
-/
def check_072672fd3846_8 : Rule := ⟨.countyUp, "县级以上人民政府、档案主管部门", "鼓励和支持开展档案工作交流与合作", false⟩
theorem rule_072672fd3846_8 (xs : List Entry) :
    review check_072672fd3846_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072672fd3846_8 x :=
  witness _ _
example : tests check_072672fd3846_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十八条（节选）　任何单位和个人不得买卖属于国家所有的档案。
普遍禁止
-/
def check_072672fd3846_28 : Rule := ⟨.publicActors, "任何单位和个人", "买卖属于国家所有的档案", true⟩
theorem rule_072672fd3846_28 (xs : List Entry) :
    review check_072672fd3846_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072672fd3846_28 x :=
  witness _ _
example : tests check_072672fd3846_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十四条（节选）　任何单位和个人不得擅自公布不属于自己所有的档案。
普遍禁止
-/
def check_072672fd3846_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布不属于自己所有的档案", true⟩
theorem rule_072672fd3846_34 (xs : List Entry) :
    review check_072672fd3846_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072672fd3846_34 x :=
  witness _ _
example : tests check_072672fd3846_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十九条（节选）　各级人民政府、林业主管部门及其他相关部门应当组织开展经常性的森林防灭火宣传，普及森林防灭火知识和安全避险知识，提高全社会的森林防灭火意识。
各级职责
-/
def check_af5eaa2da33e_19 : Rule := ⟨.localLevels, "各级人民政府、林业主管部门及其他相关部门", "组织开展经常性的森林防灭火宣传，普及森林防灭火知识和安全避险知识，提高全社会的森林防灭火意识", false⟩
theorem rule_af5eaa2da33e_19 (xs : List Entry) :
    review check_af5eaa2da33e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af5eaa2da33e_19 x :=
  witness _ _
example : tests check_af5eaa2da33e_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十一条（节选）　县级以上人民政府森林防灭火指挥机构办公室应当建立森林防灭火专用车辆、器材、设备和设施的维修、保管和使用管理制度，定期进行检查，保持良好状态，保证防火灭火需要。
县级以上职责
-/
def check_af5eaa2da33e_31 : Rule := ⟨.countyUp, "县级以上人民政府森林防灭火指挥机构办公室", "建立森林防灭火专用车辆、器材、设备和设施的维修、保管和使用管理制度，定期进行检查，保持良好状态，保证防火灭火需要", false⟩
theorem rule_af5eaa2da33e_31 (xs : List Entry) :
    review check_af5eaa2da33e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af5eaa2da33e_31 x :=
  witness _ _
example : tests check_af5eaa2da33e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第七条（节选）　各级人民政府及有关部门、气象主管机构应当向社会宣传普及气候资源保护与开发利用的基本知识和法律、法规，增强公众的气候资源保护与开发利用意识。
各级职责
-/
def check_aa763e748043_7 : Rule := ⟨.localLevels, "各级人民政府及有关部门、气象主管机构", "向社会宣传普及气候资源保护与开发利用的基本知识和法律、法规，增强公众的气候资源保护与开发利用意识", false⟩
theorem rule_aa763e748043_7 (xs : List Entry) :
    review check_aa763e748043_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa763e748043_7 x :=
  witness _ _
example : tests check_aa763e748043_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第八条（节选）　县级以上人民政府及有关部门、气象主管机构应当加强气候资源保护与开发利用的监督管理，畅通投诉举报渠道，依法查处破坏气候资源的违法行为。
县级以上职责
-/
def check_aa763e748043_8 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门、气象主管机构", "加强气候资源保护与开发利用的监督管理，畅通投诉举报渠道，依法查处破坏气候资源的违法行为", false⟩
theorem rule_aa763e748043_8 (xs : List Entry) :
    review check_aa763e748043_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa763e748043_8 x :=
  witness _ _
example : tests check_aa763e748043_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第四条（节选）　县级以上人民政府应当加强对气象信息服务工作的领导、组织和协调，发挥气象信息为社会公众、政府决策和经济发展服务的作用。
县级以上职责
-/
def check_f6cfb5b52b2d_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对气象信息服务工作的领导、组织和协调，发挥气象信息为社会公众、政府决策和经济发展服务的作用", false⟩
theorem rule_f6cfb5b52b2d_4 (xs : List Entry) :
    review check_f6cfb5b52b2d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_4 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第五条（节选）　各级人民政府、有关部门应当向社会宣传普及气象法律法规和气象灾害防御知识，增强全社会气象灾害风险意识，提高公众避险、避灾、自救、互救等能力。
各级职责
-/
def check_f6cfb5b52b2d_5 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "向社会宣传普及气象法律法规和气象灾害防御知识，增强全社会气象灾害风险意识，提高公众避险、避灾、自救、互救等能力", false⟩
theorem rule_f6cfb5b52b2d_5 (xs : List Entry) :
    review check_f6cfb5b52b2d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_5 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十二条（节选）　各级人民政府、有关部门应当采取自建、租用、政府购买服务等多种方式，加强行政村、城市社区气象信息传播设施建设，将气象防灾减灾纳入基层网格化管理，提升基层气象信息服务能力。
各级职责
-/
def check_f6cfb5b52b2d_12 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取自建、租用、政府购买服务等多种方式，加强行政村、城市社区气象信息传播设施建设，将气象防灾减灾纳入基层网格化管理，提升基层气象信息服务能力", false⟩
theorem rule_f6cfb5b52b2d_12 (xs : List Entry) :
    review check_f6cfb5b52b2d_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_12 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当通过多种途径及时向本辖区公众广泛传播气象灾害预警信号。
乡镇和街道职责
-/
def check_f6cfb5b52b2d_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "通过多种途径及时向本辖区公众广泛传播气象灾害预警信号", false⟩
theorem rule_f6cfb5b52b2d_14 (xs : List Entry) :
    review check_f6cfb5b52b2d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_14 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十六条（节选）　县级以上人民政府、有关部门应当制定气象灾害应急预案，建立以气象灾害预警为先导的联动机制，按照气象灾害预警级别制定防范应对措施，细化分灾种、分区域、分行业专项工作指引。
县级以上职责
-/
def check_f6cfb5b52b2d_16 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "制定气象灾害应急预案，建立以气象灾害预警为先导的联动机制，按照气象灾害预警级别制定防范应对措施，细化分灾种、分区域、分行业专项工作指引", false⟩
theorem rule_f6cfb5b52b2d_16 (xs : List Entry) :
    review check_f6cfb5b52b2d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_16 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
