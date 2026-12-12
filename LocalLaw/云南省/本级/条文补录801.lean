import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第六条（节选）　系统、行业主管部门负责指导和管理本系统、本行业的继续教育工作。
直接负责事项
-/
def check_8d91c83b2b61_6 : Rule := ⟨.direct, "系统、行业主管部门", "指导和管理本系统、本行业的继续教育工作"⟩
theorem rule_8d91c83b2b61_6 (x : Record) :
    assess check_8d91c83b2b61_6 x = .missing ↔
      x.inScope check_8d91c83b2b61_6.office check_8d91c83b2b61_6.matter = .yes ∧
      allocation check_8d91c83b2b61_6 x = .yes ∧ x.performed check_8d91c83b2b61_6.office check_8d91c83b2b61_6.matter = .no :=
  missing_iff _ _
example : tests check_8d91c83b2b61_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利促进与保护工作。
直接负责事项
-/
def check_8db0bf5a8a17_5 : Rule := ⟨.direct, "县级以上人民政府管理专利工作的部门", "本行政区域内的专利促进与保护工作"⟩
theorem rule_8db0bf5a8a17_5 (x : Record) :
    assess check_8db0bf5a8a17_5 x = .missing ↔
      x.inScope check_8db0bf5a8a17_5.office check_8db0bf5a8a17_5.matter = .yes ∧
      allocation check_8db0bf5a8a17_5 x = .yes ∧ x.performed check_8db0bf5a8a17_5.office check_8db0bf5a8a17_5.matter = .no :=
  missing_iff _ _
example : tests check_8db0bf5a8a17_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域的中医药管理工作。
直接负责事项
-/
def check_e0158d0e7f7b_6 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域的中医药管理工作"⟩
theorem rule_e0158d0e7f7b_6 (x : Record) :
    assess check_e0158d0e7f7b_6 x = .missing ↔
      x.inScope check_e0158d0e7f7b_6.office check_e0158d0e7f7b_6.matter = .yes ∧
      allocation check_e0158d0e7f7b_6 x = .yes ∧ x.performed check_e0158d0e7f7b_6.office check_e0158d0e7f7b_6.matter = .no :=
  missing_iff _ _
example : tests check_e0158d0e7f7b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第五条（节选）　其他有关部门在各自职责范围内对中小企业进行指导和服务。
职责分工事项
-/
def check_4c7f832d92d2_5 : Rule := ⟨.allocated, "其他有关部门", "对中小企业进行指导和服务"⟩
theorem rule_4c7f832d92d2_5 (x : Record) :
    assess check_4c7f832d92d2_5 x = .missing ↔
      x.inScope check_4c7f832d92d2_5.office check_4c7f832d92d2_5.matter = .yes ∧
      allocation check_4c7f832d92d2_5 x = .yes ∧ x.performed check_4c7f832d92d2_5.office check_4c7f832d92d2_5.matter = .no :=
  missing_iff _ _
example : tests check_4c7f832d92d2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第六条（节选）　丽江市及其所属古城区、玉龙纳西族自治县人民政府有关行政主管部门按照各自职责，做好丽江古城的保护工作。
职责分工事项
-/
def check_94c6a4fb732b_6 : Rule := ⟨.allocated, "丽江市及其所属古城区、玉龙纳西族自治县人民政府有关行政主管部门", "做好丽江古城的保护工作"⟩
theorem rule_94c6a4fb732b_6 (x : Record) :
    assess check_94c6a4fb732b_6 x = .missing ↔
      x.inScope check_94c6a4fb732b_6.office check_94c6a4fb732b_6.matter = .yes ∧
      allocation check_94c6a4fb732b_6 x = .yes ∧ x.performed check_94c6a4fb732b_6.office check_94c6a4fb732b_6.matter = .no :=
  missing_iff _ _
example : tests check_94c6a4fb732b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查；
直接负责事项
-/
def check_c42008274b45_6 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_c42008274b45_6 (x : Record) :
    assess check_c42008274b45_6 x = .missing ↔
      x.inScope check_c42008274b45_6.office check_c42008274b45_6.matter = .yes ∧
      allocation check_c42008274b45_6 x = .yes ∧ x.performed check_c42008274b45_6.office check_c42008274b45_6.matter = .no :=
  missing_iff _ _
example : tests check_c42008274b45_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第七条（节选）　省人民政府水行政主管部门负责云龙水库水资源保护的监督管理工作；
直接负责事项
-/
def check_59a511bca632_7 : Rule := ⟨.direct, "省人民政府水行政主管部门", "云龙水库水资源保护的监督管理工作"⟩
theorem rule_59a511bca632_7 (x : Record) :
    assess check_59a511bca632_7 x = .missing ↔
      x.inScope check_59a511bca632_7.office check_59a511bca632_7.matter = .yes ∧
      allocation check_59a511bca632_7 x = .yes ∧ x.performed check_59a511bca632_7.office check_59a511bca632_7.matter = .no :=
  missing_iff _ _
example : tests check_59a511bca632_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第三条（节选）　县级以上技术监督管理部门负责组织、协调本行政区域内产品质量监督管理工作；
直接负责事项
-/
def check_a038fca6cae9_3 : Rule := ⟨.direct, "县级以上技术监督管理部门", "组织、协调本行政区域内产品质量监督管理工作"⟩
theorem rule_a038fca6cae9_3 (x : Record) :
    assess check_a038fca6cae9_3 x = .missing ↔
      x.inScope check_a038fca6cae9_3.office check_a038fca6cae9_3.matter = .yes ∧
      allocation check_a038fca6cae9_3 x = .yes ∧ x.performed check_a038fca6cae9_3.office check_a038fca6cae9_3.matter = .no :=
  missing_iff _ _
example : tests check_a038fca6cae9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十六条（节选）　法制工作委员会负责编制立法规划和拟订立法计划。
直接负责事项
-/
def check_97c3cc85b930_16 : Rule := ⟨.direct, "法制工作委员会", "编制立法规划和拟订立法计划"⟩
theorem rule_97c3cc85b930_16 (x : Record) :
    assess check_97c3cc85b930_16 x = .missing ↔
      x.inScope check_97c3cc85b930_16.office check_97c3cc85b930_16.matter = .yes ∧
      allocation check_97c3cc85b930_16 x = .yes ∧ x.performed check_97c3cc85b930_16.office check_97c3cc85b930_16.matter = .no :=
  missing_iff _ _
example : tests check_97c3cc85b930_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三条（节选）　县级以上人民政府电力行政主管部门负责本行政区域内供用电的行政管理工作。
直接负责事项
-/
def check_84dfb87b5f1a_3 : Rule := ⟨.direct, "县级以上人民政府电力行政主管部门", "本行政区域内供用电的行政管理工作"⟩
theorem rule_84dfb87b5f1a_3 (x : Record) :
    assess check_84dfb87b5f1a_3 x = .missing ↔
      x.inScope check_84dfb87b5f1a_3.office check_84dfb87b5f1a_3.matter = .yes ∧
      allocation check_84dfb87b5f1a_3 x = .yes ∧ x.performed check_84dfb87b5f1a_3.office check_84dfb87b5f1a_3.matter = .no :=
  missing_iff _ _
example : tests check_84dfb87b5f1a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第八条（节选）　省人民政府科学技术行政主管部门负责对民族自治地方科学技术进步的宏观管理和指导；
直接负责事项
-/
def check_7a5747c9611a_8 : Rule := ⟨.direct, "省人民政府科学技术行政主管部门", "对民族自治地方科学技术进步的宏观管理和指导"⟩
theorem rule_7a5747c9611a_8 (x : Record) :
    assess check_7a5747c9611a_8 x = .missing ↔
      x.inScope check_7a5747c9611a_8.office check_7a5747c9611a_8.matter = .yes ∧
      allocation check_7a5747c9611a_8 x = .yes ∧ x.performed check_7a5747c9611a_8.office check_7a5747c9611a_8.matter = .no :=
  missing_iff _ _
example : tests check_7a5747c9611a_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第五条（节选）　县级以上人民政府信息化主管部门负责本行政区域内信息化的统筹、协调、指导和监督管理工作。
直接负责事项
-/
def check_e153af2ce67c_5 : Rule := ⟨.direct, "县级以上人民政府信息化主管部门", "本行政区域内信息化的统筹、协调、指导和监督管理工作"⟩
theorem rule_e153af2ce67c_5 (x : Record) :
    assess check_e153af2ce67c_5 x = .missing ↔
      x.inScope check_e153af2ce67c_5.office check_e153af2ce67c_5.matter = .yes ∧
      allocation check_e153af2ce67c_5 x = .yes ∧ x.performed check_e153af2ce67c_5.office check_e153af2ce67c_5.matter = .no :=
  missing_iff _ _
example : tests check_e153af2ce67c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第七条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_3da02191aee0_7 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_3da02191aee0_7 (x : Record) :
    assess check_3da02191aee0_7 x = .missing ↔
      x.inScope check_3da02191aee0_7.office check_3da02191aee0_7.matter = .yes ∧
      allocation check_3da02191aee0_7 x = .yes ∧ x.performed check_3da02191aee0_7.office check_3da02191aee0_7.matter = .no :=
  missing_iff _ _
example : tests check_3da02191aee0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第六条（节选）　体育、教育、科技、发展改革、民族事务、自然资源、住房城乡建设、乡村振兴等有关部门在各自职责范围内负责相关公共文化服务工作。
职责分工事项
-/
def check_e2cb45fe740c_6 : Rule := ⟨.allocated, "体育、教育、科技、发展改革、民族事务、自然资源、住房城乡建设、乡村振兴等有关部门", "负责相关公共文化服务工作"⟩
theorem rule_e2cb45fe740c_6 (x : Record) :
    assess check_e2cb45fe740c_6 x = .missing ↔
      x.inScope check_e2cb45fe740c_6.office check_e2cb45fe740c_6.matter = .yes ∧
      allocation check_e2cb45fe740c_6 x = .yes ∧ x.performed check_e2cb45fe740c_6.office check_e2cb45fe740c_6.matter = .no :=
  missing_iff _ _
example : tests check_e2cb45fe740c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第七条（节选）　县级以上人民政府公安机关负责警务辅助人员招聘、使用、管理、监督和保障工作。
直接负责事项
-/
def check_78a7762085a8_7 : Rule := ⟨.direct, "县级以上人民政府公安机关", "警务辅助人员招聘、使用、管理、监督和保障工作"⟩
theorem rule_78a7762085a8_7 (x : Record) :
    assess check_78a7762085a8_7 x = .missing ↔
      x.inScope check_78a7762085a8_7.office check_78a7762085a8_7.matter = .yes ∧
      allocation check_78a7762085a8_7 x = .yes ∧ x.performed check_78a7762085a8_7.office check_78a7762085a8_7.matter = .no :=
  missing_iff _ _
