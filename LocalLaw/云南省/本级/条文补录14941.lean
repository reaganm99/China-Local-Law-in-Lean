import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会采取听取专项工作报告、执法检查、询问或者组织代表视察等方式，加强对公共文化服务保障工作的监督。
明示公共机构与工作事项核对
-/
def check_e2cb45fe740c_44 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "采取听取专项工作报告、执法检查、询问或者组织代表视察等方式，加强对公共文化服务保障工作的监督", .responsible⟩
theorem rule_e2cb45fe740c_44 (e : Evidence) :
    review check_e2cb45fe740c_44 e = finding check_e2cb45fe740c_44.role true ↔ e.sameCase = true ∧
    e.identity check_e2cb45fe740c_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2cb45fe740c_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2cb45fe740c_44.office check_e2cb45fe740c_44.remit = .yes :=
  seen_iff check_e2cb45fe740c_44 e
example : tests check_e2cb45fe740c_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第六条（节选）　省人民政府公安机关根据经济社会发展、社会治安情况、警力配备情况和公安工作实际需要，按照总量控制、倾斜基层、动态调整、分类使用的原则，会同机构编制、财政、人力资源社会保障等有关部门，科学配置并合理控制全省公安机关警务辅助人员规模。
明示公共机构与工作事项核对
-/
def check_78a7762085a8_6 : Rule :=
  ⟨"省人民政府公安机关", "根据经济社会发展、社会治安情况、警力配备情况和公安工作实际需要，按照总量控制、倾斜基层、动态调整、分类使用的原则，会同机构编制、财政、人力资源社会保障等有关部门，科学配置并合理控制全省公安机关警务辅助人员规模", .responsible⟩
theorem rule_78a7762085a8_6 (e : Evidence) :
    review check_78a7762085a8_6 e = finding check_78a7762085a8_6.role true ↔ e.sameCase = true ∧
    e.identity check_78a7762085a8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78a7762085a8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78a7762085a8_6.office check_78a7762085a8_6.remit = .yes :=
  seen_iff check_78a7762085a8_6 e
example : tests check_78a7762085a8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第八条（节选）　水利、畜牧、渔业、农垦等部门负责本系统农业机械的管理工作，机械、公安、工商行政管理、技术监督等部门，按照各自的职责，做好与农业机械相关的管理工作。
明示公共机构与工作事项核对
-/
def check_98bcad48424e_8 : Rule :=
  ⟨"水利、畜牧、渔业、农垦等部门", "负责本系统农业机械的管理工作，机械、公安、工商行政管理、技术监督等部门，按照各自的职责，做好与农业机械相关的管理工作", .responsible⟩
theorem rule_98bcad48424e_8 (e : Evidence) :
    review check_98bcad48424e_8 e = finding check_98bcad48424e_8.role true ↔ e.sameCase = true ∧
    e.identity check_98bcad48424e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98bcad48424e_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98bcad48424e_8.office check_98bcad48424e_8.remit = .yes :=
  seen_iff check_98bcad48424e_8 e
example : tests check_98bcad48424e_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第三十六条（节选）　省新闻出版行政部门对以少数民族文字出版图书的出版社，在选题计划和出版少数民族语言文字译著上，给予大力支持。
明示公共机构与工作事项核对
-/
def check_2599469c35d0_36 : Rule :=
  ⟨"省新闻出版行政部门", "对以少数民族文字出版图书的出版社，在选题计划和出版少数民族语言文字译著上，给予大力支持", .responsible⟩
theorem rule_2599469c35d0_36 (e : Evidence) :
    review check_2599469c35d0_36 e = finding check_2599469c35d0_36.role true ↔ e.sameCase = true ∧
    e.identity check_2599469c35d0_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2599469c35d0_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2599469c35d0_36.office check_2599469c35d0_36.remit = .yes :=
  seen_iff check_2599469c35d0_36 e
example : tests check_2599469c35d0_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第二条（节选）　县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会依法在街道设立的工作机构，为县级人大常委会行使职权服务，为街道辖区内的各级人民代表大会代表履职服务，为街道辖区内的人民群众有序参与民主管理服务。
明示公共机构与工作事项核对
-/
def check_e59ace26e153_2 : Rule :=
  ⟨"县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会", "依法在街道设立的工作机构，为县级人大常委会行使职权服务，为街道辖区内的各级人民代表大会代表履职服务，为街道辖区内的人民群众有序参与民主管理服务", .responsible⟩
theorem rule_e59ace26e153_2 (e : Evidence) :
    review check_e59ace26e153_2 e = finding check_e59ace26e153_2.role true ↔ e.sameCase = true ∧
    e.identity check_e59ace26e153_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e59ace26e153_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e59ace26e153_2.office check_e59ace26e153_2.remit = .yes :=
  seen_iff check_e59ace26e153_2 e
example : tests check_e59ace26e153_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十六条（节选）　县级以上人民政府工商行政管理部门依法对外来投资者进行登记注册和监督管理，做好服务工作。
明示公共机构与工作事项核对
-/
def check_29ddc9b31494_16 : Rule :=
  ⟨"县级以上人民政府工商行政管理部门", "依法对外来投资者进行登记注册和监督管理，做好服务工作", .responsible⟩
theorem rule_29ddc9b31494_16 (e : Evidence) :
    review check_29ddc9b31494_16 e = finding check_29ddc9b31494_16.role true ↔ e.sameCase = true ∧
    e.identity check_29ddc9b31494_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29ddc9b31494_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29ddc9b31494_16.office check_29ddc9b31494_16.remit = .yes :=
  seen_iff check_29ddc9b31494_16 e
