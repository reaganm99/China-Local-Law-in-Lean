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

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十条（节选）　县级以上人民政府应当推动数字基础设施与铁路、城市轨道、道路、桥梁、隧道、电力、地下综合管廊、机场、港口、邮政快递、枢纽站场、智慧杆塔等基础设施以及相关配套设施共商共建共享共维。
县级以上职责
-/
def check_85c95cf21135_10 : Rule := ⟨.countyUp, "县级以上人民政府", "推动数字基础设施与铁路、城市轨道、道路、桥梁、隧道、电力、地下综合管廊、机场、港口、邮政快递、枢纽站场、智慧杆塔等基础设施以及相关配套设施共商共建共享共维", false⟩
theorem rule_85c95cf21135_10 (xs : List Entry) :
    review check_85c95cf21135_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_10 x :=
  witness _ _
example : tests check_85c95cf21135_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十三条（节选）　县级以上人民政府及其有关部门、省通信管理部门应当推进物联网建设，加强城乡基础设施、城乡治理、物流仓储、生产制造、生活服务等领域感知系统的建设和应用，推动感知系统共建共用和数据共享。
县级以上职责
-/
def check_85c95cf21135_13 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、省通信管理部门", "推进物联网建设，加强城乡基础设施、城乡治理、物流仓储、生产制造、生活服务等领域感知系统的建设和应用，推动感知系统共建共用和数据共享", false⟩
theorem rule_85c95cf21135_13 (xs : List Entry) :
    review check_85c95cf21135_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_13 x :=
  witness _ _
example : tests check_85c95cf21135_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当按照国家数据管理有关规定，推动数据要素资源依法有序自由流动，支持开展数据资产管理、数据交易、结算交付等业务。
县级以上职责
-/
def check_85c95cf21135_25 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照国家数据管理有关规定，推动数据要素资源依法有序自由流动，支持开展数据资产管理、数据交易、结算交付等业务", false⟩
theorem rule_85c95cf21135_25 (xs : List Entry) :
    review check_85c95cf21135_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_25 x :=
  witness _ _
example : tests check_85c95cf21135_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十八条（节选）　任何组织和个人应当加强个人信息保护，依法依规开展涉及个人信息的数据处理活动。
普遍义务
-/
def check_85c95cf21135_28 : Rule := ⟨.publicActors, "任何组织和个人", "加强个人信息保护，依法依规开展涉及个人信息的数据处理活动", false⟩
theorem rule_85c95cf21135_28 (xs : List Entry) :
    review check_85c95cf21135_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_28 x :=
  witness _ _
example : tests check_85c95cf21135_28 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三十三条（节选）　县级以上人民政府及其发展改革、工业和信息化等部门应当制定鼓励数字产业发展的政策措施，引进国内外数字产业领域优势企业，培育数字产业领域骨干企业、高成长型企业和创新型中小企业等多层次、递进式企业梯队，支持特色企业专注行业细分市场，形成产业链上下游联动、大中小企业融通发展的数字产业生态。
县级以上职责
-/
def check_85c95cf21135_33 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化等部门", "制定鼓励数字产业发展的政策措施，引进国内外数字产业领域优势企业，培育数字产业领域骨干企业、高成长型企业和创新型中小企业等多层次、递进式企业梯队，支持特色企业专注行业细分市场，形成产业链上下游联动、大中小企业融通发展的数字产业生态", false⟩
theorem rule_85c95cf21135_33 (xs : List Entry) :
    review check_85c95cf21135_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_33 x :=
  witness _ _
example : tests check_85c95cf21135_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三十四条（节选）　县级以上人民政府及其商务、科学技术、工业和信息化、发展改革等部门应当采取措施推动数字产业向园区集聚，培育数字产业集群。
县级以上职责
-/
def check_85c95cf21135_34 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、科学技术、工业和信息化、发展改革等部门", "采取措施推动数字产业向园区集聚，培育数字产业集群", false⟩
theorem rule_85c95cf21135_34 (xs : List Entry) :
    review check_85c95cf21135_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_34 x :=
  witness _ _
example : tests check_85c95cf21135_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三十五条（节选）　县级以上人民政府及其发展改革、工业和信息化、市场监督管理、商务等部门应当培育发展新业态新模式。
县级以上职责
-/
def check_85c95cf21135_35 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化、市场监督管理、商务等部门", "培育发展新业态新模式", false⟩
theorem rule_85c95cf21135_35 (xs : List Entry) :
    review check_85c95cf21135_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_35 x :=
  witness _ _
example : tests check_85c95cf21135_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第四十五条（节选）　县级以上人民政府及其发展改革、交通运输、商务、邮政管理等部门应当加强智慧物流体系建设。
县级以上职责
-/
def check_85c95cf21135_45 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、交通运输、商务、邮政管理等部门", "加强智慧物流体系建设", false⟩
theorem rule_85c95cf21135_45 (xs : List Entry) :
    review check_85c95cf21135_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_45 x :=
  witness _ _
example : tests check_85c95cf21135_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第五十条（节选）　县级以上人民政府商务、农业农村、邮政管理等部门应当支持城乡电子商务发展，完善城乡电子商务和邮政快递设施，建立综合服务平台，推进跨境电子商务发展，培育社交电子商务、直播电子商务等新业态新模式。
县级以上职责
-/
def check_85c95cf21135_50 : Rule := ⟨.countyUp, "县级以上人民政府商务、农业农村、邮政管理等部门", "支持城乡电子商务发展，完善城乡电子商务和邮政快递设施，建立综合服务平台，推进跨境电子商务发展，培育社交电子商务、直播电子商务等新业态新模式", false⟩
theorem rule_85c95cf21135_50 (xs : List Entry) :
    review check_85c95cf21135_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_50 x :=
  witness _ _
example : tests check_85c95cf21135_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第七十二条（节选）　县级以上人民政府及其政务服务、工业和信息化、科学技术、税务、人力资源和社会保障等部门应当推广应用数字化手段，开展大数据分析应用，针对不同市场主体，智能推送、高效落实各类惠企政策。
县级以上职责
-/
def check_85c95cf21135_72 : Rule := ⟨.countyUp, "县级以上人民政府及其政务服务、工业和信息化、科学技术、税务、人力资源和社会保障等部门", "推广应用数字化手段，开展大数据分析应用，针对不同市场主体，智能推送、高效落实各类惠企政策", false⟩
theorem rule_85c95cf21135_72 (xs : List Entry) :
    review check_85c95cf21135_72 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_72 x :=
  witness _ _
example : tests check_85c95cf21135_72 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第七十三条（节选）　县级以上人民政府应当组织和支持行业协会、产业联盟、企业事业单位参与制定、修订数字经济国际标准、国家标准、行业标准、地方标准。
县级以上职责
-/
def check_85c95cf21135_73 : Rule := ⟨.countyUp, "县级以上人民政府", "组织和支持行业协会、产业联盟、企业事业单位参与制定、修订数字经济国际标准、国家标准、行业标准、地方标准", false⟩
theorem rule_85c95cf21135_73 (xs : List Entry) :
    review check_85c95cf21135_73 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_73 x :=
  witness _ _
example : tests check_85c95cf21135_73 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第七十四条（节选）　县级以上人民政府及其发展改革、工业和信息化、商务、科学技术、人力资源和社会保障等部门应当鼓励数字经济产业服务第三方机构，为数字经济产业相关企业提供创业培育和辅导、知识产权保护、投资融资、技术支持、产权交易等服务。
县级以上职责
-/
def check_85c95cf21135_74 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化、商务、科学技术、人力资源和社会保障等部门", "鼓励数字经济产业服务第三方机构，为数字经济产业相关企业提供创业培育和辅导、知识产权保护、投资融资、技术支持、产权交易等服务", false⟩
theorem rule_85c95cf21135_74 (xs : List Entry) :
    review check_85c95cf21135_74 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c95cf21135_74 x :=
  witness _ _
example : tests check_85c95cf21135_74 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_011995cd4a72_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作", false⟩
theorem rule_011995cd4a72_6 (xs : List Entry) :
    review check_011995cd4a72_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_011995cd4a72_6 x :=
  witness _ _
example : tests check_011995cd4a72_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十七条（节选）　县级以上人民政府及有关部门、精神文明建设委员会及其办事机构应当建立健全表彰奖励制度，按照有关规定对文明创建、文明行为及促进工作成效突出的单位和个人进行表彰奖励。
县级以上职责
-/
def check_011995cd4a72_27 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门、精神文明建设委员会及其办事机构", "建立健全表彰奖励制度，按照有关规定对文明创建、文明行为及促进工作成效突出的单位和个人进行表彰奖励", false⟩
theorem rule_011995cd4a72_27 (xs : List Entry) :
    review check_011995cd4a72_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_011995cd4a72_27 x :=
  witness _ _
example : tests check_011995cd4a72_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十八条（节选）　各级人民政府及有关部门、精神文明建设委员会及其办事机构应当组织指导制定市民公约，指导、支持行业协会、窗口单位、基层自治组织、社区、学校等依法制定自律章程、服务规范、村规民约、居民公约、业主公约、学生守则等自律自治规范，动员公民参与文明行为促进工作。
各级职责
-/
def check_011995cd4a72_28 : Rule := ⟨.localLevels, "各级人民政府及有关部门、精神文明建设委员会及其办事机构", "组织指导制定市民公约，指导、支持行业协会、窗口单位、基层自治组织、社区、学校等依法制定自律章程、服务规范、村规民约、居民公约、业主公约、学生守则等自律自治规范，动员公民参与文明行为促进工作", false⟩
theorem rule_011995cd4a72_28 (xs : List Entry) :
    review check_011995cd4a72_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_011995cd4a72_28 x :=
  witness _ _
