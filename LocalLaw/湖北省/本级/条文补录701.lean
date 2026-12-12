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

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第八条（节选）　县级以上人民政府应当制定激励、保障措施，鼓励、支持单位和个人开展技术创新形成专利，采取专利权入股、质押、转化、许可实施等多种形式运用专利，实现专利技术的商品化和产业化。
县级以上职责
-/
def check_5516b293877e_8 : Rule := ⟨.countyUp, "县级以上人民政府", "制定激励、保障措施，鼓励、支持单位和个人开展技术创新形成专利，采取专利权入股、质押、转化、许可实施等多种形式运用专利，实现专利技术的商品化和产业化", false⟩
theorem rule_5516b293877e_8 (xs : List Entry) :
    review check_5516b293877e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5516b293877e_8 x :=
  witness _ _
example : tests check_5516b293877e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十一条（节选）　县级以上人民政府有关部门应当指导、帮助中小微企业、初创企业建立健全专利管理制度，为拥有专利技术的中小微企业、初创企业提供办公与生产场所、融资、信息、技术咨询等方面的服务，提高专利创造和运用能力。
县级以上职责
-/
def check_5516b293877e_11 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "指导、帮助中小微企业、初创企业建立健全专利管理制度，为拥有专利技术的中小微企业、初创企业提供办公与生产场所、融资、信息、技术咨询等方面的服务，提高专利创造和运用能力", false⟩
theorem rule_5516b293877e_11 (xs : List Entry) :
    review check_5516b293877e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5516b293877e_11 x :=
  witness _ _
example : tests check_5516b293877e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第三十条（节选）　县级以上人民政府及其中医药主管部门应当加强中医药文化研究，收集、整理传统中医药典籍、古迹、医学名人事迹等中医药文化资源，加强中医药文物、古迹保护。
县级以上职责
-/
def check_b4d0975baf0a_30 : Rule := ⟨.countyUp, "县级以上人民政府及其中医药主管部门", "加强中医药文化研究，收集、整理传统中医药典籍、古迹、医学名人事迹等中医药文化资源，加强中医药文物、古迹保护", false⟩
theorem rule_b4d0975baf0a_30 (xs : List Entry) :
    review check_b4d0975baf0a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4d0975baf0a_30 x :=
  witness _ _
example : tests check_b4d0975baf0a_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第三十七条（节选）　县级以上人民政府应当根据当地中医药事业发展需要制定中医药科研和技能型人才的引进、培养、服务、激励等政策措施，为中医药人才创新创业、执业、住房、子女入学、就医、户籍办理等提供便利和支持。
县级以上职责
-/
def check_b4d0975baf0a_37 : Rule := ⟨.countyUp, "县级以上人民政府", "根据当地中医药事业发展需要制定中医药科研和技能型人才的引进、培养、服务、激励等政策措施，为中医药人才创新创业、执业、住房、子女入学、就医、户籍办理等提供便利和支持", false⟩
theorem rule_b4d0975baf0a_37 (xs : List Entry) :
    review check_b4d0975baf0a_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4d0975baf0a_37 x :=
  witness _ _
example : tests check_b4d0975baf0a_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三条（节选）　县级以上人民政府应当合理配置教育资源，促进义务教育均衡发展，改善薄弱学校的办学条件，并采取措施，保障农村、贫困地区、少数民族地区实施义务教育。
县级以上职责
-/
def check_ff0a24b463c4_3 : Rule := ⟨.countyUp, "县级以上人民政府", "合理配置教育资源，促进义务教育均衡发展，改善薄弱学校的办学条件，并采取措施，保障农村、贫困地区、少数民族地区实施义务教育", false⟩
theorem rule_ff0a24b463c4_3 (xs : List Entry) :
    review check_ff0a24b463c4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff0a24b463c4_3 x :=
  witness _ _
example : tests check_ff0a24b463c4_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十一条（节选）　县级以上人民政府应当按照规定为异地交流教师、特岗教师、资教教师建立周转宿舍。
县级以上职责
-/
def check_ff0a24b463c4_11 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定为异地交流教师、特岗教师、资教教师建立周转宿舍", false⟩
theorem rule_ff0a24b463c4_11 (xs : List Entry) :
    review check_ff0a24b463c4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff0a24b463c4_11 x :=
  witness _ _
example : tests check_ff0a24b463c4_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十条（节选）　县级以上人民政府应当健全完善中小学编制管理制度，并根据学生人数变化和教育教学需要，建立动态调整机制，保持教师队伍年龄结构和专业结构的合理性、适应性。
县级以上职责
-/
def check_ff0a24b463c4_40 : Rule := ⟨.countyUp, "县级以上人民政府", "健全完善中小学编制管理制度，并根据学生人数变化和教育教学需要，建立动态调整机制，保持教师队伍年龄结构和专业结构的合理性、适应性", false⟩
theorem rule_ff0a24b463c4_40 (xs : List Entry) :
    review check_ff0a24b463c4_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff0a24b463c4_40 x :=
  witness _ _
example : tests check_ff0a24b463c4_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十条（节选）　任何单位和个人不得强制或者变相强制学校、教师、学生统一订购、使用教辅材料及报刊杂志。
普遍禁止
-/
def check_ff0a24b463c4_50 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制学校、教师、学生统一订购、使用教辅材料及报刊杂志", true⟩
theorem rule_ff0a24b463c4_50 (xs : List Entry) :
    review check_ff0a24b463c4_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff0a24b463c4_50 x :=
  witness _ _
example : tests check_ff0a24b463c4_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十四条（节选）　县级以上人民政府应当按照学生人均公用经费标准和学校实际接收人数，及时足额向接收进城务工人员子女的学校拨付教育经费。
县级以上职责
-/
def check_ff0a24b463c4_54 : Rule := ⟨.countyUp, "县级以上人民政府", "按照学生人均公用经费标准和学校实际接收人数，及时足额向接收进城务工人员子女的学校拨付教育经费", false⟩
theorem rule_ff0a24b463c4_54 (xs : List Entry) :
    review check_ff0a24b463c4_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff0a24b463c4_54 x :=
  witness _ _
example : tests check_ff0a24b463c4_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十九条（节选）　任何组织和个人不得在国家人体器官分配与共享系统外擅自分配捐献的器官。
普遍禁止
-/
def check_f66958f37e39_29 : Rule := ⟨.publicActors, "任何组织和个人", "在国家人体器官分配与共享系统外擅自分配捐献的器官", true⟩
theorem rule_f66958f37e39_29 (xs : List Entry) :
    review check_f66958f37e39_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f66958f37e39_29 x :=
  witness _ _
example : tests check_f66958f37e39_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第三十九条（节选）　县级以上人民政府人力资源和社会保障、市场监督管理等部门应当加强对互联网招聘平台的监督管理，依法规范互联网招聘活动。
县级以上职责
-/
def check_e89c8cff8cf9_39 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障、市场监督管理等部门", "加强对互联网招聘平台的监督管理，依法规范互联网招聘活动", false⟩
theorem rule_e89c8cff8cf9_39 (xs : List Entry) :
    review check_e89c8cff8cf9_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e89c8cff8cf9_39 x :=
  witness _ _
example : tests check_e89c8cff8cf9_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十四条（节选）　县级以上人民政府及其人力资源和社会保障、科技、财政等部门应当支持企业工会开展职工技术创新成果评选表彰活动，将符合条件的职工技术创新成果纳入科学技术奖评选范围。
县级以上职责
-/
def check_a5e0560f81e7_24 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源和社会保障、科技、财政等部门", "支持企业工会开展职工技术创新成果评选表彰活动，将符合条件的职工技术创新成果纳入科学技术奖评选范围", false⟩
theorem rule_a5e0560f81e7_24 (xs : List Entry) :
    review check_a5e0560f81e7_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5e0560f81e7_24 x :=
  witness _ _
example : tests check_a5e0560f81e7_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十三条（节选）　各级人民政府及有关部门应当建立和完善对企业的检查制度，避免重复检查、多头检查。
各级职责
-/
def check_26ab622a738a_13 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "建立和完善对企业的检查制度，避免重复检查、多头检查", false⟩
theorem rule_26ab622a738a_13 (xs : List Entry) :
    review check_26ab622a738a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26ab622a738a_13 x :=
  witness _ _
example : tests check_26ab622a738a_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十三条（节选）　县级以上人民政府及有关部门应当采取有效措施，加强对招标投标和政府采购的全过程监管、信用监管，畅通投诉举报渠道，依法纠正和查处违法违规行为，追究相关责任单位和人员的责任。
县级以上职责
-/
def check_fccf89162cd6_13 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "采取有效措施，加强对招标投标和政府采购的全过程监管、信用监管，畅通投诉举报渠道，依法纠正和查处违法违规行为，追究相关责任单位和人员的责任", false⟩
theorem rule_fccf89162cd6_13 (xs : List Entry) :
    review check_fccf89162cd6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fccf89162cd6_13 x :=
  witness _ _
example : tests check_fccf89162cd6_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第二十三条（节选）　县级以上人民政府市场监督管理等部门应当优化企业注销办理流程、精简申请材料、压缩办理时间、降低注销成本，依托全省一体化在线政务服务平台，推行集中受理市场主体办理营业执照、税务、社会保险、公积金、海关、印章、相关行政许可等各类注销业务申请，分类同步办理、一次办结。
县级以上职责
-/
def check_fccf89162cd6_23 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理等部门", "优化企业注销办理流程、精简申请材料、压缩办理时间、降低注销成本，依托全省一体化在线政务服务平台，推行集中受理市场主体办理营业执照、税务、社会保险、公积金、海关、印章、相关行政许可等各类注销业务申请，分类同步办理、一次办结", false⟩
theorem rule_fccf89162cd6_23 (xs : List Entry) :
    review check_fccf89162cd6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fccf89162cd6_23 x :=
  witness _ _
example : tests check_fccf89162cd6_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第二十六条（节选）　任何单位和个人不得违法对外商投资设置准入限制或者歧视性条件。
普遍禁止
-/
def check_fccf89162cd6_26 : Rule := ⟨.publicActors, "任何单位和个人", "违法对外商投资设置准入限制或者歧视性条件", true⟩
theorem rule_fccf89162cd6_26 (xs : List Entry) :
    review check_fccf89162cd6_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fccf89162cd6_26 x :=
  witness _ _
