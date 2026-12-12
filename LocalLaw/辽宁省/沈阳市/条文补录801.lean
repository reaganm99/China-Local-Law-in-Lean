import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第三条（节选）　市人民政府负责本市行政区域内历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_cdd50cb917f6_3 : Rule := ⟨.direct, "市人民政府", "本市行政区域内历史文化名城的保护和监督管理工作"⟩
theorem rule_cdd50cb917f6_3 (x : Record) :
    assess check_cdd50cb917f6_3 x = .missing ↔
      x.inScope check_cdd50cb917f6_3.office check_cdd50cb917f6_3.matter = .yes ∧
      allocation check_cdd50cb917f6_3 x = .yes ∧ x.performed check_cdd50cb917f6_3.office check_cdd50cb917f6_3.matter = .no :=
  missing_iff _ _
example : tests check_cdd50cb917f6_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三条（节选）　市和区、县（市）财政、人力资源社会保障、发展改革、规划国土、建设、公安、交通、文化、卫生、体育、司法等行政部门按照各自的职责，做好义务教育的相关实施工作。
职责分工事项
-/
def check_2f77d31f0e78_3 : Rule := ⟨.allocated, "市和区、县（市）财政、人力资源社会保障、发展改革、规划国土、建设、公安、交通、文化、卫生、体育、司法等行政部门", "做好义务教育的相关实施工作"⟩
theorem rule_2f77d31f0e78_3 (x : Record) :
    assess check_2f77d31f0e78_3 x = .missing ↔
      x.inScope check_2f77d31f0e78_3.office check_2f77d31f0e78_3.matter = .yes ∧
      allocation check_2f77d31f0e78_3 x = .yes ∧ x.performed check_2f77d31f0e78_3.office check_2f77d31f0e78_3.matter = .no :=
  missing_iff _ _
example : tests check_2f77d31f0e78_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五条（节选）　市和区、县（市）营商环境建设主管部门负责统筹推动、组织协调、监督指导本行政区域内优化营商环境工作。
直接负责事项
-/
def check_1374f146715e_5 : Rule := ⟨.direct, "市和区、县（市）营商环境建设主管部门", "统筹推动、组织协调、监督指导本行政区域内优化营商环境工作"⟩
theorem rule_1374f146715e_5 (x : Record) :
    assess check_1374f146715e_5 x = .missing ↔
      x.inScope check_1374f146715e_5.office check_1374f146715e_5.matter = .yes ∧
      allocation check_1374f146715e_5 x = .yes ∧ x.performed check_1374f146715e_5.office check_1374f146715e_5.matter = .no :=
  missing_iff _ _
example : tests check_1374f146715e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第四条（节选）　市和区、县（市）中小企业主管部门负责对中小企业的综合协调、指导和服务工作；
直接负责事项
-/
def check_47043b4c55d2_4 : Rule := ⟨.direct, "市和区、县（市）中小企业主管部门", "对中小企业的综合协调、指导和服务工作"⟩
theorem rule_47043b4c55d2_4 (x : Record) :
    assess check_47043b4c55d2_4 x = .missing ↔
      x.inScope check_47043b4c55d2_4.office check_47043b4c55d2_4.matter = .yes ∧
      allocation check_47043b4c55d2_4 x = .yes ∧ x.performed check_47043b4c55d2_4.office check_47043b4c55d2_4.matter = .no :=
  missing_iff _ _
example : tests check_47043b4c55d2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第四条（节选）　市体育主管部门负责指导、协调和监督本市行政区域内公共体育设施的建设和管理。
直接负责事项
-/
def check_e2642e249346_4 : Rule := ⟨.direct, "市体育主管部门", "指导、协调和监督本市行政区域内公共体育设施的建设和管理"⟩
theorem rule_e2642e249346_4 (x : Record) :
    assess check_e2642e249346_4 x = .missing ↔
      x.inScope check_e2642e249346_4.office check_e2642e249346_4.matter = .yes ∧
      allocation check_e2642e249346_4 x = .yes ∧ x.performed check_e2642e249346_4.office check_e2642e249346_4.matter = .no :=
  missing_iff _ _
example : tests check_e2642e249346_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第四条（节选）　规划、建设、土地、公安、水利、工商等有关部门应当按照各自职责，做好公路路政管理的有关工作。
职责分工事项
-/
def check_1dd93ce1ee1b_4 : Rule := ⟨.allocated, "规划、建设、土地、公安、水利、工商等有关部门", "做好公路路政管理的有关工作"⟩
theorem rule_1dd93ce1ee1b_4 (x : Record) :
    assess check_1dd93ce1ee1b_4 x = .missing ↔
      x.inScope check_1dd93ce1ee1b_4.office check_1dd93ce1ee1b_4.matter = .yes ∧
      allocation check_1dd93ce1ee1b_4 x = .yes ∧ x.performed check_1dd93ce1ee1b_4.office check_1dd93ce1ee1b_4.matter = .no :=
  missing_iff _ _