example : tests check_011995cd4a72_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第四十二条（节选）　县级以上人民政府及有关部门应当建立健全不文明行为的失信联合惩戒机制，建立联合惩戒措施清单，按照有关规定实施信用联合惩戒。
县级以上职责
-/
def check_011995cd4a72_42 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "建立健全不文明行为的失信联合惩戒机制，建立联合惩戒措施清单，按照有关规定实施信用联合惩戒", false⟩
theorem rule_011995cd4a72_42 (xs : List Entry) :
    review check_011995cd4a72_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_011995cd4a72_42 x :=
  witness _ _
example : tests check_011995cd4a72_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第三十九条（节选）　县级以上人民政府及其生态环境、发展改革等部门应当鼓励新能源企业参与温室气体自愿减排，支持核证减排量参与交易。
县级以上职责
-/
def check_d5f07b27a876_39 : Rule := ⟨.countyUp, "县级以上人民政府及其生态环境、发展改革等部门", "鼓励新能源企业参与温室气体自愿减排，支持核证减排量参与交易", false⟩
theorem rule_d5f07b27a876_39 (xs : List Entry) :
    review check_d5f07b27a876_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5f07b27a876_39 x :=
  witness _ _
example : tests check_d5f07b27a876_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当运用政府引导基金引导社会资本投资新能源项目。
县级以上职责
-/
def check_d5f07b27a876_46 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "运用政府引导基金引导社会资本投资新能源项目", false⟩
theorem rule_d5f07b27a876_46 (xs : List Entry) :
    review check_d5f07b27a876_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5f07b27a876_46 x :=
  witness _ _
example : tests check_d5f07b27a876_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十九条（节选）　任何单位和个人不得对反映情况的公民和发表批评报道的新闻单位及其记者打击报复。
普遍禁止
-/
def check_8a75f6250797_29 : Rule := ⟨.publicActors, "任何单位和个人", "对反映情况的公民和发表批评报道的新闻单位及其记者打击报复", true⟩
theorem rule_8a75f6250797_29 (xs : List Entry) :
    review check_8a75f6250797_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a75f6250797_29 x :=
  witness _ _
example : tests check_8a75f6250797_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第六条（节选）　县级以上人民政府其他有关主管部门应当按照各自职责，做好旅游业发展的相关工作。
县级以上职责
-/
def check_a2d6edecef1c_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关主管部门", "按照各自职责，做好旅游业发展的相关工作", false⟩
theorem rule_a2d6edecef1c_6 (xs : List Entry) :
    review check_a2d6edecef1c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2d6edecef1c_6 x :=
  witness _ _
example : tests check_a2d6edecef1c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十八条（节选）　任何单位和个人不得诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务。
普遍禁止
-/
def check_a2d6edecef1c_28 : Rule := ⟨.publicActors, "任何单位和个人", "诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务", true⟩
theorem rule_a2d6edecef1c_28 (xs : List Entry) :
    review check_a2d6edecef1c_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2d6edecef1c_28 x :=
  witness _ _
example : tests check_a2d6edecef1c_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十七条（节选）　县级以上人民政府及其市场监督管理、发展改革、商务、生态环境、公安、交通运输等相关部门应当建立联防联控工作机制，依法取缔非法加油站（点）、非法油罐车、非法炼油厂。
县级以上职责
-/
def check_a72f1bb9e6b2_17 : Rule := ⟨.countyUp, "县级以上人民政府及其市场监督管理、发展改革、商务、生态环境、公安、交通运输等相关部门", "建立联防联控工作机制，依法取缔非法加油站（点）、非法油罐车、非法炼油厂", false⟩
theorem rule_a72f1bb9e6b2_17 (xs : List Entry) :
    review check_a72f1bb9e6b2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a72f1bb9e6b2_17 x :=
  witness _ _
example : tests check_a72f1bb9e6b2_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第三条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_861609c9625e_3 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_861609c9625e_3 (xs : List Entry) :
    review check_861609c9625e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_861609c9625e_3 x :=
  witness _ _
example : tests check_861609c9625e_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十四条（节选）　各级人民政府应当制定措施，节约用地，鼓励农村居民建设二层以上住宅。
各级职责
-/
def check_b963c3a0416f_14 : Rule := ⟨.localLevels, "各级人民政府", "制定措施，节约用地，鼓励农村居民建设二层以上住宅", false⟩
theorem rule_b963c3a0416f_14 (xs : List Entry) :
    review check_b963c3a0416f_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b963c3a0416f_14 x :=
  witness _ _
example : tests check_b963c3a0416f_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三条（节选）　县级以上人民政府应当加强档案工作，建立联系工作机制，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级政府预算，确保档案事业发展与国民经济和社会发展水平相适应。
县级以上职责
-/
def check_eba6ccc7c2d7_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强档案工作，建立联系工作机制，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级政府预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_eba6ccc7c2d7_3 (xs : List Entry) :
    review check_eba6ccc7c2d7_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eba6ccc7c2d7_3 x :=
  witness _ _
example : tests check_eba6ccc7c2d7_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十一条（节选）　县级以上人民政府建设主管部门应当根据本行政区域内既有民用建筑状况，会同有关部门依照本地民用建筑节能规划，制订既有民用建筑节能改造分步实施计划，明确节能改造的目标、范围、经费来源和要求，报本级人民政府批准后组织实施。
县级以上职责
-/
def check_b8f215997880_31 : Rule := ⟨.countyUp, "县级以上人民政府建设主管部门", "根据本行政区域内既有民用建筑状况，会同有关部门依照本地民用建筑节能规划，制订既有民用建筑节能改造分步实施计划，明确节能改造的目标、范围、经费来源和要求，报本级人民政府批准后组织实施", false⟩
theorem rule_b8f215997880_31 (xs : List Entry) :
    review check_b8f215997880_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8f215997880_31 x :=
  witness _ _
example : tests check_b8f215997880_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当建立建筑装饰装修登记管理制度和常态化巡查机制。
乡镇和街道职责
-/
def check_a922e41480ae_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立建筑装饰装修登记管理制度和常态化巡查机制", false⟩
theorem rule_a922e41480ae_4 (xs : List Entry) :
    review check_a922e41480ae_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a922e41480ae_4 x :=
  witness _ _
example : tests check_a922e41480ae_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好民用机场相关工作。
县级以上职责
-/
def check_31b9e74b77e8_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好民用机场相关工作", false⟩
theorem rule_31b9e74b77e8_5 (xs : List Entry) :
    review check_31b9e74b77e8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31b9e74b77e8_5 x :=
  witness _ _
example : tests check_31b9e74b77e8_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五条（节选）　县级以上人民政府统计部门应当会同发展改革、工业和信息化等部门对民营经济发展情况进行统计调查和监测分析，定期发布有关信息。
县级以上职责
-/
def check_f6a8a87281b7_5 : Rule := ⟨.countyUp, "县级以上人民政府统计部门", "会同发展改革、工业和信息化等部门对民营经济发展情况进行统计调查和监测分析，定期发布有关信息", false⟩
theorem rule_f6a8a87281b7_5 (xs : List Entry) :
    review check_f6a8a87281b7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6a8a87281b7_5 x :=
  witness _ _
example : tests check_f6a8a87281b7_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门应当定期评估政策执行情况及实施效果，及时清理不符合民营经济组织发展要求的政策。
县级以上职责
-/
def check_f6a8a87281b7_43 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "定期评估政策执行情况及实施效果，及时清理不符合民营经济组织发展要求的政策", false⟩
theorem rule_f6a8a87281b7_43 (xs : List Entry) :
    review check_f6a8a87281b7_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6a8a87281b7_43 x :=
  witness _ _
example : tests check_f6a8a87281b7_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当建立健全涉及民营经济组织政策信息发布管理机制，归集、分析、发布法律、法规和各类惠企政策，推动惠企政策智能匹配、快速兑现、免申即享。
县级以上职责
-/
def check_f6a8a87281b7_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立健全涉及民营经济组织政策信息发布管理机制，归集、分析、发布法律、法规和各类惠企政策，推动惠企政策智能匹配、快速兑现、免申即享", false⟩
theorem rule_f6a8a87281b7_45 (xs : List Entry) :
    review check_f6a8a87281b7_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6a8a87281b7_45 x :=
  witness _ _
example : tests check_f6a8a87281b7_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第四十七条（节选）　县级以上人民政府人力资源和社会保障部门应当搭建用工和求职信息对接平台，为民营经济组织招工用工提供便利。
县级以上职责
-/
def check_f6a8a87281b7_47 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门", "搭建用工和求职信息对接平台，为民营经济组织招工用工提供便利", false⟩
theorem rule_f6a8a87281b7_47 (xs : List Entry) :
    review check_f6a8a87281b7_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6a8a87281b7_47 x :=
  witness _ _
example : tests check_f6a8a87281b7_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第二十二条（节选）　县级以上人民政府有关部门应当将气候资源开发利用统筹纳入电力、热力等能源供应计划，为开发利用气候资源项目的立项、用地、基础设施建设提供支持。
县级以上职责
-/
def check_bae668b900a5_22 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "将气候资源开发利用统筹纳入电力、热力等能源供应计划，为开发利用气候资源项目的立项、用地、基础设施建设提供支持", false⟩
theorem rule_bae668b900a5_22 (xs : List Entry) :
    review check_bae668b900a5_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bae668b900a5_22 x :=
  witness _ _
example : tests check_bae668b900a5_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三十一条（节选）　县级以上人民政府气象主管机构应当加强对气候资源保护和开发利用情况的监督检查，依法查处违反气候资源保护和开发利用法律法规的行为。
县级以上职责
-/
def check_bae668b900a5_31 : Rule := ⟨.countyUp, "县级以上人民政府气象主管机构", "加强对气候资源保护和开发利用情况的监督检查，依法查处违反气候资源保护和开发利用法律法规的行为", false⟩
theorem rule_bae668b900a5_31 (xs : List Entry) :
    review check_bae668b900a5_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bae668b900a5_31 x :=
  witness _ _