example : tests check_fccf89162cd6_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十三条（节选）　各级人民政府及有关部门应当及时提供有关政务服务数据，实施数据使用全过程管理，强化数据安全，依法保护个人隐私和商业秘密。
各级职责
-/
def check_fccf89162cd6_33 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "及时提供有关政务服务数据，实施数据使用全过程管理，强化数据安全，依法保护个人隐私和商业秘密", false⟩
theorem rule_fccf89162cd6_33 (xs : List Entry) :
    review check_fccf89162cd6_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fccf89162cd6_33 x :=
  witness _ _
example : tests check_fccf89162cd6_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十七条（节选）　县级以上人民政府应当在政府门户网站设置惠企政策专区、企业专属网页，向社会公布惠企政策清单，为企业提供一站式在线检索、订阅服务。
县级以上职责
-/
def check_fccf89162cd6_37 : Rule := ⟨.countyUp, "县级以上人民政府", "在政府门户网站设置惠企政策专区、企业专属网页，向社会公布惠企政策清单，为企业提供一站式在线检索、订阅服务", false⟩
theorem rule_fccf89162cd6_37 (xs : List Entry) :
    review check_fccf89162cd6_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fccf89162cd6_37 x :=
  witness _ _
example : tests check_fccf89162cd6_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第三十二条（节选）　县级以上人民政府农业农村、文化和旅游等主管部门应当支持茶产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、健康养生等产业融合发展，科学引导建设茶博园、茶主题公园、特色村镇等，发展茶旅游休闲项目，提升茶产业综合效益。
县级以上职责
-/
def check_77bfe32ea24e_32 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、文化和旅游等主管部门", "支持茶产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、健康养生等产业融合发展，科学引导建设茶博园、茶主题公园、特色村镇等，发展茶旅游休闲项目，提升茶产业综合效益", false⟩
theorem rule_77bfe32ea24e_32 (xs : List Entry) :
    review check_77bfe32ea24e_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77bfe32ea24e_32 x :=
  witness _ _
example : tests check_77bfe32ea24e_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第三十七条（节选）　县级以上人民政府农业农村、人力资源和社会保障、教育等主管部门应当加强茶叶种植、加工、营销和茶文化等方面实用人才和高技能人才的培养、引进和服务，组织开展技能培训、等级认定和专项职业能力考核，支持有条件的大中专院（职）校开设茶学相关专业，培育茶产业人才。
县级以上职责
-/
def check_77bfe32ea24e_37 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、人力资源和社会保障、教育等主管部门", "加强茶叶种植、加工、营销和茶文化等方面实用人才和高技能人才的培养、引进和服务，组织开展技能培训、等级认定和专项职业能力考核，支持有条件的大中专院（职）校开设茶学相关专业，培育茶产业人才", false⟩
theorem rule_77bfe32ea24e_37 (xs : List Entry) :
    review check_77bfe32ea24e_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77bfe32ea24e_37 x :=
  witness _ _
example : tests check_77bfe32ea24e_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第十六条（节选）　县级以上人民政府信息化主管部门应当定期公布信息产业关键技术和产品指南，引导和支持信息产业发展。
县级以上职责
-/
def check_fc111b2819ed_16 : Rule := ⟨.countyUp, "县级以上人民政府信息化主管部门", "定期公布信息产业关键技术和产品指南，引导和支持信息产业发展", false⟩
theorem rule_fc111b2819ed_16 (xs : List Entry) :
    review check_fc111b2819ed_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc111b2819ed_16 x :=
  witness _ _
example : tests check_fc111b2819ed_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第二十三条（节选）　县级以上人民政府信息化主管部门应当加强对农村信息化基础设施、信息服务平台、信息服务体系建设的指导和协调。
县级以上职责
-/
def check_fc111b2819ed_23 : Rule := ⟨.countyUp, "县级以上人民政府信息化主管部门", "加强对农村信息化基础设施、信息服务平台、信息服务体系建设的指导和协调", false⟩
theorem rule_fc111b2819ed_23 (xs : List Entry) :
    review check_fc111b2819ed_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc111b2819ed_23 x :=
  witness _ _
example : tests check_fc111b2819ed_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十一条（节选）　县级以上人民政府应当对向公众开放的学校体育场馆、设施予以支持，通过政府购买服务、办理有关责任保险等方式加强安全保障。
县级以上职责
-/
def check_6b7b02789fb2_21 : Rule := ⟨.countyUp, "县级以上人民政府", "对向公众开放的学校体育场馆、设施予以支持，通过政府购买服务、办理有关责任保险等方式加强安全保障", false⟩
theorem rule_6b7b02789fb2_21 (xs : List Entry) :
    review check_6b7b02789fb2_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b7b02789fb2_21 x :=
  witness _ _
example : tests check_6b7b02789fb2_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当组织、指导社区、村（居）民委员会创新健身项目和方法，开展覆盖广泛、灵活多样、便于参与的健身活动。
乡镇和街道职责
-/
def check_6b7b02789fb2_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、指导社区、村（居）民委员会创新健身项目和方法，开展覆盖广泛、灵活多样、便于参与的健身活动", false⟩
theorem rule_6b7b02789fb2_26 (xs : List Entry) :
    review check_6b7b02789fb2_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b7b02789fb2_26 x :=
  witness _ _
example : tests check_6b7b02789fb2_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第三十四条（节选）　县级以上人民政府体育主管部门应当鼓励、支持、规范群众性体育社会组织发展，建立健全体育社会组织网络体系，加强对体育社会组织的监督，完善体育社会组织信用记录制度。
县级以上职责
-/
def check_6b7b02789fb2_34 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "鼓励、支持、规范群众性体育社会组织发展，建立健全体育社会组织网络体系，加强对体育社会组织的监督，完善体育社会组织信用记录制度", false⟩
theorem rule_6b7b02789fb2_34 (xs : List Entry) :
    review check_6b7b02789fb2_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b7b02789fb2_34 x :=
  witness _ _
example : tests check_6b7b02789fb2_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十六条（节选）　县级以上人民政府应当依法建立完善清单化管理制度，实行权力清单、责任清单、市场准入负面清单和涉企收费目录清单等管理。
县级以上职责
-/
def check_48e33b1633c8_26 : Rule := ⟨.countyUp, "县级以上人民政府", "依法建立完善清单化管理制度，实行权力清单、责任清单、市场准入负面清单和涉企收费目录清单等管理", false⟩
theorem rule_48e33b1633c8_26 (xs : List Entry) :
    review check_48e33b1633c8_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48e33b1633c8_26 x :=
  witness _ _
example : tests check_48e33b1633c8_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十三条（节选）　县级以上人民政府、人民法院、人民检察院应当向本级人民代表大会及其常务委员会报告年度全面深化改革工作情况，自觉接受监督。
县级以上职责
-/
def check_48e33b1633c8_33 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院、人民检察院", "向本级人民代表大会及其常务委员会报告年度全面深化改革工作情况，自觉接受监督", false⟩
theorem rule_48e33b1633c8_33 (xs : List Entry) :
    review check_48e33b1633c8_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48e33b1633c8_33 x :=
  witness _ _
example : tests check_48e33b1633c8_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十四条（节选）　县级以上人民政府应当建立举报、投诉平台，及时受理、核实、处理单位和个人的举报、投诉，自觉接受社会监督。
县级以上职责
-/
def check_48e33b1633c8_34 : Rule := ⟨.countyUp, "县级以上人民政府", "建立举报、投诉平台，及时受理、核实、处理单位和个人的举报、投诉，自觉接受社会监督", false⟩
theorem rule_48e33b1633c8_34 (xs : List Entry) :
    review check_48e33b1633c8_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48e33b1633c8_34 x :=
  witness _ _
example : tests check_48e33b1633c8_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第十五条（节选）　县级以上人民政府应当规划、配套建设公共交通站场、市政设施等，优化公共交通路线，将公共图书馆标志纳入路标、路牌、公共交通等城市公共标识系统，并按照有关标准改善公共图书馆周边的安全、卫生和环境状况。
县级以上职责
-/
def check_50741d75a530_15 : Rule := ⟨.countyUp, "县级以上人民政府", "规划、配套建设公共交通站场、市政设施等，优化公共交通路线，将公共图书馆标志纳入路标、路牌、公共交通等城市公共标识系统，并按照有关标准改善公共图书馆周边的安全、卫生和环境状况", false⟩
theorem rule_50741d75a530_15 (xs : List Entry) :
    review check_50741d75a530_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50741d75a530_15 x :=
  witness _ _
example : tests check_50741d75a530_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十条（节选）　县级以上人民政府文化主管部门应当对公共图书馆志愿服务给予必要的指导和支持。
县级以上职责
-/
def check_50741d75a530_40 : Rule := ⟨.countyUp, "县级以上人民政府文化主管部门", "对公共图书馆志愿服务给予必要的指导和支持", false⟩
theorem rule_50741d75a530_40 (xs : List Entry) :
    review check_50741d75a530_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50741d75a530_40 x :=
  witness _ _
example : tests check_50741d75a530_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第六条（节选）　村（居）民委员会应当根据村（居）民的需求开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务工作。
村居委员会职责
-/
def check_944564c8d6fe_6 : Rule := ⟨.committees, "村（居）民委员会", "根据村（居）民的需求开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务工作", false⟩
theorem rule_944564c8d6fe_6 (xs : List Entry) :
    review check_944564c8d6fe_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_944564c8d6fe_6 x :=
  witness _ _
example : tests check_944564c8d6fe_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第二十一条（节选）　县级以上人民政府及文化、新闻出版、广播电视、电影等主管部门应当发挥文艺创作、生产、演出单位的骨干作用，引导、扶持民间文化团体健康发展，丰富公共文化产品供给。
县级以上职责
-/
def check_944564c8d6fe_21 : Rule := ⟨.countyUp, "县级以上人民政府及文化、新闻出版、广播电视、电影等主管部门", "发挥文艺创作、生产、演出单位的骨干作用，引导、扶持民间文化团体健康发展，丰富公共文化产品供给", false⟩
theorem rule_944564c8d6fe_21 (xs : List Entry) :
    review check_944564c8d6fe_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_944564c8d6fe_21 x :=
  witness _ _