example : tests check_78a7762085a8_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第五条（节选）　县级以上人民政府的农业机械管理部门负责本行政区域内的农机监理工作。
直接负责事项
-/
def check_20cb3e65ad13_5 : Rule := ⟨.direct, "县级以上人民政府的农业机械管理部门", "本行政区域内的农机监理工作"⟩
theorem rule_20cb3e65ad13_5 (x : Record) :
    assess check_20cb3e65ad13_5 x = .missing ↔
      x.inScope check_20cb3e65ad13_5.office check_20cb3e65ad13_5.matter = .yes ∧
      allocation check_20cb3e65ad13_5 x = .yes ∧ x.performed check_20cb3e65ad13_5.office check_20cb3e65ad13_5.matter = .no :=
  missing_iff _ _
example : tests check_20cb3e65ad13_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第七条（节选）　县级以上人民政府的农业机械管理部门负责本行政区域内农业机械管理工作。
直接负责事项
-/
def check_98bcad48424e_7 : Rule := ⟨.direct, "县级以上人民政府的农业机械管理部门", "本行政区域内农业机械管理工作"⟩
theorem rule_98bcad48424e_7 (x : Record) :
    assess check_98bcad48424e_7 x = .missing ↔
      x.inScope check_98bcad48424e_7.office check_98bcad48424e_7.matter = .yes ∧
      allocation check_98bcad48424e_7 x = .yes ∧ x.performed check_98bcad48424e_7.office check_98bcad48424e_7.matter = .no :=
  missing_iff _ _
example : tests check_98bcad48424e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第五条（节选）　县级以上卫生行政部门负责农村医疗卫生工作的管理、技术指导和监督检查。
直接负责事项
-/
def check_60583ffdd8c4_5 : Rule := ⟨.direct, "县级以上卫生行政部门", "农村医疗卫生工作的管理、技术指导和监督检查"⟩
theorem rule_60583ffdd8c4_5 (x : Record) :
    assess check_60583ffdd8c4_5 x = .missing ↔
      x.inScope check_60583ffdd8c4_5.office check_60583ffdd8c4_5.matter = .yes ∧
      allocation check_60583ffdd8c4_5 x = .yes ∧ x.performed check_60583ffdd8c4_5.office check_60583ffdd8c4_5.matter = .no :=
  missing_iff _ _
example : tests check_60583ffdd8c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第八条（节选）　县级以上人民政府扶贫开发行政主管部门负责统筹协调、组织推进、监督检查本行政区域内的农村扶贫开发工作。
直接负责事项
-/
def check_ec6f9c60497f_8 : Rule := ⟨.direct, "县级以上人民政府扶贫开发行政主管部门", "统筹协调、组织推进、监督检查本行政区域内的农村扶贫开发工作"⟩
theorem rule_ec6f9c60497f_8 (x : Record) :
    assess check_ec6f9c60497f_8 x = .missing ↔
      x.inScope check_ec6f9c60497f_8.office check_ec6f9c60497f_8.matter = .yes ∧
      allocation check_ec6f9c60497f_8 x = .yes ∧ x.performed check_ec6f9c60497f_8.office check_ec6f9c60497f_8.matter = .no :=
  missing_iff _ _
example : tests check_ec6f9c60497f_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第四条（节选）　县级以上质量技术监督、工商行政、经济贸易、公安、环境保护等部门按照各自的职责负责有关农药监督管理工作。
职责分工事项
-/
def check_7d44156e580f_4 : Rule := ⟨.allocated, "县级以上质量技术监督、工商行政、经济贸易、公安、环境保护等部门", "负责有关农药监督管理工作"⟩
theorem rule_7d44156e580f_4 (x : Record) :
    assess check_7d44156e580f_4 x = .missing ↔
      x.inScope check_7d44156e580f_4.office check_7d44156e580f_4.matter = .yes ∧
      allocation check_7d44156e580f_4 x = .yes ∧ x.performed check_7d44156e580f_4.office check_7d44156e580f_4.matter = .no :=
  missing_iff _ _
example : tests check_7d44156e580f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第七条（节选）　省新闻出版行政部门负责监督、管理全省的出版活动。
直接负责事项
-/
def check_2599469c35d0_7 : Rule := ⟨.direct, "省新闻出版行政部门", "监督、管理全省的出版活动"⟩
theorem rule_2599469c35d0_7 (x : Record) :
    assess check_2599469c35d0_7 x = .missing ↔
      x.inScope check_2599469c35d0_7.office check_2599469c35d0_7.matter = .yes ∧
      allocation check_2599469c35d0_7 x = .yes ∧ x.performed check_2599469c35d0_7.office check_2599469c35d0_7.matter = .no :=
  missing_iff _ _
example : tests check_2599469c35d0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四条（节选）　州（市）、县（市、区）和乡（镇）人民政府负责本行政区域生态文明建设工作。
直接负责事项
-/
def check_289c28b8adbc_4 : Rule := ⟨.direct, "州（市）、县（市、区）和乡（镇）人民政府", "本行政区域生态文明建设工作"⟩
theorem rule_289c28b8adbc_4 (x : Record) :
    assess check_289c28b8adbc_4 x = .missing ↔
      x.inScope check_289c28b8adbc_4.office check_289c28b8adbc_4.matter = .yes ∧
      allocation check_289c28b8adbc_4 x = .yes ∧ x.performed check_289c28b8adbc_4.office check_289c28b8adbc_4.matter = .no :=
  missing_iff _ _
example : tests check_289c28b8adbc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第九条（节选）　省人民政府负责编制全省生态文明建设排头兵规划并组织实施。
直接负责事项
-/
def check_289c28b8adbc_9 : Rule := ⟨.direct, "省人民政府", "编制全省生态文明建设排头兵规划并组织实施"⟩
theorem rule_289c28b8adbc_9 (x : Record) :
    assess check_289c28b8adbc_9 x = .missing ↔
      x.inScope check_289c28b8adbc_9.office check_289c28b8adbc_9.matter = .yes ∧
      allocation check_289c28b8adbc_9 x = .yes ∧ x.performed check_289c28b8adbc_9.office check_289c28b8adbc_9.matter = .no :=
  missing_iff _ _
example : tests check_289c28b8adbc_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十一条（节选）　县级以上人力资源社会保障行政部门负责本行政区域内的用人单位的劳动监察。
直接负责事项
-/
def check_3721f41a2614_11 : Rule := ⟨.direct, "县级以上人力资源社会保障行政部门", "本行政区域内的用人单位的劳动监察"⟩
theorem rule_3721f41a2614_11 (x : Record) :
    assess check_3721f41a2614_11 x = .missing ↔
      x.inScope check_3721f41a2614_11.office check_3721f41a2614_11.matter = .yes ∧
      allocation check_3721f41a2614_11 x = .yes ∧ x.performed check_3721f41a2614_11.office check_3721f41a2614_11.matter = .no :=
  missing_iff _ _
example : tests check_3721f41a2614_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第四条（节选）　县级以上卫生行政部门负责医疗机构的设置、登记、校验、执业、监督管理和纠纷预防处置等工作。
直接负责事项
-/
def check_eb51bd8a8dac_4 : Rule := ⟨.direct, "县级以上卫生行政部门", "医疗机构的设置、登记、校验、执业、监督管理和纠纷预防处置等工作"⟩
theorem rule_eb51bd8a8dac_4 (x : Record) :
    assess check_eb51bd8a8dac_4 x = .missing ↔
      x.inScope check_eb51bd8a8dac_4.office check_eb51bd8a8dac_4.matter = .yes ∧
      allocation check_eb51bd8a8dac_4 x = .yes ∧ x.performed check_eb51bd8a8dac_4.office check_eb51bd8a8dac_4.matter = .no :=
  missing_iff _ _
example : tests check_eb51bd8a8dac_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十三条（节选）　县级司法行政部门负责指导本行政区域内的医疗纠纷人民调解工作。
直接负责事项
-/
def check_eb51bd8a8dac_33 : Rule := ⟨.direct, "县级司法行政部门", "指导本行政区域内的医疗纠纷人民调解工作"⟩
theorem rule_eb51bd8a8dac_33 (x : Record) :
    assess check_eb51bd8a8dac_33 x = .missing ↔
      x.inScope check_eb51bd8a8dac_33.office check_eb51bd8a8dac_33.matter = .yes ∧
      allocation check_eb51bd8a8dac_33 x = .yes ∧ x.performed check_eb51bd8a8dac_33.office check_eb51bd8a8dac_33.matter = .no :=
  missing_iff _ _
example : tests check_eb51bd8a8dac_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第六条（节选）　发展和改革、国土资源、环境保护、民族宗教、旅游等行政主管部门按照各自的职责，做好保护工作。
职责分工事项
-/
def check_de6d0d43c97f_6 : Rule := ⟨.allocated, "发展和改革、国土资源、环境保护、民族宗教、旅游等行政主管部门", "做好保护工作"⟩
theorem rule_de6d0d43c97f_6 (x : Record) :
    assess check_de6d0d43c97f_6 x = .missing ↔
      x.inScope check_de6d0d43c97f_6.office check_de6d0d43c97f_6.matter = .yes ∧
      allocation check_de6d0d43c97f_6 x = .yes ∧ x.performed check_de6d0d43c97f_6.office check_de6d0d43c97f_6.matter = .no :=
  missing_iff _ _
example : tests check_de6d0d43c97f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第八条（节选）　教育、公安、民政、司法行政、卫生健康、广播电视等部门和人民法院、人民检察院应当按照各自职责，共同做好反家庭暴力工作。
职责分工事项
-/
def check_169c35ea7c19_8 : Rule := ⟨.allocated, "教育、公安、民政、司法行政、卫生健康、广播电视等部门和人民法院、人民检察院", "共同做好反家庭暴力工作"⟩
theorem rule_169c35ea7c19_8 (x : Record) :
    assess check_169c35ea7c19_8 x = .missing ↔
      x.inScope check_169c35ea7c19_8.office check_169c35ea7c19_8.matter = .yes ∧
      allocation check_169c35ea7c19_8 x = .yes ∧ x.performed check_169c35ea7c19_8.office check_169c35ea7c19_8.matter = .no :=
  missing_iff _ _