example : tests check_bae668b900a5_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三十二条（节选）　县级以上人民政府气象主管机构或者其他负有气候资源保护职责的部门应当公布投诉举报电话，方便公民、法人和其他组织投诉、举报，并对举报人的相关信息予以保密，维护举报人的合法权益。
县级以上职责
-/
def check_bae668b900a5_32 : Rule := ⟨.countyUp, "县级以上人民政府气象主管机构或者其他负有气候资源保护职责的部门", "公布投诉举报电话，方便公民、法人和其他组织投诉、举报，并对举报人的相关信息予以保密，维护举报人的合法权益", false⟩
theorem rule_bae668b900a5_32 (xs : List Entry) :
    review check_bae668b900a5_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bae668b900a5_32 x :=
  witness _ _
example : tests check_bae668b900a5_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十条（节选）　县级以上人民政府应当按照气象探测设施建设方案的要求，合理安排气象探测设施建设用地，推动气象探测设施与交通、能源、低空经济等基础设施同步规划、同步建设。
县级以上职责
-/
def check_e597296f2b7a_10 : Rule := ⟨.countyUp, "县级以上人民政府", "按照气象探测设施建设方案的要求，合理安排气象探测设施建设用地，推动气象探测设施与交通、能源、低空经济等基础设施同步规划、同步建设", false⟩
theorem rule_e597296f2b7a_10 (xs : List Entry) :
    review check_e597296f2b7a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e597296f2b7a_10 x :=
  witness _ _
example : tests check_e597296f2b7a_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十一条（节选）　任何组织或者个人不得篡改、伪造、泄露或者非法获取气象数据。
普遍禁止
-/
def check_e597296f2b7a_31 : Rule := ⟨.publicActors, "任何组织或者个人", "篡改、伪造、泄露或者非法获取气象数据", true⟩
theorem rule_e597296f2b7a_31 (xs : List Entry) :
    review check_e597296f2b7a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e597296f2b7a_31 x :=
  witness _ _
example : tests check_e597296f2b7a_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照职责分工，共同做好气象灾害防御工作。
县级以上职责
-/
def check_4f4e48859405_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，共同做好气象灾害防御工作", false⟩
theorem rule_4f4e48859405_5 (xs : List Entry) :
    review check_4f4e48859405_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f4e48859405_5 x :=
  witness _ _
example : tests check_4f4e48859405_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第十九条（节选）　县级以上人民政府有关部门应当加强对大气污染源的监管，做好大气污染物排放的控制工作，确保控制在国家规定的大气污染物排放标准之内。
县级以上职责
-/
def check_4f4e48859405_19 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对大气污染源的监管，做好大气污染物排放的控制工作，确保控制在国家规定的大气污染物排放标准之内", false⟩
theorem rule_4f4e48859405_19 (xs : List Entry) :
    review check_4f4e48859405_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f4e48859405_19 x :=
  witness _ _
example : tests check_4f4e48859405_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第五条（节选）　各级人民政府水行政主管部门应当按照国家有关规定对水利工程国有资产实施监督、管理。
各级职责
-/
def check_7c2b09fcee1e_5 : Rule := ⟨.localLevels, "各级人民政府水行政主管部门", "按照国家有关规定对水利工程国有资产实施监督、管理", false⟩
theorem rule_7c2b09fcee1e_5 (xs : List Entry) :
    review check_7c2b09fcee1e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c2b09fcee1e_5 x :=
  witness _ _
example : tests check_7c2b09fcee1e_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三十六条（节选）　任何单位和个人不得侵占、摊派、挪用水利工程管理单位的财产。
普遍禁止
-/
def check_7c2b09fcee1e_36 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、摊派、挪用水利工程管理单位的财产", true⟩
theorem rule_7c2b09fcee1e_36 (xs : List Entry) :
    review check_7c2b09fcee1e_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c2b09fcee1e_36 x :=
  witness _ _
example : tests check_7c2b09fcee1e_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内河湖保护和治理的相关工作。
乡镇和街道职责
-/
def check_35e914854612_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内河湖保护和治理的相关工作", false⟩
theorem rule_35e914854612_4 (xs : List Entry) :
    review check_35e914854612_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35e914854612_4 x :=
  witness _ _
example : tests check_35e914854612_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当严格落实排污许可证制度，加强对入河湖污染源的监管，依法关闭非法入河湖排污口。
县级以上职责
-/
def check_35e914854612_15 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "严格落实排污许可证制度，加强对入河湖污染源的监管，依法关闭非法入河湖排污口", false⟩
theorem rule_35e914854612_15 (xs : List Entry) :
    review check_35e914854612_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35e914854612_15 x :=
  witness _ _
example : tests check_35e914854612_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第四十三条（节选）　县级以上人民政府应当定期向本级人民代表大会常务委员会报告法治宣传教育工作情况，依法接受监督。
县级以上职责
-/
def check_413d8c4abd9b_43 : Rule := ⟨.countyUp, "县级以上人民政府", "定期向本级人民代表大会常务委员会报告法治宣传教育工作情况，依法接受监督", false⟩
theorem rule_413d8c4abd9b_43 (xs : List Entry) :
    review check_413d8c4abd9b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_413d8c4abd9b_43 x :=
  witness _ _
example : tests check_413d8c4abd9b_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十二条（节选）　任何单位和个人不得擅自公布本省行政区域内重要地理信息数据。
普遍禁止
-/
def check_cd176c1254da_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布本省行政区域内重要地理信息数据", true⟩
theorem rule_cd176c1254da_32 (xs : List Entry) :
    review check_cd176c1254da_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd176c1254da_32 x :=
  witness _ _
example : tests check_cd176c1254da_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十一条（节选）　县级以上人民政府应当建立适用于城市更新中既有建筑改造利用的规划、建设和消防协作机制，推动自然资源、住房和城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一。
县级以上职责
-/
def check_7f6d626aee9b_31 : Rule := ⟨.countyUp, "县级以上人民政府", "建立适用于城市更新中既有建筑改造利用的规划、建设和消防协作机制，推动自然资源、住房和城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一", false⟩
theorem rule_7f6d626aee9b_31 (xs : List Entry) :
    review check_7f6d626aee9b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f6d626aee9b_31 x :=
  witness _ _
example : tests check_7f6d626aee9b_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门应当制定并落实对国家综合性消防救援队伍人员、政府专职消防员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策。
县级以上职责
-/
def check_7f6d626aee9b_54 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "制定并落实对国家综合性消防救援队伍人员、政府专职消防员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策", false⟩
theorem rule_7f6d626aee9b_54 (xs : List Entry) :
    review check_7f6d626aee9b_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f6d626aee9b_54 x :=
  witness _ _
example : tests check_7f6d626aee9b_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十三条（节选）　县级以上人民政府有关部门应当在各自职责范围内对本部门、本系统开展消防安全检查，及时督促整改火灾隐患。
县级以上职责
-/
def check_7f6d626aee9b_63 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自职责范围内对本部门、本系统开展消防安全检查，及时督促整改火灾隐患", false⟩
theorem rule_7f6d626aee9b_63 (xs : List Entry) :
    review check_7f6d626aee9b_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f6d626aee9b_63 x :=
  witness _ _
example : tests check_7f6d626aee9b_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十四条（节选）　县级以上人民政府渔业行政主管部门应当在远洋捕捞渔船主机功率申报、入渔资格审查、捕捞配额安排等方面履行职责，提供服务，加强远洋捕捞渔船的船员岗位技术培训，提高远洋捕捞能力。
县级以上职责
-/
def check_02a90266dee8_24 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "在远洋捕捞渔船主机功率申报、入渔资格审查、捕捞配额安排等方面履行职责，提供服务，加强远洋捕捞渔船的船员岗位技术培训，提高远洋捕捞能力", false⟩
theorem rule_02a90266dee8_24 (xs : List Entry) :
    review check_02a90266dee8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_02a90266dee8_24 x :=
  witness _ _
example : tests check_02a90266dee8_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十五条（节选）　任何单位和个人不得伪造、变造、冒用、转让、涂改、出租、买卖无公害水产品产地认定证书、产品认证证书和标志。
普遍禁止
-/
def check_02a90266dee8_45 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、冒用、转让、涂改、出租、买卖无公害水产品产地认定证书、产品认证证书和标志", true⟩
theorem rule_02a90266dee8_45 (xs : List Entry) :
    review check_02a90266dee8_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_02a90266dee8_45 x :=
  witness _ _
example : tests check_02a90266dee8_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十五条（节选）　任何单位和个人不得违反规划使用港口岸线。
普遍禁止
-/
def check_eec7fa385f1c_15 : Rule := ⟨.publicActors, "任何单位和个人", "违反规划使用港口岸线", true⟩
theorem rule_eec7fa385f1c_15 (xs : List Entry) :
    review check_eec7fa385f1c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eec7fa385f1c_15 x :=
  witness _ _
example : tests check_eec7fa385f1c_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第七条（节选）　各级人民政府以及有关部门、湿地有关自然保护地管理机构应当加强湿地保护宣传教育和科学知识普及工作，增强社会公众湿地保护意识。
各级职责
-/
def check_a1e3bca57542_7 : Rule := ⟨.localLevels, "各级人民政府以及有关部门、湿地有关自然保护地管理机构", "加强湿地保护宣传教育和科学知识普及工作，增强社会公众湿地保护意识", false⟩
theorem rule_a1e3bca57542_7 (xs : List Entry) :
    review check_a1e3bca57542_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1e3bca57542_7 x :=
  witness _ _