example : tests check_944564c8d6fe_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第二十四条（节选）　县级以上人民政府文化、体育等主管部门应当结合实际，在技术、场地、资金等方面对群众性文化体育活动给予支持和帮助，引导群众性文化体育活动健康、规范、有序开展。
县级以上职责
-/
def check_944564c8d6fe_24 : Rule := ⟨.countyUp, "县级以上人民政府文化、体育等主管部门", "结合实际，在技术、场地、资金等方面对群众性文化体育活动给予支持和帮助，引导群众性文化体育活动健康、规范、有序开展", false⟩
theorem rule_944564c8d6fe_24 (xs : List Entry) :
    review check_944564c8d6fe_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_944564c8d6fe_24 x :=
  witness _ _
example : tests check_944564c8d6fe_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三十三条（节选）　各级人民政府及文化、新闻出版、广播电视、电影等主管部门应当组织公共文化机构和文化企业在农村、社区、校园、企业、军营等开展经常性的公共文化流动服务，并根据实际情况建立流动服务点，促进优质公共文化资源向基层流动。
各级职责
-/
def check_944564c8d6fe_33 : Rule := ⟨.localLevels, "各级人民政府及文化、新闻出版、广播电视、电影等主管部门", "组织公共文化机构和文化企业在农村、社区、校园、企业、军营等开展经常性的公共文化流动服务，并根据实际情况建立流动服务点，促进优质公共文化资源向基层流动", false⟩
theorem rule_944564c8d6fe_33 (xs : List Entry) :
    review check_944564c8d6fe_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_944564c8d6fe_33 x :=
  witness _ _
example : tests check_944564c8d6fe_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三十六条（节选）　各级人民政府应当建立健全政府向社会力量购买公共文化服务的机制，制定本地区政府向社会力量购买公共文化服务的指导性目录或者具体购买目录，并及时向社会公布。
各级职责
-/
def check_944564c8d6fe_36 : Rule := ⟨.localLevels, "各级人民政府", "建立健全政府向社会力量购买公共文化服务的机制，制定本地区政府向社会力量购买公共文化服务的指导性目录或者具体购买目录，并及时向社会公布", false⟩
theorem rule_944564c8d6fe_36 (xs : List Entry) :
    review check_944564c8d6fe_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_944564c8d6fe_36 x :=
  witness _ _
example : tests check_944564c8d6fe_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十六条（节选）　县级以上人民政府司法行政主管部门应当统筹公共法律服务资源，整合各项公共法律服务事项，拓展热线平台和网络平台功能。
县级以上职责
-/
def check_bd33d7233293_16 : Rule := ⟨.countyUp, "县级以上人民政府司法行政主管部门", "统筹公共法律服务资源，整合各项公共法律服务事项，拓展热线平台和网络平台功能", false⟩
theorem rule_bd33d7233293_16 (xs : List Entry) :
    review check_bd33d7233293_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd33d7233293_16 x :=
  witness _ _
example : tests check_bd33d7233293_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第二十九条（节选）　县级以上人民政府司法行政主管部门应当在省数字政府建设总体框架下加强公共法律服务平台信息化建设和移动端功能建设，实现实体、热线、网络平台融通发展，服务资源整合优化，线上线下融合服务。
县级以上职责
-/
def check_bd33d7233293_29 : Rule := ⟨.countyUp, "县级以上人民政府司法行政主管部门", "在省数字政府建设总体框架下加强公共法律服务平台信息化建设和移动端功能建设，实现实体、热线、网络平台融通发展，服务资源整合优化，线上线下融合服务", false⟩
theorem rule_bd33d7233293_29 (xs : List Entry) :
    review check_bd33d7233293_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd33d7233293_29 x :=
  witness _ _
example : tests check_bd33d7233293_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第五条（节选）　县级以上人民政府应当推进电子招标投标平台建设，利用信息网络开展电子招标投标。
县级以上职责
-/
def check_f89ec83c9176_5 : Rule := ⟨.countyUp, "县级以上人民政府", "推进电子招标投标平台建设，利用信息网络开展电子招标投标", false⟩
theorem rule_f89ec83c9176_5 (xs : List Entry) :
    review check_f89ec83c9176_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f89ec83c9176_5 x :=
  witness _ _
example : tests check_f89ec83c9176_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第七条（节选）　任何单位和个人不得损坏、擅自移动该标桩、界桩。
普遍禁止
-/
def check_90ef4a6a5fc5_7 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、擅自移动该标桩、界桩", true⟩
theorem rule_90ef4a6a5fc5_7 (xs : List Entry) :
    review check_90ef4a6a5fc5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_90ef4a6a5fc5_7 x :=
  witness _ _
example : tests check_90ef4a6a5fc5_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十三条（节选）　县级以上人民政府应当建立健全政府主导，交通运输、公安、经济和信息化、国土资源、工商行政管理、质量技术监督、安全生产监督、城市管理等部门按照各自职责负责实施的公路超限运输联合治理工作机制。
县级以上职责
-/
def check_90ef4a6a5fc5_23 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全政府主导，交通运输、公安、经济和信息化、国土资源、工商行政管理、质量技术监督、安全生产监督、城市管理等部门按照各自职责负责实施的公路超限运输联合治理工作机制", false⟩
theorem rule_90ef4a6a5fc5_23 (xs : List Entry) :
    review check_90ef4a6a5fc5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_90ef4a6a5fc5_23 x :=
  witness _ _
example : tests check_90ef4a6a5fc5_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十六条（节选）　县级以上人民政府及其交通运输主管部门、公安机关应当建立公路路政管理信息公开制度，完善公众参与程序，为公众参与和监督公路路政管理工作提供便利。
县级以上职责
-/
def check_90ef4a6a5fc5_36 : Rule := ⟨.countyUp, "县级以上人民政府及其交通运输主管部门、公安机关", "建立公路路政管理信息公开制度，完善公众参与程序，为公众参与和监督公路路政管理工作提供便利", false⟩
theorem rule_90ef4a6a5fc5_36 (xs : List Entry) :
    review check_90ef4a6a5fc5_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_90ef4a6a5fc5_36 x :=
  witness _ _
example : tests check_90ef4a6a5fc5_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当支持在社区设置社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供膳食加工、外送以及集中用餐服务。
乡镇和街道职责
-/
def check_1fe3565e0c3c_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持在社区设置社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供膳食加工、外送以及集中用餐服务", false⟩
theorem rule_1fe3565e0c3c_33 (xs : List Entry) :
    review check_1fe3565e0c3c_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_33 x :=
  witness _ _
example : tests check_1fe3565e0c3c_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当推进老年人认知障碍的早期预防和干预工作，明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求。
县级以上职责
-/
def check_1fe3565e0c3c_38 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推进老年人认知障碍的早期预防和干预工作，明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求", false⟩
theorem rule_1fe3565e0c3c_38 (xs : List Entry) :
    review check_1fe3565e0c3c_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_38 x :=
  witness _ _
example : tests check_1fe3565e0c3c_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第四十八条（节选）　县级以上人民政府卫生健康部门应当将养老机构中具备条件的医疗卫生机构纳入医疗联合体管理，与医疗联合体内的医院实现双向转诊。
县级以上职责
-/
def check_1fe3565e0c3c_48 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康部门", "将养老机构中具备条件的医疗卫生机构纳入医疗联合体管理，与医疗联合体内的医院实现双向转诊", false⟩
theorem rule_1fe3565e0c3c_48 (xs : List Entry) :
    review check_1fe3565e0c3c_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_48 x :=
  witness _ _
example : tests check_1fe3565e0c3c_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六十六条（节选）　县级以上人民政府民政、卫生健康、医疗保障等部门应当组织开展老年人能力综合评估，科学确定老年人养老服务需求类型和照料护理等级。
县级以上职责
-/
def check_1fe3565e0c3c_66 : Rule := ⟨.countyUp, "县级以上人民政府民政、卫生健康、医疗保障等部门", "组织开展老年人能力综合评估，科学确定老年人养老服务需求类型和照料护理等级", false⟩
theorem rule_1fe3565e0c3c_66 (xs : List Entry) :
    review check_1fe3565e0c3c_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_66 x :=
  witness _ _
example : tests check_1fe3565e0c3c_66 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六十八条（节选）　县级以上人民政府应当推动智慧养老产业发展，制定完善智慧养老相关产品和服务标准，定期发布智慧养老应用场景，加强物联网、大数据、人工智能等信息技术在养老服务领域中的应用，提升老年人生活品质。
县级以上职责
-/
def check_1fe3565e0c3c_68 : Rule := ⟨.countyUp, "县级以上人民政府", "推动智慧养老产业发展，制定完善智慧养老相关产品和服务标准，定期发布智慧养老应用场景，加强物联网、大数据、人工智能等信息技术在养老服务领域中的应用，提升老年人生活品质", false⟩
theorem rule_1fe3565e0c3c_68 (xs : List Entry) :
    review check_1fe3565e0c3c_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_68 x :=
  witness _ _
example : tests check_1fe3565e0c3c_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第七十三条（节选）　县级以上人民政府民政、公安、市场监管、地方金融管理等部门应当加强对养老服务领域非法集资、诈骗的监测、分析和预警。
县级以上职责
-/
def check_1fe3565e0c3c_73 : Rule := ⟨.countyUp, "县级以上人民政府民政、公安、市场监管、地方金融管理等部门", "加强对养老服务领域非法集资、诈骗的监测、分析和预警", false⟩
theorem rule_1fe3565e0c3c_73 (xs : List Entry) :
    review check_1fe3565e0c3c_73 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_73 x :=
  witness _ _
example : tests check_1fe3565e0c3c_73 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第七十五条（节选）　县级以上人民政府民政、卫生健康、市场监管等部门应当按照各自职责，依法受理与养老服务相关的投诉、举报，按照规定及时核实处理。
县级以上职责
-/
def check_1fe3565e0c3c_75 : Rule := ⟨.countyUp, "县级以上人民政府民政、卫生健康、市场监管等部门", "按照各自职责，依法受理与养老服务相关的投诉、举报，按照规定及时核实处理", false⟩
theorem rule_1fe3565e0c3c_75 (xs : List Entry) :
    review check_1fe3565e0c3c_75 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_75 x :=
  witness _ _