example : tests check_169c35ea7c19_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第五条（节选）　行政区域内有古茶树的县级以上林业草原主管部门负责本行政区域内古茶树的保护管理工作。
直接负责事项
-/
def check_7728ff36266a_5 : Rule := ⟨.direct, "行政区域内有古茶树的县级以上林业草原主管部门", "本行政区域内古茶树的保护管理工作"⟩
theorem rule_7728ff36266a_5 (x : Record) :
    assess check_7728ff36266a_5 x = .missing ↔
      x.inScope check_7728ff36266a_5.office check_7728ff36266a_5.matter = .yes ∧
      allocation check_7728ff36266a_5 x = .yes ∧ x.performed check_7728ff36266a_5.office check_7728ff36266a_5.matter = .no :=
  missing_iff _ _
example : tests check_7728ff36266a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第五条（节选）　设区的市、自治州司法行政部门负责本行政区域内的司法鉴定监督管理工作。
直接负责事项
-/
def check_1e78d0a27883_5 : Rule := ⟨.direct, "设区的市、自治州司法行政部门", "本行政区域内的司法鉴定监督管理工作"⟩
theorem rule_1e78d0a27883_5 (x : Record) :
    assess check_1e78d0a27883_5 x = .missing ↔
      x.inScope check_1e78d0a27883_5.office check_1e78d0a27883_5.matter = .yes ∧
      allocation check_1e78d0a27883_5 x = .yes ∧ x.performed check_1e78d0a27883_5.office check_1e78d0a27883_5.matter = .no :=
  missing_iff _ _
example : tests check_1e78d0a27883_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、市场监督管理等主管部门在各自职责范围内负责固体废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_88f520676101_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、市场监督管理等主管部门", "负责固体废物污染环境防治的监督管理工作"⟩
theorem rule_88f520676101_5 (x : Record) :
    assess check_88f520676101_5 x = .missing ↔
      x.inScope check_88f520676101_5.office check_88f520676101_5.matter = .yes ∧
      allocation check_88f520676101_5 x = .yes ∧ x.performed check_88f520676101_5.office check_88f520676101_5.matter = .no :=
  missing_iff _ _
example : tests check_88f520676101_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十条（节选）　县级以上人民政府环境卫生主管部门负责组织开展厨余垃圾资源化、无害化处理工作。
直接负责事项
-/
def check_88f520676101_40 : Rule := ⟨.direct, "县级以上人民政府环境卫生主管部门", "组织开展厨余垃圾资源化、无害化处理工作"⟩
theorem rule_88f520676101_40 (x : Record) :
    assess check_88f520676101_40 x = .missing ↔
      x.inScope check_88f520676101_40.office check_88f520676101_40.matter = .yes ∧
      allocation check_88f520676101_40 x = .yes ∧ x.performed check_88f520676101_40.office check_88f520676101_40.matter = .no :=
  missing_iff _ _
example : tests check_88f520676101_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第七条（节选）　县级以上人民政府语言文字工作部门负责协调、指导、管理和监督本行政区域内国家通用语言文字的推广、使用。
直接负责事项
-/
def check_9425964b76fa_7 : Rule := ⟨.direct, "县级以上人民政府语言文字工作部门", "协调、指导、管理和监督本行政区域内国家通用语言文字的推广、使用"⟩
theorem rule_9425964b76fa_7 (x : Record) :
    assess check_9425964b76fa_7 x = .missing ↔
      x.inScope check_9425964b76fa_7.office check_9425964b76fa_7.matter = .yes ∧
      allocation check_9425964b76fa_7 x = .yes ∧ x.performed check_9425964b76fa_7.office check_9425964b76fa_7.matter = .no :=
  missing_iff _ _
example : tests check_9425964b76fa_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域土地管理和监督工作。
直接负责事项
-/
def check_05f6355fd45e_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域土地管理和监督工作"⟩
theorem rule_05f6355fd45e_4 (x : Record) :
    assess check_05f6355fd45e_4 x = .missing ↔
      x.inScope check_05f6355fd45e_4.office check_05f6355fd45e_4.matter = .yes ∧
      allocation check_05f6355fd45e_4 x = .yes ∧ x.performed check_05f6355fd45e_4.office check_05f6355fd45e_4.matter = .no :=
  missing_iff _ _
example : tests check_05f6355fd45e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第六条（节选）　农业农村、自然资源、住房城乡建设、林业草原、工业和信息化、应急管理、市场监督管理、水利等主管部门在各自职责范围内对土壤污染防治工作实施监督管理。
职责分工事项
-/
def check_ab2f3d2a2ddd_6 : Rule := ⟨.allocated, "农业农村、自然资源、住房城乡建设、林业草原、工业和信息化、应急管理、市场监督管理、水利等主管部门", "对土壤污染防治工作实施监督管理"⟩
theorem rule_ab2f3d2a2ddd_6 (x : Record) :
    assess check_ab2f3d2a2ddd_6 x = .missing ↔
      x.inScope check_ab2f3d2a2ddd_6.office check_ab2f3d2a2ddd_6.matter = .yes ∧
      allocation check_ab2f3d2a2ddd_6 x = .yes ∧ x.performed check_ab2f3d2a2ddd_6.office check_ab2f3d2a2ddd_6.matter = .no :=
  missing_iff _ _
example : tests check_ab2f3d2a2ddd_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第六条（节选）　县级以上国土资源行政主管部门负责本行政区域地质环境保护的管理工作。
直接负责事项
-/
def check_e38c14fe24de_6 : Rule := ⟨.direct, "县级以上国土资源行政主管部门", "本行政区域地质环境保护的管理工作"⟩
theorem rule_e38c14fe24de_6 (x : Record) :
    assess check_e38c14fe24de_6 x = .missing ↔
      x.inScope check_e38c14fe24de_6.office check_e38c14fe24de_6.matter = .yes ∧
      allocation check_e38c14fe24de_6 x = .yes ∧ x.performed check_e38c14fe24de_6.office check_e38c14fe24de_6.matter = .no :=
  missing_iff _ _
example : tests check_e38c14fe24de_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第五条（节选）　县级以上人民政府城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_bba0e05a6b9b_5 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_bba0e05a6b9b_5 (x : Record) :
    assess check_bba0e05a6b9b_5 x = .missing ↔
      x.inScope check_bba0e05a6b9b_5.office check_bba0e05a6b9b_5.matter = .yes ∧
      allocation check_bba0e05a6b9b_5 x = .yes ∧ x.performed check_bba0e05a6b9b_5.office check_bba0e05a6b9b_5.matter = .no :=
  missing_iff _ _
example : tests check_bba0e05a6b9b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三条（节选）　省住房城乡建设行政主管部门负责全省房地产开发交易管理工作；
直接负责事项
-/
def check_0b2ce50a859b_3 : Rule := ⟨.direct, "省住房城乡建设行政主管部门", "全省房地产开发交易管理工作"⟩
theorem rule_0b2ce50a859b_3 (x : Record) :
    assess check_0b2ce50a859b_3 x = .missing ↔
      x.inScope check_0b2ce50a859b_3.office check_0b2ce50a859b_3.matter = .yes ∧
      allocation check_0b2ce50a859b_3 x = .yes ∧ x.performed check_0b2ce50a859b_3.office check_0b2ce50a859b_3.matter = .no :=
  missing_iff _ _
example : tests check_0b2ce50a859b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第五条（节选）　省人民政府经济合作管理部门负责全省外来投资的协调、组织、管理和服务工作。
直接负责事项
-/
def check_29ddc9b31494_5 : Rule := ⟨.direct, "省人民政府经济合作管理部门", "全省外来投资的协调、组织、管理和服务工作"⟩
theorem rule_29ddc9b31494_5 (x : Record) :
    assess check_29ddc9b31494_5 x = .missing ↔
      x.inScope check_29ddc9b31494_5.office check_29ddc9b31494_5.matter = .yes ∧
      allocation check_29ddc9b31494_5 x = .yes ∧ x.performed check_29ddc9b31494_5.office check_29ddc9b31494_5.matter = .no :=
  missing_iff _ _
example : tests check_29ddc9b31494_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十条（节选）　省人民政府民政部门负责国内的外来投资企业发起组建的商会、联合会、促进会的登记、管理工作；
直接负责事项
-/
def check_29ddc9b31494_20 : Rule := ⟨.direct, "省人民政府民政部门", "国内的外来投资企业发起组建的商会、联合会、促进会的登记、管理工作"⟩
theorem rule_29ddc9b31494_20 (x : Record) :
    assess check_29ddc9b31494_20 x = .missing ↔
      x.inScope check_29ddc9b31494_20.office check_29ddc9b31494_20.matter = .yes ∧
      allocation check_29ddc9b31494_20 x = .yes ∧ x.performed check_29ddc9b31494_20.office check_29ddc9b31494_20.matter = .no :=
  missing_iff _ _
example : tests check_29ddc9b31494_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第五条（节选）　地方税务、财政、审计、工商、人事、民政、监察等部门按照各自职责，做好失业保险的相关工作。
职责分工事项
-/
def check_5613db692789_5 : Rule := ⟨.allocated, "地方税务、财政、审计、工商、人事、民政、监察等部门", "做好失业保险的相关工作"⟩
theorem rule_5613db692789_5 (x : Record) :
    assess check_5613db692789_5 x = .missing ↔
      x.inScope check_5613db692789_5.office check_5613db692789_5.matter = .yes ∧
      allocation check_5613db692789_5 x = .yes ∧ x.performed check_5613db692789_5.office check_5613db692789_5.matter = .no :=
  missing_iff _ _
example : tests check_5613db692789_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三条（节选）　遵循政府负责、学校尽责、家校协同、属地管理、社会参与、综合治理的原则。
直接负责事项
-/
def check_97b28c9ae061_3 : Rule := ⟨.direct, "遵循政府", "、学校尽责、家校协同、属地管理、社会参与、综合治理的原则"⟩
theorem rule_97b28c9ae061_3 (x : Record) :
    assess check_97b28c9ae061_3 x = .missing ↔
      x.inScope check_97b28c9ae061_3.office check_97b28c9ae061_3.matter = .yes ∧
      allocation check_97b28c9ae061_3 x = .yes ∧ x.performed check_97b28c9ae061_3.office check_97b28c9ae061_3.matter = .no :=
  missing_iff _ _
example : tests check_97b28c9ae061_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内学校安全管理工作的统筹协调、指导和监督。
直接负责事项
-/
def check_97b28c9ae061_5 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内学校安全管理工作的统筹协调、指导和监督"⟩
theorem rule_97b28c9ae061_5 (x : Record) :
    assess check_97b28c9ae061_5 x = .missing ↔
      x.inScope check_97b28c9ae061_5.office check_97b28c9ae061_5.matter = .yes ∧
      allocation check_97b28c9ae061_5 x = .yes ∧ x.performed check_97b28c9ae061_5.office check_97b28c9ae061_5.matter = .no :=
  missing_iff _ _