example : tests check_a1e3bca57542_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第八条（节选）　各级人民政府以及有关部门应当公开受理举报的电话、信箱或者网络平台等，为举报人提供便利。
各级职责
-/
def check_a1e3bca57542_8 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "公开受理举报的电话、信箱或者网络平台等，为举报人提供便利", false⟩
theorem rule_a1e3bca57542_8 (xs : List Entry) :
    review check_a1e3bca57542_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1e3bca57542_8 x :=
  witness _ _
example : tests check_a1e3bca57542_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十八条（节选）　县级以上人民政府应当制定工作方案，组织既有住宅燃气用户加装管道燃气自闭阀等具有自动切断功能的安全装置。
县级以上职责
-/
def check_b321c6bf1871_38 : Rule := ⟨.countyUp, "县级以上人民政府", "制定工作方案，组织既有住宅燃气用户加装管道燃气自闭阀等具有自动切断功能的安全装置", false⟩
theorem rule_b321c6bf1871_38 (xs : List Entry) :
    review check_b321c6bf1871_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b321c6bf1871_38 x :=
  witness _ _
example : tests check_b321c6bf1871_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十二条（节选）　任何单位和个人不得要求献血者证明其所献血液的安全性。
普遍禁止
-/
def check_f605177db084_22 : Rule := ⟨.publicActors, "任何单位和个人", "要求献血者证明其所献血液的安全性", true⟩
theorem rule_f605177db084_22 (xs : List Entry) :
    review check_f605177db084_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f605177db084_22 x :=
  witness _ _
example : tests check_f605177db084_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十九条（节选）　县级以上人民政府卫生健康主管部门应当建立投诉举报机制，及时调查处理投诉举报信息，并将处理结果告知投诉人或者举报人。
县级以上职责
-/
def check_f605177db084_39 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "建立投诉举报机制，及时调查处理投诉举报信息，并将处理结果告知投诉人或者举报人", false⟩
theorem rule_f605177db084_39 (xs : List Entry) :
    review check_f605177db084_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f605177db084_39 x :=
  witness _ _
example : tests check_f605177db084_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第八条（节选）　县级以上人民政府及其发展改革、交通运输等有关部门应当统筹铁路专用线规划建设，支持铁路专用线进入港口堆场、工业园区、物流园区、工矿企业等。
县级以上职责
-/
def check_6271251644c5_8 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、交通运输等有关部门", "统筹铁路专用线规划建设，支持铁路专用线进入港口堆场、工业园区、物流园区、工矿企业等", false⟩
theorem rule_6271251644c5_8 (xs : List Entry) :
    review check_6271251644c5_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_8 x :=
  witness _ _
example : tests check_6271251644c5_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第十六条（节选）　县级以上人民政府及其交通运输、港航等有关部门应当依托国家综合立体交通网，布局建设多式联运转运设施、转运场站，推进场站、设施、设备、管理等标准对接，推动不同运输方式、不同作业环节衔接转换。
县级以上职责
-/
def check_6271251644c5_16 : Rule := ⟨.countyUp, "县级以上人民政府及其交通运输、港航等有关部门", "依托国家综合立体交通网，布局建设多式联运转运设施、转运场站，推进场站、设施、设备、管理等标准对接，推动不同运输方式、不同作业环节衔接转换", false⟩
theorem rule_6271251644c5_16 (xs : List Entry) :
    review check_6271251644c5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_16 x :=
  witness _ _
example : tests check_6271251644c5_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十四条（节选）　县级以上人民政府及其商务、发展改革等有关部门应当推进内外贸一体化企业建设，鼓励内贸企业依托跨境电商等方式开拓国际市场。
县级以上职责
-/
def check_6271251644c5_24 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、发展改革等有关部门", "推进内外贸一体化企业建设，鼓励内贸企业依托跨境电商等方式开拓国际市场", false⟩
theorem rule_6271251644c5_24 (xs : List Entry) :
    review check_6271251644c5_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_24 x :=
  witness _ _
example : tests check_6271251644c5_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十九条（节选）　县级以上人民政府及其发展改革、工业和信息化、商务等有关部门应当推动现代物流业与制造业融合，建设服务生产的专业化物流园区，引导上下游关联产业资源集聚，共享基础设施、信息资源与配套服务。
县级以上职责
-/
def check_6271251644c5_29 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化、商务等有关部门", "推动现代物流业与制造业融合，建设服务生产的专业化物流园区，引导上下游关联产业资源集聚，共享基础设施、信息资源与配套服务", false⟩
theorem rule_6271251644c5_29 (xs : List Entry) :
    review check_6271251644c5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_29 x :=
  witness _ _
example : tests check_6271251644c5_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当统筹公路、铁路、航空、水运应急物流通道，推动既有物流设施嵌入应急功能，建立应急物流保障企业名单，推进应急信息交换和数据共享。
县级以上职责
-/
def check_6271251644c5_36 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "统筹公路、铁路、航空、水运应急物流通道，推动既有物流设施嵌入应急功能，建立应急物流保障企业名单，推进应急信息交换和数据共享", false⟩
theorem rule_6271251644c5_36 (xs : List Entry) :
    review check_6271251644c5_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_36 x :=
  witness _ _
example : tests check_6271251644c5_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十八条（节选）　县级以上人民政府及其科技、发展改革、交通运输、商务、教育等有关部门和邮政管理机构应当支持高等学校、科研机构等开展商贸物流技术攻关，鼓励和支持企业加大研发投入，研发物联网感知、自动搬运分拣、绿色智能包装等技术，推进新技术应用。
县级以上职责
-/
def check_6271251644c5_38 : Rule := ⟨.countyUp, "县级以上人民政府及其科技、发展改革、交通运输、商务、教育等有关部门和邮政管理机构", "支持高等学校、科研机构等开展商贸物流技术攻关，鼓励和支持企业加大研发投入，研发物联网感知、自动搬运分拣、绿色智能包装等技术，推进新技术应用", false⟩
theorem rule_6271251644c5_38 (xs : List Entry) :
    review check_6271251644c5_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_38 x :=
  witness _ _
example : tests check_6271251644c5_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第四十六条（节选）　县级以上人民政府发展改革、商务、交通运输等有关部门应当积极搭建政银企对接平台，鼓励金融机构创新和优化金融产品，发展商贸物流普惠金融。
县级以上职责
-/
def check_6271251644c5_46 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、商务、交通运输等有关部门", "积极搭建政银企对接平台，鼓励金融机构创新和优化金融产品，发展商贸物流普惠金融", false⟩
theorem rule_6271251644c5_46 (xs : List Entry) :
    review check_6271251644c5_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_46 x :=
  witness _ _
example : tests check_6271251644c5_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第五十一条（节选）　县级以上人民政府教育、人力资源社会保障等部门应当加强商贸物流相关学科建设和人才培养，强化人才就业供需对接、创业培育孵化等服务。
县级以上职责
-/
def check_6271251644c5_51 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障等部门", "加强商贸物流相关学科建设和人才培养，强化人才就业供需对接、创业培育孵化等服务", false⟩
theorem rule_6271251644c5_51 (xs : List Entry) :
    review check_6271251644c5_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6271251644c5_51 x :=
  witness _ _
example : tests check_6271251644c5_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当明确承担生态环境保护职责的机构，根据实际工作需要配备生态环境保护工作人员，落实生态环境保护相关要求。
乡镇和街道职责
-/
def check_11bc839b1335_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "明确承担生态环境保护职责的机构，根据实际工作需要配备生态环境保护工作人员，落实生态环境保护相关要求", false⟩
theorem rule_11bc839b1335_4 (xs : List Entry) :
    review check_11bc839b1335_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11bc839b1335_4 x :=
  witness _ _
example : tests check_11bc839b1335_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第二十七条（节选）　各级人民政府应当采取有效措施，促进资源节约集约和循环利用，推动循环低碳绿色产业发展。
各级职责
-/
def check_11bc839b1335_27 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，促进资源节约集约和循环利用，推动循环低碳绿色产业发展", false⟩
theorem rule_11bc839b1335_27 (xs : List Entry) :
    review check_11bc839b1335_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11bc839b1335_27 x :=
  witness _ _
example : tests check_11bc839b1335_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十条（节选）　县级以上人民政府电力管理部门、公安机关应当向社会公开举报电话、通信地址、电子邮箱等，接受投诉举报，及时查处违法行为。
县级以上职责
-/
def check_7cba8fe9d43a_10 : Rule := ⟨.countyUp, "县级以上人民政府电力管理部门、公安机关", "向社会公开举报电话、通信地址、电子邮箱等，接受投诉举报，及时查处违法行为", false⟩
theorem rule_7cba8fe9d43a_10 (xs : List Entry) :
    review check_7cba8fe9d43a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cba8fe9d43a_10 x :=
  witness _ _
example : tests check_7cba8fe9d43a_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十五条（节选）　县级以上人民政府应当推动重大电源建设项目、重要电网设施项目、农村电网项目、新能源发电项目等电力建设，在土地利用、施工条件、建设保护等方面按照规定给予支持。
县级以上职责
-/
def check_7cba8fe9d43a_15 : Rule := ⟨.countyUp, "县级以上人民政府", "推动重大电源建设项目、重要电网设施项目、农村电网项目、新能源发电项目等电力建设，在土地利用、施工条件、建设保护等方面按照规定给予支持", false⟩
theorem rule_7cba8fe9d43a_15 (xs : List Entry) :
    review check_7cba8fe9d43a_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cba8fe9d43a_15 x :=
  witness _ _
example : tests check_7cba8fe9d43a_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十七条（节选）　县级以上人民政府应当加大对电动自行车集中停放场所和充电设施建设的投入。
县级以上职责
-/
def check_5929cc01053f_27 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对电动自行车集中停放场所和充电设施建设的投入", false⟩
theorem rule_5929cc01053f_27 (xs : List Entry) :
    review check_5929cc01053f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5929cc01053f_27 x :=
  witness _ _