example : tests check_1dd93ce1ee1b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第四条（节选）　发展改革、经济和信息化、公安、财政、规划、环保、城管、行政执法、房产、服务业、工商、税务等部门应当按照各自职责，做好再生资源回收利用的相关管理工作。
职责分工事项
-/
def check_66861cdfde92_4 : Rule := ⟨.allocated, "发展改革、经济和信息化、公安、财政、规划、环保、城管、行政执法、房产、服务业、工商、税务等部门", "做好再生资源回收利用的相关管理工作"⟩
theorem rule_66861cdfde92_4 (x : Record) :
    assess check_66861cdfde92_4 x = .missing ↔
      x.inScope check_66861cdfde92_4.office check_66861cdfde92_4.matter = .yes ∧
      allocation check_66861cdfde92_4 x = .yes ∧ x.performed check_66861cdfde92_4.office check_66861cdfde92_4.matter = .no :=
  missing_iff _ _
example : tests check_66861cdfde92_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第四条（节选）　市和区、县（市）人民政府水行政主管部门负责本行政区域内农田水利设施的管理和监督工作。
直接负责事项
-/
def check_3bf5821a4a0a_4 : Rule := ⟨.direct, "市和区、县（市）人民政府水行政主管部门", "本行政区域内农田水利设施的管理和监督工作"⟩
theorem rule_3bf5821a4a0a_4 (x : Record) :
    assess check_3bf5821a4a0a_4 x = .missing ↔
      x.inScope check_3bf5821a4a0a_4.office check_3bf5821a4a0a_4.matter = .yes ∧
      allocation check_3bf5821a4a0a_4 x = .yes ∧ x.performed check_3bf5821a4a0a_4.office check_3bf5821a4a0a_4.matter = .no :=
  missing_iff _ _
example : tests check_3bf5821a4a0a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第三条（节选）　市和区、县（市）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_37542dca459f_3 : Rule := ⟨.direct, "市和区、县（市）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_37542dca459f_3 (x : Record) :
    assess check_37542dca459f_3 x = .missing ↔
      x.inScope check_37542dca459f_3.office check_37542dca459f_3.matter = .yes ∧
      allocation check_37542dca459f_3 x = .yes ∧ x.performed check_37542dca459f_3.office check_37542dca459f_3.matter = .no :=
  missing_iff _ _
example : tests check_37542dca459f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四条（节选）　市建设主管部门负责地铁建设的监督管理。
直接负责事项
-/
def check_7cf88e5d32b3_4 : Rule := ⟨.direct, "市建设主管部门", "地铁建设的监督管理"⟩
theorem rule_7cf88e5d32b3_4 (x : Record) :
    assess check_7cf88e5d32b3_4 x = .missing ↔
      x.inScope check_7cf88e5d32b3_4.office check_7cf88e5d32b3_4.matter = .yes ∧
      allocation check_7cf88e5d32b3_4 x = .yes ∧ x.performed check_7cf88e5d32b3_4.office check_7cf88e5d32b3_4.matter = .no :=
  missing_iff _ _
example : tests check_7cf88e5d32b3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第四条（节选）　市城市供水主管部门负责本市行政区域内的城市供水、用水、节水监督管理工作。
直接负责事项
-/
def check_f2d8f4d6441a_4 : Rule := ⟨.direct, "市城市供水主管部门", "本市行政区域内的城市供水、用水、节水监督管理工作"⟩
theorem rule_f2d8f4d6441a_4 (x : Record) :
    assess check_f2d8f4d6441a_4 x = .missing ↔
      x.inScope check_f2d8f4d6441a_4.office check_f2d8f4d6441a_4.matter = .yes ∧
      allocation check_f2d8f4d6441a_4 x = .yes ∧ x.performed check_f2d8f4d6441a_4.office check_f2d8f4d6441a_4.matter = .no :=
  missing_iff _ _
example : tests check_f2d8f4d6441a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四条（节选）　市和区、县（市）交通主管部门负责组织领导本区域内公共汽车客运的管理工作。
直接负责事项
-/
def check_d2495461dbe2_4 : Rule := ⟨.direct, "市和区、县（市）交通主管部门", "组织领导本区域内公共汽车客运的管理工作"⟩
theorem rule_d2495461dbe2_4 (x : Record) :
    assess check_d2495461dbe2_4 x = .missing ↔
      x.inScope check_d2495461dbe2_4.office check_d2495461dbe2_4.matter = .yes ∧
      allocation check_d2495461dbe2_4 x = .yes ∧ x.performed check_d2495461dbe2_4.office check_d2495461dbe2_4.matter = .no :=
  missing_iff _ _
example : tests check_d2495461dbe2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第六条（节选）　市和区、县（市）建设主管部门负责城市地下空间开发利用的综合协调、统筹推进、信息管理和工程建设监督管理工作。
直接负责事项
-/
def check_bb6f50f8b131_6 : Rule := ⟨.direct, "市和区、县（市）建设主管部门", "城市地下空间开发利用的综合协调、统筹推进、信息管理和工程建设监督管理工作"⟩
theorem rule_bb6f50f8b131_6 (x : Record) :
    assess check_bb6f50f8b131_6 x = .missing ↔
      x.inScope check_bb6f50f8b131_6.office check_bb6f50f8b131_6.matter = .yes ∧
      allocation check_bb6f50f8b131_6 x = .yes ∧ x.performed check_bb6f50f8b131_6.office check_bb6f50f8b131_6.matter = .no :=
  missing_iff _ _