example : tests check_97b28c9ae061_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第九条（节选）　县级以上人民政府教育、公安、自然资源、住房城乡建设、交通运输、农业农村、水行政、卫生健康、市场监管、消防等有关部门在各自职责范围内依法对有关行业、领域的安全生产工作实施监督管理。
职责分工事项
-/
def check_2f23ad7f1a9c_9 : Rule := ⟨.allocated, "县级以上人民政府教育、公安、自然资源、住房城乡建设、交通运输、农业农村、水行政、卫生健康、市场监管、消防等有关部门", "依法对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_2f23ad7f1a9c_9 (x : Record) :
    assess check_2f23ad7f1a9c_9 x = .missing ↔
      x.inScope check_2f23ad7f1a9c_9.office check_2f23ad7f1a9c_9.matter = .yes ∧
      allocation check_2f23ad7f1a9c_9 x = .yes ∧ x.performed check_2f23ad7f1a9c_9.office check_2f23ad7f1a9c_9.matter = .no :=
  missing_iff _ _
example : tests check_2f23ad7f1a9c_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第五条（节选）　县级以上发展改革、财政、人力资源社会保障、国土资源、住房城乡建设、公安、文化、卫生、工商、新闻出版等行政部门在各自的职责范围内负责义务教育实施工作。
职责分工事项
-/
def check_e8176409a317_5 : Rule := ⟨.allocated, "县级以上发展改革、财政、人力资源社会保障、国土资源、住房城乡建设、公安、文化、卫生、工商、新闻出版等行政部门", "负责义务教育实施工作"⟩
theorem rule_e8176409a317_5 (x : Record) :
    assess check_e8176409a317_5 x = .missing ↔
      x.inScope check_e8176409a317_5.office check_e8176409a317_5.matter = .yes ∧
      allocation check_e8176409a317_5 x = .yes ∧ x.performed check_e8176409a317_5.office check_e8176409a317_5.matter = .no :=
  missing_iff _ _
example : tests check_e8176409a317_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第六条（节选）　人民防空主管部门负责登记本行政区域的人民防空设施。
直接负责事项
-/
def check_18edefbcb7cf_6 : Rule := ⟨.direct, "人民防空主管部门", "登记本行政区域的人民防空设施"⟩
theorem rule_18edefbcb7cf_6 (x : Record) :
    assess check_18edefbcb7cf_6 x = .missing ↔
      x.inScope check_18edefbcb7cf_6.office check_18edefbcb7cf_6.matter = .yes ∧
      allocation check_18edefbcb7cf_6 x = .yes ∧ x.performed check_18edefbcb7cf_6.office check_18edefbcb7cf_6.matter = .no :=
  missing_iff _ _
example : tests check_18edefbcb7cf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_69744c08ff10_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_69744c08ff10_5 (x : Record) :
    assess check_69744c08ff10_5 x = .missing ↔
      x.inScope check_69744c08ff10_5.office check_69744c08ff10_5.matter = .yes ∧
      allocation check_69744c08ff10_5 x = .yes ∧ x.performed check_69744c08ff10_5.office check_69744c08ff10_5.matter = .no :=
  missing_iff _ _
example : tests check_69744c08ff10_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十九条（节选）　省人民政府水行政主管部门负责省人民政府确定的重要饮用水源区和跨州、市水功能区的统一监督管理。
直接负责事项
-/
def check_69744c08ff10_19 : Rule := ⟨.direct, "省人民政府水行政主管部门", "省人民政府确定的重要饮用水源区和跨州、市水功能区的统一监督管理"⟩
theorem rule_69744c08ff10_19 (x : Record) :
    assess check_69744c08ff10_19 x = .missing ↔
      x.inScope check_69744c08ff10_19.office check_69744c08ff10_19.matter = .yes ∧
      allocation check_69744c08ff10_19 x = .yes ∧ x.performed check_69744c08ff10_19.office check_69744c08ff10_19.matter = .no :=
  missing_iff _ _
example : tests check_69744c08ff10_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十五条（节选）　省人民政府发展和改革行政主管部门、水行政主管部门负责全省水资源的宏观调配。
直接负责事项
-/
def check_69744c08ff10_25 : Rule := ⟨.direct, "省人民政府发展和改革行政主管部门、水行政主管部门", "全省水资源的宏观调配"⟩
theorem rule_69744c08ff10_25 (x : Record) :
    assess check_69744c08ff10_25 x = .missing ↔
      x.inScope check_69744c08ff10_25.office check_69744c08ff10_25.matter = .yes ∧
      allocation check_69744c08ff10_25 x = .yes ∧ x.performed check_69744c08ff10_25.office check_69744c08ff10_25.matter = .no :=
  missing_iff _ _
example : tests check_69744c08ff10_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内少数民族教育工作。
直接负责事项
-/
def check_e0f5dbee46f3_5 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内少数民族教育工作"⟩
theorem rule_e0f5dbee46f3_5 (x : Record) :
    assess check_e0f5dbee46f3_5 x = .missing ↔
      x.inScope check_e0f5dbee46f3_5.office check_e0f5dbee46f3_5.matter = .yes ∧
      allocation check_e0f5dbee46f3_5 x = .yes ∧ x.performed check_e0f5dbee46f3_5.office check_e0f5dbee46f3_5.matter = .no :=
  missing_iff _ _
example : tests check_e0f5dbee46f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第五条（节选）　县级以上民族事务主管部门负责本行政区域内少数民族语言文字工作的规划、指导和监督管理。
直接负责事项
-/
def check_8eb53944d164_5 : Rule := ⟨.direct, "县级以上民族事务主管部门", "本行政区域内少数民族语言文字工作的规划、指导和监督管理"⟩
theorem rule_8eb53944d164_5 (x : Record) :
    assess check_8eb53944d164_5 x = .missing ↔
      x.inScope check_8eb53944d164_5.office check_8eb53944d164_5.matter = .yes ∧
      allocation check_8eb53944d164_5 x = .yes ∧ x.performed check_8eb53944d164_5.office check_8eb53944d164_5.matter = .no :=
  missing_iff _ _
example : tests check_8eb53944d164_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四条（节选）　县级以上人民政府交通、水利等有关部门在各自的职责范围内，负责本行政区域内有关专业建设工程勘察、设计活动的监督管理。
职责分工事项
-/
def check_15849bb47fa9_4 : Rule := ⟨.allocated, "县级以上人民政府交通、水利等有关部门", "负责本行政区域内有关专业建设工程勘察、设计活动的监督管理"⟩
theorem rule_15849bb47fa9_4 (x : Record) :
    assess check_15849bb47fa9_4 x = .missing ↔
      x.inScope check_15849bb47fa9_4.office check_15849bb47fa9_4.matter = .yes ∧
      allocation check_15849bb47fa9_4 x = .yes ∧ x.performed check_15849bb47fa9_4.office check_15849bb47fa9_4.matter = .no :=
  missing_iff _ _
example : tests check_15849bb47fa9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第四条（节选）　地震工作主管部门负责建设工程地震安全性评价及抗震设防要求的监督管理。
直接负责事项
-/
def check_6f45621a6835_4 : Rule := ⟨.direct, "地震工作主管部门", "建设工程地震安全性评价及抗震设防要求的监督管理"⟩
theorem rule_6f45621a6835_4 (x : Record) :
    assess check_6f45621a6835_4 x = .missing ↔
      x.inScope check_6f45621a6835_4.office check_6f45621a6835_4.matter = .yes ∧
      allocation check_6f45621a6835_4 x = .yes ∧ x.performed check_6f45621a6835_4.office check_6f45621a6835_4.matter = .no :=
  missing_iff _ _
example : tests check_6f45621a6835_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十一条（节选）　省地震工作主管部门负责审定国务院地震工作主管部门审定以外的地震安全性评价报告。
直接负责事项
-/
def check_6f45621a6835_11 : Rule := ⟨.direct, "省地震工作主管部门", "审定国务院地震工作主管部门审定以外的地震安全性评价报告"⟩
theorem rule_6f45621a6835_11 (x : Record) :
    assess check_6f45621a6835_11 x = .missing ↔
      x.inScope check_6f45621a6835_11.office check_6f45621a6835_11.matter = .yes ∧
      allocation check_6f45621a6835_11 x = .yes ∧ x.performed check_6f45621a6835_11.office check_6f45621a6835_11.matter = .no :=
  missing_iff _ _
example : tests check_6f45621a6835_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第五条（节选）　发展改革、商务、财政、价格、自然资源、市场监督管理等部门按照各自职责参与管理建设工程招标投标工作。
职责分工事项
-/
def check_573adf6dec53_5 : Rule := ⟨.allocated, "发展改革、商务、财政、价格、自然资源、市场监督管理等部门", "参与管理建设工程招标投标工作"⟩
theorem rule_573adf6dec53_5 (x : Record) :
    assess check_573adf6dec53_5 x = .missing ↔
      x.inScope check_573adf6dec53_5.office check_573adf6dec53_5.matter = .yes ∧
      allocation check_573adf6dec53_5 x = .yes ∧ x.performed check_573adf6dec53_5.office check_573adf6dec53_5.matter = .no :=
  missing_iff _ _
example : tests check_573adf6dec53_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第七条（节选）　省住房城乡建设行政主管部门负责国家和省的重点建设工程、省属建设工程、省投资的建设工程和总投资在五千万元（昆明市为一亿元）以上的州（市）、县（市、区）投资的建设工程的监督管理；
直接负责事项
-/
def check_573adf6dec53_7 : Rule := ⟨.direct, "省住房城乡建设行政主管部门", "国家和省的重点建设工程、省属建设工程、省投资的建设工程和总投资在五千万元（昆明市为一亿元）以上的州（市）、县（市、区）投资的建设工程的监督管理"⟩
theorem rule_573adf6dec53_7 (x : Record) :
    assess check_573adf6dec53_7 x = .missing ↔
      x.inScope check_573adf6dec53_7.office check_573adf6dec53_7.matter = .yes ∧
      allocation check_573adf6dec53_7 x = .yes ∧ x.performed check_573adf6dec53_7.office check_573adf6dec53_7.matter = .no :=
  missing_iff _ _
