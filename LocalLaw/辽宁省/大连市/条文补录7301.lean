import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二条（节选）　本条例所称劳动和社会保险监察，是指劳动保障行政部门依法对用人单位（企业、个体经济组织、民办非企业等单位）遵守劳动和社会保险法律、法规的情况进行监督检查，并对违法行为进行查处的行政执法行为。
定义的属类与限定语核对
-/
def check_2b221d147d5a_2 : Rule :=
  ⟨"劳动和社会保险监察", "劳动保障行政部门依法对用人单位（企业、个体经济组织、民办非企业等单位）遵守劳动和社会保险法律、法规的情况进行监督检查，并对违法行为进行查处", "行政执法行为", []⟩
theorem rule_2b221d147d5a_2 (e : Evidence) :
    review check_2b221d147d5a_2 e = .matched ↔ fits check_2b221d147d5a_2 e :=
  matched_iff check_2b221d147d5a_2 e
example : tests check_2b221d147d5a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第三条（节选）　本条例所称客运出租汽车，是指依法取得经营许可，按照乘客意愿提供客运服务，以行驶里程和时间收费的客运车辆。
定义的属类与限定语核对
-/
def check_968474dd1085_3 : Rule :=
  ⟨"客运出租汽车", "依法取得经营许可，按照乘客意愿提供客运服务，以行驶里程和时间收费", "客运车辆", []⟩
theorem rule_968474dd1085_3 (e : Evidence) :
    review check_968474dd1085_3 e = .matched ↔ fits check_968474dd1085_3 e :=
  matched_iff check_968474dd1085_3 e
example : tests check_968474dd1085_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第四十九条（节选）　本条例所称拒绝载客，是指客运出租汽车显示空车待租标志，驾驶员得知乘客需到达的目的地后拒绝服务，或者在载客营运途中无正当理由中断服务的行为。
定义的属类与限定语核对
-/
def check_968474dd1085_49 : Rule :=
  ⟨"拒绝载客", "客运出租汽车显示空车待租标志，驾驶员得知乘客需到达的目的地后拒绝服务，或者在载客营运途中无正当理由中断服务", "行为", []⟩
theorem rule_968474dd1085_49 (e : Evidence) :
    review check_968474dd1085_49 e = .matched ↔ fits check_968474dd1085_49 e :=
  matched_iff check_968474dd1085_49 e
example : tests check_968474dd1085_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三条（节选）　本条例所称志愿服务，是指不以获取报酬为目的，自愿帮助他人、服务社会的公益行为。
定义的属类与限定语核对
-/
def check_674908747713_3 : Rule :=
  ⟨"志愿服务", "不以获取报酬为目的，自愿帮助他人、服务社会", "公益行为", []⟩
theorem rule_674908747713_3 (e : Evidence) :
    review check_674908747713_3 e = .matched ↔ fits check_674908747713_3 e :=
  matched_iff check_674908747713_3 e
example : tests check_674908747713_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十七条（节选）　本条例所称吸烟，是指吸食烟草制品以及使用电子类烟制品的行为。
定义的属类与限定语核对
-/
def check_5201e509f8de_27 : Rule :=
  ⟨"吸烟", "吸食烟草制品以及使用电子类烟制品", "行为", []⟩
theorem rule_5201e509f8de_27 (e : Evidence) :
    review check_5201e509f8de_27 e = .matched ↔ fits check_5201e509f8de_27 e :=
  matched_iff check_5201e509f8de_27 e
example : tests check_5201e509f8de_27 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第二条（节选）　本条例所称法律援助，是指由市及区（市）县人民政府设立的法律援助机构，组织、指导法律援助人员，为符合本条例规定的公民提供法律咨询、代理、刑事辩护等无偿法律服务的活动。
定义的属类与限定语核对
-/
def check_ba7f9f4980ba_2 : Rule :=
  ⟨"法律援助", "由市及区（市）县人民政府设立的法律援助机构，组织、指导法律援助人员，为符合本条例规定的公民提供法律咨询、代理、刑事辩护等无偿法律服务", "活动", []⟩
theorem rule_ba7f9f4980ba_2 (e : Evidence) :
    review check_ba7f9f4980ba_2 e = .matched ↔ fits check_ba7f9f4980ba_2 e :=
  matched_iff check_ba7f9f4980ba_2 e
example : tests check_ba7f9f4980ba_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第六十一条（节选）　本条例所称信用服务机构，是指依法设立，向社会提供信用产品，从事信用咨询、信用评级评价、信用风险控制等相关经营活动的专业服务机构。
定义的属类与限定语核对
-/
def check_d15e3820234d_61 : Rule :=
  ⟨"信用服务机构", "依法设立，向社会提供信用产品，从事信用咨询、信用评级评价、信用风险控制等相关经营活动", "专业服务机构", []⟩
theorem rule_d15e3820234d_61 (e : Evidence) :
    review check_d15e3820234d_61 e = .matched ↔ fits check_d15e3820234d_61 e :=
  matched_iff check_d15e3820234d_61 e
example : tests check_d15e3820234d_61 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十七条（节选）　本条例所称内陆干港，是指在内陆地区，多元化投资建设经营的、依托铁海联运等方式进行货物贸易的、具有港口报关、报验、签发提单等综合服务功能的物流区域。
定义的属类与限定语核对
-/
def check_073d63c669fb_37 : Rule :=
  ⟨"内陆干港", "在内陆地区，多元化投资建设经营的、依托铁海联运等方式进行货物贸易的、具有港口报关、报验、签发提单等综合服务功能", "物流区域", []⟩
theorem rule_073d63c669fb_37 (e : Evidence) :
    review check_073d63c669fb_37 e = .matched ↔ fits check_073d63c669fb_37 e :=
  matched_iff check_073d63c669fb_37 e
example : tests check_073d63c669fb_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