example : tests check_1fe3565e0c3c_75 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第七十六条（节选）　任何单位和个人不得实施扰乱养老服务场所秩序、危害人身安全的行为。
普遍禁止
-/
def check_1fe3565e0c3c_76 : Rule := ⟨.publicActors, "任何单位和个人", "实施扰乱养老服务场所秩序、危害人身安全的行为", true⟩
theorem rule_1fe3565e0c3c_76 (xs : List Entry) :
    review check_1fe3565e0c3c_76 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe3565e0c3c_76 x :=
  witness _ _
example : tests check_1fe3565e0c3c_76 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十七条（节选）　各级人民政府及其农业（农业机械）主管部门、农机监理机构应当加强农业机械安全法律、法规的宣传，指导、帮助村民委员会和农业生产经营组织对农业机械驾驶、操作人员进行经常性的安全教育。
各级职责
-/
def check_8b7b746f2e6a_27 : Rule := ⟨.localLevels, "各级人民政府及其农业（农业机械）主管部门、农机监理机构", "加强农业机械安全法律、法规的宣传，指导、帮助村民委员会和农业生产经营组织对农业机械驾驶、操作人员进行经常性的安全教育", false⟩
theorem rule_8b7b746f2e6a_27 (xs : List Entry) :
    review check_8b7b746f2e6a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b7b746f2e6a_27 x :=
  witness _ _
example : tests check_8b7b746f2e6a_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第三十一条（节选）　任何单位和个人不得拒绝、阻碍农机监理工作人员依法执行职务。
普遍禁止
-/
def check_8b7b746f2e6a_31 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍农机监理工作人员依法执行职务", true⟩
theorem rule_8b7b746f2e6a_31 (xs : List Entry) :
    review check_8b7b746f2e6a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b7b746f2e6a_31 x :=
  witness _ _
example : tests check_8b7b746f2e6a_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第三条（节选）　各级人民政府应当加强农业生态环境保护的宣传教育，普及农业生态环境保护科学知识，引导公民和企事业组织参与农业生态环境保护，增强全社会保护农业生态环境的意识和法制观念。
各级职责
-/
def check_aefc36a52986_3 : Rule := ⟨.localLevels, "各级人民政府", "加强农业生态环境保护的宣传教育，普及农业生态环境保护科学知识，引导公民和企事业组织参与农业生态环境保护，增强全社会保护农业生态环境的意识和法制观念", false⟩
theorem rule_aefc36a52986_3 (xs : List Entry) :
    review check_aefc36a52986_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aefc36a52986_3 x :=
  witness _ _
example : tests check_aefc36a52986_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十一条（节选）　县级以上人民政府及其农业农村、生态环境等行政主管部门应当设置相应的废弃物回收点，定期集中处理。
县级以上职责
-/
def check_aefc36a52986_11 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、生态环境等行政主管部门", "设置相应的废弃物回收点，定期集中处理", false⟩
theorem rule_aefc36a52986_11 (xs : List Entry) :
    review check_aefc36a52986_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aefc36a52986_11 x :=
  witness _ _
example : tests check_aefc36a52986_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十三条（节选）　县级以上人民政府及其农业农村、水行政、生态环境等行政主管部门应当加强对水产养殖行为的监督和管理。
县级以上职责
-/
def check_aefc36a52986_13 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、水行政、生态环境等行政主管部门", "加强对水产养殖行为的监督和管理", false⟩
theorem rule_aefc36a52986_13 (xs : List Entry) :
    review check_aefc36a52986_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aefc36a52986_13 x :=
  witness _ _
example : tests check_aefc36a52986_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当落实农产品质量安全监督管理责任，协助上级人民政府及其有关部门做好农产品质量安全监督管理工作。
乡镇和街道职责
-/
def check_c543ab12af9d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实农产品质量安全监督管理责任，协助上级人民政府及其有关部门做好农产品质量安全监督管理工作", false⟩
theorem rule_c543ab12af9d_4 (xs : List Entry) :
    review check_c543ab12af9d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_4 x :=
  witness _ _
example : tests check_c543ab12af9d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十一条（节选）　县级以上人民政府及其农业农村、林业、生态环境、自然资源等部门应当建立农产品产地安全保护和污染修复制度，制定产地保护与污染防治规划，加强产地污染防控和污染区修复，净化农产品产地环境。
县级以上职责
-/
def check_c543ab12af9d_11 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业、生态环境、自然资源等部门", "建立农产品产地安全保护和污染修复制度，制定产地保护与污染防治规划，加强产地污染防控和污染区修复，净化农产品产地环境", false⟩
theorem rule_c543ab12af9d_11 (xs : List Entry) :
    review check_c543ab12af9d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_11 x :=
  witness _ _
example : tests check_c543ab12af9d_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十三条（节选）　任何单位和个人不得违反法律、法规规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
普遍禁止
-/
def check_c543ab12af9d_13 : Rule := ⟨.publicActors, "任何单位和个人", "违反法律、法规规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质", true⟩
theorem rule_c543ab12af9d_13 (xs : List Entry) :
    review check_c543ab12af9d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_13 x :=
  witness _ _
example : tests check_c543ab12af9d_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十六条（节选）　县级以上人民政府及其农业农村、林业、市场监督管理、经济和信息化、生态环境、商务等部门应当加强对农业投入品生产、经营、使用的监督管理和指导，推广安全、环保的农业投入品，普及农业投入品科学使用技术。
县级以上职责
-/
def check_c543ab12af9d_16 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业、市场监督管理、经济和信息化、生态环境、商务等部门", "加强对农业投入品生产、经营、使用的监督管理和指导，推广安全、环保的农业投入品，普及农业投入品科学使用技术", false⟩
theorem rule_c543ab12af9d_16 (xs : List Entry) :
    review check_c543ab12af9d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_16 x :=
  witness _ _
example : tests check_c543ab12af9d_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十九条（节选）　县级以上人民政府农业农村、林业主管部门应当引导农产品生产经营企业、农民专业合作社与农业科研机构合作研发优质农产品生产经营全过程的先进技术和装备，开展试验和示范，加快先进适用技术的推广应用。
县级以上职责
-/
def check_c543ab12af9d_39 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "引导农产品生产经营企业、农民专业合作社与农业科研机构合作研发优质农产品生产经营全过程的先进技术和装备，开展试验和示范，加快先进适用技术的推广应用", false⟩
theorem rule_c543ab12af9d_39 (xs : List Entry) :
    review check_c543ab12af9d_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_39 x :=
  witness _ _
example : tests check_c543ab12af9d_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第四十一条（节选）　县级以上人民政府农业农村、林业主管部门应当加强现代农业产业园、特色农产品优势区、智慧农业技术创新工程等项目建设和特色农业品牌培育。
县级以上职责
-/
def check_c543ab12af9d_41 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "加强现代农业产业园、特色农产品优势区、智慧农业技术创新工程等项目建设和特色农业品牌培育", false⟩
theorem rule_c543ab12af9d_41 (xs : List Entry) :
    review check_c543ab12af9d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_41 x :=
  witness _ _
example : tests check_c543ab12af9d_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五十二条（节选）　县级以上人民政府农业农村、林业、市场监督管理等部门应当归集农产品生产经营者名录及其信用信息，并按照规定报送省社会信用信息服务平台，依法开展守信激励和失信惩戒。
县级以上职责
-/
def check_c543ab12af9d_52 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、市场监督管理等部门", "归集农产品生产经营者名录及其信用信息，并按照规定报送省社会信用信息服务平台，依法开展守信激励和失信惩戒", false⟩
theorem rule_c543ab12af9d_52 (xs : List Entry) :
    review check_c543ab12af9d_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_52 x :=
  witness _ _
example : tests check_c543ab12af9d_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五十五条（节选）　县级以上人民政府农业农村、林业、市场监督管理部门应当建立农产品质量安全投诉举报制度，公开投诉举报渠道，及时核实、处理、答复。
县级以上职责
-/
def check_c543ab12af9d_55 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、市场监督管理部门", "建立农产品质量安全投诉举报制度，公开投诉举报渠道，及时核实、处理、答复", false⟩
theorem rule_c543ab12af9d_55 (xs : List Entry) :
    review check_c543ab12af9d_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c543ab12af9d_55 x :=
  witness _ _
example : tests check_c543ab12af9d_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当建立分散供养对象联系、帮扶制度，及时掌握其衣、食、住、医等方面的生活动态，帮助解决生活上的困难。
乡镇和街道职责
-/
def check_d1ef06c1e5ea_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立分散供养对象联系、帮扶制度，及时掌握其衣、食、住、医等方面的生活动态，帮助解决生活上的困难", false⟩
theorem rule_d1ef06c1e5ea_15 (xs : List Entry) :
    review check_d1ef06c1e5ea_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1ef06c1e5ea_15 x :=
  witness _ _
example : tests check_d1ef06c1e5ea_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当与村（居）民委员会或者供养服务机构、供养对象签订供养服务协议，约定各方权利和义务，保证供养对象享有符合要求的供养待遇，并报县级人民政府民政部门备案。
乡镇和街道职责
-/
def check_d1ef06c1e5ea_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "与村（居）民委员会或者供养服务机构、供养对象签订供养服务协议，约定各方权利和义务，保证供养对象享有符合要求的供养待遇，并报县级人民政府民政部门备案", false⟩
theorem rule_d1ef06c1e5ea_16 (xs : List Entry) :
    review check_d1ef06c1e5ea_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1ef06c1e5ea_16 x :=
  witness _ _
example : tests check_d1ef06c1e5ea_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十一条（节选）　县级以上人民政府民政部门应当对民办社会福利机构的服务范围、标准和质量等进行监督检查，切实维护供养对象的合法权益。
县级以上职责
-/
def check_d1ef06c1e5ea_41 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "对民办社会福利机构的服务范围、标准和质量等进行监督检查，切实维护供养对象的合法权益", false⟩
theorem rule_d1ef06c1e5ea_41 (xs : List Entry) :
    review check_d1ef06c1e5ea_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1ef06c1e5ea_41 x :=
  witness _ _