example : tests check_573adf6dec53_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第五条（节选）　省建设行政主管部门负责全省建设工程质量管理工作。
直接负责事项
-/
def check_4b13c7f8c6f2_5 : Rule := ⟨.direct, "省建设行政主管部门", "全省建设工程质量管理工作"⟩
theorem rule_4b13c7f8c6f2_5 (x : Record) :
    assess check_4b13c7f8c6f2_5 x = .missing ↔
      x.inScope check_4b13c7f8c6f2_5.office check_4b13c7f8c6f2_5.matter = .yes ∧
      allocation check_4b13c7f8c6f2_5 x = .yes ∧ x.performed check_4b13c7f8c6f2_5.office check_4b13c7f8c6f2_5.matter = .no :=
  missing_iff _ _
example : tests check_4b13c7f8c6f2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第六条（节选）　交通、邮电、铁路、民航、水利、电力、环保等部门按照各自的职责，做好专业建设工程的质量管理工作。
职责分工事项
-/
def check_4b13c7f8c6f2_6 : Rule := ⟨.allocated, "交通、邮电、铁路、民航、水利、电力、环保等部门", "做好专业建设工程的质量管理工作"⟩
theorem rule_4b13c7f8c6f2_6 (x : Record) :
    assess check_4b13c7f8c6f2_6 x = .missing ↔
      x.inScope check_4b13c7f8c6f2_6.office check_4b13c7f8c6f2_6.matter = .yes ∧
      allocation check_4b13c7f8c6f2_6 x = .yes ∧ x.performed check_4b13c7f8c6f2_6.office check_4b13c7f8c6f2_6.matter = .no :=
  missing_iff _ _
example : tests check_4b13c7f8c6f2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第四条（节选）　省建设行政主管部门负责全省建设工程造价管理工作；
直接负责事项
-/
def check_1822cd00a144_4 : Rule := ⟨.direct, "省建设行政主管部门", "全省建设工程造价管理工作"⟩
theorem rule_1822cd00a144_4 (x : Record) :
    assess check_1822cd00a144_4 x = .missing ↔
      x.inScope check_1822cd00a144_4.office check_1822cd00a144_4.matter = .yes ∧
      allocation check_1822cd00a144_4 x = .yes ∧ x.performed check_1822cd00a144_4.office check_1822cd00a144_4.matter = .no :=
  missing_iff _ _
example : tests check_1822cd00a144_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十四条（节选）　县级兵役机关负责本行政区域内的兵役登记工作。
直接负责事项
-/
def check_4cf538d97d2c_14 : Rule := ⟨.direct, "县级兵役机关", "本行政区域内的兵役登记工作"⟩
theorem rule_4cf538d97d2c_14 (x : Record) :
    assess check_4cf538d97d2c_14 x = .missing ↔
      x.inScope check_4cf538d97d2c_14.office check_4cf538d97d2c_14.matter = .yes ∧
      allocation check_4cf538d97d2c_14 x = .yes ∧ x.performed check_4cf538d97d2c_14.office check_4cf538d97d2c_14.matter = .no :=
  missing_iff _ _
example : tests check_4cf538d97d2c_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十条（节选）　县级人民政府征兵办公室和同级卫生行政部门负责对征兵体格检查的医务人员进行培训。
直接负责事项
-/
def check_4cf538d97d2c_20 : Rule := ⟨.direct, "县级人民政府征兵办公室和同级卫生行政部门", "对征兵体格检查的医务人员进行培训"⟩
theorem rule_4cf538d97d2c_20 (x : Record) :
    assess check_4cf538d97d2c_20 x = .missing ↔
      x.inScope check_4cf538d97d2c_20.office check_4cf538d97d2c_20.matter = .yes ∧
      allocation check_4cf538d97d2c_20 x = .yes ∧ x.performed check_4cf538d97d2c_20.office check_4cf538d97d2c_20.matter = .no :=
  missing_iff _ _
example : tests check_4cf538d97d2c_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第四条（节选）　县级以上人民政府发展改革部门负责本行政区域内招标投标活动的指导、协调和综合监督工作。
直接负责事项
-/
def check_9f542fa7761f_4 : Rule := ⟨.direct, "县级以上人民政府发展改革部门", "本行政区域内招标投标活动的指导、协调和综合监督工作"⟩
theorem rule_9f542fa7761f_4 (x : Record) :
    assess check_9f542fa7761f_4 x = .missing ↔
      x.inScope check_9f542fa7761f_4.office check_9f542fa7761f_4.matter = .yes ∧
      allocation check_9f542fa7761f_4 x = .yes ∧ x.performed check_9f542fa7761f_4.office check_9f542fa7761f_4.matter = .no :=
  missing_iff _ _
example : tests check_9f542fa7761f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第五条（节选）　县级以上人民政府旅游行政主管部门负责本行政区域内旅游业的指导、协调、管理、监督和服务工作。
直接负责事项
-/
def check_2b4b74dd4243_5 : Rule := ⟨.direct, "县级以上人民政府旅游行政主管部门", "本行政区域内旅游业的指导、协调、管理、监督和服务工作"⟩
theorem rule_2b4b74dd4243_5 (x : Record) :
    assess check_2b4b74dd4243_5 x = .missing ↔
      x.inScope check_2b4b74dd4243_5.office check_2b4b74dd4243_5.matter = .yes ∧
      allocation check_2b4b74dd4243_5 x = .yes ∧ x.performed check_2b4b74dd4243_5.office check_2b4b74dd4243_5.matter = .no :=
  missing_iff _ _
example : tests check_2b4b74dd4243_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十一条（节选）　县级以上人民政府旅游行政主管部门负责组织编制本行政区域的旅游发展规划。
直接负责事项
-/
def check_2b4b74dd4243_21 : Rule := ⟨.direct, "县级以上人民政府旅游行政主管部门", "组织编制本行政区域的旅游发展规划"⟩
theorem rule_2b4b74dd4243_21 (x : Record) :
    assess check_2b4b74dd4243_21 x = .missing ↔
      x.inScope check_2b4b74dd4243_21.office check_2b4b74dd4243_21.matter = .yes ∧
      allocation check_2b4b74dd4243_21 x = .yes ∧ x.performed check_2b4b74dd4243_21.office check_2b4b74dd4243_21.matter = .no :=
  missing_iff _ _
example : tests check_2b4b74dd4243_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第六条（节选）　省、州（市）无线电管理机构和县级人民政府负责无线电管理工作的机构主管无线电电磁环境保护工作。
直接负责事项
-/
def check_7de1530649c5_6 : Rule := ⟨.direct, "省、州（市）无线电管理机构和县级人民政府", "无线电管理工作的机构主管无线电电磁环境保护工作"⟩
theorem rule_7de1530649c5_6 (x : Record) :
    assess check_7de1530649c5_6 x = .missing ↔
      x.inScope check_7de1530649c5_6.office check_7de1530649c5_6.matter = .yes ∧
      allocation check_7de1530649c5_6 x = .yes ∧ x.performed check_7de1530649c5_6.office check_7de1530649c5_6.matter = .no :=
  missing_iff _ _
example : tests check_7de1530649c5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十条（节选）　省和州（市）无线电监测机构负责无线电电磁环境的监测、评估和电磁兼容分析工作。
直接负责事项
-/
def check_7de1530649c5_10 : Rule := ⟨.direct, "省和州（市）无线电监测机构", "无线电电磁环境的监测、评估和电磁兼容分析工作"⟩
theorem rule_7de1530649c5_10 (x : Record) :
    assess check_7de1530649c5_10 x = .missing ↔
      x.inScope check_7de1530649c5_10.office check_7de1530649c5_10.matter = .yes ∧
      allocation check_7de1530649c5_10 x = .yes ∧ x.performed check_7de1530649c5_10.office check_7de1530649c5_10.matter = .no :=
  missing_iff _ _
example : tests check_7de1530649c5_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第七条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内保护区的监督管理工作。
直接负责事项
-/
def check_073a43434952_7 : Rule := ⟨.direct, "县级以上人民政府林业草原主管部门", "本行政区域内保护区的监督管理工作"⟩
theorem rule_073a43434952_7 (x : Record) :
    assess check_073a43434952_7 x = .missing ↔
      x.inScope check_073a43434952_7.office check_073a43434952_7.matter = .yes ∧
      allocation check_073a43434952_7 x = .yes ∧ x.performed check_073a43434952_7.office check_073a43434952_7.matter = .no :=
  missing_iff _ _
example : tests check_073a43434952_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第五条（节选）　县级以上人民政府住房城乡建设行政主管部门负责城市管理、协调工作。
直接负责事项
-/
def check_1b5e79f708cb_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设行政主管部门", "城市管理、协调工作"⟩
theorem rule_1b5e79f708cb_5 (x : Record) :
    assess check_1b5e79f708cb_5 x = .missing ↔
      x.inScope check_1b5e79f708cb_5.office check_1b5e79f708cb_5.matter = .yes ∧
      allocation check_1b5e79f708cb_5 x = .yes ∧ x.performed check_1b5e79f708cb_5.office check_1b5e79f708cb_5.matter = .no :=
  missing_iff _ _
example : tests check_1b5e79f708cb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四条（节选）　省机构编制管理机关负责全省的机构编制管理工作；
直接负责事项
-/
def check_9e3bf129cc3b_4 : Rule := ⟨.direct, "省机构编制管理机关", "全省的机构编制管理工作"⟩
theorem rule_9e3bf129cc3b_4 (x : Record) :
    assess check_9e3bf129cc3b_4 x = .missing ↔
      x.inScope check_9e3bf129cc3b_4.office check_9e3bf129cc3b_4.matter = .yes ∧
      allocation check_9e3bf129cc3b_4 x = .yes ∧ x.performed check_9e3bf129cc3b_4.office check_9e3bf129cc3b_4.matter = .no :=
  missing_iff _ _
example : tests check_9e3bf129cc3b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域内林地保护、开发利用的管理和监督工作。
直接负责事项
-/
def check_728fa0ad8392_6 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本行政区域内林地保护、开发利用的管理和监督工作"⟩
theorem rule_728fa0ad8392_6 (x : Record) :
    assess check_728fa0ad8392_6 x = .missing ↔
      x.inScope check_728fa0ad8392_6.office check_728fa0ad8392_6.matter = .yes ∧
      allocation check_728fa0ad8392_6 x = .yes ∧ x.performed check_728fa0ad8392_6.office check_728fa0ad8392_6.matter = .no :=
  missing_iff _ _
example : tests check_728fa0ad8392_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_4491ad461c80_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_4491ad461c80_5 (x : Record) :
    assess check_4491ad461c80_5 x = .missing ↔
      x.inScope check_4491ad461c80_5.office check_4491ad461c80_5.matter = .yes ∧
      allocation check_4491ad461c80_5 x = .yes ∧ x.performed check_4491ad461c80_5.office check_4491ad461c80_5.matter = .no :=
  missing_iff _ _