example : tests check_bb6f50f8b131_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三条（节选）　区、县（市）市容和环境卫生主管部门负责本辖区内市容和环境卫生的管理工作。
直接负责事项
-/
def check_2f130a0cf90e_3 : Rule := ⟨.direct, "区、县（市）市容和环境卫生主管部门", "本辖区内市容和环境卫生的管理工作"⟩
theorem rule_2f130a0cf90e_3 (x : Record) :
    assess check_2f130a0cf90e_3 x = .missing ↔
      x.inScope check_2f130a0cf90e_3.office check_2f130a0cf90e_3.matter = .yes ∧
      allocation check_2f130a0cf90e_3 x = .yes ∧ x.performed check_2f130a0cf90e_3.office check_2f130a0cf90e_3.matter = .no :=
  missing_iff _ _
example : tests check_2f130a0cf90e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第六条（节选）　区、县（市）建设主管部门负责本行政区域内城建档案的管理工作。
直接负责事项
-/
def check_0567c9cbefc0_6 : Rule := ⟨.direct, "区、县（市）建设主管部门", "本行政区域内城建档案的管理工作"⟩
theorem rule_0567c9cbefc0_6 (x : Record) :
    assess check_0567c9cbefc0_6 x = .missing ↔
      x.inScope check_0567c9cbefc0_6.office check_0567c9cbefc0_6.matter = .yes ∧
      allocation check_0567c9cbefc0_6 x = .yes ∧ x.performed check_0567c9cbefc0_6.office check_0567c9cbefc0_6.matter = .no :=
  missing_iff _ _
example : tests check_0567c9cbefc0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第四条（节选）　市房屋租赁管理机构负责本市城市房屋租赁管理的日常工作。
直接负责事项
-/
def check_60221131462e_4 : Rule := ⟨.direct, "市房屋租赁管理机构", "本市城市房屋租赁管理的日常工作"⟩
theorem rule_60221131462e_4 (x : Record) :
    assess check_60221131462e_4 x = .missing ↔
      x.inScope check_60221131462e_4.office check_60221131462e_4.matter = .yes ∧
      allocation check_60221131462e_4 x = .yes ∧ x.performed check_60221131462e_4.office check_60221131462e_4.matter = .no :=
  missing_iff _ _
example : tests check_60221131462e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第五条（节选）　市建设主管部门负责全市停车场的规划建设和建设过程中的监督管理；
直接负责事项
-/
def check_2429ea763ce3_5 : Rule := ⟨.direct, "市建设主管部门", "全市停车场的规划建设和建设过程中的监督管理"⟩
theorem rule_2429ea763ce3_5 (x : Record) :
    assess check_2429ea763ce3_5 x = .missing ↔
      x.inScope check_2429ea763ce3_5.office check_2429ea763ce3_5.matter = .yes ∧
      allocation check_2429ea763ce3_5 x = .yes ∧ x.performed check_2429ea763ce3_5.office check_2429ea763ce3_5.matter = .no :=
  missing_iff _ _
example : tests check_2429ea763ce3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第六条（节选）　市和区、县（市）民政主管部门负责本行政区域内城市社区建设的统筹协调、组织推进、检查指导、督促考核等工作。
直接负责事项
-/
def check_d4a0d6f40023_6 : Rule := ⟨.direct, "市和区、县（市）民政主管部门", "本行政区域内城市社区建设的统筹协调、组织推进、检查指导、督促考核等工作"⟩
theorem rule_d4a0d6f40023_6 (x : Record) :
    assess check_d4a0d6f40023_6 x = .missing ↔
      x.inScope check_d4a0d6f40023_6.office check_d4a0d6f40023_6.matter = .yes ∧
      allocation check_d4a0d6f40023_6 x = .yes ∧ x.performed check_d4a0d6f40023_6.office check_d4a0d6f40023_6.matter = .no :=
  missing_iff _ _
example : tests check_d4a0d6f40023_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第六条（节选）　市发展改革主管部门负责战略规划的具体编制。
直接负责事项
-/
def check_0126f2501054_6 : Rule := ⟨.direct, "市发展改革主管部门", "战略规划的具体编制"⟩
theorem rule_0126f2501054_6 (x : Record) :
    assess check_0126f2501054_6 x = .missing ↔
      x.inScope check_0126f2501054_6.office check_0126f2501054_6.matter = .yes ∧
      allocation check_0126f2501054_6 x = .yes ∧ x.performed check_0126f2501054_6.office check_0126f2501054_6.matter = .no :=
  missing_iff _ _
