import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二条（节选）　本条例所称企业经营管理者，是指依法行使企业经营管理职权并承担经营管理责任的企业主要负责人。
定义的属类与限定语核对
-/
def check_88be323fca16_2 : Rule :=
  ⟨"企业经营管理者", "依法行使企业经营管理职权并承担经营管理责任", "企业主要负责人", []⟩
theorem rule_88be323fca16_2 (e : Evidence) :
    review check_88be323fca16_2 e = .matched ↔ fits check_88be323fca16_2 e :=
  matched_iff check_88be323fca16_2 e
example : tests check_88be323fca16_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第一条（节选）　本规定所称企业职工民主参与权利，是指职工依照宪法、法律、法规规定，对所在企业涉及职工权益的有关事项，提出意见，参与管理，进行监督的权利。
定义的属类与限定语核对
-/
def check_2adbb8a66a25_1 : Rule :=
  ⟨"企业职工民主参与权利", "职工依照宪法、法律、法规规定，对所在企业涉及职工权益的有关事项，提出意见，参与管理，进行监督", "权利", []⟩
theorem rule_2adbb8a66a25_1 (e : Evidence) :
    review check_2adbb8a66a25_1 e = .matched ↔ fits check_2adbb8a66a25_1 e :=
  matched_iff check_2adbb8a66a25_1 e
example : tests check_2adbb8a66a25_1 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三条（节选）　本条例所称受赠人，是指接受华侨捐赠的公益性社会团体和公益性非营利的事业单位。
定义的属类与限定语核对
-/
def check_6549541c9c36_3 : Rule :=
  ⟨"受赠人", "接受华侨捐赠的公益性社会团体和公益性非营利", "事业单位", []⟩
theorem rule_6549541c9c36_3 (e : Evidence) :
    review check_6549541c9c36_3 e = .matched ↔ fits check_6549541c9c36_3 e :=
  matched_iff check_6549541c9c36_3 e
example : tests check_6549541c9c36_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三条（节选）　本条例所称规范性文件，是指在本行政区域内有关国家机关制定的涉及自然人、法人和非法人组织的权利与义务，具有普遍约束力并在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_74d45ed4ac3e_3 : Rule :=
  ⟨"规范性文件", "在本行政区域内有关国家机关制定的涉及自然人、法人和非法人组织的权利与义务，具有普遍约束力并在一定时期内可以反复适用", "文件", []⟩
theorem rule_74d45ed4ac3e_3 (e : Evidence) :
    review check_74d45ed4ac3e_3 e = .matched ↔ fits check_74d45ed4ac3e_3 e :=
  matched_iff check_74d45ed4ac3e_3 e
example : tests check_74d45ed4ac3e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二条（节选）　本条例所称土地监察，是指县级以上人民政府土地管理部门和乡级人民政府，依法对单位和个人执行土地法律、法规的情况进行监督检查和对土地违法行为进行处罚的行政执法活动。
定义的属类与限定语核对
-/
def check_358088361cfc_2 : Rule :=
  ⟨"土地监察", "县级以上人民政府土地管理部门和乡级人民政府，依法对单位和个人执行土地法律、法规的情况进行监督检查和对土地违法行为进行处罚", "行政执法活动", []⟩
theorem rule_358088361cfc_2 (e : Evidence) :
    review check_358088361cfc_2 e = .matched ↔ fits check_358088361cfc_2 e :=
  matched_iff check_358088361cfc_2 e
example : tests check_358088361cfc_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二条（节选）　本条例所称城建监察，是指城建监察大队依法对违反城建管理法规的行为进行监督检查和处理的行政执法活动。
定义的属类与限定语核对
-/
def check_f3cf5c86687a_2 : Rule :=
  ⟨"城建监察", "城建监察大队依法对违反城建管理法规的行为进行监督检查和处理", "行政执法活动", []⟩
theorem rule_f3cf5c86687a_2 (e : Evidence) :
    review check_f3cf5c86687a_2 e = .matched ↔ fits check_f3cf5c86687a_2 e :=
  matched_iff check_f3cf5c86687a_2 e
example : tests check_f3cf5c86687a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二条（节选）　本条例所称基本农田保护区，是指对基本农田实行特殊保护而依照法定程序划定的区域。
定义的属类与限定语核对
-/
def check_bd5961d96c6d_2 : Rule :=
  ⟨"基本农田保护区", "对基本农田实行特殊保护而依照法定程序划定", "区域", []⟩
theorem rule_bd5961d96c6d_2 (e : Evidence) :
    review check_bd5961d96c6d_2 e = .matched ↔ fits check_bd5961d96c6d_2 e :=
  matched_iff check_bd5961d96c6d_2 e
example : tests check_bd5961d96c6d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三条（节选）　本条例所称多元化解纠纷，是指通过和解、调解、仲裁、行政裁决、行政复议和诉讼等途径，形成合理衔接、相互协调的纠纷化解体系，运用人民调解、行政调解和司法调解等纠纷化解方式，为当事人提供多样、便捷、适宜的纠纷化解服务。
定义的属类与限定语核对
-/
def check_9f21feb486e4_3 : Rule :=
  ⟨"多元化解纠纷", "通过和解、调解、仲裁、行政裁决、行政复议和诉讼等途径，形成合理衔接、相互协调的纠纷化解体系，运用人民调解、行政调解和司法调解等纠纷化解方式，为当事人提供多样、便捷、适宜", "纠纷化解服务", []⟩
theorem rule_9f21feb486e4_3 (e : Evidence) :
    review check_9f21feb486e4_3 e = .matched ↔ fits check_9f21feb486e4_3 e :=
  matched_iff check_9f21feb486e4_3 e
