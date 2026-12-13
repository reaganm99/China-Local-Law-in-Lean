import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第三条（节选）　本条例所称东西山绿化范围是指由市人民政府确定的省城东西山植树造林基地和环城林带规划的区域。
定义的属类与限定语核对
-/
def check_12753e8c963d_3 : Rule :=
  ⟨"东西山绿化范围", "由市人民政府确定的省城东西山植树造林基地和环城林带规划", "区域", []⟩
theorem rule_12753e8c963d_3 (e : Evidence) :
    review check_12753e8c963d_3 e = .matched ↔ fits check_12753e8c963d_3 e :=
  matched_iff check_12753e8c963d_3 e
example : tests check_12753e8c963d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第二条（节选）　本规定所称重大事项，是指本行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作方面带有根本性、全局性、长远性以及涉及较多数群众切身利益或者较多数群众普遍关心的事项。
定义的属类与限定语核对
-/
def check_946038493011_2 : Rule :=
  ⟨"重大事项", "本行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作方面带有根本性、全局性、长远性以及涉及较多数群众切身利益或者较多数群众普遍关心", "事项", []⟩
theorem rule_946038493011_2 (e : Evidence) :
    review check_946038493011_2 e = .matched ↔ fits check_946038493011_2 e :=
  matched_iff check_946038493011_2 e
example : tests check_946038493011_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三条（节选）　本条例所称文化产业，是指从事文化产品生产、流通和提供文化服务的经营性行业。
定义的属类与限定语核对
-/
def check_d51a232df57c_3 : Rule :=
  ⟨"文化产业", "从事文化产品生产、流通和提供文化服务", "经营性行业", []⟩
theorem rule_d51a232df57c_3 (e : Evidence) :
    review check_d51a232df57c_3 e = .matched ↔ fits check_d51a232df57c_3 e :=
  matched_iff check_d51a232df57c_3 e
example : tests check_d51a232df57c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第三条（节选）　本条例所称养老机构，是指依法设立为老年人提供集中居住和照料服务的机构。
定义的属类与限定语核对
-/
def check_b05487710c02_3 : Rule :=
  ⟨"养老机构", "依法设立为老年人提供集中居住和照料服务", "机构", []⟩
theorem rule_b05487710c02_3 (e : Evidence) :
    review check_b05487710c02_3 e = .matched ↔ fits check_b05487710c02_3 e :=
  matched_iff check_b05487710c02_3 e
example : tests check_b05487710c02_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二条（节选）　本条例所称热源单位，是指为供热单位提供热能的单位。
定义的属类与限定语核对
-/
def check_0d7fe684ef23_2 : Rule :=
  ⟨"热源单位", "为供热单位提供热能", "单位", []⟩
theorem rule_0d7fe684ef23_2 (e : Evidence) :
    review check_0d7fe684ef23_2 e = .matched ↔ fits check_0d7fe684ef23_2 e :=
  matched_iff check_0d7fe684ef23_2 e
example : tests check_0d7fe684ef23_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五十二条（节选）　本条例所称绿线，是指根据国土空间规划和城市绿化的需要，对各类城市绿地以及对城市生态和景观产生积极作用的区域明确予以界定，并进行严格保护和管理的控制线。
定义的属类与限定语核对
-/
def check_c2ddfae5d921_52 : Rule :=
  ⟨"绿线", "根据国土空间规划和城市绿化的需要，对各类城市绿地以及对城市生态和景观产生积极作用的区域明确予以界定，并进行严格保护和管理", "控制线", []⟩
theorem rule_c2ddfae5d921_52 (e : Evidence) :
    review check_c2ddfae5d921_52 e = .matched ↔ fits check_c2ddfae5d921_52 e :=
  matched_iff check_c2ddfae5d921_52 e
example : tests check_c2ddfae5d921_52 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第三条（节选）　本条例所称文明行为，是指遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_d817394c7037_3 : Rule :=
  ⟨"文明行为", "遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_d817394c7037_3 (e : Evidence) :
    review check_d817394c7037_3 e = .matched ↔ fits check_d817394c7037_3 e :=
  matched_iff check_d817394c7037_3 e