example : tests check_0126f2501054_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当按照各自职责分别确定建设项目在审批过程中相关阶段的牵头部门。
职责分工事项
-/
def check_0126f2501054_25 : Rule := ⟨.allocated, "市和区、县（市）人民政府", "分别确定建设项目在审批过程中相关阶段的牵头部门"⟩
theorem rule_0126f2501054_25 (x : Record) :
    assess check_0126f2501054_25 x = .missing ↔
      x.inScope check_0126f2501054_25.office check_0126f2501054_25.matter = .yes ∧
      allocation check_0126f2501054_25 x = .yes ∧ x.performed check_0126f2501054_25.office check_0126f2501054_25.matter = .no :=
  missing_iff _ _
example : tests check_0126f2501054_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第三条（节选）　市和区、县（市）发展和改革、财政、公安、民政、统计、教育、卫生和计划生育、人力资源和社会保障、司法、农业等行政部门应当在各自职责范围内做好妇女权益的保障工作。
职责分工事项
-/
def check_6c9e04c59817_3 : Rule := ⟨.allocated, "市和区、县（市）发展和改革、财政、公安、民政、统计、教育、卫生和计划生育、人力资源和社会保障、司法、农业等行政部门", "做好妇女权益的保障工作"⟩
theorem rule_6c9e04c59817_3 (x : Record) :
    assess check_6c9e04c59817_3 x = .missing ↔
      x.inScope check_6c9e04c59817_3.office check_6c9e04c59817_3.matter = .yes ∧
      allocation check_6c9e04c59817_3 x = .yes ∧ x.performed check_6c9e04c59817_3.office check_6c9e04c59817_3.matter = .no :=
  missing_iff _ _
example : tests check_6c9e04c59817_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第四条（节选）　街道办事处和乡（镇）人民政府应当按照各自的职责，协助做好学前教育工作。
职责分工事项
-/
def check_7cc8d1f1f843_4 : Rule := ⟨.allocated, "街道办事处和乡（镇）人民政府", "协助做好学前教育工作"⟩
theorem rule_7cc8d1f1f843_4 (x : Record) :
    assess check_7cc8d1f1f843_4 x = .missing ↔
      x.inScope check_7cc8d1f1f843_4.office check_7cc8d1f1f843_4.matter = .yes ∧
      allocation check_7cc8d1f1f843_4 x = .yes ∧ x.performed check_7cc8d1f1f843_4.office check_7cc8d1f1f843_4.matter = .no :=
  missing_iff _ _
example : tests check_7cc8d1f1f843_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十六条（节选）　市民政、卫生健康等有关主管部门应当按照各自职责，建立居家养老服务标准、评估制度和居家养老服务机构等级评定制度。
职责分工事项
-/
def check_cc39fc899056_26 : Rule := ⟨.allocated, "市民政、卫生健康等有关主管部门", "建立居家养老服务标准、评估制度和居家养老服务机构等级评定制度"⟩
theorem rule_cc39fc899056_26 (x : Record) :
    assess check_cc39fc899056_26 x = .missing ↔
      x.inScope check_cc39fc899056_26.office check_cc39fc899056_26.matter = .yes ∧
      allocation check_cc39fc899056_26 x = .yes ∧ x.performed check_cc39fc899056_26.office check_cc39fc899056_26.matter = .no :=
  missing_iff _ _
example : tests check_cc39fc899056_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第四条（节选）　区、县（市）工业热力主管部门负责本行政区域内工业热力的监督和管理工作。
直接负责事项
-/
def check_e37fe7aefd50_4 : Rule := ⟨.direct, "区、县（市）工业热力主管部门", "本行政区域内工业热力的监督和管理工作"⟩
theorem rule_e37fe7aefd50_4 (x : Record) :
    assess check_e37fe7aefd50_4 x = .missing ↔
      x.inScope check_e37fe7aefd50_4.office check_e37fe7aefd50_4.matter = .yes ∧
      allocation check_e37fe7aefd50_4 x = .yes ∧ x.performed check_e37fe7aefd50_4.office check_e37fe7aefd50_4.matter = .no :=
  missing_iff _ _
example : tests check_e37fe7aefd50_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第三条（节选）　城市管理行政执法、交通、水务、房产等主管部门应当按照各自职责，做好市政工程质量管理的相关工作。
职责分工事项
-/
def check_62c7126ac2c4_3 : Rule := ⟨.allocated, "城市管理行政执法、交通、水务、房产等主管部门", "做好市政工程质量管理的相关工作"⟩
theorem rule_62c7126ac2c4_3 (x : Record) :
    assess check_62c7126ac2c4_3 x = .missing ↔
      x.inScope check_62c7126ac2c4_3.office check_62c7126ac2c4_3.matter = .yes ∧
      allocation check_62c7126ac2c4_3 x = .yes ∧ x.performed check_62c7126ac2c4_3.office check_62c7126ac2c4_3.matter = .no :=
  missing_iff _ _
