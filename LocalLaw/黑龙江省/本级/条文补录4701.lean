import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第七条（节选）　省人民政府负责组织推进自贸试验区建设和发展，按照统筹管理、分级负责、精简高效的原则，建立与开放型经济新体制和制度型开放相适应的管理体制，提升自贸试验区治理体系和治理能力现代化水平。
层级职责核对
-/
def check_113d7b3ae463_7 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "组织推进自贸试验区建设和发展，按照统筹管理、分级负责、精简高效的原则，建立与开放型经济新体制和制度型开放相适应的管理体制，提升自贸试验区治理体系和治理能力现代化水平"⟩
theorem rule_113d7b3ae463_7 (e : Evidence) :
    review check_113d7b3ae463_7 e = .differentLevel ↔
    (e check_113d7b3ae463_7).area = .yes ∧ ∃ k, (e check_113d7b3ae463_7).category = some k ∧
      k ∉ check_113d7b3ae463_7.named := other_level_iff check_113d7b3ae463_7 e
example : tests check_113d7b3ae463_7 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十四条（节选）　县级以上人民政府可以在需要政府调节的关键性、创新型行业领域，结合本地实际设立中小企业发展基金或者利用现有相关政府投资基金，遵循政策性导向和市场化运作原则，引导风险投资及其他社会资本支持初创期、高成长性的新技术、新产业、新业态、新模式中小企业的发展，促进创新创业。
层级权限核对
-/
def check_579466a734db_24 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "在需要政府调节的关键性、创新型行业领域，结合本地实际设立中小企业发展基金或者利用现有相关政府投资基金，遵循政策性导向和市场化运作原则，引导风险投资及其他社会资本支持初创期、高成长性的新技术、新产业、新业态、新模式中小企业的发展，促进创新创业"⟩
theorem rule_579466a734db_24 (e : Evidence) :
    review check_579466a734db_24 e = .differentLevel ↔
    (e check_579466a734db_24).area = .yes ∧ ∃ k, (e check_579466a734db_24).category = some k ∧
      k ∉ check_579466a734db_24.named := other_level_iff check_579466a734db_24 e
example : tests check_579466a734db_24 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十条（节选）　县级以上人民政府应当制定城市（镇）城区施工现场禁止搅拌混凝土和砂浆的起始期限与范围，并向社会公告。
层级履行核对
-/
def check_7511d632e827_20 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "制定城市（镇）城区施工现场禁止搅拌混凝土和砂浆的起始期限与范围，并向社会公告"⟩
theorem rule_7511d632e827_20 (e : Evidence) :
    review check_7511d632e827_20 e = .differentLevel ↔
    (e check_7511d632e827_20).area = .yes ∧ ∃ k, (e check_7511d632e827_20).category = some k ∧
      k ∉ check_7511d632e827_20.named := other_level_iff check_7511d632e827_20 e
example : tests check_7511d632e827_20 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第七条（节选）　县级以上人民政府可以对促进旅游业发展做出突出贡献的集体和个人，给予表彰或者奖励。
层级权限核对
-/
def check_1d49744e4d96_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "对促进旅游业发展做出突出贡献的集体和个人，给予表彰或者奖励"⟩
theorem rule_1d49744e4d96_7 (e : Evidence) :
    review check_1d49744e4d96_7 e = .differentLevel ↔
    (e check_1d49744e4d96_7).area = .yes ∧ ∃ k, (e check_1d49744e4d96_7).category = some k ∧
      k ∉ check_1d49744e4d96_7.named := other_level_iff check_1d49744e4d96_7 e
example : tests check_1d49744e4d96_7 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第三条（节选）　省人民政府有关部门应当制定和完善农村扶贫开发政策与农村最低生活保障制度相衔接的实施方案，实现应扶尽扶。
层级履行核对
-/
def check_3fe91283670b_3 : Rule :=
  ⟨"省人民政府", [.province], (some "有关部门"), false, .duty, "制定和完善农村扶贫开发政策与农村最低生活保障制度相衔接的实施方案，实现应扶尽扶"⟩
theorem rule_3fe91283670b_3 (e : Evidence) :
    review check_3fe91283670b_3 e = .differentLevel ↔
    (e check_3fe91283670b_3).area = .yes ∧ ∃ k, (e check_3fe91283670b_3).category = some k ∧
      k ∉ check_3fe91283670b_3.named := other_level_iff check_3fe91283670b_3 e