example : tests check_29ddc9b31494_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第十四条（节选）　各级人民政府鼓励和扶持单位和个人兴办抗旱服务组织。
明示公共机构与工作事项核对
-/
def check_a6530fa5b52f_14 : Rule :=
  ⟨"各级人民政府", "鼓励和扶持单位和个人兴办抗旱服务组织", .responsible⟩
theorem rule_a6530fa5b52f_14 (e : Evidence) :
    review check_a6530fa5b52f_14 e = finding check_a6530fa5b52f_14.role true ↔ e.sameCase = true ∧
    e.identity check_a6530fa5b52f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6530fa5b52f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6530fa5b52f_14.office check_a6530fa5b52f_14.remit = .yes :=
  seen_iff check_a6530fa5b52f_14 e
example : tests check_a6530fa5b52f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十二条（节选）　湖泊管理机构会同工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门建立抚仙湖生态环境保护联合执法协作机制，根据需要开展联合执法。
明示公共机构与工作事项核对
-/
def check_825220ef7a38_62 : Rule :=
  ⟨"湖泊管理机构", "会同工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门建立抚仙湖生态环境保护联合执法协作机制，根据需要开展联合执法", .responsible⟩
theorem rule_825220ef7a38_62 (e : Evidence) :
    review check_825220ef7a38_62 e = finding check_825220ef7a38_62.role true ↔ e.sameCase = true ∧
    e.identity check_825220ef7a38_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_825220ef7a38_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_825220ef7a38_62.office check_825220ef7a38_62.remit = .yes :=
  seen_iff check_825220ef7a38_62 e
example : tests check_825220ef7a38_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十四条（节选）　湖泊管理机构会同工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门建立星云湖保护联合执法协作机制，根据需要开展联合执法。
明示公共机构与工作事项核对
-/
def check_ca9129c41251_64 : Rule :=
  ⟨"湖泊管理机构", "会同工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门建立星云湖保护联合执法协作机制，根据需要开展联合执法", .responsible⟩
theorem rule_ca9129c41251_64 (e : Evidence) :
    review check_ca9129c41251_64 e = finding check_ca9129c41251_64.role true ↔ e.sameCase = true ∧
    e.identity check_ca9129c41251_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca9129c41251_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca9129c41251_64.office check_ca9129c41251_64.remit = .yes :=
  seen_iff check_ca9129c41251_64 e
example : tests check_ca9129c41251_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十一条（节选）　卫生健康行政主管部门对辖区内的托幼机构的卫生保健工作实行统一管理和监督。
明示公共机构与工作事项核对
-/
def check_edad8907ec2f_21 : Rule :=
  ⟨"卫生健康行政主管部门", "对辖区内的托幼机构的卫生保健工作实行统一管理和监督", .responsible⟩
theorem rule_edad8907ec2f_21 (e : Evidence) :
    review check_edad8907ec2f_21 e = finding check_edad8907ec2f_21.role true ↔ e.sameCase = true ∧
    e.identity check_edad8907ec2f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edad8907ec2f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edad8907ec2f_21.office check_edad8907ec2f_21.remit = .yes :=
  seen_iff check_edad8907ec2f_21 e
example : tests check_edad8907ec2f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十七条（节选）　纳西族聚居的县级以上人民政府对开发纳西族东巴文化特色的工艺品、艺术品的单位和个人，给予政策鼓励。
明示公共机构与工作事项核对
-/
def check_74fbb3b67dc7_17 : Rule :=
  ⟨"纳西族聚居的县级以上人民政府", "对开发纳西族东巴文化特色的工艺品、艺术品的单位和个人，给予政策鼓励", .responsible⟩
theorem rule_74fbb3b67dc7_17 (e : Evidence) :
    review check_74fbb3b67dc7_17 e = finding check_74fbb3b67dc7_17.role true ↔ e.sameCase = true ∧
    e.identity check_74fbb3b67dc7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_74fbb3b67dc7_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_74fbb3b67dc7_17.office check_74fbb3b67dc7_17.remit = .yes :=
  seen_iff check_74fbb3b67dc7_17 e
example : tests check_74fbb3b67dc7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十九条（节选）　省劳动保障行政部门对职业资格证书实行统一管理，对职业技能鉴定机构实行年检。
明示公共机构与工作事项核对
-/
def check_e4a7f96d9fec_19 : Rule :=
  ⟨"省劳动保障行政部门", "对职业资格证书实行统一管理，对职业技能鉴定机构实行年检", .responsible⟩
theorem rule_e4a7f96d9fec_19 (e : Evidence) :
    review check_e4a7f96d9fec_19 e = finding check_e4a7f96d9fec_19.role true ↔ e.sameCase = true ∧
    e.identity check_e4a7f96d9fec_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4a7f96d9fec_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4a7f96d9fec_19.office check_e4a7f96d9fec_19.remit = .yes :=
  seen_iff check_e4a7f96d9fec_19 e
example : tests check_e4a7f96d9fec_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第五条（节选）　县级以上人民政府劳动和社会保障、人事行政部门按照各自职责负责对本条例执行情况的监督、检查。
明示公共机构与工作事项核对
-/
def check_70e25de10976_5 : Rule :=
  ⟨"县级以上人民政府劳动和社会保障、人事行政部门", "按照各自职责负责对本条例执行情况的监督、检查", .responsible⟩
theorem rule_70e25de10976_5 (e : Evidence) :
    review check_70e25de10976_5 e = finding check_70e25de10976_5.role true ↔ e.sameCase = true ∧
    e.identity check_70e25de10976_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70e25de10976_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70e25de10976_5.office check_70e25de10976_5.remit = .yes :=
  seen_iff check_70e25de10976_5 e
example : tests check_70e25de10976_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