example : tests check_62c7126ac2c4_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第四条（节选）　发展改革、公安、人力资源社会保障、城市管理行政执法、市场监督管理、数据等部门按照各自职责，做好建筑市场监督管理的相关工作。
职责分工事项
-/
def check_8c80b917b285_4 : Rule := ⟨.allocated, "发展改革、公安、人力资源社会保障、城市管理行政执法、市场监督管理、数据等部门", "做好建筑市场监督管理的相关工作"⟩
theorem rule_8c80b917b285_4 (x : Record) :
    assess check_8c80b917b285_4 x = .missing ↔
      x.inScope check_8c80b917b285_4.office check_8c80b917b285_4.matter = .yes ∧
      allocation check_8c80b917b285_4 x = .yes ∧ x.performed check_8c80b917b285_4.office check_8c80b917b285_4.matter = .no :=
  missing_iff _ _
example : tests check_8c80b917b285_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十七条（节选）　区、县（市）建设主管部门负责本行政区域内建筑市场主体信用信息认定、采集、评价、使用和修复等信用管理工作。
直接负责事项
-/
def check_8c80b917b285_27 : Rule := ⟨.direct, "区、县（市）建设主管部门", "本行政区域内建筑市场主体信用信息认定、采集、评价、使用和修复等信用管理工作"⟩
theorem rule_8c80b917b285_27 (x : Record) :
    assess check_8c80b917b285_27 x = .missing ↔
      x.inScope check_8c80b917b285_27.office check_8c80b917b285_27.matter = .yes ∧
      allocation check_8c80b917b285_27 x = .yes ∧ x.performed check_8c80b917b285_27.office check_8c80b917b285_27.matter = .no :=
  missing_iff _ _
example : tests check_8c80b917b285_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十一条（节选）　市和区、县（市）建设主管部门按照各自职责，依法将发生建筑市场严重失信行为的建筑市场主体（以下简称严重失信主体）列入本市建筑市场严重失信主体名单。
职责分工事项
-/
def check_8c80b917b285_31 : Rule := ⟨.allocated, "市和区、县（市）建设主管部门", "依法将发生建筑市场严重失信行为的建筑市场主体（以下简称严重失信主体）列入本市建筑市场严重失信主体名单"⟩
theorem rule_8c80b917b285_31 (x : Record) :
    assess check_8c80b917b285_31 x = .missing ↔
      x.inScope check_8c80b917b285_31.office check_8c80b917b285_31.matter = .yes ∧
      allocation check_8c80b917b285_31 x = .yes ∧ x.performed check_8c80b917b285_31.office check_8c80b917b285_31.matter = .no :=
  missing_iff _ _
example : tests check_8c80b917b285_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第七条（节选）　教育、公安、财政、交通、文化旅游、卫生健康、应急、体育等主管部门按照各自职责，负责做好志愿服务有关工作。
职责分工事项
-/
def check_f4a13763b3db_7 : Rule := ⟨.allocated, "教育、公安、财政、交通、文化旅游、卫生健康、应急、体育等主管部门", "负责做好志愿服务有关工作"⟩
theorem rule_f4a13763b3db_7 (x : Record) :
    assess check_f4a13763b3db_7 x = .missing ↔
      x.inScope check_f4a13763b3db_7.office check_f4a13763b3db_7.matter = .yes ∧
      allocation check_f4a13763b3db_7 x = .yes ∧ x.performed check_f4a13763b3db_7.office check_f4a13763b3db_7.matter = .no :=
  missing_iff _ _
example : tests check_f4a13763b3db_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第四条（节选）　市技术市场管理办公室负责全市技术市场的日常管理工作；
直接负责事项
-/
def check_9eb3f11d76c3_4 : Rule := ⟨.direct, "市技术市场管理办公室", "全市技术市场的日常管理工作"⟩
theorem rule_9eb3f11d76c3_4 (x : Record) :
    assess check_9eb3f11d76c3_4 x = .missing ↔
      x.inScope check_9eb3f11d76c3_4.office check_9eb3f11d76c3_4.matter = .yes ∧
      allocation check_9eb3f11d76c3_4 x = .yes ∧ x.performed check_9eb3f11d76c3_4.office check_9eb3f11d76c3_4.matter = .no :=
  missing_iff _ _
example : tests check_9eb3f11d76c3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第五条（节选）　市和区、县（市）卫生健康主管部门负责本行政区域控制吸烟工作。
直接负责事项
-/
def check_2b3a1814a6e5_5 : Rule := ⟨.direct, "市和区、县（市）卫生健康主管部门", "本行政区域控制吸烟工作"⟩
theorem rule_2b3a1814a6e5_5 (x : Record) :
    assess check_2b3a1814a6e5_5 x = .missing ↔
      x.inScope check_2b3a1814a6e5_5.office check_2b3a1814a6e5_5.matter = .yes ∧
      allocation check_2b3a1814a6e5_5 x = .yes ∧ x.performed check_2b3a1814a6e5_5.office check_2b3a1814a6e5_5.matter = .no :=
  missing_iff _ _