example : tests check_3fe91283670b_3 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第五条（节选）　乡、镇人民政府应当落实上级人民政府和水行政主管部门在农田水利建设、管理、工程使用方面的任务和措施，组织动员和指导协调农民开展小型农田水利建设，预防和调解处理水事纠纷。
层级履行核对
-/
def check_342de8a767b8_5 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .duty, "落实上级人民政府和水行政主管部门在农田水利建设、管理、工程使用方面的任务和措施，组织动员和指导协调农民开展小型农田水利建设，预防和调解处理水事纠纷"⟩
theorem rule_342de8a767b8_5 (e : Evidence) :
    review check_342de8a767b8_5 e = .differentLevel ↔
    (e check_342de8a767b8_5).area = .yes ∧ ∃ k, (e check_342de8a767b8_5).category = some k ∧
      k ∉ check_342de8a767b8_5.named := other_level_iff check_342de8a767b8_5 e
example : tests check_342de8a767b8_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第三十八条（节选）　县级以上人民政府及有关部门应当培育传统产业数字化转型支撑服务生态，发挥企业数字化转型公共服务平台作用，引进培育第三方专业化服务机构，支持高等学校、科研机构、企业、行业协会等协同合作，强化产业共性解决方案供给，推动数字化技术与企业生产经营管理深度融合，提升数字化转型服务市场规模，促进传统行业、企业数字化转型升级。
层级履行核对
-/
def check_40d861e5aaf1_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "培育传统产业数字化转型支撑服务生态，发挥企业数字化转型公共服务平台作用，引进培育第三方专业化服务机构，支持高等学校、科研机构、企业、行业协会等协同合作，强化产业共性解决方案供给，推动数字化技术与企业生产经营管理深度融合，提升数字化转型服务市场规模，促进传统行业、企业数字化转型升级"⟩
theorem rule_40d861e5aaf1_38 (e : Evidence) :
    review check_40d861e5aaf1_38 e = .differentLevel ↔
    (e check_40d861e5aaf1_38).area = .yes ∧ ∃ k, (e check_40d861e5aaf1_38).category = some k ∧
      k ∉ check_40d861e5aaf1_38.named := other_level_iff check_40d861e5aaf1_38 e
example : tests check_40d861e5aaf1_38 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十六条（节选）　县级以上人民政府公务用车主管部门负责本级机关公务用车管理工作，按照职责实行统一编制、统一标准、统一购置经费、统一采购配备管理，指导和监督下级机关公务用车管理工作。
层级职责核对
-/
def check_cfbe950072cf_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "公务用车主管部门"), false, .assignment, "本级机关公务用车管理工作，按照职责实行统一编制、统一标准、统一购置经费、统一采购配备管理，指导和监督下级机关公务用车管理工作"⟩
theorem rule_cfbe950072cf_16 (e : Evidence) :
    review check_cfbe950072cf_16 e = .differentLevel ↔
    (e check_cfbe950072cf_16).area = .yes ∧ ∃ k, (e check_cfbe950072cf_16).category = some k ∧
      k ∉ check_cfbe950072cf_16.named := other_level_iff check_cfbe950072cf_16 e
example : tests check_cfbe950072cf_16 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十一条（节选）　县级以上人民政府应当结合本地潜力优势，组建专业招商队伍，突出战略性新兴产业、未来产业及特色产业，通过专班招商、商会招商、以商招商、中介招商、基金招商、云端招商、产业链招商等多种方式，实现精准选商招商，避免同质化和恶性竞争，引导民营经济组织、行业协会、商会、中介机构以及其他社会力量共同吸引优质企业等在本省投资，培育壮大民营经济组织。
层级履行核对
-/
def check_ed5cd00fb3b2_21 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "结合本地潜力优势，组建专业招商队伍，突出战略性新兴产业、未来产业及特色产业，通过专班招商、商会招商、以商招商、中介招商、基金招商、云端招商、产业链招商等多种方式，实现精准选商招商，避免同质化和恶性竞争，引导民营经济组织、行业协会、商会、中介机构以及其他社会力量共同吸引优质企业等在本省投资，培育壮大民营经济组织"⟩
theorem rule_ed5cd00fb3b2_21 (e : Evidence) :
    review check_ed5cd00fb3b2_21 e = .differentLevel ↔
    (e check_ed5cd00fb3b2_21).area = .yes ∧ ∃ k, (e check_ed5cd00fb3b2_21).category = some k ∧
      k ∉ check_ed5cd00fb3b2_21.named := other_level_iff check_ed5cd00fb3b2_21 e