example : tests check_d1ef06c1e5ea_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第八条（节选）　任何组织和个人不得剥夺和非法限制农村集体经济组织成员承包土地的权利。
普遍禁止
-/
def check_5f82e110aae9_8 : Rule := ⟨.publicActors, "任何组织和个人", "剥夺和非法限制农村集体经济组织成员承包土地的权利", true⟩
theorem rule_5f82e110aae9_8 (xs : List Entry) :
    review check_5f82e110aae9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f82e110aae9_8 x :=
  witness _ _
example : tests check_5f82e110aae9_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第三条（节选）　各级人民政府应当在推进社会主义新农村建设过程中，加大对农业和农村公益事业的投入，指导、帮助和促进农村经济社会的发展。
各级职责
-/
def check_b9f8042eab38_3 : Rule := ⟨.localLevels, "各级人民政府", "在推进社会主义新农村建设过程中，加大对农业和农村公益事业的投入，指导、帮助和促进农村经济社会的发展", false⟩
theorem rule_b9f8042eab38_3 (xs : List Entry) :
    review check_b9f8042eab38_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9f8042eab38_3 x :=
  witness _ _
example : tests check_b9f8042eab38_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十二条（节选）　任何单位和个人不得买卖、屠宰、加工、随意弃置病死动物、病害动物产品。
普遍禁止
-/
def check_9375f55d4569_32 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、屠宰、加工、随意弃置病死动物、病害动物产品", true⟩
theorem rule_9375f55d4569_32 (xs : List Entry) :
    review check_9375f55d4569_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9375f55d4569_32 x :=
  witness _ _
example : tests check_9375f55d4569_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第三条（节选）　县级以上人民政府有关部门应当在各自的职责范围内协同劳动和社会保障行政部门做好相关工作。
县级以上职责
-/
def check_09dc49391441_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自的职责范围内协同劳动和社会保障行政部门做好相关工作", false⟩
theorem rule_09dc49391441_3 (xs : List Entry) :
    review check_09dc49391441_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09dc49391441_3 x :=
  witness _ _
example : tests check_09dc49391441_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十九条（节选）　县级以上人民政府应当完善社会救助体系，按照公开、公平、公正、及时的原则对符合条件的华侨进行社会救助。
县级以上职责
-/
def check_e4b29cf23f13_19 : Rule := ⟨.countyUp, "县级以上人民政府", "完善社会救助体系，按照公开、公平、公正、及时的原则对符合条件的华侨进行社会救助", false⟩
theorem rule_e4b29cf23f13_19 (xs : List Entry) :
    review check_e4b29cf23f13_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4b29cf23f13_19 x :=
  witness _ _
example : tests check_e4b29cf23f13_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十四条（节选）　任何单位和个人不得擅自设立收费项目、提高收费标准或者重复收费。
普遍禁止
-/
def check_e4b29cf23f13_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立收费项目、提高收费标准或者重复收费", true⟩
theorem rule_e4b29cf23f13_24 (xs : List Entry) :
    review check_e4b29cf23f13_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4b29cf23f13_24 x :=
  witness _ _
example : tests check_e4b29cf23f13_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十六条（节选）　县级以上人民政府及有关部门应当为华侨人才及其家属办理户籍、医疗、教育、住房、出入境等手续以及项目申报、科研等提供便利。
县级以上职责
-/
def check_e4b29cf23f13_26 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "为华侨人才及其家属办理户籍、医疗、教育、住房、出入境等手续以及项目申报、科研等提供便利", false⟩
theorem rule_e4b29cf23f13_26 (xs : List Entry) :
    review check_e4b29cf23f13_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4b29cf23f13_26 x :=
  witness _ _
example : tests check_e4b29cf23f13_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十三条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_1baae04b3e56_33 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_1baae04b3e56_33 (xs : List Entry) :
    review check_1baae04b3e56_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1baae04b3e56_33 x :=
  witness _ _
example : tests check_1baae04b3e56_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会将预防家庭暴力纳入村（居）民自治章程、村规民约，作为基层自治的重要内容，推动社区开展互助服务和志愿服务活动。
乡镇和街道职责
-/
def check_6a402c77fa88_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村（居）民委员会将预防家庭暴力纳入村（居）民自治章程、村规民约，作为基层自治的重要内容，推动社区开展互助服务和志愿服务活动", false⟩
theorem rule_6a402c77fa88_15 (xs : List Entry) :
    review check_6a402c77fa88_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a402c77fa88_15 x :=
  witness _ _
example : tests check_6a402c77fa88_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十六条（节选）　各级人民政府应当根据基本农田保护目标，划定基本农田保护区。
各级职责
-/
def check_4631bcea6ac5_16 : Rule := ⟨.localLevels, "各级人民政府", "根据基本农田保护目标，划定基本农田保护区", false⟩
theorem rule_4631bcea6ac5_16 (xs : List Entry) :
    review check_4631bcea6ac5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4631bcea6ac5_16 x :=
  witness _ _
example : tests check_4631bcea6ac5_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四条（节选）　县级以上人民政府应当统筹财政资金投入、土地出让收益等，建立土壤污染防治专项资金，完善财政资金和社会资金相结合的多元化资金投入与保障机制。
县级以上职责
-/
def check_b306c911ce54_4 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹财政资金投入、土地出让收益等，建立土壤污染防治专项资金，完善财政资金和社会资金相结合的多元化资金投入与保障机制", false⟩
theorem rule_b306c911ce54_4 (xs : List Entry) :
    review check_b306c911ce54_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b306c911ce54_4 x :=
  witness _ _
example : tests check_b306c911ce54_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第六条（节选）　县级以上人民政府及有关部门应当对在土壤污染防治工作中做出显著成绩的单位和个人，给予表彰和奖励。
县级以上职责
-/
def check_b306c911ce54_6 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "对在土壤污染防治工作中做出显著成绩的单位和个人，给予表彰和奖励", false⟩
theorem rule_b306c911ce54_6 (xs : List Entry) :
    review check_b306c911ce54_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b306c911ce54_6 x :=
  witness _ _
example : tests check_b306c911ce54_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十条（节选）　县级以上人民政府应当每年向本级人民代表大会或者其常务委员会报告本行政区域内的土壤污染防治工作。
县级以上职责
-/
def check_b306c911ce54_10 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向本级人民代表大会或者其常务委员会报告本行政区域内的土壤污染防治工作", false⟩
theorem rule_b306c911ce54_10 (xs : List Entry) :
    review check_b306c911ce54_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b306c911ce54_10 x :=
  witness _ _
example : tests check_b306c911ce54_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当采取措施，限期淘汰排放重金属、持久性有机污染物等污染土壤环境的工艺和设备，关停不符合产业政策的污染企业。
县级以上职责
-/
def check_b306c911ce54_18 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "采取措施，限期淘汰排放重金属、持久性有机污染物等污染土壤环境的工艺和设备，关停不符合产业政策的污染企业", false⟩
theorem rule_b306c911ce54_18 (xs : List Entry) :
    review check_b306c911ce54_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b306c911ce54_18 x :=
  witness _ _
example : tests check_b306c911ce54_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第二十五条（节选）　县级以上人民政府应当采取措施，引导金融机构、地方金融组织为支持应对气候变化、环境改善、资源节约高效利用和生态环境保护等经济活动提供金融服务。
县级以上职责
-/
def check_4f44de9d7fdf_25 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，引导金融机构、地方金融组织为支持应对气候变化、环境改善、资源节约高效利用和生态环境保护等经济活动提供金融服务", false⟩
theorem rule_4f44de9d7fdf_25 (xs : List Entry) :
    review check_4f44de9d7fdf_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f44de9d7fdf_25 x :=
  witness _ _
example : tests check_4f44de9d7fdf_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当协同国务院金融管理部门分支机构、派出机构共同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作。
县级以上职责
-/
def check_4f44de9d7fdf_39 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "协同国务院金融管理部门分支机构、派出机构共同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作", false⟩
theorem rule_4f44de9d7fdf_39 (xs : List Entry) :
    review check_4f44de9d7fdf_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f44de9d7fdf_39 x :=
  witness _ _
example : tests check_4f44de9d7fdf_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第五条（节选）　任何单位和个人不得侵占、损毁、移动地质环境的各种保护设施和标志。
普遍禁止
-/
def check_0c3a3bae48f9_5 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、移动地质环境的各种保护设施和标志", true⟩
theorem rule_0c3a3bae48f9_5 (xs : List Entry) :
    review check_0c3a3bae48f9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3a3bae48f9_5 x :=
  witness _ _
example : tests check_0c3a3bae48f9_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第九条（节选）　各级人民政府应当根据地质灾害防治规划安排必要的防治经费，用于地质灾害监测、应急调查和防治。
各级职责
-/
def check_0c3a3bae48f9_9 : Rule := ⟨.localLevels, "各级人民政府", "根据地质灾害防治规划安排必要的防治经费，用于地质灾害监测、应急调查和防治", false⟩
theorem rule_0c3a3bae48f9_9 (xs : List Entry) :
    review check_0c3a3bae48f9_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3a3bae48f9_9 x :=
  witness _ _
example : tests check_0c3a3bae48f9_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十条（节选）　任何单位和个人不得擅自向社会发布地质灾害预报。
普遍禁止
-/
def check_0c3a3bae48f9_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布地质灾害预报", true⟩
theorem rule_0c3a3bae48f9_10 (xs : List Entry) :
    review check_0c3a3bae48f9_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3a3bae48f9_10 x :=
  witness _ _
example : tests check_0c3a3bae48f9_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十一条（节选）　任何单位和个人不得破坏、挖掘、买卖被保护的地质遗迹。
普遍禁止
-/
def check_0c3a3bae48f9_21 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、挖掘、买卖被保护的地质遗迹", true⟩
theorem rule_0c3a3bae48f9_21 (xs : List Entry) :
    review check_0c3a3bae48f9_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c3a3bae48f9_21 x :=
  witness _ _