example : tests check_d817394c7037_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十九条（节选）　本办法所称文物单位，是指尚未列为文物保护单位的经市人民政府审定并公布的具有历史、艺术和科学价值的不可移动文物。
定义的属类与限定语核对
-/
def check_b305528cc6c1_29 : Rule :=
  ⟨"文物单位", "尚未列为文物保护单位的经市人民政府审定并公布的具有历史、艺术和科学价值", "不可移动文物", []⟩
theorem rule_b305528cc6c1_29 (e : Evidence) :
    review check_b305528cc6c1_29 e = .matched ↔ fits check_b305528cc6c1_29 e :=
  matched_iff check_b305528cc6c1_29 e
example : tests check_b305528cc6c1_29 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三条（节选）　本条例所称法律援助，是指市、县（市、区）人民政府设立的法律援助专门机构，组织法律服务机构、法律援助人员，依法为经济困难或者其他符合法定条件的公民提供无偿法律服务的活动。
定义的属类与限定语核对
-/
def check_7b021c09fea8_3 : Rule :=
  ⟨"法律援助", "市、县（市、区）人民政府设立的法律援助专门机构，组织法律服务机构、法律援助人员，依法为经济困难或者其他符合法定条件的公民提供无偿法律服务", "活动", []⟩
theorem rule_7b021c09fea8_3 (e : Evidence) :
    review check_7b021c09fea8_3 e = .matched ↔ fits check_7b021c09fea8_3 e :=
  matched_iff check_7b021c09fea8_3 e
example : tests check_7b021c09fea8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第三条（节选）　本条例所称流动人口，是指离开常住户籍所在地进入本市行政区域居住的人员。
定义的属类与限定语核对
-/
def check_66864027d765_3 : Rule :=
  ⟨"流动人口", "离开常住户籍所在地进入本市行政区域居住", "人员", []⟩
theorem rule_66864027d765_3 (e : Evidence) :
    review check_66864027d765_3 e = .matched ↔ fits check_66864027d765_3 e :=
  matched_iff check_66864027d765_3 e
example : tests check_66864027d765_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三条（节选）　本条例所称科技风险投资即科技创业投资，是指向科技型创业企业进行股权投资，以期所投资企业发育成熟或者相对成熟后主要通过股权转让获得资本增值收益的投资方式。
定义的属类与限定语核对
-/
def check_4bca7d91571b_3 : Rule :=
  ⟨"科技风险投资即科技创业投资", "向科技型创业企业进行股权投资，以期所投资企业发育成熟或者相对成熟后主要通过股权转让获得资本增值收益", "投资方式", []⟩
theorem rule_4bca7d91571b_3 (e : Evidence) :
    review check_4bca7d91571b_3 e = .matched ↔ fits check_4bca7d91571b_3 e :=
  matched_iff check_4bca7d91571b_3 e
example : tests check_4bca7d91571b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三条（节选）　本条例所称的地方性法规，是指市人民代表大会和市人民代表大会常务委员会按照法定职权和程序制定，报经山西省人民代表大会常务委员会批准的，在本市行政区域内实施的具有法律效力的规范性文件。
定义的属类与限定语核对
-/
def check_ed9f88aacf0d_3 : Rule :=
  ⟨"地方性法规", "市人民代表大会和市人民代表大会常务委员会按照法定职权和程序制定，报经山西省人民代表大会常务委员会批准的，在本市行政区域内实施的具有法律效力", "规范性文件", []⟩
theorem rule_ed9f88aacf0d_3 (e : Evidence) :
    review check_ed9f88aacf0d_3 e = .matched ↔ fits check_ed9f88aacf0d_3 e :=
  matched_iff check_ed9f88aacf0d_3 e
example : tests check_ed9f88aacf0d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十五条（节选）　本条例所称道路交通安全设施，是指道路交通信号系统、交通标志、交通标线、交通隔离物、安全岛等设施和服务于交通管理的辅助设施。
定义的属类与限定语核对
-/
def check_58a46af76686_75 : Rule :=
  ⟨"道路交通安全设施", "道路交通信号系统、交通标志、交通标线、交通隔离物、安全岛等设施和服务于交通管理", "辅助设施", []⟩
theorem rule_58a46af76686_75 (e : Evidence) :
    review check_58a46af76686_75 e = .matched ↔ fits check_58a46af76686_75 e :=
  matched_iff check_58a46af76686_75 e
example : tests check_58a46af76686_75 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
