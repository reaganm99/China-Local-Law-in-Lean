import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第三条（节选）　本条例所称的公路路政管理，是指交通行政主管部门依法对公路、公路用地、公路附属设施和公路两侧的建筑控制区实施的行政管理。
定义的属类与限定语核对
-/
def check_1dd93ce1ee1b_3 : Rule :=
  ⟨"公路路政管理", "交通行政主管部门依法对公路、公路用地、公路附属设施和公路两侧的建筑控制区实施", "行政管理", []⟩
theorem rule_1dd93ce1ee1b_3 (e : Evidence) :
    review check_1dd93ce1ee1b_3 e = .matched ↔ fits check_1dd93ce1ee1b_3 e :=
  matched_iff check_1dd93ce1ee1b_3 e
example : tests check_1dd93ce1ee1b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二条（节选）　本条例所称劳动争议调解，是指具有劳动争议调解职能的组织，依据争议的事实和法律法规的规定，通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，从而解决劳动争议的活动。
定义的属类与限定语核对
-/
def check_e4657d5ccd5d_2 : Rule :=
  ⟨"劳动争议调解", "具有劳动争议调解职能的组织，依据争议的事实和法律法规的规定，通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，从而解决劳动争议", "活动", []⟩
theorem rule_e4657d5ccd5d_2 (e : Evidence) :
    review check_e4657d5ccd5d_2 e = .matched ↔ fits check_e4657d5ccd5d_2 e :=
  matched_iff check_e4657d5ccd5d_2 e
example : tests check_e4657d5ccd5d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二条（节选）　本条例所称城市公共供水单位，是指以城市公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水的供水企业。
定义的属类与限定语核对
-/
def check_f2d8f4d6441a_2 : Rule :=
  ⟨"城市公共供水单位", "以城市公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水", "供水企业", []⟩
theorem rule_f2d8f4d6441a_2 (e : Evidence) :
    review check_f2d8f4d6441a_2 e = .matched ↔ fits check_f2d8f4d6441a_2 e :=
  matched_iff check_f2d8f4d6441a_2 e
example : tests check_f2d8f4d6441a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第三条（节选）　本条例所称公共汽车客运，是指利用公共汽车以及公共汽车客运设施，在本市行政区域内按照核定的线路、编号、车站、票价和时间运行，为社会公众提供出行服务的运输活动。
定义的属类与限定语核对
-/
def check_d2495461dbe2_3 : Rule :=
  ⟨"公共汽车客运", "利用公共汽车以及公共汽车客运设施，在本市行政区域内按照核定的线路、编号、车站、票价和时间运行，为社会公众提供出行服务", "运输活动", []⟩
theorem rule_d2495461dbe2_3 (e : Evidence) :
    review check_d2495461dbe2_3 e = .matched ↔ fits check_d2495461dbe2_3 e :=
  matched_iff check_d2495461dbe2_3 e
example : tests check_d2495461dbe2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第三条（节选）　本条例所称城市房屋租赁，是指房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付房屋租金的行为。
定义的属类与限定语核对
-/
def check_60221131462e_3 : Rule :=
  ⟨"城市房屋租赁", "房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付房屋租金", "行为", []⟩
theorem rule_60221131462e_3 (e : Evidence) :
    review check_60221131462e_3 e = .matched ↔ fits check_60221131462e_3 e :=
  matched_iff check_60221131462e_3 e
example : tests check_60221131462e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二条（节选）　本条例所称的战略规划，是指市人民政府根据国家、省发展战略，组织编制并报市人民代表大会审查批准，对城市发展定位、发展目标、空间布局、产业发展、基础设施建设、生态环境保护等重大事项，作出战略性展望和部署的纲领性文件。
定义的属类与限定语核对
-/
def check_0126f2501054_2 : Rule :=
  ⟨"战略规划", "市人民政府根据国家、省发展战略，组织编制并报市人民代表大会审查批准，对城市发展定位、发展目标、空间布局、产业发展、基础设施建设、生态环境保护等重大事项，作出战略性展望和部署", "纲领性文件", []⟩
theorem rule_0126f2501054_2 (e : Evidence) :
    review check_0126f2501054_2 e = .matched ↔ fits check_0126f2501054_2 e :=
  matched_iff check_0126f2501054_2 e