example : tests check_5929cc01053f_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十三条（节选）　任何单位或者个人不得冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌。
普遍禁止
-/
def check_66b50374a6d6_13 : Rule := ⟨.publicActors, "任何单位或者个人", "冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌", true⟩
theorem rule_66b50374a6d6_13 (xs : List Entry) :
    review check_66b50374a6d6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66b50374a6d6_13 x :=
  witness _ _
example : tests check_66b50374a6d6_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十七条（节选）　县级以上人民政府应当鼓励引导畜禽定点屠宰厂加强设施设备改造，改善生产和技术条件，提高标准化、自动化、智能化水平。
县级以上职责
-/
def check_66b50374a6d6_37 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励引导畜禽定点屠宰厂加强设施设备改造，改善生产和技术条件，提高标准化、自动化、智能化水平", false⟩
theorem rule_66b50374a6d6_37 (xs : List Entry) :
    review check_66b50374a6d6_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66b50374a6d6_37 x :=
  witness _ _
example : tests check_66b50374a6d6_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第四十一条（节选）　县级以上人民政府农业农村主管部门应当根据风险监测、评估结果，确定监督管理重点、方式和频次，加强对畜禽定点屠宰厂（点）的监督检查。
县级以上职责
-/
def check_66b50374a6d6_41 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "根据风险监测、评估结果，确定监督管理重点、方式和频次，加强对畜禽定点屠宰厂（点）的监督检查", false⟩
theorem rule_66b50374a6d6_41 (xs : List Entry) :
    review check_66b50374a6d6_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66b50374a6d6_41 x :=
  witness _ _
example : tests check_66b50374a6d6_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十五条（节选）　县级以上人民政府及其知识产权主管部门、管理部门应当支持企业制定商标品牌战略，申请商标注册，培育品牌价值高、市场影响力大、行业竞争力强的知名商标。
县级以上职责
-/
def check_e6bc2931737d_15 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门", "支持企业制定商标品牌战略，申请商标注册，培育品牌价值高、市场影响力大、行业竞争力强的知名商标", false⟩
theorem rule_e6bc2931737d_15 (xs : List Entry) :
    review check_e6bc2931737d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_15 x :=
  witness _ _
example : tests check_e6bc2931737d_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十六条（节选）　县级以上人民政府及其知识产权主管部门、管理部门应当支持地理标志商标注册、地理标志产品保护申请，建立优质地理标志培育机制，推动地理标志与特色产业发展、历史文化传承以及乡村振兴有机融合。
县级以上职责
-/
def check_e6bc2931737d_16 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门", "支持地理标志商标注册、地理标志产品保护申请，建立优质地理标志培育机制，推动地理标志与特色产业发展、历史文化传承以及乡村振兴有机融合", false⟩
theorem rule_e6bc2931737d_16 (xs : List Entry) :
    review check_e6bc2931737d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_16 x :=
  witness _ _
example : tests check_e6bc2931737d_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十七条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门应当引导、鼓励和支持企业、高等学校、科研机构针对科研生产经营过程中形成的具有商业价值的技术信息、经营信息等商业信息建立保密制度，明确保密内容、保密范围、涉密人员、保密要求和泄密责任等。
县级以上职责
-/
def check_e6bc2931737d_17 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门和相关部门", "引导、鼓励和支持企业、高等学校、科研机构针对科研生产经营过程中形成的具有商业价值的技术信息、经营信息等商业信息建立保密制度，明确保密内容、保密范围、涉密人员、保密要求和泄密责任等", false⟩
theorem rule_e6bc2931737d_17 (xs : List Entry) :
    review check_e6bc2931737d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_17 x :=
  witness _ _
example : tests check_e6bc2931737d_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门应当推动企业、高等学校、科研机构健全知识产权管理体系，创建知识产权试点示范单位。
县级以上职责
-/
def check_e6bc2931737d_20 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门和相关部门", "推动企业、高等学校、科研机构健全知识产权管理体系，创建知识产权试点示范单位", false⟩
theorem rule_e6bc2931737d_20 (xs : List Entry) :
    review check_e6bc2931737d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_20 x :=
  witness _ _
example : tests check_e6bc2931737d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十四条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门应当完善知识产权转移转化机制，推动知识产权与产业发展融合，促进知识产权运用。
县级以上职责
-/
def check_e6bc2931737d_24 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门和相关部门", "完善知识产权转移转化机制，推动知识产权与产业发展融合，促进知识产权运用", false⟩
theorem rule_e6bc2931737d_24 (xs : List Entry) :
    review check_e6bc2931737d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_24 x :=
  witness _ _
example : tests check_e6bc2931737d_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十九条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门应当建立健全知识产权市场交易服务体系，加强知识产权交易、产业知识产权运营等平台建设。
县级以上职责
-/
def check_e6bc2931737d_29 : Rule := ⟨.countyUp, "县级以上人民政府及其知识产权主管部门、管理部门和相关部门", "建立健全知识产权市场交易服务体系，加强知识产权交易、产业知识产权运营等平台建设", false⟩
theorem rule_e6bc2931737d_29 (xs : List Entry) :
    review check_e6bc2931737d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_29 x :=
  witness _ _
example : tests check_e6bc2931737d_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十三条（节选）　县级以上人民政府应当采取贴息补助、风险补偿、保费补助等方式，引导和支持企业开展知识产权质押融资、购买知识产权保险。
县级以上职责
-/
def check_e6bc2931737d_33 : Rule := ⟨.countyUp, "县级以上人民政府", "采取贴息补助、风险补偿、保费补助等方式，引导和支持企业开展知识产权质押融资、购买知识产权保险", false⟩
theorem rule_e6bc2931737d_33 (xs : List Entry) :
    review check_e6bc2931737d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_33 x :=
  witness _ _
example : tests check_e6bc2931737d_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十四条（节选）　县级以上人民政府知识产权主管部门、管理部门应当针对不同的知识产权客体，建立并实施相应的知识产权保护制度。
县级以上职责
-/
def check_e6bc2931737d_34 : Rule := ⟨.countyUp, "县级以上人民政府知识产权主管部门、管理部门", "针对不同的知识产权客体，建立并实施相应的知识产权保护制度", false⟩
theorem rule_e6bc2931737d_34 (xs : List Entry) :
    review check_e6bc2931737d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_34 x :=
  witness _ _
example : tests check_e6bc2931737d_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十八条（节选）　县级以上人民政府知识产权主管部门、管理部门应当优化和完善知识产权纠纷调解程序。
县级以上职责
-/
def check_e6bc2931737d_38 : Rule := ⟨.countyUp, "县级以上人民政府知识产权主管部门、管理部门", "优化和完善知识产权纠纷调解程序", false⟩
theorem rule_e6bc2931737d_38 (xs : List Entry) :
    review check_e6bc2931737d_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_38 x :=
  witness _ _
example : tests check_e6bc2931737d_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十九条（节选）　县级以上人民政府知识产权主管部门、管理部门和相关部门应当加强海外知识产权保护预警和指导服务，支持行业、企业建立知识产权海外维权联盟。
县级以上职责
-/
def check_e6bc2931737d_39 : Rule := ⟨.countyUp, "县级以上人民政府知识产权主管部门、管理部门和相关部门", "加强海外知识产权保护预警和指导服务，支持行业、企业建立知识产权海外维权联盟", false⟩
theorem rule_e6bc2931737d_39 (xs : List Entry) :
    review check_e6bc2931737d_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_39 x :=
  witness _ _
example : tests check_e6bc2931737d_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十九条（节选）　县级以上人民政府知识产权主管部门、管理部门应当公开投诉举报方式和渠道，依法及时处理投诉举报，并对投诉举报内容和投诉举报人的信息予以保密。
县级以上职责
-/
def check_e6bc2931737d_49 : Rule := ⟨.countyUp, "县级以上人民政府知识产权主管部门、管理部门", "公开投诉举报方式和渠道，依法及时处理投诉举报，并对投诉举报内容和投诉举报人的信息予以保密", false⟩
theorem rule_e6bc2931737d_49 (xs : List Entry) :
    review check_e6bc2931737d_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc2931737d_49 x :=
  witness _ _
example : tests check_e6bc2931737d_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第五条（节选）　居民委员会、村民委员会应当协助社区矫正机构做好调查评估、实地查访、教育帮扶、公益活动组织、社会关系修复等工作。
村居委员会职责
-/
def check_6a4ee9848080_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助社区矫正机构做好调查评估、实地查访、教育帮扶、公益活动组织、社会关系修复等工作", false⟩
theorem rule_6a4ee9848080_5 (xs : List Entry) :
    review check_6a4ee9848080_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a4ee9848080_5 x :=
  witness _ _
example : tests check_6a4ee9848080_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四条（节选）　县级以上人民政府应当建立禁毒工作责任制，将禁毒工作作为法治建设、平安建设、精神文明建设、社会治安综合治理等的重要考核内容。
县级以上职责
-/
def check_4797477adf6c_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立禁毒工作责任制，将禁毒工作作为法治建设、平安建设、精神文明建设、社会治安综合治理等的重要考核内容", false⟩
theorem rule_4797477adf6c_4 (xs : List Entry) :
    review check_4797477adf6c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4797477adf6c_4 x :=
  witness _ _
example : tests check_4797477adf6c_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当建立禁毒工作机制，明确相应的负责人和工作人员，依法做好禁毒宣传教育、社区戒毒、社区康复、禁种铲毒等工作。
乡镇和街道职责
-/
def check_4797477adf6c_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立禁毒工作机制，明确相应的负责人和工作人员，依法做好禁毒宣传教育、社区戒毒、社区康复、禁种铲毒等工作", false⟩
theorem rule_4797477adf6c_7 (xs : List Entry) :
    review check_4797477adf6c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4797477adf6c_7 x :=
  witness _ _