example : tests check_2b3a1814a6e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第五条（节选）　其他政务部门负责本部门政务数据资源的采集汇聚、目录编制、数据提供、共享、开放、更新维护和安全管理等工作。
直接负责事项
-/
def check_b0fc2a046ba2_5 : Rule := ⟨.direct, "其他政务部门", "本部门政务数据资源的采集汇聚、目录编制、数据提供、共享、开放、更新维护和安全管理等工作"⟩
theorem rule_b0fc2a046ba2_5 (x : Record) :
    assess check_b0fc2a046ba2_5 x = .missing ↔
      x.inScope check_b0fc2a046ba2_5.office check_b0fc2a046ba2_5.matter = .yes ∧
      allocation check_b0fc2a046ba2_5 x = .yes ∧ x.performed check_b0fc2a046ba2_5.office check_b0fc2a046ba2_5.matter = .no :=
  missing_iff _ _
example : tests check_b0fc2a046ba2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第四条（节选）　市和区、县（市）人民政府相关主管部门应当在各自职责范围内做好文明行为促进工作。
职责分工事项
-/
def check_4d4d502c67ce_4 : Rule := ⟨.allocated, "市和区、县（市）人民政府相关主管部门", "做好文明行为促进工作"⟩
theorem rule_4d4d502c67ce_4 (x : Record) :
    assess check_4d4d502c67ce_4 x = .missing ↔
      x.inScope check_4d4d502c67ce_4.office check_4d4d502c67ce_4.matter = .yes ∧
      allocation check_4d4d502c67ce_4 x = .yes ∧ x.performed check_4d4d502c67ce_4.office check_4d4d502c67ce_4.matter = .no :=
  missing_iff _ _
example : tests check_4d4d502c67ce_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第三条（节选）　市和区、县（市）人民政府及有关部门应当按照各自职责做好残疾人事业的相关工作。
职责分工事项
-/
def check_b8507bae058c_3 : Rule := ⟨.allocated, "市和区、县（市）人民政府及有关部门", "做好残疾人事业的相关工作"⟩
theorem rule_b8507bae058c_3 (x : Record) :
    assess check_b8507bae058c_3 x = .missing ↔
      x.inScope check_b8507bae058c_3.office check_b8507bae058c_3.matter = .yes ∧
      allocation check_b8507bae058c_3 x = .yes ∧ x.performed check_b8507bae058c_3.office check_b8507bae058c_3.matter = .no :=
  missing_iff _ _
example : tests check_b8507bae058c_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三条（节选）　区、县（市）供热用热主管部门负责本辖区供热用热的监督和管理工作。
直接负责事项
-/
def check_8bc4ec1029c8_3 : Rule := ⟨.direct, "区、县（市）供热用热主管部门", "本辖区供热用热的监督和管理工作"⟩
theorem rule_8bc4ec1029c8_3 (x : Record) :
    assess check_8bc4ec1029c8_3 x = .missing ↔
      x.inScope check_8bc4ec1029c8_3.office check_8bc4ec1029c8_3.matter = .yes ∧
      allocation check_8bc4ec1029c8_3 x = .yes ∧ x.performed check_8bc4ec1029c8_3.office check_8bc4ec1029c8_3.matter = .no :=
  missing_iff _ _
example : tests check_8bc4ec1029c8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三条（节选）　区、县（市）建设行政主管部门负责本行政区域内的民用建筑节能监督管理工作。
直接负责事项
-/
def check_55810b30d087_3 : Rule := ⟨.direct, "区、县（市）建设行政主管部门", "本行政区域内的民用建筑节能监督管理工作"⟩
theorem rule_55810b30d087_3 (x : Record) :
    assess check_55810b30d087_3 x = .missing ↔
      x.inScope check_55810b30d087_3.office check_55810b30d087_3.matter = .yes ∧
      allocation check_55810b30d087_3 x = .yes ∧ x.performed check_55810b30d087_3.office check_55810b30d087_3.matter = .no :=
  missing_iff _ _
example : tests check_55810b30d087_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第五条（节选）　市和区、县（市）气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务和监督工作。
直接负责事项
-/
def check_2fdd046dfc54_5 : Rule := ⟨.direct, "市和区、县（市）气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务和监督工作"⟩
theorem rule_2fdd046dfc54_5 (x : Record) :
    assess check_2fdd046dfc54_5 x = .missing ↔
      x.inScope check_2fdd046dfc54_5.office check_2fdd046dfc54_5.matter = .yes ∧
      allocation check_2fdd046dfc54_5 x = .yes ∧ x.performed check_2fdd046dfc54_5.office check_2fdd046dfc54_5.matter = .no :=
  missing_iff _ _
example : tests check_2fdd046dfc54_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第六条（节选）　市和区、县（市）自然资源主管部门负责海绵城市建设的规划管理工作。
直接负责事项
-/
def check_a94f6905ce35_6 : Rule := ⟨.direct, "市和区、县（市）自然资源主管部门", "海绵城市建设的规划管理工作"⟩
theorem rule_a94f6905ce35_6 (x : Record) :
    assess check_a94f6905ce35_6 x = .missing ↔
      x.inScope check_a94f6905ce35_6.office check_a94f6905ce35_6.matter = .yes ∧
      allocation check_a94f6905ce35_6 x = .yes ∧ x.performed check_a94f6905ce35_6.office check_a94f6905ce35_6.matter = .no :=
  missing_iff _ _