example : tests check_4491ad461c80_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十条（节选）　殡仪馆、火化场等殡葬服务机构负责遗体的运送；
直接负责事项
-/
def check_4491ad461c80_10 : Rule := ⟨.direct, "殡仪馆、火化场等殡葬服务机构", "遗体的运送"⟩
theorem rule_4491ad461c80_10 (x : Record) :
    assess check_4491ad461c80_10 x = .missing ↔
      x.inScope check_4491ad461c80_10.office check_4491ad461c80_10.matter = .yes ∧
      allocation check_4491ad461c80_10 x = .yes ∧ x.performed check_4491ad461c80_10.office check_4491ad461c80_10.matter = .no :=
  missing_iff _ _
example : tests check_4491ad461c80_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第五条（节选）　县级以上发展改革、财政、民政、国土资源、价格、公安、卫生、工商、税务等部门在各自职责范围内，负责民办教育的有关工作。
职责分工事项
-/
def check_3235798723b2_5 : Rule := ⟨.allocated, "县级以上发展改革、财政、民政、国土资源、价格、公安、卫生、工商、税务等部门", "负责民办教育的有关工作"⟩
theorem rule_3235798723b2_5 (x : Record) :
    assess check_3235798723b2_5 x = .missing ↔
      x.inScope check_3235798723b2_5.office check_3235798723b2_5.matter = .yes ∧
      allocation check_3235798723b2_5 x = .yes ∧ x.performed check_3235798723b2_5.office check_3235798723b2_5.matter = .no :=
  missing_iff _ _
example : tests check_3235798723b2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第六条（节选）　发展和改革、工业和信息化、财政、建设规划、国土资源、环境保护、安全生产、公安、气象等有关行政主管部门按照各自职责，共同做好机场保护的相关工作。
职责分工事项
-/
def check_bbc689f75d0d_6 : Rule := ⟨.allocated, "发展和改革、工业和信息化、财政、建设规划、国土资源、环境保护、安全生产、公安、气象等有关行政主管部门", "共同做好机场保护的相关工作"⟩
theorem rule_bbc689f75d0d_6 (x : Record) :
    assess check_bbc689f75d0d_6 x = .missing ↔
      x.inScope check_bbc689f75d0d_6.office check_bbc689f75d0d_6.matter = .yes ∧
      allocation check_bbc689f75d0d_6 x = .yes ∧ x.performed check_bbc689f75d0d_6.office check_bbc689f75d0d_6.matter = .no :=
  missing_iff _ _
example : tests check_bbc689f75d0d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第六条（节选）　县级以上气象主管机构负责组织开展本行政区域内的气候资源探测、调查、评估、区划等工作以及气候可行性论证、气候资源保护和开发利用的服务、指导和监督管理。
直接负责事项
-/
def check_4ee527aa9bcb_6 : Rule := ⟨.direct, "县级以上气象主管机构", "组织开展本行政区域内的气候资源探测、调查、评估、区划等工作以及气候可行性论证、气候资源保护和开发利用的服务、指导和监督管理"⟩
theorem rule_4ee527aa9bcb_6 (x : Record) :
    assess check_4ee527aa9bcb_6 x = .missing ↔
      x.inScope check_4ee527aa9bcb_6.office check_4ee527aa9bcb_6.matter = .yes ∧
      allocation check_4ee527aa9bcb_6 x = .yes ∧ x.performed check_4ee527aa9bcb_6.office check_4ee527aa9bcb_6.matter = .no :=
  missing_iff _ _
example : tests check_4ee527aa9bcb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第六条（节选）　其他有关部门按照各自职责分工，共同做好气象灾害的防御工作。
职责分工事项
-/
def check_f9edccf1ee61_6 : Rule := ⟨.allocated, "其他有关部门", "共同做好气象灾害的防御工作"⟩
theorem rule_f9edccf1ee61_6 (x : Record) :
    assess check_f9edccf1ee61_6 x = .missing ↔
      x.inScope check_f9edccf1ee61_6.office check_f9edccf1ee61_6.matter = .yes ∧
      allocation check_f9edccf1ee61_6 x = .yes ∧ x.performed check_f9edccf1ee61_6.office check_f9edccf1ee61_6.matter = .no :=
  missing_iff _ _
example : tests check_f9edccf1ee61_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第九条（节选）　省法制宣传教育主管机关负责组织编定全省统一的法制宣传教材。
直接负责事项
-/
def check_1b19e59470e3_9 : Rule := ⟨.direct, "省法制宣传教育主管机关", "组织编定全省统一的法制宣传教材"⟩
theorem rule_1b19e59470e3_9 (x : Record) :
    assess check_1b19e59470e3_9 x = .missing ↔
      x.inScope check_1b19e59470e3_9.office check_1b19e59470e3_9.matter = .yes ∧
      allocation check_1b19e59470e3_9 x = .yes ∧ x.performed check_1b19e59470e3_9.office check_1b19e59470e3_9.matter = .no :=
  missing_iff _ _
example : tests check_1b19e59470e3_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第七条（节选）　州（市）、县（市、区）人民政府及有关部门负责组织流动人口社会信息采集等工作。
直接负责事项
-/
def check_9b5ad3b45515_7 : Rule := ⟨.direct, "州（市）、县（市、区）人民政府及有关部门", "组织流动人口社会信息采集等工作"⟩
theorem rule_9b5ad3b45515_7 (x : Record) :
    assess check_9b5ad3b45515_7 x = .missing ↔
      x.inScope check_9b5ad3b45515_7.office check_9b5ad3b45515_7.matter = .yes ∧
      allocation check_9b5ad3b45515_7 x = .yes ∧ x.performed check_9b5ad3b45515_7.office check_9b5ad3b45515_7.matter = .no :=
  missing_iff _ _
example : tests check_9b5ad3b45515_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第四条（节选）　县级以上人民政府测绘地理信息主管部门负责本行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_b472300564e1_4 : Rule := ⟨.direct, "县级以上人民政府测绘地理信息主管部门", "本行政区域内测绘工作的统一监督管理"⟩
theorem rule_b472300564e1_4 (x : Record) :
    assess check_b472300564e1_4 x = .missing ↔
      x.inScope check_b472300564e1_4.office check_b472300564e1_4.matter = .yes ∧
      allocation check_b472300564e1_4 x = .yes ∧ x.performed check_b472300564e1_4.office check_b472300564e1_4.matter = .no :=
  missing_iff _ _
example : tests check_b472300564e1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十一条（节选）　省人民政府测绘地理信息主管部门负责管理省级基础测绘。
直接负责事项
-/
def check_b472300564e1_11 : Rule := ⟨.direct, "省人民政府测绘地理信息主管部门", "管理省级基础测绘"⟩
theorem rule_b472300564e1_11 (x : Record) :
    assess check_b472300564e1_11 x = .missing ↔
      x.inScope check_b472300564e1_11.office check_b472300564e1_11.matter = .yes ∧
      allocation check_b472300564e1_11 x = .yes ∧ x.performed check_b472300564e1_11.office check_b472300564e1_11.matter = .no :=
  missing_iff _ _
example : tests check_b472300564e1_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十二条（节选）　州（市）、县（市、区）测绘地理信息主管部门负责管理本级基础测绘。
直接负责事项
-/
def check_b472300564e1_12 : Rule := ⟨.direct, "州（市）、县（市、区）测绘地理信息主管部门", "管理本级基础测绘"⟩
theorem rule_b472300564e1_12 (x : Record) :
    assess check_b472300564e1_12 x = .missing ↔
      x.inScope check_b472300564e1_12.office check_b472300564e1_12.matter = .yes ∧
      allocation check_b472300564e1_12 x = .yes ∧ x.performed check_b472300564e1_12.office check_b472300564e1_12.matter = .no :=
  missing_iff _ _
example : tests check_b472300564e1_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第六条（节选）　县级以上工业经济行政主管部门负责组织、协调本行政区域内的清洁生产促进工作。
直接负责事项
-/
def check_a63e96a1814e_6 : Rule := ⟨.direct, "县级以上工业经济行政主管部门", "组织、协调本行政区域内的清洁生产促进工作"⟩
theorem rule_a63e96a1814e_6 (x : Record) :
    assess check_a63e96a1814e_6 x = .missing ↔
      x.inScope check_a63e96a1814e_6.office check_a63e96a1814e_6.matter = .yes ∧
      allocation check_a63e96a1814e_6 x = .yes ∧ x.performed check_a63e96a1814e_6.office check_a63e96a1814e_6.matter = .no :=
  missing_iff _ _
example : tests check_a63e96a1814e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第五条（节选）　其他有关部门按照各自职责做好渔业管理工作。
职责分工事项
-/
def check_2d2efe5c1d31_5 : Rule := ⟨.allocated, "其他有关部门", "做好渔业管理工作"⟩
theorem rule_2d2efe5c1d31_5 (x : Record) :
    assess check_2d2efe5c1d31_5 x = .missing ↔
      x.inScope check_2d2efe5c1d31_5.office check_2d2efe5c1d31_5.matter = .yes ∧
      allocation check_2d2efe5c1d31_5 x = .yes ∧ x.performed check_2d2efe5c1d31_5.office check_2d2efe5c1d31_5.matter = .no :=
  missing_iff _ _
example : tests check_2d2efe5c1d31_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十九条（节选）　昆明市滇池管理部门负责滇池防汛、水量调配、水位调控及其设施运行维护；
直接负责事项
-/
def check_d6c95ee6fdca_49 : Rule := ⟨.direct, "昆明市滇池管理部门", "滇池防汛、水量调配、水位调控及其设施运行维护"⟩
theorem rule_d6c95ee6fdca_49 (x : Record) :
    assess check_d6c95ee6fdca_49 x = .missing ↔
      x.inScope check_d6c95ee6fdca_49.office check_d6c95ee6fdca_49.matter = .yes ∧
      allocation check_d6c95ee6fdca_49 x = .yes ∧ x.performed check_d6c95ee6fdca_49.office check_d6c95ee6fdca_49.matter = .no :=
  missing_iff _ _