example : tests check_4797477adf6c_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十条（节选）　各级人民政府应当对吸毒人员进行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。
各级职责
-/
def check_4797477adf6c_30 : Rule := ⟨.localLevels, "各级人民政府", "对吸毒人员进行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员", false⟩
theorem rule_4797477adf6c_30 (xs : List Entry) :
    review check_4797477adf6c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4797477adf6c_30 x :=
  witness _ _
example : tests check_4797477adf6c_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十五条（节选）　乡镇人民政府、街道办事处应当成立社区戒毒、社区康复工作领导小组，按照国家规定配备专职工作人员，具体实施社区戒毒、社区康复工作。
乡镇和街道职责
-/
def check_4797477adf6c_45 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "成立社区戒毒、社区康复工作领导小组，按照国家规定配备专职工作人员，具体实施社区戒毒、社区康复工作", false⟩
theorem rule_4797477adf6c_45 (xs : List Entry) :
    review check_4797477adf6c_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4797477adf6c_45 x :=
  witness _ _
example : tests check_4797477adf6c_45 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六条（节选）　各级人民政府及农业农村、林业草原、渔业等主管部门应当加强种业相关法律法规的宣传和科学技术知识普及，提高育种者和培育者、种业生产经营者和使用者的法律意识和科技意识。
各级职责
-/
def check_072129e34398_6 : Rule := ⟨.localLevels, "各级人民政府及农业农村、林业草原、渔业等主管部门", "加强种业相关法律法规的宣传和科学技术知识普及，提高育种者和培育者、种业生产经营者和使用者的法律意识和科技意识", false⟩
theorem rule_072129e34398_6 (xs : List Entry) :
    review check_072129e34398_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072129e34398_6 x :=
  witness _ _
example : tests check_072129e34398_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十六条（节选）　县级以上人民政府及其科技、农业农村、林业草原、渔业、教育等部门应当支持科研机构、高等学校、种业企业等单位加强基础性、前沿性育种理论与应用技术研究以及生物育种技术研究，支持常规育种、主要造林树种育种和无性繁殖材料选育等公益性研究，加强杂交优势利用技术和杂交种选育研究。
县级以上职责
-/
def check_072129e34398_16 : Rule := ⟨.countyUp, "县级以上人民政府及其科技、农业农村、林业草原、渔业、教育等部门", "支持科研机构、高等学校、种业企业等单位加强基础性、前沿性育种理论与应用技术研究以及生物育种技术研究，支持常规育种、主要造林树种育种和无性繁殖材料选育等公益性研究，加强杂交优势利用技术和杂交种选育研究", false⟩
theorem rule_072129e34398_16 (xs : List Entry) :
    review check_072129e34398_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072129e34398_16 x :=
  witness _ _
example : tests check_072129e34398_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十二条（节选）　县级以上人民政府林业草原、农业农村主管部门应当支持科研机构、高等学校、种业企业等单位筛选具有优异性状与生长调控特性的砧木，改善和提升嫁接产品生产性能，研究创新嫁接技术，提升砧木与嫁接品种的适配性。
县级以上职责
-/
def check_072129e34398_42 : Rule := ⟨.countyUp, "县级以上人民政府林业草原、农业农村主管部门", "支持科研机构、高等学校、种业企业等单位筛选具有优异性状与生长调控特性的砧木，改善和提升嫁接产品生产性能，研究创新嫁接技术，提升砧木与嫁接品种的适配性", false⟩
theorem rule_072129e34398_42 (xs : List Entry) :
    review check_072129e34398_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072129e34398_42 x :=
  witness _ _
example : tests check_072129e34398_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十四条（节选）　县级以上人民政府农业农村、林业草原、渔业、市场监督管理等部门应当按照职责分工，建立信息共享联动机制，加强种业市场监督检查，依法查处网络销售等新模式新业态中的违法行为。
县级以上职责
-/
def check_072129e34398_74 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原、渔业、市场监督管理等部门", "按照职责分工，建立信息共享联动机制，加强种业市场监督检查，依法查处网络销售等新模式新业态中的违法行为", false⟩
theorem rule_072129e34398_74 (xs : List Entry) :
    review check_072129e34398_74 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072129e34398_74 x :=
  witness _ _
example : tests check_072129e34398_74 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十七条（节选）　县级以上人民政府农业农村、林业草原、渔业、市场监督管理、综合执法等部门应当与公安机关、人民检察院、人民法院加强涉及种业的行政执法与刑事司法衔接，建立健全信息共享、案情通报、案件移送机制。
县级以上职责
-/
def check_072129e34398_77 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原、渔业、市场监督管理、综合执法等部门", "与公安机关、人民检察院、人民法院加强涉及种业的行政执法与刑事司法衔接，建立健全信息共享、案情通报、案件移送机制", false⟩
theorem rule_072129e34398_77 (xs : List Entry) :
    review check_072129e34398_77 xs = .conflict ↔ ∃ x ∈ xs, contrary check_072129e34398_77 x :=
  witness _ _
example : tests check_072129e34398_77 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七十九条（节选）　县级以上人民政府财政、审计、科学技术等行政主管部门应当根据法律、法规和职责分工，加强对财政性科学技术资金的监督管理。
县级以上职责
-/
def check_cbd3cffa2f55_79 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计、科学技术等行政主管部门", "根据法律、法规和职责分工，加强对财政性科学技术资金的监督管理", false⟩
theorem rule_cbd3cffa2f55_79 (xs : List Entry) :
    review check_cbd3cffa2f55_79 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbd3cffa2f55_79 x :=
  witness _ _
example : tests check_cbd3cffa2f55_79 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当明确相关机构承担租赁房屋服务管理工作，负责组织村（居）民委员会、综治网格员配合有关部门做好租赁房屋治安管理工作。
乡镇和街道职责
-/
def check_4158a3f5597b_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确相关机构承担租赁房屋服务管理工作，负责组织村（居）民委员会、综治网格员配合有关部门做好租赁房屋治安管理工作", false⟩
theorem rule_4158a3f5597b_8 (xs : List Entry) :
    review check_4158a3f5597b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4158a3f5597b_8 x :=
  witness _ _
example : tests check_4158a3f5597b_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十四条（节选）　任何单位和个人不得擅自改变终身教育捐赠财产的性质、用途。
普遍禁止
-/
def check_1b439d67e303_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变终身教育捐赠财产的性质、用途", true⟩
theorem rule_1b439d67e303_24 (xs : List Entry) :
    review check_1b439d67e303_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b439d67e303_24 x :=
  witness _ _
example : tests check_1b439d67e303_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十八条（节选）　县级以上人民政府教育行政部门应当会同有关部门逐步建立终身教育兼职教师信息资料库，为终身教育培训机构开展终身教育提供师资信息服务。
县级以上职责
-/
def check_1b439d67e303_28 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "会同有关部门逐步建立终身教育兼职教师信息资料库，为终身教育培训机构开展终身教育提供师资信息服务", false⟩
theorem rule_1b439d67e303_28 (xs : List Entry) :
    review check_1b439d67e303_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b439d67e303_28 x :=
  witness _ _
example : tests check_1b439d67e303_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三十二条（节选）　县级以上人民政府教育、人力资源社会保障、公安等有关部门应当按照各自职责，依法加强对终身教育培训机构办学条件、教学活动、广告发布和校园安全等办学事项的监督检查。
县级以上职责
-/
def check_1b439d67e303_32 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障、公安等有关部门", "按照各自职责，依法加强对终身教育培训机构办学条件、教学活动、广告发布和校园安全等办学事项的监督检查", false⟩
theorem rule_1b439d67e303_32 (xs : List Entry) :
    review check_1b439d67e303_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b439d67e303_32 x :=
  witness _ _
example : tests check_1b439d67e303_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第五条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当加强以统计工作信息化、智能化为标志的智慧统计建设，推进信息技术在统计工作中的应用，协同促进信息处理和统计数据库体系的建设，为构建现代统计调查体系提供核心支撑，满足经济社会发展需要。
县级以上职责
-/
def check_874a5b5acecb_5 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "加强以统计工作信息化、智能化为标志的智慧统计建设，推进信息技术在统计工作中的应用，协同促进信息处理和统计数据库体系的建设，为构建现代统计调查体系提供核心支撑，满足经济社会发展需要", false⟩
theorem rule_874a5b5acecb_5 (xs : List Entry) :
    review check_874a5b5acecb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_5 x :=
  witness _ _
example : tests check_874a5b5acecb_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第八条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识。
县级以上职责
-/
def check_874a5b5acecb_8 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识", false⟩
theorem rule_874a5b5acecb_8 (xs : List Entry) :
    review check_874a5b5acecb_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_8 x :=
  witness _ _
example : tests check_874a5b5acecb_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第十三条（节选）　县级以上人民政府统计机构应当依法责令停止有关统计调查活动。
县级以上职责
-/
def check_874a5b5acecb_13 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "依法责令停止有关统计调查活动", false⟩
theorem rule_874a5b5acecb_13 (xs : List Entry) :
    review check_874a5b5acecb_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_13 x :=
  witness _ _
example : tests check_874a5b5acecb_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十二条（节选）　县级以上人民政府统计机构应当建立统计资料存储备份机制，防止统计资料毁损和灭失，保障统计信息安全。
县级以上职责
-/
def check_874a5b5acecb_22 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "建立统计资料存储备份机制，防止统计资料毁损和灭失，保障统计信息安全", false⟩
theorem rule_874a5b5acecb_22 (xs : List Entry) :
    review check_874a5b5acecb_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_22 x :=
  witness _ _