example : tests check_9f21feb486e4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第三条（节选）　本办法所称农业技术推广机构，是指从事推广农业技术的全民事业单位。
定义的属类与限定语核对
-/
def check_80597f834cfb_3 : Rule :=
  ⟨"农业技术推广机构", "从事推广农业技术", "全民事业单位", []⟩
theorem rule_80597f834cfb_3 (e : Evidence) :
    review check_80597f834cfb_3 e = .matched ↔ fits check_80597f834cfb_3 e :=
  matched_iff check_80597f834cfb_3 e
example : tests check_80597f834cfb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三条（节选）　本条例所称机关效能建设，是指各级机关改进工作作风，增强服务意识和工作能力，加强效能监督，提高工作效率、管理效益和社会效果，提升治理效能，推进高质量发展的综合性工作。
定义的属类与限定语核对
-/
def check_711703063382_3 : Rule :=
  ⟨"机关效能建设", "各级机关改进工作作风，增强服务意识和工作能力，加强效能监督，提高工作效率、管理效益和社会效果，提升治理效能，推进高质量发展", "综合性工作", []⟩
theorem rule_711703063382_3 (e : Evidence) :
    review check_711703063382_3 e = .matched ↔ fits check_711703063382_3 e :=
  matched_iff check_711703063382_3 e
example : tests check_711703063382_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第二条（节选）　本条例所称水政监察，是指县级以上水行政主管部门依法对水法律、法规的贯彻实施情况进行监督检查，对违反水法律、法规的水事行为实施行政处罚，采取行政强制措施的行政执法活动。
定义的属类与限定语核对
-/
def check_5bae0adced72_2 : Rule :=
  ⟨"水政监察", "县级以上水行政主管部门依法对水法律、法规的贯彻实施情况进行监督检查，对违反水法律、法规的水事行为实施行政处罚，采取行政强制措施", "行政执法活动", []⟩
theorem rule_5bae0adced72_2 (e : Evidence) :
    review check_5bae0adced72_2 e = .matched ↔ fits check_5bae0adced72_2 e :=
  matched_iff check_5bae0adced72_2 e
example : tests check_5bae0adced72_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二条（节选）　本条例所称海上搜寻救助，是指船舶、海上设施、航空器及人员在海上遇险，造成或者可能造成人员伤亡、海洋环境污染时，海上搜救中心组织、协调、指挥搜寻救助力量，搜寻救助遇险人员，控制海洋环境污染的活动。
定义的属类与限定语核对
-/
def check_f310a655a25c_2 : Rule :=
  ⟨"海上搜寻救助", "船舶、海上设施、航空器及人员在海上遇险，造成或者可能造成人员伤亡、海洋环境污染时，海上搜救中心组织、协调、指挥搜寻救助力量，搜寻救助遇险人员，控制海洋环境污染", "活动", []⟩
theorem rule_f310a655a25c_2 (e : Evidence) :
    review check_f310a655a25c_2 e = .matched ↔ fits check_f310a655a25c_2 e :=
  matched_iff check_f310a655a25c_2 e
example : tests check_f310a655a25c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二条（节选）　本条例所称的社会科学普及，是指采取公众易于理解、接受和参与的方式，普及社会科学知识、传播科学思想、倡导科学方法、弘扬科学精神和人文精神的活动。
定义的属类与限定语核对
-/
def check_aa9f8bfcad5f_2 : Rule :=
  ⟨"社会科学普及", "采取公众易于理解、接受和参与的方式，普及社会科学知识、传播科学思想、倡导科学方法、弘扬科学精神和人文精神", "活动", []⟩
theorem rule_aa9f8bfcad5f_2 (e : Evidence) :
    review check_aa9f8bfcad5f_2 e = .matched ↔ fits check_aa9f8bfcad5f_2 e :=
  matched_iff check_aa9f8bfcad5f_2 e
example : tests check_aa9f8bfcad5f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_852b3b54a213_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_852b3b54a213_2 (e : Evidence) :
    review check_852b3b54a213_2 e = .matched ↔ fits check_852b3b54a213_2 e :=
  matched_iff check_852b3b54a213_2 e
example : tests check_852b3b54a213_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三条（节选）　本条例所称行政执法机关，是指依法行使行政执法职权的地方各级人民政府及其工作部门和法律、法规授予行政执法职权的具有管理公共事务职能的组织。
定义的属类与限定语核对
-/
def check_10af3cef6da8_3 : Rule :=
  ⟨"行政执法机关", "依法行使行政执法职权的地方各级人民政府及其工作部门和法律、法规授予行政执法职权的具有管理公共事务职能", "组织", []⟩
theorem rule_10af3cef6da8_3 (e : Evidence) :
    review check_10af3cef6da8_3 e = .matched ↔ fits check_10af3cef6da8_3 e :=
  matched_iff check_10af3cef6da8_3 e
example : tests check_10af3cef6da8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第七十七条（节选）　本条例所称汽车租赁是指在约定时间内租赁经营者将租赁汽车交付承租人使用，收取租赁费用的经营活动。
定义的属类与限定语核对
-/
def check_5a4237eca946_77 : Rule :=
  ⟨"汽车租赁", "在约定时间内租赁经营者将租赁汽车交付承租人使用，收取租赁费用", "经营活动", []⟩
theorem rule_5a4237eca946_77 (e : Evidence) :
    review check_5a4237eca946_77 e = .matched ↔ fits check_5a4237eca946_77 e :=
  matched_iff check_5a4237eca946_77 e
example : tests check_5a4237eca946_77 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