example : tests check_d6c95ee6fdca_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第六条（节选）　县级以上人民政府国土资源、环境保护、住房城乡建设、公安、工商等有关部门按照各自职责，做好澄江化石地保护管理的有关工作。
职责分工事项
-/
def check_f3783eef4937_6 : Rule := ⟨.allocated, "县级以上人民政府国土资源、环境保护、住房城乡建设、公安、工商等有关部门", "做好澄江化石地保护管理的有关工作"⟩
theorem rule_f3783eef4937_6 (x : Record) :
    assess check_f3783eef4937_6 x = .missing ↔
      x.inScope check_f3783eef4937_6.office check_f3783eef4937_6.matter = .yes ∧
      allocation check_f3783eef4937_6 x = .yes ∧ x.performed check_f3783eef4937_6.office check_f3783eef4937_6.matter = .no :=
  missing_iff _ _
example : tests check_f3783eef4937_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第九条（节选）　牛栏江流域县（市、区）人民政府负责具体保护工作。
直接负责事项
-/
def check_2acda9c27ecf_9 : Rule := ⟨.direct, "牛栏江流域县（市、区）人民政府", "具体保护工作"⟩
theorem rule_2acda9c27ecf_9 (x : Record) :
    assess check_2acda9c27ecf_9 x = .missing ↔
      x.inScope check_2acda9c27ecf_9.office check_2acda9c27ecf_9.matter = .yes ∧
      allocation check_2acda9c27ecf_9 x = .yes ∧ x.performed check_2acda9c27ecf_9.office check_2acda9c27ecf_9.matter = .no :=
  missing_iff _ _
example : tests check_2acda9c27ecf_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十四条（节选）　省人民政府水行政主管部门负责牛栏江流域水资源保护的监督管理工作；
直接负责事项
-/
def check_2acda9c27ecf_14 : Rule := ⟨.direct, "省人民政府水行政主管部门", "牛栏江流域水资源保护的监督管理工作"⟩
theorem rule_2acda9c27ecf_14 (x : Record) :
    assess check_2acda9c27ecf_14 x = .missing ↔
      x.inScope check_2acda9c27ecf_14.office check_2acda9c27ecf_14.matter = .yes ∧
      allocation check_2acda9c27ecf_14 x = .yes ∧ x.performed check_2acda9c27ecf_14.office check_2acda9c27ecf_14.matter = .no :=
  missing_iff _ _
example : tests check_2acda9c27ecf_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十六条（节选）　省、州（市）人民政府生态环境主管部门负责本行政区域内生态环境信息依法披露的组织实施和监督管理。
直接负责事项
-/
def check_7c44ac69deaa_66 : Rule := ⟨.direct, "省、州（市）人民政府生态环境主管部门", "本行政区域内生态环境信息依法披露的组织实施和监督管理"⟩
theorem rule_7c44ac69deaa_66 (x : Record) :
    assess check_7c44ac69deaa_66 x = .missing ↔
      x.inScope check_7c44ac69deaa_66.office check_7c44ac69deaa_66.matter = .yes ∧
      allocation check_7c44ac69deaa_66 x = .yes ∧ x.performed check_7c44ac69deaa_66.office check_7c44ac69deaa_66.matter = .no :=
  missing_iff _ _
example : tests check_7c44ac69deaa_66 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十四条（节选）　劳动保障行政部门、地方税务机关、财政部门、审计机关、监察机关应当按照各自的职责分工，共同做好社会保险费征缴监督检查工作。
职责分工事项
-/
def check_86cf78450574_24 : Rule := ⟨.allocated, "劳动保障行政部门、地方税务机关、财政部门、审计机关、监察机关", "共同做好社会保险费征缴监督检查工作"⟩
theorem rule_86cf78450574_24 (x : Record) :
    assess check_86cf78450574_24 x = .missing ↔
      x.inScope check_86cf78450574_24.office check_86cf78450574_24.matter = .yes ∧
      allocation check_86cf78450574_24 x = .yes ∧ x.performed check_86cf78450574_24.office check_86cf78450574_24.matter = .no :=
  missing_iff _ _
example : tests check_86cf78450574_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十八条（节选）　环境保护、人口与计划生育、医疗卫生、地震和气象等部门应当按照各自的职责，做好环境保护、优生优育、医疗保健和防灾减灾等方面的科普工作。
职责分工事项
-/
def check_38bcbcf0f3e8_18 : Rule := ⟨.allocated, "环境保护、人口与计划生育、医疗卫生、地震和气象等部门", "做好环境保护、优生优育、医疗保健和防灾减灾等方面的科普工作"⟩
theorem rule_38bcbcf0f3e8_18 (x : Record) :
    assess check_38bcbcf0f3e8_18 x = .missing ↔
      x.inScope check_38bcbcf0f3e8_18.office check_38bcbcf0f3e8_18.matter = .yes ∧
      allocation check_38bcbcf0f3e8_18 x = .yes ∧ x.performed check_38bcbcf0f3e8_18.office check_38bcbcf0f3e8_18.matter = .no :=
  missing_iff _ _
example : tests check_38bcbcf0f3e8_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责做好科学技术进步的相关工作。
职责分工事项
-/
def check_44be6c3b5df0_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好科学技术进步的相关工作"⟩
theorem rule_44be6c3b5df0_5 (x : Record) :
    assess check_44be6c3b5df0_5 x = .missing ↔
      x.inScope check_44be6c3b5df0_5.office check_44be6c3b5df0_5.matter = .yes ∧
      allocation check_44be6c3b5df0_5 x = .yes ∧ x.performed check_44be6c3b5df0_5.office check_44be6c3b5df0_5.matter = .no :=
  missing_iff _ _
example : tests check_44be6c3b5df0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十一条（节选）　省人民政府负责建立全省应急平台体系和统一的数据库；
直接负责事项
-/
def check_52075afc5d6d_21 : Rule := ⟨.direct, "省人民政府", "建立全省应急平台体系和统一的数据库"⟩
theorem rule_52075afc5d6d_21 (x : Record) :
    assess check_52075afc5d6d_21 x = .missing ↔
      x.inScope check_52075afc5d6d_21.office check_52075afc5d6d_21.matter = .yes ∧
      allocation check_52075afc5d6d_21 x = .yes ∧ x.performed check_52075afc5d6d_21.office check_52075afc5d6d_21.matter = .no :=
  missing_iff _ _
example : tests check_52075afc5d6d_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第五条（节选）　纳西族聚居的县级以上人民政府文化和旅游行政部门负责本行政区域内纳西族东巴文化的保护工作。
直接负责事项
-/
def check_74fbb3b67dc7_5 : Rule := ⟨.direct, "纳西族聚居的县级以上人民政府文化和旅游行政部门", "本行政区域内纳西族东巴文化的保护工作"⟩
theorem rule_74fbb3b67dc7_5 (x : Record) :
    assess check_74fbb3b67dc7_5 x = .missing ↔
      x.inScope check_74fbb3b67dc7_5.office check_74fbb3b67dc7_5.matter = .yes ∧
      allocation check_74fbb3b67dc7_5 x = .yes ∧ x.performed check_74fbb3b67dc7_5.office check_74fbb3b67dc7_5.matter = .no :=
  missing_iff _ _
example : tests check_74fbb3b67dc7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第四条（节选）　其他部门按照各自职责管理相关的职业技能鉴定工作。
职责分工事项
-/
def check_e4a7f96d9fec_4 : Rule := ⟨.allocated, "其他部门", "管理相关的职业技能鉴定工作"⟩
theorem rule_e4a7f96d9fec_4 (x : Record) :
    assess check_e4a7f96d9fec_4 x = .missing ↔
      x.inScope check_e4a7f96d9fec_4.office check_e4a7f96d9fec_4.matter = .yes ∧
      allocation check_e4a7f96d9fec_4 x = .yes ∧ x.performed check_e4a7f96d9fec_4.office check_e4a7f96d9fec_4.matter = .no :=
  missing_iff _ _
example : tests check_e4a7f96d9fec_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第八条（节选）　自然保护区的管理机构负责自然保护区的具体管理工作。
直接负责事项
-/
def check_8c9a3280ebba_8 : Rule := ⟨.direct, "自然保护区的管理机构", "自然保护区的具体管理工作"⟩
theorem rule_8c9a3280ebba_8 (x : Record) :
    assess check_8c9a3280ebba_8 x = .missing ↔
      x.inScope check_8c9a3280ebba_8.office check_8c9a3280ebba_8.matter = .yes ∧
      allocation check_8c9a3280ebba_8 x = .yes ∧ x.performed check_8c9a3280ebba_8.office check_8c9a3280ebba_8.matter = .no :=
  missing_iff _ _
example : tests check_8c9a3280ebba_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十四条（节选）　省人民政府水行政主管部门和质量技术监督行政主管部门负责指导行业用水定额的制定并组织实施。
直接负责事项
-/
def check_61bb90e5f8bb_14 : Rule := ⟨.direct, "省人民政府水行政主管部门和质量技术监督行政主管部门", "指导行业用水定额的制定并组织实施"⟩
theorem rule_61bb90e5f8bb_14 (x : Record) :
    assess check_61bb90e5f8bb_14 x = .missing ↔
      x.inScope check_61bb90e5f8bb_14.office check_61bb90e5f8bb_14.matter = .yes ∧
      allocation check_61bb90e5f8bb_14 x = .yes ∧ x.performed check_61bb90e5f8bb_14.office check_61bb90e5f8bb_14.matter = .no :=
  missing_iff _ _
example : tests check_61bb90e5f8bb_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第三条（节选）　计划、科技、建设、环保、农业、质量技术监督、统计等行政管理部门和有关行业管理部门应当按照各自职责，做好节能监督管理工作。
职责分工事项
-/
def check_cd5dce7ffe4d_3 : Rule := ⟨.allocated, "计划、科技、建设、环保、农业、质量技术监督、统计等行政管理部门和有关行业管理部门", "做好节能监督管理工作"⟩
theorem rule_cd5dce7ffe4d_3 (x : Record) :
    assess check_cd5dce7ffe4d_3 x = .missing ↔
      x.inScope check_cd5dce7ffe4d_3.office check_cd5dce7ffe4d_3.matter = .yes ∧
      allocation check_cd5dce7ffe4d_3 x = .yes ∧ x.performed check_cd5dce7ffe4d_3.office check_cd5dce7ffe4d_3.matter = .no :=
  missing_iff _ _
example : tests check_cd5dce7ffe4d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第七条（节选）　农业、林业、科技等有关行政主管部门按照各自职责，做好花卉产业发展的相关工作。
职责分工事项
-/
def check_a9c82b6ba4c4_7 : Rule := ⟨.allocated, "农业、林业、科技等有关行政主管部门", "做好花卉产业发展的相关工作"⟩
theorem rule_a9c82b6ba4c4_7 (x : Record) :
    assess check_a9c82b6ba4c4_7 x = .missing ↔
      x.inScope check_a9c82b6ba4c4_7.office check_a9c82b6ba4c4_7.matter = .yes ∧
      allocation check_a9c82b6ba4c4_7 x = .yes ∧ x.performed check_a9c82b6ba4c4_7.office check_a9c82b6ba4c4_7.matter = .no :=
  missing_iff _ _