example : tests check_a94f6905ce35_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第八条（节选）　市和区、县（市）水务主管部门负责河流、湖泊范围内湿地的保护、修复和管理有关工作。
直接负责事项
-/
def check_72b2a6ac4a80_8 : Rule := ⟨.direct, "市和区、县（市）水务主管部门", "河流、湖泊范围内湿地的保护、修复和管理有关工作"⟩
theorem rule_72b2a6ac4a80_8 (x : Record) :
    assess check_72b2a6ac4a80_8 x = .missing ↔
      x.inScope check_72b2a6ac4a80_8.office check_72b2a6ac4a80_8.matter = .yes ∧
      allocation check_72b2a6ac4a80_8 x = .yes ∧ x.performed check_72b2a6ac4a80_8.office check_72b2a6ac4a80_8.matter = .no :=
  missing_iff _ _
example : tests check_72b2a6ac4a80_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十七条（节选）　市和区、县（市）自然资源、水务等主管部门应当按照各自职责对相关类型的湿地状况进行动态监测。
职责分工事项
-/
def check_72b2a6ac4a80_17 : Rule := ⟨.allocated, "市和区、县（市）自然资源、水务等主管部门", "对相关类型的湿地状况进行动态监测"⟩
theorem rule_72b2a6ac4a80_17 (x : Record) :
    assess check_72b2a6ac4a80_17 x = .missing ↔
      x.inScope check_72b2a6ac4a80_17.office check_72b2a6ac4a80_17.matter = .yes ∧
      allocation check_72b2a6ac4a80_17 x = .yes ∧ x.performed check_72b2a6ac4a80_17.office check_72b2a6ac4a80_17.matter = .no :=
  missing_iff _ _
example : tests check_72b2a6ac4a80_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第六条（节选）　市城乡建设主管部门负责全市燃气管理工作。
直接负责事项
-/
def check_0c4013472330_6 : Rule := ⟨.direct, "市城乡建设主管部门", "全市燃气管理工作"⟩
theorem rule_0c4013472330_6 (x : Record) :
    assess check_0c4013472330_6 x = .missing ↔
      x.inScope check_0c4013472330_6.office check_0c4013472330_6.matter = .yes ∧
      allocation check_0c4013472330_6 x = .yes ∧ x.performed check_0c4013472330_6.office check_0c4013472330_6.matter = .no :=
  missing_iff _ _
example : tests check_0c4013472330_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四条（节选）　市房产主管部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_81d0ef21968e_4 : Rule := ⟨.direct, "市房产主管部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_81d0ef21968e_4 (x : Record) :
    assess check_81d0ef21968e_4 x = .missing ↔
      x.inScope check_81d0ef21968e_4.office check_81d0ef21968e_4.matter = .yes ∧
      allocation check_81d0ef21968e_4 x = .yes ∧ x.performed check_81d0ef21968e_4.office check_81d0ef21968e_4.matter = .no :=
  missing_iff _ _
example : tests check_81d0ef21968e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第五条（节选）　区、县（市）卫生健康主管部门负责本辖区内献血相关工作的监督管理。
直接负责事项
-/
def check_ba83d0091929_5 : Rule := ⟨.direct, "区、县（市）卫生健康主管部门", "本辖区内献血相关工作的监督管理"⟩
theorem rule_ba83d0091929_5 (x : Record) :
    assess check_ba83d0091929_5 x = .missing ↔
      x.inScope check_ba83d0091929_5.office check_ba83d0091929_5.matter = .yes ∧
      allocation check_ba83d0091929_5 x = .yes ∧ x.performed check_ba83d0091929_5.office check_ba83d0091929_5.matter = .no :=
  missing_iff _ _
example : tests check_ba83d0091929_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第四条（节选）　市环境卫生主管部门负责生活垃圾管理工作的综合协调、指导检查和监督管理。
直接负责事项
-/
def check_06c0477e609c_4 : Rule := ⟨.direct, "市环境卫生主管部门", "生活垃圾管理工作的综合协调、指导检查和监督管理"⟩
theorem rule_06c0477e609c_4 (x : Record) :
    assess check_06c0477e609c_4 x = .missing ↔
      x.inScope check_06c0477e609c_4.office check_06c0477e609c_4.matter = .yes ∧
      allocation check_06c0477e609c_4 x = .yes ∧ x.performed check_06c0477e609c_4.office check_06c0477e609c_4.matter = .no :=
  missing_iff _ _
example : tests check_06c0477e609c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第六条（节选）　发展改革、教育、科技、工业和信息化、公安、司法行政、财政、人力资源和社会保障、商务、卫生健康、金融、数据、海关等部门应当按照各自职责承担知识产权保护和促进的相关工作。
职责分工事项
-/
def check_e39de1ad2ede_6 : Rule := ⟨.allocated, "发展改革、教育、科技、工业和信息化、公安、司法行政、财政、人力资源和社会保障、商务、卫生健康、金融、数据、海关等部门", "承担知识产权保护和促进的相关工作"⟩
theorem rule_e39de1ad2ede_6 (x : Record) :
    assess check_e39de1ad2ede_6 x = .missing ↔
      x.inScope check_e39de1ad2ede_6.office check_e39de1ad2ede_6.matter = .yes ∧
      allocation check_e39de1ad2ede_6 x = .yes ∧ x.performed check_e39de1ad2ede_6.office check_e39de1ad2ede_6.matter = .no :=
  missing_iff _ _
