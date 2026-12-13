import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第三条（节选）　本条例所称体育项目是指国家、省体育行政部门批准公布的体育运动项目。
定义的属类与限定语核对
-/
def check_cb23beb2c0ac_3 : Rule :=
  ⟨"体育项目", "国家、省体育行政部门批准公布", "体育运动项目", []⟩
theorem rule_cb23beb2c0ac_3 (e : Evidence) :
    review check_cb23beb2c0ac_3 e = .matched ↔ fits check_cb23beb2c0ac_3 e :=
  matched_iff check_cb23beb2c0ac_3 e
example : tests check_cb23beb2c0ac_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四十九条（节选）　本条例所称城市供水是指城市供水企业以公共供水管网及其附属设施向居民和单位提供生活、生产和其他各项用水的行为。
定义的属类与限定语核对
-/
def check_80292d0d0b18_49 : Rule :=
  ⟨"城市供水", "城市供水企业以公共供水管网及其附属设施向居民和单位提供生活、生产和其他各项用水", "行为", []⟩
theorem rule_80292d0d0b18_49 (e : Evidence) :
    review check_80292d0d0b18_49 e = .matched ↔ fits check_80292d0d0b18_49 e :=
  matched_iff check_80292d0d0b18_49 e
example : tests check_80292d0d0b18_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二条（节选）　本条例所称的市容管理，是指对建筑物、构筑物、居住区、道路、公共场所、公共设施、公共水域、机动车辆、施工场地、户外广告、标志、景观灯饰和其他设施的容貌管理。
定义的属类与限定语核对
-/
def check_f03b27fc5762_2 : Rule :=
  ⟨"市容管理", "对建筑物、构筑物、居住区、道路、公共场所、公共设施、公共水域、机动车辆、施工场地、户外广告、标志、景观灯饰和其他设施", "容貌管理", []⟩
theorem rule_f03b27fc5762_2 (e : Evidence) :
    review check_f03b27fc5762_2 e = .matched ↔ fits check_f03b27fc5762_2 e :=
  matched_iff check_f03b27fc5762_2 e
example : tests check_f03b27fc5762_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第三条（节选）　本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供的养老服务。
定义的属类与限定语核对
-/
def check_2adb98857260_3 : Rule :=
  ⟨"居家养老服务", "以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供", "养老服务", []⟩
theorem rule_2adb98857260_3 (e : Evidence) :
    review check_2adb98857260_3 e = .matched ↔ fits check_2adb98857260_3 e :=
  matched_iff check_2adb98857260_3 e
example : tests check_2adb98857260_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第三条（节选）　本条例所称志愿服务是指志愿者组织或者志愿者自愿无偿地服务人民群众生产、生活和其他有利于社会发展的行为。
定义的属类与限定语核对
-/
def check_50f6d1ab0b4c_3 : Rule :=
  ⟨"志愿服务", "志愿者组织或者志愿者自愿无偿地服务人民群众生产、生活和其他有利于社会发展", "行为", []⟩
theorem rule_50f6d1ab0b4c_3 (e : Evidence) :
    review check_50f6d1ab0b4c_3 e = .matched ↔ fits check_50f6d1ab0b4c_3 e :=
  matched_iff check_50f6d1ab0b4c_3 e
example : tests check_50f6d1ab0b4c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第三条（节选）　本条例所称政务数据资源共享，是指政务部门因依法履行职责需要使用其他政务部门的政务数据资源或者为其他政务部门提供政务数据资源的行为。
定义的属类与限定语核对
-/
def check_8ba5de0378f8_3 : Rule :=
  ⟨"政务数据资源共享", "政务部门因依法履行职责需要使用其他政务部门的政务数据资源或者为其他政务部门提供政务数据资源", "行为", []⟩
theorem rule_8ba5de0378f8_3 (e : Evidence) :
    review check_8ba5de0378f8_3 e = .matched ↔ fits check_8ba5de0378f8_3 e :=
  matched_iff check_8ba5de0378f8_3 e
example : tests check_8ba5de0378f8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_59f22f234ef8_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_59f22f234ef8_3 (e : Evidence) :
    review check_59f22f234ef8_3 e = .matched ↔ fits check_59f22f234ef8_3 e :=
  matched_iff check_59f22f234ef8_3 e
example : tests check_59f22f234ef8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第三条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_1d737ae02982_3 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_1d737ae02982_3 (e : Evidence) :
    review check_1d737ae02982_3 e = .matched ↔ fits check_1d737ae02982_3 e :=
  matched_iff check_1d737ae02982_3 e
example : tests check_1d737ae02982_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