example : tests check_0c3a3bae48f9_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六条（节选）　各级人民政府应当将城乡规划工作纳入国民经济和社会发展规划及年度计划，实行行政首长负责制，建立健全规划执行责任追究制度，确保城乡规划实行集中统一管理。
各级职责
-/
def check_8182a9dcd187_6 : Rule := ⟨.localLevels, "各级人民政府", "将城乡规划工作纳入国民经济和社会发展规划及年度计划，实行行政首长负责制，建立健全规划执行责任追究制度，确保城乡规划实行集中统一管理", false⟩
theorem rule_8182a9dcd187_6 (xs : List Entry) :
    review check_8182a9dcd187_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8182a9dcd187_6 x :=
  witness _ _
example : tests check_8182a9dcd187_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第七条（节选）　县级以上人民政府及其城乡规划主管部门应当予以指导和帮助。
县级以上职责
-/
def check_8182a9dcd187_7 : Rule := ⟨.countyUp, "县级以上人民政府及其城乡规划主管部门", "予以指导和帮助", false⟩
theorem rule_8182a9dcd187_7 (xs : List Entry) :
    review check_8182a9dcd187_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8182a9dcd187_7 x :=
  witness _ _
example : tests check_8182a9dcd187_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十条（节选）　县级以上人民政府应当建立和完善城乡结合部建设管理制度，加强城乡结合部的规划管理，依法引导、规范城乡结合部的建设活动。
县级以上职责
-/
def check_8182a9dcd187_30 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善城乡结合部建设管理制度，加强城乡结合部的规划管理，依法引导、规范城乡结合部的建设活动", false⟩
theorem rule_8182a9dcd187_30 (xs : List Entry) :
    review check_8182a9dcd187_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8182a9dcd187_30 x :=
  witness _ _
example : tests check_8182a9dcd187_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四条（节选）　县级以上人民政府应当将城镇供水事业纳入国民经济和社会发展规划，建立和完善城镇供水政府责任制，加强水源保护和供水基础设施建设，安排专项资金，统筹规划、推动实施城乡区域集中供水。
县级以上职责
-/
def check_8d89cff50cae_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将城镇供水事业纳入国民经济和社会发展规划，建立和完善城镇供水政府责任制，加强水源保护和供水基础设施建设，安排专项资金，统筹规划、推动实施城乡区域集中供水", false⟩
theorem rule_8d89cff50cae_4 (xs : List Entry) :
    review check_8d89cff50cae_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d89cff50cae_4 x :=
  witness _ _
example : tests check_8d89cff50cae_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三十九条（节选）　县级以上人民政府应当制定城镇节水规划，组织开展节水宣传教育，增强全社会节水意识，促进节约用水。
县级以上职责
-/
def check_8d89cff50cae_39 : Rule := ⟨.countyUp, "县级以上人民政府", "制定城镇节水规划，组织开展节水宣传教育，增强全社会节水意识，促进节约用水", false⟩
theorem rule_8d89cff50cae_39 (xs : List Entry) :
    review check_8d89cff50cae_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d89cff50cae_39 x :=
  witness _ _
example : tests check_8d89cff50cae_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十五条（节选）　县级以上人民政府城镇供水、卫生健康、生态环境主管部门应当加强对二次供水活动的监督管理。
县级以上职责
-/
def check_8d89cff50cae_45 : Rule := ⟨.countyUp, "县级以上人民政府城镇供水、卫生健康、生态环境主管部门", "加强对二次供水活动的监督管理", false⟩
theorem rule_8d89cff50cae_45 (xs : List Entry) :
    review check_8d89cff50cae_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d89cff50cae_45 x :=
  witness _ _
example : tests check_8d89cff50cae_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当根据法律法规规定和上级人民政府的要求，开展大气污染防治工作。
乡镇和街道职责
-/
def check_5be3f7717b57_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据法律法规规定和上级人民政府的要求，开展大气污染防治工作", false⟩
theorem rule_5be3f7717b57_4 (xs : List Entry) :
    review check_5be3f7717b57_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5be3f7717b57_4 x :=
  witness _ _
example : tests check_5be3f7717b57_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七条（节选）　县级以上人民政府应当对大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容，并将考核评价结果向社会公开。
县级以上职责
-/
def check_5be3f7717b57_7 : Rule := ⟨.countyUp, "县级以上人民政府", "对大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容，并将考核评价结果向社会公开", false⟩
theorem rule_5be3f7717b57_7 (xs : List Entry) :
    review check_5be3f7717b57_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5be3f7717b57_7 x :=
  witness _ _
example : tests check_5be3f7717b57_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第九条（节选）　县级以上人民政府及其生态环境、科技等主管部门应当加强对大气污染来源、成因、变化趋势及治理技术的研究，推广大气污染防治新技术、新材料、新工艺，提升大气污染防治科学技术水平。
县级以上职责
-/
def check_5be3f7717b57_9 : Rule := ⟨.countyUp, "县级以上人民政府及其生态环境、科技等主管部门", "加强对大气污染来源、成因、变化趋势及治理技术的研究，推广大气污染防治新技术、新材料、新工艺，提升大气污染防治科学技术水平", false⟩
theorem rule_5be3f7717b57_9 (xs : List Entry) :
    review check_5be3f7717b57_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5be3f7717b57_9 x :=
  witness _ _
example : tests check_5be3f7717b57_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六十一条（节选）　县级以上人民政府及农业农村、林业等主管部门应当制定农药、化肥减量计划和措施，推广使用有机肥、高效低毒低残留农药和缓控释肥技术，推进农业生产、农产品加工、畜禽养殖等废弃物的无害化处置和综合利用，推进农业、林业绿色可持续发展，减少大气污染物排放。
县级以上职责
-/
def check_5be3f7717b57_61 : Rule := ⟨.countyUp, "县级以上人民政府及农业农村、林业等主管部门", "制定农药、化肥减量计划和措施，推广使用有机肥、高效低毒低残留农药和缓控释肥技术，推进农业生产、农产品加工、畜禽养殖等废弃物的无害化处置和综合利用，推进农业、林业绿色可持续发展，减少大气污染物排放", false⟩
theorem rule_5be3f7717b57_61 (xs : List Entry) :
    review check_5be3f7717b57_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5be3f7717b57_61 x :=
  witness _ _
example : tests check_5be3f7717b57_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六十二条（节选）　县级以上人民政府应当按照疏堵结合的原则，编制秸秆综合利用规划，制定、落实财政、土地、信贷、保险、政府采购等政策扶持措施，统筹推进秸秆综合利用和秸秆露天禁烧工作。
县级以上职责
-/
def check_5be3f7717b57_62 : Rule := ⟨.countyUp, "县级以上人民政府", "按照疏堵结合的原则，编制秸秆综合利用规划，制定、落实财政、土地、信贷、保险、政府采购等政策扶持措施，统筹推进秸秆综合利用和秸秆露天禁烧工作", false⟩
theorem rule_5be3f7717b57_62 (xs : List Entry) :
    review check_5be3f7717b57_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5be3f7717b57_62 x :=
  witness _ _
example : tests check_5be3f7717b57_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第三十七条（节选）　任何单位和个人不得挤占、截留、挪用天然林保护相关补助补偿资金。
普遍禁止
-/
def check_a4ed74d30762_37 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、截留、挪用天然林保护相关补助补偿资金", true⟩
theorem rule_a4ed74d30762_37 (xs : List Entry) :
    review check_a4ed74d30762_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4ed74d30762_37 x :=
  witness _ _
example : tests check_a4ed74d30762_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内学校安全工作。
乡镇和街道职责
-/
def check_baff3bd55a11_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内学校安全工作", false⟩
theorem rule_baff3bd55a11_4 (xs : List Entry) :
    review check_baff3bd55a11_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baff3bd55a11_4 x :=
  witness _ _
example : tests check_baff3bd55a11_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第八条（节选）　县级以上人民政府及其教育、公安等部门应当建立学校安全投诉、举报机制，公布投诉、举报电话等。
县级以上职责
-/
def check_baff3bd55a11_8 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、公安等部门", "建立学校安全投诉、举报机制，公布投诉、举报电话等", false⟩
theorem rule_baff3bd55a11_8 (xs : List Entry) :
    review check_baff3bd55a11_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baff3bd55a11_8 x :=
  witness _ _
example : tests check_baff3bd55a11_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第十六条（节选）　县级以上人民政府公安、交通运输、住房和城乡建设等部门应当优化校园周边道路交通规划，在学校门前科学设置交通警示标志、交通标线、减速带和硬质防冲撞设施，建设人行立体过街通道，划设接送等候区及公共停车区等，并定期评估和调整。
县级以上职责
-/
def check_baff3bd55a11_16 : Rule := ⟨.countyUp, "县级以上人民政府公安、交通运输、住房和城乡建设等部门", "优化校园周边道路交通规划，在学校门前科学设置交通警示标志、交通标线、减速带和硬质防冲撞设施，建设人行立体过街通道，划设接送等候区及公共停车区等，并定期评估和调整", false⟩
theorem rule_baff3bd55a11_16 (xs : List Entry) :
    review check_baff3bd55a11_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baff3bd55a11_16 x :=
  witness _ _
example : tests check_baff3bd55a11_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十九条（节选）　县级以上人民政府教育、公安和交通运输等部门应当制定校车安全管理制度，建立校车联合监管机制，共同做好校车安全管理工作。
县级以上职责
-/
def check_baff3bd55a11_29 : Rule := ⟨.countyUp, "县级以上人民政府教育、公安和交通运输等部门", "制定校车安全管理制度，建立校车联合监管机制，共同做好校车安全管理工作", false⟩
theorem rule_baff3bd55a11_29 (xs : List Entry) :
    review check_baff3bd55a11_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baff3bd55a11_29 x :=
  witness _ _
example : tests check_baff3bd55a11_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十三条（节选）　县级以上人民政府住房和城乡建设部门应当会同自然资源、农业农村等部门加强经营性自建房监督管理，加强房屋综合管理信息共享。
县级以上职责
-/
def check_aada10e7d458_43 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设部门", "会同自然资源、农业农村等部门加强经营性自建房监督管理，加强房屋综合管理信息共享", false⟩
theorem rule_aada10e7d458_43 (xs : List Entry) :
    review check_aada10e7d458_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aada10e7d458_43 x :=
  witness _ _