example : tests check_874a5b5acecb_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十四条（节选）　县级以上人民政府统计机构、有关部门应当建立健全统计信息共享机制，明确统计信息的共享范围、标准和程序。
县级以上职责
-/
def check_874a5b5acecb_24 : Rule := ⟨.countyUp, "县级以上人民政府统计机构、有关部门", "建立健全统计信息共享机制，明确统计信息的共享范围、标准和程序", false⟩
theorem rule_874a5b5acecb_24 (xs : List Entry) :
    review check_874a5b5acecb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_24 x :=
  witness _ _
example : tests check_874a5b5acecb_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十六条（节选）　县级以上人民政府统计机构和有关部门应当依法作出答复或者提供相应的便利。
县级以上职责
-/
def check_874a5b5acecb_26 : Rule := ⟨.countyUp, "县级以上人民政府统计机构和有关部门", "依法作出答复或者提供相应的便利", false⟩
theorem rule_874a5b5acecb_26 (xs : List Entry) :
    review check_874a5b5acecb_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_26 x :=
  witness _ _
example : tests check_874a5b5acecb_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十条（节选）　居民委员会、村民委员会应当确定人员负责统计工作。
村居委员会职责
-/
def check_874a5b5acecb_30 : Rule := ⟨.committees, "居民委员会、村民委员会", "确定人员负责统计工作", false⟩
theorem rule_874a5b5acecb_30 (xs : List Entry) :
    review check_874a5b5acecb_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_30 x :=
  witness _ _
example : tests check_874a5b5acecb_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十九条（节选）　县级以上人民政府统计机构应当依法及时查处本行政区域内的统计违法行为。
县级以上职责
-/
def check_874a5b5acecb_39 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "依法及时查处本行政区域内的统计违法行为", false⟩
theorem rule_874a5b5acecb_39 (xs : List Entry) :
    review check_874a5b5acecb_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874a5b5acecb_39 x :=
  witness _ _
example : tests check_874a5b5acecb_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的绿化工作。
乡镇和街道职责
-/
def check_9227b2ae6c0c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的绿化工作", false⟩
theorem rule_9227b2ae6c0c_4 (xs : List Entry) :
    review check_9227b2ae6c0c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9227b2ae6c0c_4 x :=
  witness _ _
example : tests check_9227b2ae6c0c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第十六条（节选）　县级以上人民政府应当坚持生态效益与经济效益相结合，加强浅山丘陵区和平原区的综合开发，发展特色果品、木本粮油等经济林，促进农民增收。
县级以上职责
-/
def check_9227b2ae6c0c_16 : Rule := ⟨.countyUp, "县级以上人民政府", "坚持生态效益与经济效益相结合，加强浅山丘陵区和平原区的综合开发，发展特色果品、木本粮油等经济林，促进农民增收", false⟩
theorem rule_9227b2ae6c0c_16 (xs : List Entry) :
    review check_9227b2ae6c0c_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9227b2ae6c0c_16 x :=
  witness _ _
example : tests check_9227b2ae6c0c_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当为居家养老提供基本公共服务，加强居家养老信息化、智能化建设，加大居家养老服务经费投入。
县级以上职责
-/
def check_278e2a2c3dd0_27 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为居家养老提供基本公共服务，加强居家养老信息化、智能化建设，加大居家养老服务经费投入", false⟩
theorem rule_278e2a2c3dd0_27 (xs : List Entry) :
    review check_278e2a2c3dd0_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_278e2a2c3dd0_27 x :=
  witness _ _
example : tests check_278e2a2c3dd0_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第六十二条（节选）　县级以上人民政府应当根据用水定额标准，合理确定分档水量和加价标准。
县级以上职责
-/
def check_353a25516855_62 : Rule := ⟨.countyUp, "县级以上人民政府", "根据用水定额标准，合理确定分档水量和加价标准", false⟩
theorem rule_353a25516855_62 (xs : List Entry) :
    review check_353a25516855_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_353a25516855_62 x :=
  witness _ _
example : tests check_353a25516855_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第六条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能目标责任的履行情况，并按照要求向本级人民代表大会或者其常务委员会报告年度节能工作。
县级以上职责
-/
def check_4c37fd95da13_6 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向上一级人民政府报告节能目标责任的履行情况，并按照要求向本级人民代表大会或者其常务委员会报告年度节能工作", false⟩
theorem rule_4c37fd95da13_6 (xs : List Entry) :
    review check_4c37fd95da13_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c37fd95da13_6 x :=
  witness _ _
example : tests check_4c37fd95da13_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第二十七条（节选）　县级以上人民政府住房城乡建设主管部门应当逐步提高建筑节能标准，鼓励采用新型节能建筑材料和建筑技术，推行可再生能源与建筑一体化，加快既有建筑节能改造，降低建筑全寿命周期的能耗。
县级以上职责
-/
def check_4c37fd95da13_27 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设主管部门", "逐步提高建筑节能标准，鼓励采用新型节能建筑材料和建筑技术，推行可再生能源与建筑一体化，加快既有建筑节能改造，降低建筑全寿命周期的能耗", false⟩
theorem rule_4c37fd95da13_27 (xs : List Entry) :
    review check_4c37fd95da13_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c37fd95da13_27 x :=
  witness _ _
example : tests check_4c37fd95da13_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十五条（节选）　县级以上人民政府科技主管部门应当在科技专项资金计划中，优先安排节能新产品、新技术研究开发项目，促进节能技术创新与科技成果转化应用。
县级以上职责
-/
def check_4c37fd95da13_45 : Rule := ⟨.countyUp, "县级以上人民政府科技主管部门", "在科技专项资金计划中，优先安排节能新产品、新技术研究开发项目，促进节能技术创新与科技成果转化应用", false⟩
theorem rule_4c37fd95da13_45 (xs : List Entry) :
    review check_4c37fd95da13_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c37fd95da13_45 x :=
  witness _ _
example : tests check_4c37fd95da13_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十六条（节选）　县级以上人民政府应当鼓励和引导社会资金加大对节能领域的投入，多方面拓宽融资渠道，支持节能领域符合条件的企业上市融资、挂牌融资、发行债券和资产证券化，促进节能技术改造和节能产业发展。
县级以上职责
-/
def check_4c37fd95da13_46 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和引导社会资金加大对节能领域的投入，多方面拓宽融资渠道，支持节能领域符合条件的企业上市融资、挂牌融资、发行债券和资产证券化，促进节能技术改造和节能产业发展", false⟩
theorem rule_4c37fd95da13_46 (xs : List Entry) :
    review check_4c37fd95da13_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c37fd95da13_46 x :=
  witness _ _
example : tests check_4c37fd95da13_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第十二条（节选）　县级以上人民政府应当根据行政许可的变化情况在行政许可实施前及时更新和重新公布目录。
县级以上职责
-/
def check_2575c7f92102_12 : Rule := ⟨.countyUp, "县级以上人民政府", "根据行政许可的变化情况在行政许可实施前及时更新和重新公布目录", false⟩
theorem rule_2575c7f92102_12 (xs : List Entry) :
    review check_2575c7f92102_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2575c7f92102_12 x :=
  witness _ _
example : tests check_2575c7f92102_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第四条（节选）　各级人民政府应当关心、优待退役军人，加强退役军人保障体系建设，健全完善集中统一、职责清晰的退役军人保障机制，保障退役军人依法享有相应的权益。
各级职责
-/
def check_9542cafb405c_4 : Rule := ⟨.localLevels, "各级人民政府", "关心、优待退役军人，加强退役军人保障体系建设，健全完善集中统一、职责清晰的退役军人保障机制，保障退役军人依法享有相应的权益", false⟩
theorem rule_9542cafb405c_4 (xs : List Entry) :
    review check_9542cafb405c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_4 x :=
  witness _ _
example : tests check_9542cafb405c_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当根据本辖区实际情况做好退役军人保障工作。
乡镇和街道职责
-/
def check_9542cafb405c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据本辖区实际情况做好退役军人保障工作", false⟩
theorem rule_9542cafb405c_5 (xs : List Entry) :
    review check_9542cafb405c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_5 x :=
  witness _ _
example : tests check_9542cafb405c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十条（节选）　县级以上人民政府退役军人事务、人力资源社会保障等部门应当根据退役军人的安置情况，组织开展退役军人适应性培训，帮助退役军人了解就业创业政策及形势、合理确定就业创业预期，提高社会适应能力和就业创业所需知识水平。
县级以上职责
-/
def check_9542cafb405c_30 : Rule := ⟨.countyUp, "县级以上人民政府退役军人事务、人力资源社会保障等部门", "根据退役军人的安置情况，组织开展退役军人适应性培训，帮助退役军人了解就业创业政策及形势、合理确定就业创业预期，提高社会适应能力和就业创业所需知识水平", false⟩
theorem rule_9542cafb405c_30 (xs : List Entry) :
    review check_9542cafb405c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_30 x :=
  witness _ _
example : tests check_9542cafb405c_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十二条（节选）　县级以上人民政府及其退役军人事务、人力资源社会保障等部门应当依托和支持普通高等学校、职业院校（含技工院校）、专业培训机构等教育资源，为退役军人提供职业技能培训。
县级以上职责
-/
def check_9542cafb405c_32 : Rule := ⟨.countyUp, "县级以上人民政府及其退役军人事务、人力资源社会保障等部门", "依托和支持普通高等学校、职业院校（含技工院校）、专业培训机构等教育资源，为退役军人提供职业技能培训", false⟩
theorem rule_9542cafb405c_32 (xs : List Entry) :
    review check_9542cafb405c_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_32 x :=
  witness _ _
