import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第三条（节选）　本条例所称劳动保障监察，是指县级以上人力资源和社会保障主管部门依法对用人单位和劳动中介与服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，并对违反劳动保障法律、法规的行为予以制止、纠正或者处罚的行政执法行为。
定义的属类与限定语核对
-/
def check_c4e0bfa237bb_3 : Rule :=
  ⟨"劳动保障监察", "县级以上人力资源和社会保障主管部门依法对用人单位和劳动中介与服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，并对违反劳动保障法律、法规的行为予以制止、纠正或者处罚", "行政执法行为", []⟩
theorem rule_c4e0bfa237bb_3 (e : Evidence) :
    review check_c4e0bfa237bb_3 e = .matched ↔ fits check_c4e0bfa237bb_3 e :=
  matched_iff check_c4e0bfa237bb_3 e
example : tests check_c4e0bfa237bb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第三条（节选）　本条例所称的古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_43ae04c9d50b_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_43ae04c9d50b_3 (e : Evidence) :
    review check_43ae04c9d50b_3 e = .matched ↔ fits check_43ae04c9d50b_3 e :=
  matched_iff check_43ae04c9d50b_3 e
example : tests check_43ae04c9d50b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二条（节选）　本条例所称房地产开发，是指房地产开发企业在城市规划区内取得国有土地使用权的土地上进行基础设施、房屋建设的行为。
定义的属类与限定语核对
-/
def check_1b968d79ad37_2 : Rule :=
  ⟨"房地产开发", "房地产开发企业在城市规划区内取得国有土地使用权的土地上进行基础设施、房屋建设", "行为", []⟩
theorem rule_1b968d79ad37_2 (e : Evidence) :
    review check_1b968d79ad37_2 e = .matched ↔ fits check_1b968d79ad37_2 e :=
  matched_iff check_1b968d79ad37_2 e
example : tests check_1b968d79ad37_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十六条（节选）　本条例所称物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位。
定义的属类与限定语核对
-/
def check_919a965d6b6f_36 : Rule :=
  ⟨"物业权利人", "不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任", "单位", []⟩
theorem rule_919a965d6b6f_36 (e : Evidence) :
    review check_919a965d6b6f_36 e = .matched ↔ fits check_919a965d6b6f_36 e :=
  matched_iff check_919a965d6b6f_36 e
example : tests check_919a965d6b6f_36 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二条（节选）　本条例所称建筑节能，是指在保证建筑使用功能和室内热环境质量的前提下，降低建筑使用过程中能源消耗的活动。
定义的属类与限定语核对
-/
def check_7a9044e63150_2 : Rule :=
  ⟨"建筑节能", "在保证建筑使用功能和室内热环境质量的前提下，降低建筑使用过程中能源消耗", "活动", []⟩
theorem rule_7a9044e63150_2 (e : Evidence) :
    review check_7a9044e63150_2 e = .matched ↔ fits check_7a9044e63150_2 e :=
  matched_iff check_7a9044e63150_2 e
example : tests check_7a9044e63150_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三条（节选）　本条例所称房屋租赁，是指出租人将住宅、工商业用房、办公用房、仓库及其他用房提供给承租人使用，由承租人向出租人支付租金的行为。
定义的属类与限定语核对
-/
def check_a5bef903a226_3 : Rule :=
  ⟨"房屋租赁", "出租人将住宅、工商业用房、办公用房、仓库及其他用房提供给承租人使用，由承租人向出租人支付租金", "行为", []⟩
theorem rule_a5bef903a226_3 (e : Evidence) :
    review check_a5bef903a226_3 e = .matched ↔ fits check_a5bef903a226_3 e :=
  matched_iff check_a5bef903a226_3 e
example : tests check_a5bef903a226_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_3d73bede9706_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_3d73bede9706_2 (e : Evidence) :
    review check_3d73bede9706_2 e = .matched ↔ fits check_3d73bede9706_2 e :=
  matched_iff check_3d73bede9706_2 e
example : tests check_3d73bede9706_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_c722dd296872_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序", "活动", []⟩
theorem rule_c722dd296872_3 (e : Evidence) :
    review check_c722dd296872_3 e = .matched ↔ fits check_c722dd296872_3 e :=
  matched_iff check_c722dd296872_3 e
example : tests check_c722dd296872_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十七条（节选）　本条例所称物业使用人是指业主以外的实际使用物业的人。
定义的属类与限定语核对
-/
def check_c722dd296872_17 : Rule :=
  ⟨"物业使用人", "业主以外的实际使用物业", "人", []⟩
theorem rule_c722dd296872_17 (e : Evidence) :
    review check_c722dd296872_17 e = .matched ↔ fits check_c722dd296872_17 e :=
  matched_iff check_c722dd296872_17 e
example : tests check_c722dd296872_17 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二条（节选）　本条例所称行政执法责任制，是指行政执法主体为保证法律、法规正确有效的实施而建立的履行行政执法职责、承担行政执法责任的工作制度。
定义的属类与限定语核对
-/
def check_2ce60144cea6_2 : Rule :=
  ⟨"行政执法责任制", "行政执法主体为保证法律、法规正确有效的实施而建立的履行行政执法职责、承担行政执法责任", "工作制度", []⟩
theorem rule_2ce60144cea6_2 (e : Evidence) :
    review check_2ce60144cea6_2 e = .matched ↔ fits check_2ce60144cea6_2 e :=
  matched_iff check_2ce60144cea6_2 e
example : tests check_2ce60144cea6_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第三条（节选）　本条例所称青年志愿服务是指青年志愿者组织或者青年志愿者自愿地服务于群众生产、生活和其它有利于社会发展的行为。
定义的属类与限定语核对
-/
def check_c05034812ede_3 : Rule :=
  ⟨"青年志愿服务", "青年志愿者组织或者青年志愿者自愿地服务于群众生产、生活和其它有利于社会发展", "行为", []⟩
theorem rule_c05034812ede_3 (e : Evidence) :
    review check_c05034812ede_3 e = .matched ↔ fits check_c05034812ede_3 e :=
  matched_iff check_c05034812ede_3 e
example : tests check_c05034812ede_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第五条（节选）　本条例所称青年志愿者是指在各级青年志愿者组织登记注册，为社会和他人提供志愿服务的个人。
定义的属类与限定语核对
-/
def check_c05034812ede_5 : Rule :=
  ⟨"青年志愿者", "在各级青年志愿者组织登记注册，为社会和他人提供志愿服务", "个人", []⟩
theorem rule_c05034812ede_5 (e : Evidence) :
    review check_c05034812ede_5 e = .matched ↔ fits check_c05034812ede_5 e :=
  matched_iff check_c05034812ede_5 e
example : tests check_c05034812ede_5 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第六条（节选）　本条例所称青年志愿者协会是指具备《社会团体登记管理条例》规定的条件，经县级以上人民政府民政部门依法登记为从事青年志愿服务的社会团体法人。
定义的属类与限定语核对
-/
def check_c05034812ede_6 : Rule :=
  ⟨"青年志愿者协会", "具备《社会团体登记管理条例》规定的条件，经县级以上人民政府民政部门依法登记为从事青年志愿服务", "社会团体法人", []⟩
theorem rule_c05034812ede_6 (e : Evidence) :
    review check_c05034812ede_6 e = .matched ↔ fits check_c05034812ede_6 e :=
  matched_iff check_c05034812ede_6 e
example : tests check_c05034812ede_6 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