example : tests check_ed5cd00fb3b2_21 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第五十三条（节选）　市、县级人民政府应当设立与辖区内老年人口规模相适应的老年活动中心。
层级履行核对
-/
def check_73a0691bbe17_53 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立与辖区内老年人口规模相适应的老年活动中心"⟩
theorem rule_73a0691bbe17_53 (e : Evidence) :
    review check_73a0691bbe17_53 e = .differentLevel ↔
    (e check_73a0691bbe17_53).area = .yes ∧ ∃ k, (e check_73a0691bbe17_53).category = some k ∧
      k ∉ check_73a0691bbe17_53.named := other_level_iff check_73a0691bbe17_53 e
example : tests check_73a0691bbe17_53 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第五条（节选）　县级以上人民政府负责领导本行政区域的防沙治沙工作。
层级职责核对
-/
def check_f772b2d3d01d_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "领导本行政区域的防沙治沙工作"⟩
theorem rule_f772b2d3d01d_5 (e : Evidence) :
    review check_f772b2d3d01d_5 e = .differentLevel ↔
    (e check_f772b2d3d01d_5).area = .yes ∧ ∃ k, (e check_f772b2d3d01d_5).category = some k ∧
      k ∉ check_f772b2d3d01d_5.named := other_level_iff check_f772b2d3d01d_5 e
example : tests check_f772b2d3d01d_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十九条（节选）　县级以上人民政府财政部门应当每半年向本级人民代表大会常务委员会预算审查监督工作机构提供政府债务报表，反映政府债券发行使用和政府债务还本付息等情况；
层级履行核对
-/
def check_8cc466d56f62_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "每半年向本级人民代表大会常务委员会预算审查监督工作机构提供政府债务报表，反映政府债券发行使用和政府债务还本付息等情况"⟩
theorem rule_8cc466d56f62_29 (e : Evidence) :
    review check_8cc466d56f62_29 e = .differentLevel ↔
    (e check_8cc466d56f62_29).area = .yes ∧ ∃ k, (e check_8cc466d56f62_29).category = some k ∧
      k ∉ check_8cc466d56f62_29.named := other_level_iff check_8cc466d56f62_29 e
example : tests check_8cc466d56f62_29 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十三条（节选）　省人民政府农业农村主管部门应当会同生态环境、林业和草原等部门，根据绿色食品和有机食品质量标准对生产区域大气、土壤、水体进行监测，认为不适宜绿色食品和有机食品等食用农产品生产的，提出禁止生产意见，并通报所在地县级人民政府。
层级履行核对
-/
def check_0060519ef94d_63 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .duty, "会同生态环境、林业和草原等部门，根据绿色食品和有机食品质量标准对生产区域大气、土壤、水体进行监测，认为不适宜绿色食品和有机食品等食用农产品生产的，提出禁止生产意见，并通报所在地县级人民政府"⟩
theorem rule_0060519ef94d_63 (e : Evidence) :
    review check_0060519ef94d_63 e = .differentLevel ↔
    (e check_0060519ef94d_63).area = .yes ∧ ∃ k, (e check_0060519ef94d_63).category = some k ∧
      k ∉ check_0060519ef94d_63.named := other_level_iff check_0060519ef94d_63 e
example : tests check_0060519ef94d_63 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第五十九条（节选）　县级以上人民政府有关部门应当履行对黑土地保护利用情况的监督检查职责，定期开展黑土地保护利用专项执法行动，加强基层执法力量，依法进行现场检查、实地勘探、调查取证，并对违法行为予以制止纠正；
层级履行核对
-/
def check_66727f392d76_59 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), false, .duty, "履行对黑土地保护利用情况的监督检查职责，定期开展黑土地保护利用专项执法行动，加强基层执法力量，依法进行现场检查、实地勘探、调查取证，并对违法行为予以制止纠正"⟩
theorem rule_66727f392d76_59 (e : Evidence) :
    review check_66727f392d76_59 e = .differentLevel ↔
    (e check_66727f392d76_59).area = .yes ∧ ∃ k, (e check_66727f392d76_59).category = some k ∧
      k ∉ check_66727f392d76_59.named := other_level_iff check_66727f392d76_59 e
example : tests check_66727f392d76_59 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