example : tests check_9542cafb405c_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十三条（节选）　县级以上人民政府退役军人事务、人力资源社会保障等部门应当组织有创业意愿的退役军人，开展创业意识教育、创业项目指导、企业经营管理等培训，提升退役军人的创业能力和水平。
县级以上职责
-/
def check_9542cafb405c_33 : Rule := ⟨.countyUp, "县级以上人民政府退役军人事务、人力资源社会保障等部门", "组织有创业意愿的退役军人，开展创业意识教育、创业项目指导、企业经营管理等培训，提升退役军人的创业能力和水平", false⟩
theorem rule_9542cafb405c_33 (xs : List Entry) :
    review check_9542cafb405c_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_33 x :=
  witness _ _
example : tests check_9542cafb405c_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十四条（节选）　县级以上人民政府退役军人事务、人力资源社会保障等部门应当将退役军人纳入终身职业技能培训政策和组织实施体系，鼓励用人单位定期组织退役军人参加岗位技能提升和知识更新培训。
县级以上职责
-/
def check_9542cafb405c_34 : Rule := ⟨.countyUp, "县级以上人民政府退役军人事务、人力资源社会保障等部门", "将退役军人纳入终身职业技能培训政策和组织实施体系，鼓励用人单位定期组织退役军人参加岗位技能提升和知识更新培训", false⟩
theorem rule_9542cafb405c_34 (xs : List Entry) :
    review check_9542cafb405c_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9542cafb405c_34 x :=
  witness _ _
example : tests check_9542cafb405c_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三十六条（节选）　县级以上人民政府交通运输主管部门应当按照有关规定通过巡查、派驻人员等方式对所在地人民政府公示的货运源头单位实施监督检查，制止违法超限超载车辆出站（场）。
县级以上职责
-/
def check_58bf283e4050_36 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "按照有关规定通过巡查、派驻人员等方式对所在地人民政府公示的货运源头单位实施监督检查，制止违法超限超载车辆出站（场）", false⟩
theorem rule_58bf283e4050_36 (xs : List Entry) :
    review check_58bf283e4050_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58bf283e4050_36 x :=
  witness _ _
example : tests check_58bf283e4050_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三条（节选）　县级以上人民政府有关部门应当按照各自职责，做好邮政的相关工作。
县级以上职责
-/
def check_65ee4754b1f2_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好邮政的相关工作", false⟩
theorem rule_65ee4754b1f2_3 (xs : List Entry) :
    review check_65ee4754b1f2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65ee4754b1f2_3 x :=
  witness _ _
example : tests check_65ee4754b1f2_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第五条（节选）　县级以上人民政府防汛指挥机构应当统筹协调各成员单位的信息统计、汇总、报送工作，避免重复报送。
县级以上职责
-/
def check_959df57371de_5 : Rule := ⟨.countyUp, "县级以上人民政府防汛指挥机构", "统筹协调各成员单位的信息统计、汇总、报送工作，避免重复报送", false⟩
theorem rule_959df57371de_5 (xs : List Entry) :
    review check_959df57371de_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959df57371de_5 x :=
  witness _ _
example : tests check_959df57371de_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第七条（节选）　村民委员会、居民委员会应当协助做好防汛避险人员转移相关工作。
村居委员会职责
-/
def check_959df57371de_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好防汛避险人员转移相关工作", false⟩
theorem rule_959df57371de_7 (xs : List Entry) :
    review check_959df57371de_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959df57371de_7 x :=
  witness _ _
example : tests check_959df57371de_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十六条（节选）　各级人民政府应当建立健全人员转移工作督导检查机制，开展日常检查和专项检查，及时发现问题，消除工作隐患。
各级职责
-/
def check_959df57371de_26 : Rule := ⟨.localLevels, "各级人民政府", "建立健全人员转移工作督导检查机制，开展日常检查和专项检查，及时发现问题，消除工作隐患", false⟩
theorem rule_959df57371de_26 (xs : List Entry) :
    review check_959df57371de_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959df57371de_26 x :=
  witness _ _
example : tests check_959df57371de_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当对已经实施转移的受威胁区域进行动态巡查。
乡镇和街道职责
-/
def check_959df57371de_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对已经实施转移的受威胁区域进行动态巡查", false⟩
theorem rule_959df57371de_29 (xs : List Entry) :
    review check_959df57371de_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959df57371de_29 x :=
  witness _ _
example : tests check_959df57371de_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第二十七条（节选）　任何单位和个人不得损毁或者擅自移动、拆除地震应急避难场所标志。
普遍禁止
-/
def check_61f683a2d737_27 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动、拆除地震应急避难场所标志", true⟩
theorem rule_61f683a2d737_27 (xs : List Entry) :
    review check_61f683a2d737_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61f683a2d737_27 x :=
  witness _ _
example : tests check_61f683a2d737_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第四十六条（节选）　县级以上人民政府地震工作主管部门应当指导做好地震应急救援演练。
县级以上职责
-/
def check_61f683a2d737_46 : Rule := ⟨.countyUp, "县级以上人民政府地震工作主管部门", "指导做好地震应急救援演练", false⟩
theorem rule_61f683a2d737_46 (xs : List Entry) :
    review check_61f683a2d737_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61f683a2d737_46 x :=
  witness _ _
example : tests check_61f683a2d737_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第二十四条（节选）　县级以上人民政府及其文化、教育等部门应当鼓励、支持有关公共教育机构或者其他组织，根据其学术研究、教学等方面的专长、优势，设置非物质文化遗产专业或者课程，建立非物质文化遗产研究和传承、传播基地。
县级以上职责
-/
def check_0930f9e5febf_24 : Rule := ⟨.countyUp, "县级以上人民政府及其文化、教育等部门", "鼓励、支持有关公共教育机构或者其他组织，根据其学术研究、教学等方面的专长、优势，设置非物质文化遗产专业或者课程，建立非物质文化遗产研究和传承、传播基地", false⟩
theorem rule_0930f9e5febf_24 (xs : List Entry) :
    review check_0930f9e5febf_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0930f9e5febf_24 x :=
  witness _ _
example : tests check_0930f9e5febf_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十七条（节选）　县级以上人民政府文化主管部门应当加强对非物质文化遗产代表性项目保护、保存情况的监督检查，依法查处违反非物质文化遗产相关法律、法规的行为。
县级以上职责
-/
def check_0930f9e5febf_37 : Rule := ⟨.countyUp, "县级以上人民政府文化主管部门", "加强对非物质文化遗产代表性项目保护、保存情况的监督检查，依法查处违反非物质文化遗产相关法律、法规的行为", false⟩
theorem rule_0930f9e5febf_37 (xs : List Entry) :
    review check_0930f9e5febf_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0930f9e5febf_37 x :=
  witness _ _
example : tests check_0930f9e5febf_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十条（节选）　县级以上人民政府及有关部门、人民检察院、人民法院应当按照各自职责加强预防未成年人犯罪工作协同支持体系建设。
县级以上职责
-/
def check_b7359f663cf3_10 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门、人民检察院、人民法院", "按照各自职责加强预防未成年人犯罪工作协同支持体系建设", false⟩
theorem rule_b7359f663cf3_10 (xs : List Entry) :
    review check_b7359f663cf3_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7359f663cf3_10 x :=
  witness _ _
example : tests check_b7359f663cf3_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，负责风景名胜区的有关监督管理工作。
县级以上职责
-/
def check_f177ee929501_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，负责风景名胜区的有关监督管理工作", false⟩
theorem rule_f177ee929501_4 (xs : List Entry) :
    review check_f177ee929501_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f177ee929501_4 x :=
  witness _ _
example : tests check_f177ee929501_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持、协助市场监督管理等部门做好本行政区域内小作坊、小餐饮、小摊点的监督管理工作，形成分区划片、包干负责的食品安全工作责任网。
乡镇和街道职责
-/
def check_aa22771d1c87_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持、协助市场监督管理等部门做好本行政区域内小作坊、小餐饮、小摊点的监督管理工作，形成分区划片、包干负责的食品安全工作责任网", false⟩
theorem rule_aa22771d1c87_4 (xs : List Entry) :
    review check_aa22771d1c87_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa22771d1c87_4 x :=
  witness _ _
example : tests check_aa22771d1c87_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第九条（节选）　县级以上人民政府应当加强对地方传统、特色食品工艺的保护，鼓励小作坊、小餐饮、小摊点的传统、特色食品生产技艺申报非物质文化遗产，打造有影响力的品牌。
县级以上职责
-/
def check_aa22771d1c87_9 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对地方传统、特色食品工艺的保护，鼓励小作坊、小餐饮、小摊点的传统、特色食品生产技艺申报非物质文化遗产，打造有影响力的品牌", false⟩
theorem rule_aa22771d1c87_9 (xs : List Entry) :
    review check_aa22771d1c87_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa22771d1c87_9 x :=
  witness _ _
example : tests check_aa22771d1c87_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十五条（节选）　任何单位和个人不得伪造、冒用、出租、出借或者以其他形式转让登记证、备案卡。
普遍禁止
-/
def check_aa22771d1c87_15 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、冒用、出租、出借或者以其他形式转让登记证、备案卡", true⟩
theorem rule_aa22771d1c87_15 (xs : List Entry) :
    review check_aa22771d1c87_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa22771d1c87_15 x :=
  witness _ _
example : tests check_aa22771d1c87_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当按照规定向符合条件的小摊点发放备案卡，并将备案信息通报县级人民政府市场监督管理部门。
乡镇和街道职责
-/
def check_aa22771d1c87_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定向符合条件的小摊点发放备案卡，并将备案信息通报县级人民政府市场监督管理部门", false⟩
theorem rule_aa22771d1c87_32 (xs : List Entry) :
    review check_aa22771d1c87_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa22771d1c87_32 x :=
  witness _ _
example : tests check_aa22771d1c87_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