example : tests check_a9c82b6ba4c4_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第五条（节选）　省住房城乡建设主管部门负责综合协调、监督指导全省违法建筑处置工作。
直接负责事项
-/
def check_4ed51133e6c5_5 : Rule := ⟨.direct, "省住房城乡建设主管部门", "综合协调、监督指导全省违法建筑处置工作"⟩
theorem rule_4ed51133e6c5_5 (x : Record) :
    assess check_4ed51133e6c5_5 x = .missing ↔
      x.inScope check_4ed51133e6c5_5.office check_4ed51133e6c5_5.matter = .yes ∧
      allocation check_4ed51133e6c5_5 x = .yes ∧ x.performed check_4ed51133e6c5_5.office check_4ed51133e6c5_5.matter = .no :=
  missing_iff _ _
example : tests check_4ed51133e6c5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_3448b42a8954_5 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_3448b42a8954_5 (x : Record) :
    assess check_3448b42a8954_5 x = .missing ↔
      x.inScope check_3448b42a8954_5.office check_3448b42a8954_5.matter = .yes ∧
      allocation check_3448b42a8954_5 x = .yes ∧ x.performed check_3448b42a8954_5.office check_3448b42a8954_5.matter = .no :=
  missing_iff _ _
example : tests check_3448b42a8954_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十条（节选）　州（市）和县级道路运输管理机构负责对营运车辆、教练车进行年度审验。
直接负责事项
-/
def check_6110da471c08_10 : Rule := ⟨.direct, "州（市）和县级道路运输管理机构", "对营运车辆、教练车进行年度审验"⟩
theorem rule_6110da471c08_10 (x : Record) :
    assess check_6110da471c08_10 x = .missing ↔
      x.inScope check_6110da471c08_10.office check_6110da471c08_10.matter = .yes ∧
      allocation check_6110da471c08_10 x = .yes ∧ x.performed check_6110da471c08_10.office check_6110da471c08_10.matter = .no :=
  missing_iff _ _
example : tests check_6110da471c08_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第三条（节选）　省、州（市）邮政管理机构负责本行政区域内邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_5332dcce0624_3 : Rule := ⟨.direct, "省、州（市）邮政管理机构", "本行政区域内邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_5332dcce0624_3 (x : Record) :
    assess check_5332dcce0624_3 x = .missing ↔
      x.inScope check_5332dcce0624_3.office check_5332dcce0624_3.matter = .yes ∧
      allocation check_5332dcce0624_3 x = .yes ∧ x.performed check_5332dcce0624_3.office check_5332dcce0624_3.matter = .no :=
  missing_iff _ _
example : tests check_5332dcce0624_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第五条（节选）　省人民政府有关部门按照各自职责依法做好入湖河道保护治理工作。
职责分工事项
-/
def check_4579c6346962_5 : Rule := ⟨.allocated, "省人民政府有关部门", "依法做好入湖河道保护治理工作"⟩
theorem rule_4579c6346962_5 (x : Record) :
    assess check_4579c6346962_5 x = .missing ↔
      x.inScope check_4579c6346962_5.office check_4579c6346962_5.matter = .yes ∧
      allocation check_4579c6346962_5 x = .yes ∧ x.performed check_4579c6346962_5.office check_4579c6346962_5.matter = .no :=
  missing_iff _ _
example : tests check_4579c6346962_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第六条（节选）　发展改革、财政、自然资源、住房城乡建设、交通运输、农业农村、林草、城市管理等有关部门按照各自职责做好入湖河道保护治理相关工作。
职责分工事项
-/
def check_4579c6346962_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源、住房城乡建设、交通运输、农业农村、林草、城市管理等有关部门", "做好入湖河道保护治理相关工作"⟩
theorem rule_4579c6346962_6 (x : Record) :
    assess check_4579c6346962_6 x = .missing ↔
      x.inScope check_4579c6346962_6.office check_4579c6346962_6.matter = .yes ∧
      allocation check_4579c6346962_6 x = .yes ∧ x.performed check_4579c6346962_6.office check_4579c6346962_6.matter = .no :=
  missing_iff _ _
example : tests check_4579c6346962_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第六条（节选）　铁路沿线县级以上人民政府自然资源、生态环境、住房城乡建设、农业农村、水行政、应急管理、卫生健康、林草、城市管理等有关部门应当按照各自职责，依法做好保障铁路安全的有关工作。
职责分工事项
-/
def check_89d26a5e34bd_6 : Rule := ⟨.allocated, "铁路沿线县级以上人民政府自然资源、生态环境、住房城乡建设、农业农村、水行政、应急管理、卫生健康、林草、城市管理等有关部门", "依法做好保障铁路安全的有关工作"⟩
theorem rule_89d26a5e34bd_6 (x : Record) :
    assess check_89d26a5e34bd_6 x = .missing ↔
      x.inScope check_89d26a5e34bd_6.office check_89d26a5e34bd_6.matter = .yes ∧
      allocation check_89d26a5e34bd_6 x = .yes ∧ x.performed check_89d26a5e34bd_6.office check_89d26a5e34bd_6.matter = .no :=
  missing_iff _ _
example : tests check_89d26a5e34bd_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第九条（节选）　接到报告的铁路运输企业、接到举报的部门应当根据各自职责及时处理。
职责分工事项
-/
def check_89d26a5e34bd_9 : Rule := ⟨.allocated, "接到报告的铁路运输企业、接到举报的部门", "及时处理"⟩
theorem rule_89d26a5e34bd_9 (x : Record) :
    assess check_89d26a5e34bd_9 x = .missing ↔
      x.inScope check_89d26a5e34bd_9.office check_89d26a5e34bd_9.matter = .yes ∧
      allocation check_89d26a5e34bd_9 x = .yes ∧ x.performed check_89d26a5e34bd_9.office check_89d26a5e34bd_9.matter = .no :=
  missing_iff _ _
example : tests check_89d26a5e34bd_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二条（节选）　县级以上人民政府建设行政主管部门和气象、电信、运输、电力、物资供应等有关部门按照各自的职责，负责有关的防洪工作。
职责分工事项
-/
def check_2ad8874db37a_2 : Rule := ⟨.allocated, "县级以上人民政府建设行政主管部门和气象、电信、运输、电力、物资供应等有关部门", "负责有关的防洪工作"⟩
theorem rule_2ad8874db37a_2 (x : Record) :
    assess check_2ad8874db37a_2 x = .missing ↔
      x.inScope check_2ad8874db37a_2.office check_2ad8874db37a_2.matter = .yes ∧
      allocation check_2ad8874db37a_2 x = .yes ∧ x.performed check_2ad8874db37a_2.office check_2ad8874db37a_2.matter = .no :=
  missing_iff _ _
example : tests check_2ad8874db37a_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十五条（节选）　省地震工作主管部门负责审定国务院地震工作主管部门审定以外的地震安全性评价报告。
直接负责事项
-/
def check_d4cbab675a47_25 : Rule := ⟨.direct, "省地震工作主管部门", "审定国务院地震工作主管部门审定以外的地震安全性评价报告"⟩
theorem rule_d4cbab675a47_25 (x : Record) :
    assess check_d4cbab675a47_25 x = .missing ↔
      x.inScope check_d4cbab675a47_25.office check_d4cbab675a47_25.matter = .yes ∧
      allocation check_d4cbab675a47_25 x = .yes ∧ x.performed check_d4cbab675a47_25.office check_d4cbab675a47_25.matter = .no :=
  missing_iff _ _
example : tests check_d4cbab675a47_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第五条（节选）　县级以上人民政府文化行政主管部门负责本行政区域内非物质文化遗产的保护工作。
直接负责事项
-/
def check_f5ea3bef7e3b_5 : Rule := ⟨.direct, "县级以上人民政府文化行政主管部门", "本行政区域内非物质文化遗产的保护工作"⟩
theorem rule_f5ea3bef7e3b_5 (x : Record) :
    assess check_f5ea3bef7e3b_5 x = .missing ↔
      x.inScope check_f5ea3bef7e3b_5.office check_f5ea3bef7e3b_5.matter = .yes ∧
      allocation check_f5ea3bef7e3b_5 x = .yes ∧ x.performed check_f5ea3bef7e3b_5.office check_f5ea3bef7e3b_5.matter = .no :=
  missing_iff _ _
example : tests check_f5ea3bef7e3b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第六条（节选）　价格、审计、监察等有关部门应当按照各自职责，做好非税收入的监督管理工作。
职责分工事项
-/
def check_177328e32259_6 : Rule := ⟨.allocated, "价格、审计、监察等有关部门", "做好非税收入的监督管理工作"⟩
theorem rule_177328e32259_6 (x : Record) :
    assess check_177328e32259_6 x = .missing ↔
      x.inScope check_177328e32259_6.office check_177328e32259_6.matter = .yes ∧
      allocation check_177328e32259_6 x = .yes ∧ x.performed check_177328e32259_6.office check_177328e32259_6.matter = .no :=
  missing_iff _ _
example : tests check_177328e32259_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十四条（节选）　县级以上人民政府财政部门负责非税收入票据的管理工作。
直接负责事项
-/
def check_177328e32259_24 : Rule := ⟨.direct, "县级以上人民政府财政部门", "非税收入票据的管理工作"⟩
theorem rule_177328e32259_24 (x : Record) :
    assess check_177328e32259_24 x = .missing ↔
      x.inScope check_177328e32259_24.office check_177328e32259_24.matter = .yes ∧
      allocation check_177328e32259_24 x = .yes ∧ x.performed check_177328e32259_24.office check_177328e32259_24.matter = .no :=
  missing_iff _ _
example : tests check_177328e32259_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第四条（节选）　省风景名胜区主管部门负责全省风景名胜区的监督管理工作。
直接负责事项
-/
def check_4527826d65d0_4 : Rule := ⟨.direct, "省风景名胜区主管部门", "全省风景名胜区的监督管理工作"⟩
theorem rule_4527826d65d0_4 (x : Record) :
    assess check_4527826d65d0_4 x = .missing ↔
      x.inScope check_4527826d65d0_4.office check_4527826d65d0_4.matter = .yes ∧
      allocation check_4527826d65d0_4 x = .yes ∧ x.performed check_4527826d65d0_4.office check_4527826d65d0_4.matter = .no :=
  missing_iff _ _
example : tests check_4527826d65d0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