example : tests check_aada10e7d458_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十四条（节选）　县级以上人民政府应当定期向同级人民代表大会常务委员会报告安全生产工作。
县级以上职责
-/
def check_aada10e7d458_54 : Rule := ⟨.countyUp, "县级以上人民政府", "定期向同级人民代表大会常务委员会报告安全生产工作", false⟩
theorem rule_aada10e7d458_54 (xs : List Entry) :
    review check_aada10e7d458_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aada10e7d458_54 x :=
  witness _ _
example : tests check_aada10e7d458_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十六条（节选）　县级以上人民政府应当加强应急救援队伍及物资储备、管理、调拨体系建设，统一规划、组织和指导应急救援基地和应急救援队伍建设，建立联动互通的应急救援指挥平台，整合消防救援、专业应急救援、生产经营单位和志愿服务机构等应急救援力量，实行本行政区域内和相邻地区应急救援资源共享。
县级以上职责
-/
def check_aada10e7d458_56 : Rule := ⟨.countyUp, "县级以上人民政府", "加强应急救援队伍及物资储备、管理、调拨体系建设，统一规划、组织和指导应急救援基地和应急救援队伍建设，建立联动互通的应急救援指挥平台，整合消防救援、专业应急救援、生产经营单位和志愿服务机构等应急救援力量，实行本行政区域内和相邻地区应急救援资源共享", false⟩
theorem rule_aada10e7d458_56 (xs : List Entry) :
    review check_aada10e7d458_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aada10e7d458_56 x :=
  witness _ _
example : tests check_aada10e7d458_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十二条（节选）　任何组织或者个人不得在宗教院校以外的学校、托幼机构、校外培训机构等教育机构以及学生公寓等场所传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
普遍禁止
-/
def check_eb60720ae008_42 : Rule := ⟨.publicActors, "任何组织或者个人", "在宗教院校以外的学校、托幼机构、校外培训机构等教育机构以及学生公寓等场所传教、举行宗教活动、成立宗教组织、设立宗教活动场所", true⟩
theorem rule_eb60720ae008_42 (xs : List Entry) :
    review check_eb60720ae008_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb60720ae008_42 x :=
  witness _ _
example : tests check_eb60720ae008_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十三条（节选）　任何组织或者个人不得擅自出版、印刷或者复制、发行、进口境外宗教出版物。
普遍禁止
-/
def check_eb60720ae008_43 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自出版、印刷或者复制、发行、进口境外宗教出版物", true⟩
theorem rule_eb60720ae008_43 (xs : List Entry) :
    review check_eb60720ae008_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb60720ae008_43 x :=
  witness _ _
example : tests check_eb60720ae008_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十七条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分。
普遍禁止
-/
def check_eb60720ae008_47 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分", true⟩
theorem rule_eb60720ae008_47 (xs : List Entry) :
    review check_eb60720ae008_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb60720ae008_47 x :=
  witness _ _
example : tests check_eb60720ae008_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_eb60720ae008_50 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_eb60720ae008_50 (xs : List Entry) :
    review check_eb60720ae008_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb60720ae008_50 x :=
  witness _ _
example : tests check_eb60720ae008_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第十二条（节选）　县级以上人民政府应当建立信贷风险补偿和信贷奖励机制，引导金融机构加大对中小企业的信贷支持。
县级以上职责
-/
def check_d76a19df33c5_12 : Rule := ⟨.countyUp, "县级以上人民政府", "建立信贷风险补偿和信贷奖励机制，引导金融机构加大对中小企业的信贷支持", false⟩
theorem rule_d76a19df33c5_12 (xs : List Entry) :
    review check_d76a19df33c5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d76a19df33c5_12 x :=
  witness _ _
example : tests check_d76a19df33c5_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第十三条（节选）　县级以上人民政府财政主管部门应当会同有关部门将本省地方法人银行为小型微型企业提供金融服务的情况纳入考核内容。
县级以上职责
-/
def check_d76a19df33c5_13 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "会同有关部门将本省地方法人银行为小型微型企业提供金融服务的情况纳入考核内容", false⟩
theorem rule_d76a19df33c5_13 (xs : List Entry) :
    review check_d76a19df33c5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d76a19df33c5_13 x :=
  witness _ _
example : tests check_d76a19df33c5_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十五条（节选）　县级以上人民政府人民防空主管部门应当对本行政区域内人民防空工程的维护管理进行监督检查和指导。
县级以上职责
-/
def check_fdfd2162f3a1_15 : Rule := ⟨.countyUp, "县级以上人民政府人民防空主管部门", "对本行政区域内人民防空工程的维护管理进行监督检查和指导", false⟩
theorem rule_fdfd2162f3a1_15 (xs : List Entry) :
    review check_fdfd2162f3a1_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdfd2162f3a1_15 x :=
  witness _ _
example : tests check_fdfd2162f3a1_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十一条（节选）　本省各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_8ce4bcdbcd26_11 : Rule := ⟨.localLevels, "本省各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_8ce4bcdbcd26_11 (xs : List Entry) :
    review check_8ce4bcdbcd26_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ce4bcdbcd26_11 x :=
  witness _ _
example : tests check_8ce4bcdbcd26_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第五条（节选）　县级以上人民政府、语言文字工作部门和其他有关部门应当对在国家通用语言文字使用和管理工作中做出显著成绩的单位和个人予以表彰或者奖励。
县级以上职责
-/
def check_bedfb3cb109e_5 : Rule := ⟨.countyUp, "县级以上人民政府、语言文字工作部门和其他有关部门", "对在国家通用语言文字使用和管理工作中做出显著成绩的单位和个人予以表彰或者奖励", false⟩
theorem rule_bedfb3cb109e_5 (xs : List Entry) :
    review check_bedfb3cb109e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bedfb3cb109e_5 x :=
  witness _ _
example : tests check_bedfb3cb109e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十一条（节选）　县级以上人民政府统计机构和有关部门应当根据国防动员的需要，准确及时地向本级国防动员委员会办事机构提供有关统计资料。
县级以上职责
-/
def check_34a2ba448c9c_21 : Rule := ⟨.countyUp, "县级以上人民政府统计机构和有关部门", "根据国防动员的需要，准确及时地向本级国防动员委员会办事机构提供有关统计资料", false⟩
theorem rule_34a2ba448c9c_21 (xs : List Entry) :
    review check_34a2ba448c9c_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34a2ba448c9c_21 x :=
  witness _ _
example : tests check_34a2ba448c9c_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当及时掌握有关研究、开发、生产单位和个人贯彻国防要求的情况，加强对列入目录的建设项目和重要产品贯彻国防要求工作的监督管理。
县级以上职责
-/
def check_34a2ba448c9c_35 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "及时掌握有关研究、开发、生产单位和个人贯彻国防要求的情况，加强对列入目录的建设项目和重要产品贯彻国防要求工作的监督管理", false⟩
theorem rule_34a2ba448c9c_35 (xs : List Entry) :
    review check_34a2ba448c9c_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34a2ba448c9c_35 x :=
  witness _ _
example : tests check_34a2ba448c9c_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三条（节选）　县级以上人民政府应当制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，研究解决妇女事业发展中的重大问题，将妇女权益保障所需经费列入本级预算，保障和促进妇女在各领域的全面发展。
县级以上职责
-/
def check_404c86af48be_3 : Rule := ⟨.countyUp, "县级以上人民政府", "制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，研究解决妇女事业发展中的重大问题，将妇女权益保障所需经费列入本级预算，保障和促进妇女在各领域的全面发展", false⟩
theorem rule_404c86af48be_3 (xs : List Entry) :
    review check_404c86af48be_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_3 x :=
  witness _ _
example : tests check_404c86af48be_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配备人员负责妇女权益的保障工作，指导和帮助村（居）民委员会做好妇女权益的保障工作。
乡镇和街道职责
-/
def check_404c86af48be_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配备人员负责妇女权益的保障工作，指导和帮助村（居）民委员会做好妇女权益的保障工作", false⟩
theorem rule_404c86af48be_4 (xs : List Entry) :
    review check_404c86af48be_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_4 x :=
  witness _ _
example : tests check_404c86af48be_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第七条（节选）　各级人民政府应当组织开展妇女权益保障相关法律法规宣传教育活动，提高妇女依法维权的意识和能力。
各级职责
-/
def check_404c86af48be_7 : Rule := ⟨.localLevels, "各级人民政府", "组织开展妇女权益保障相关法律法规宣传教育活动，提高妇女依法维权的意识和能力", false⟩
theorem rule_404c86af48be_7 (xs : List Entry) :
    review check_404c86af48be_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_7 x :=
  witness _ _
example : tests check_404c86af48be_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十七条（节选）　各级人民政府和公安、民政、人力资源和社会保障、卫生健康等部门以及村（居）民委员会应当按照各自职责及时发现报告，并采取措施解救被拐卖、绑架的妇女，做好被解救妇女的安置、救助和关爱等工作。
各级职责
-/
def check_404c86af48be_17 : Rule := ⟨.localLevels, "各级人民政府和公安、民政、人力资源和社会保障、卫生健康等部门以及村（居）民委员会", "按照各自职责及时发现报告，并采取措施解救被拐卖、绑架的妇女，做好被解救妇女的安置、救助和关爱等工作", false⟩
theorem rule_404c86af48be_17 (xs : List Entry) :
    review check_404c86af48be_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_17 x :=
  witness _ _
example : tests check_404c86af48be_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十四条（节选）　县级以上人民政府和网信、公安等部门应当加强对网络信息内容和服务的监督管理，保障妇女在网络空间中的合法权益。
县级以上职责
-/
def check_404c86af48be_24 : Rule := ⟨.countyUp, "县级以上人民政府和网信、公安等部门", "加强对网络信息内容和服务的监督管理，保障妇女在网络空间中的合法权益", false⟩
theorem rule_404c86af48be_24 (xs : List Entry) :
    review check_404c86af48be_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_24 x :=
  witness _ _
example : tests check_404c86af48be_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三十一条（节选）　村（居）民委员会应当协助做好相关工作。
村居委员会职责
-/
def check_404c86af48be_31 : Rule := ⟨.committees, "村（居）民委员会", "协助做好相关工作", false⟩
theorem rule_404c86af48be_31 (xs : List Entry) :
    review check_404c86af48be_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_31 x :=
  witness _ _