example : tests check_e39de1ad2ede_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第五条（节选）　市人民政府其他有关部门应当按照各自职责协助做好科普工作。
职责分工事项
-/
def check_8911e70accc4_5 : Rule := ⟨.allocated, "市人民政府其他有关部门", "协助做好科普工作"⟩
theorem rule_8911e70accc4_5 (x : Record) :
    assess check_8911e70accc4_5 x = .missing ↔
      x.inScope check_8911e70accc4_5.office check_8911e70accc4_5.matter = .yes ∧
      allocation check_8911e70accc4_5 x = .yes ∧ x.performed check_8911e70accc4_5.office check_8911e70accc4_5.matter = .no :=
  missing_iff _ _
example : tests check_8911e70accc4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第六条（节选）　市和区、县（市）科学技术行政部门负责本行政区域内科学技术进步工作的统筹协调、组织推进、服务保障和监督管理。
直接负责事项
-/
def check_c66ead70a2b7_6 : Rule := ⟨.direct, "市和区、县（市）科学技术行政部门", "本行政区域内科学技术进步工作的统筹协调、组织推进、服务保障和监督管理"⟩
theorem rule_c66ead70a2b7_6 (x : Record) :
    assess check_c66ead70a2b7_6 x = .missing ↔
      x.inScope check_c66ead70a2b7_6.office check_c66ead70a2b7_6.matter = .yes ∧
      allocation check_c66ead70a2b7_6 x = .yes ∧ x.performed check_c66ead70a2b7_6.office check_c66ead70a2b7_6.matter = .no :=
  missing_iff _ _
example : tests check_c66ead70a2b7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三条（节选）　市安全生产监督管理部门负责本行政区域内的职业病危害预防与控制的监督管理工作。
直接负责事项
-/
def check_2510e7210ace_3 : Rule := ⟨.direct, "市安全生产监督管理部门", "本行政区域内的职业病危害预防与控制的监督管理工作"⟩
theorem rule_2510e7210ace_3 (x : Record) :
    assess check_2510e7210ace_3 x = .missing ↔
      x.inScope check_2510e7210ace_3.office check_2510e7210ace_3.matter = .yes ∧
      allocation check_2510e7210ace_3 x = .yes ∧ x.performed check_2510e7210ace_3.office check_2510e7210ace_3.matter = .no :=
  missing_iff _ _
example : tests check_2510e7210ace_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第三条（节选）　市邮政管理部门负责本市行政区域内邮政普遍服务和邮政市场的监督管理。
直接负责事项
-/
def check_b4208d65eeef_3 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内邮政普遍服务和邮政市场的监督管理"⟩
theorem rule_b4208d65eeef_3 (x : Record) :
    assess check_b4208d65eeef_3 x = .missing ↔
      x.inScope check_b4208d65eeef_3.office check_b4208d65eeef_3.matter = .yes ∧
      allocation check_b4208d65eeef_3 x = .yes ∧ x.performed check_b4208d65eeef_3.office check_b4208d65eeef_3.matter = .no :=
  missing_iff _ _
example : tests check_b4208d65eeef_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第三条（节选）　市气象主管机构负责组织管理本市行政区域内防御雷电灾害工作。
直接负责事项
-/
def check_1a042d6476bf_3 : Rule := ⟨.direct, "市气象主管机构", "组织管理本市行政区域内防御雷电灾害工作"⟩
theorem rule_1a042d6476bf_3 (x : Record) :
    assess check_1a042d6476bf_3 x = .missing ↔
      x.inScope check_1a042d6476bf_3.office check_1a042d6476bf_3.matter = .yes ∧
      allocation check_1a042d6476bf_3 x = .yes ∧ x.performed check_1a042d6476bf_3.office check_1a042d6476bf_3.matter = .no :=
  missing_iff _ _
example : tests check_1a042d6476bf_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第五条（节选）　市和区、县（市）人力资源和社会保障行政部门负责本行政区域内集体协商和订立、履行集体合同的监督管理。
直接负责事项
-/
def check_eb56fef7b0da_5 : Rule := ⟨.direct, "市和区、县（市）人力资源和社会保障行政部门", "本行政区域内集体协商和订立、履行集体合同的监督管理"⟩
theorem rule_eb56fef7b0da_5 (x : Record) :
    assess check_eb56fef7b0da_5 x = .missing ↔
      x.inScope check_eb56fef7b0da_5.office check_eb56fef7b0da_5.matter = .yes ∧
      allocation check_eb56fef7b0da_5 x = .yes ∧ x.performed check_eb56fef7b0da_5.office check_eb56fef7b0da_5.matter = .no :=
  missing_iff _ _
example : tests check_eb56fef7b0da_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