example : tests check_0126f2501054_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第三条（节选）　本条例所称居家养老服务，是指为满足老年人居家养老基本需求，以政府为主导，由政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，提供的社会服务。
定义的属类与限定语核对
-/
def check_cc39fc899056_3 : Rule :=
  ⟨"居家养老服务", "为满足老年人居家养老基本需求，以政府为主导，由政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，提供", "社会服务", []⟩
theorem rule_cc39fc899056_3 (e : Evidence) :
    review check_cc39fc899056_3 e = .matched ↔ fits check_cc39fc899056_3 e :=
  matched_iff check_cc39fc899056_3 e
example : tests check_cc39fc899056_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_f4a13763b3db_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_f4a13763b3db_3 (e : Evidence) :
    review check_f4a13763b3db_3 e = .matched ↔ fits check_f4a13763b3db_3 e :=
  matched_iff check_f4a13763b3db_3 e
example : tests check_f4a13763b3db_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第二十六条（节选）　本条例所称吸烟是指吸入、呼出烟草的烟雾或者电子烟气雾，以及持有点燃的烟草制品的行为。
定义的属类与限定语核对
-/
def check_2b3a1814a6e5_26 : Rule :=
  ⟨"吸烟", "吸入、呼出烟草的烟雾或者电子烟气雾，以及持有点燃的烟草制品", "行为", []⟩
theorem rule_2b3a1814a6e5_26 (e : Evidence) :
    review check_2b3a1814a6e5_26 e = .matched ↔ fits check_2b3a1814a6e5_26 e :=
  matched_iff check_2b3a1814a6e5_26 e
example : tests check_2b3a1814a6e5_26 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三条（节选）　本条例所称政务数据资源共享，是指政务部门因依法履行职责需要使用其他政务部门的政务数据资源或者为其他政务部门提供政务数据资源的行为。
定义的属类与限定语核对
-/
def check_b0fc2a046ba2_3 : Rule :=
  ⟨"政务数据资源共享", "政务部门因依法履行职责需要使用其他政务部门的政务数据资源或者为其他政务部门提供政务数据资源", "行为", []⟩
theorem rule_b0fc2a046ba2_3 (e : Evidence) :
    review check_b0fc2a046ba2_3 e = .matched ↔ fits check_b0fc2a046ba2_3 e :=
  matched_iff check_b0fc2a046ba2_3 e
example : tests check_b0fc2a046ba2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第三条（节选）　本条例所称林地，是指市和区、县（市）人民政府规划确定的用于发展林业的土地。
定义的属类与限定语核对
-/
def check_ea5a2d1917e1_3 : Rule :=
  ⟨"林地", "市和区、县（市）人民政府规划确定的用于发展林业", "土地", []⟩
theorem rule_ea5a2d1917e1_3 (e : Evidence) :
    review check_ea5a2d1917e1_3 e = .matched ↔ fits check_ea5a2d1917e1_3 e :=
  matched_iff check_ea5a2d1917e1_3 e
example : tests check_ea5a2d1917e1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第七条（节选）　本条例所称前期物业管理，是指业主、业主大会选聘物业服务企业之前，由建设单位选聘物业服务企业实施的物业管理。
定义的属类与限定语核对
-/
def check_81d0ef21968e_7 : Rule :=
  ⟨"前期物业管理", "业主、业主大会选聘物业服务企业之前，由建设单位选聘物业服务企业实施", "物业管理", []⟩
theorem rule_81d0ef21968e_7 (e : Evidence) :
    review check_81d0ef21968e_7 e = .matched ↔ fits check_81d0ef21968e_7 e :=
  matched_iff check_81d0ef21968e_7 e
example : tests check_81d0ef21968e_7 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第三条（节选）　本条例所称的集体协商，是指职工一方与用人单位就劳动关系有关事项进行平等协商的行为。
定义的属类与限定语核对
-/
def check_eb56fef7b0da_3 : Rule :=
  ⟨"集体协商", "职工一方与用人单位就劳动关系有关事项进行平等协商", "行为", []⟩
theorem rule_eb56fef7b0da_3 (e : Evidence) :
    review check_eb56fef7b0da_3 e = .matched ↔ fits check_eb56fef7b0da_3 e :=
  matched_iff check_eb56fef7b0da_3 e
example : tests check_eb56fef7b0da_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