example : tests check_404c86af48be_31 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三十六条（节选）　各级人民政府和有关部门应当完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境，保障妇女在就业创业、职业发展和新就业形态等方面的合法权益。
各级职责
-/
def check_404c86af48be_36 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境，保障妇女在就业创业、职业发展和新就业形态等方面的合法权益", false⟩
theorem rule_404c86af48be_36 (xs : List Entry) :
    review check_404c86af48be_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_36 x :=
  witness _ _
example : tests check_404c86af48be_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十一条（节选）　县级以上人民政府人力资源和社会保障部门应当依法将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。
县级以上职责
-/
def check_404c86af48be_41 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门", "依法将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围", false⟩
theorem rule_404c86af48be_41 (xs : List Entry) :
    review check_404c86af48be_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_41 x :=
  witness _ _
example : tests check_404c86af48be_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十条（节选）　县级以上人民政府司法行政部门应当会同妇女联合会等组织，推进婚姻家庭纠纷人民调解组织建设，支持和指导人民调解组织加大对婚姻家庭矛盾纠纷的调解工作力度，及时有效化解婚姻家庭纠纷。
县级以上职责
-/
def check_404c86af48be_50 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "会同妇女联合会等组织，推进婚姻家庭纠纷人民调解组织建设，支持和指导人民调解组织加大对婚姻家庭矛盾纠纷的调解工作力度，及时有效化解婚姻家庭纠纷", false⟩
theorem rule_404c86af48be_50 (xs : List Entry) :
    review check_404c86af48be_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_404c86af48be_50 x :=
  witness _ _
example : tests check_404c86af48be_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第八条（节选）　县级以上人民政府应当将产业工人队伍建设改革工作纳入经济社会发展规划，建立健全目标考核评估机制。
县级以上职责
-/
def check_6d2ca807370c_8 : Rule := ⟨.countyUp, "县级以上人民政府", "将产业工人队伍建设改革工作纳入经济社会发展规划，建立健全目标考核评估机制", false⟩
theorem rule_6d2ca807370c_8 (xs : List Entry) :
    review check_6d2ca807370c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d2ca807370c_8 x :=
  witness _ _
example : tests check_6d2ca807370c_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十五条（节选）　各级人民政府应当给予同级地方总工会经费补助。
各级职责
-/
def check_6d2ca807370c_35 : Rule := ⟨.localLevels, "各级人民政府", "给予同级地方总工会经费补助", false⟩
theorem rule_6d2ca807370c_35 (xs : List Entry) :
    review check_6d2ca807370c_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d2ca807370c_35 x :=
  witness _ _
example : tests check_6d2ca807370c_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十五条（节选）　县级以上人民政府应当根据城市发展总体规划，组织自然资源、住房和城乡建设、市场监督管理、交通运输、公安等部门制定设置户外广告的具体规划。
县级以上职责
-/
def check_926344260f0c_15 : Rule := ⟨.countyUp, "县级以上人民政府", "根据城市发展总体规划，组织自然资源、住房和城乡建设、市场监督管理、交通运输、公安等部门制定设置户外广告的具体规划", false⟩
theorem rule_926344260f0c_15 (xs : List Entry) :
    review check_926344260f0c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926344260f0c_15 x :=
  witness _ _
example : tests check_926344260f0c_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十条（节选）　各级人民政府及其有关部门应当及时为在本省创业、工作或者服务的华侨落实有关优惠政策。
各级职责
-/
def check_51376753f2ce_10 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "及时为在本省创业、工作或者服务的华侨落实有关优惠政策", false⟩
theorem rule_51376753f2ce_10 (xs : List Entry) :
    review check_51376753f2ce_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51376753f2ce_10 x :=
  witness _ _
example : tests check_51376753f2ce_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十一条（节选）　各级人民政府应当把扶持贫困归侨、侨眷脱贫致富纳入本地扶贫工作整体规划，在项目和资金等方面优先安排。
各级职责
-/
def check_51376753f2ce_11 : Rule := ⟨.localLevels, "各级人民政府", "把扶持贫困归侨、侨眷脱贫致富纳入本地扶贫工作整体规划，在项目和资金等方面优先安排", false⟩
theorem rule_51376753f2ce_11 (xs : List Entry) :
    review check_51376753f2ce_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51376753f2ce_11 x :=
  witness _ _
example : tests check_51376753f2ce_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十七条（节选）　任何单位或者个人不得毁弃、隐匿或者私拆归侨、侨眷的邮件。
普遍禁止
-/
def check_51376753f2ce_27 : Rule := ⟨.publicActors, "任何单位或者个人", "毁弃、隐匿或者私拆归侨、侨眷的邮件", true⟩
theorem rule_51376753f2ce_27 (xs : List Entry) :
    review check_51376753f2ce_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51376753f2ce_27 x :=
  witness _ _
example : tests check_51376753f2ce_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十二条（节选）　各级人民政府和有关部门应当努力改善教师的工作和生活条件，提高教师的社会地位。
各级职责
-/
def check_db3efb96d407_22 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "努力改善教师的工作和生活条件，提高教师的社会地位", false⟩
theorem rule_db3efb96d407_22 (xs : List Entry) :
    review check_db3efb96d407_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db3efb96d407_22 x :=
  witness _ _
example : tests check_db3efb96d407_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当确定专人负责未成年人保护工作。
乡镇和街道职责
-/
def check_e363feb4d1f9_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定专人负责未成年人保护工作", false⟩
theorem rule_e363feb4d1f9_4 (xs : List Entry) :
    review check_e363feb4d1f9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e363feb4d1f9_4 x :=
  witness _ _
example : tests check_e363feb4d1f9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十四条（节选）　任何组织和个人不得披露未成年人隐私。
普遍禁止
-/
def check_e363feb4d1f9_34 : Rule := ⟨.publicActors, "任何组织和个人", "披露未成年人隐私", true⟩
theorem rule_e363feb4d1f9_34 (xs : List Entry) :
    review check_e363feb4d1f9_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e363feb4d1f9_34 x :=
  witness _ _
example : tests check_e363feb4d1f9_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十一条（节选）　县级以上人民政府应当将村民自治经费补助资金列入财政预算，并建立随着经济社会发展逐步提高的增长机制，确保村民自治各项工作有效开展。
县级以上职责
-/
def check_d83a689ed2cf_31 : Rule := ⟨.countyUp, "县级以上人民政府", "将村民自治经费补助资金列入财政预算，并建立随着经济社会发展逐步提高的增长机制，确保村民自治各项工作有效开展", false⟩
theorem rule_d83a689ed2cf_31 (xs : List Entry) :
    review check_d83a689ed2cf_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d83a689ed2cf_31 x :=
  witness _ _
example : tests check_d83a689ed2cf_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十四条（节选）　各级人民政府及其有关部门应当予以支持和帮助。
各级职责
-/
def check_d83a689ed2cf_34 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "予以支持和帮助", false⟩
theorem rule_d83a689ed2cf_34 (xs : List Entry) :
    review check_d83a689ed2cf_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d83a689ed2cf_34 x :=
  witness _ _
example : tests check_d83a689ed2cf_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十七条（节选）　县级以上人民政府应当及时将村民自治工作中的重大问题向同级人民代表大会常务委员会报告。
县级以上职责
-/
def check_d83a689ed2cf_37 : Rule := ⟨.countyUp, "县级以上人民政府", "及时将村民自治工作中的重大问题向同级人民代表大会常务委员会报告", false⟩
theorem rule_d83a689ed2cf_37 (xs : List Entry) :
    review check_d83a689ed2cf_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d83a689ed2cf_37 x :=
  witness _ _
example : tests check_d83a689ed2cf_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十八条（节选）　县级以上人民政府应当根据经济发展、自然条件、文化传统、历史沿革科学统筹规划农村社区，加强农村社区基础设施建设，完善农村社区基本公共服务功能，加强基层社会治理，提升村民自治水平。
县级以上职责
-/
def check_d83a689ed2cf_38 : Rule := ⟨.countyUp, "县级以上人民政府", "根据经济发展、自然条件、文化传统、历史沿革科学统筹规划农村社区，加强农村社区基础设施建设，完善农村社区基本公共服务功能，加强基层社会治理，提升村民自治水平", false⟩
theorem rule_d83a689ed2cf_38 (xs : List Entry) :
    review check_d83a689ed2cf_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d83a689ed2cf_38 x :=
  witness _ _
example : tests check_d83a689ed2cf_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第二十一条（节选）　各级人民政府应当鼓励社会力量兴办残疾人康复机构，在资金、场地使用、规费减免等方面予以支持。
各级职责
-/
def check_b335d74bc9ca_21 : Rule := ⟨.localLevels, "各级人民政府", "鼓励社会力量兴办残疾人康复机构，在资金、场地使用、规费减免等方面予以支持", false⟩
theorem rule_b335d74bc9ca_21 (xs : List Entry) :
    review check_b335d74bc9ca_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b335d74bc9ca_21 x :=
  witness _ _
example : tests check_b335d74bc9ca_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第二十五条（节选）　各级人民政府应当为重度肢体残疾、重度智力残疾、失明、失聪、脑瘫、孤独症等残疾儿童、少年接受教育创造条件，帮助其接受义务教育。
各级职责
-/
def check_b335d74bc9ca_25 : Rule := ⟨.localLevels, "各级人民政府", "为重度肢体残疾、重度智力残疾、失明、失聪、脑瘫、孤独症等残疾儿童、少年接受教育创造条件，帮助其接受义务教育", false⟩
theorem rule_b335d74bc9ca_25 (xs : List Entry) :
    review check_b335d74bc9ca_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b335d74bc9ca_25 x :=
  witness _ _
example : tests check_b335d74bc9ca_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十三条（节选）　各级人民政府和规划、建设、交通运输、公安等部门应当对无障碍环境建设进行统筹规划，综合协调，加强监督管理和日常维护。
各级职责
-/
def check_b335d74bc9ca_43 : Rule := ⟨.localLevels, "各级人民政府和规划、建设、交通运输、公安等部门", "对无障碍环境建设进行统筹规划，综合协调，加强监督管理和日常维护", false⟩
theorem rule_b335d74bc9ca_43 (xs : List Entry) :
    review check_b335d74bc9ca_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b335d74bc9ca_43 x :=
  witness _ _
example : tests check_b335d74bc9ca_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
