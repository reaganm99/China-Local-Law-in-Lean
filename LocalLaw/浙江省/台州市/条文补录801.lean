import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第六条（节选）　其他有关部门应当按照各自职责做好企业信用促进相关工作。
职责分工事项
-/
def check_e1917e0f8ae2_6 : Rule := ⟨.allocated, "其他有关部门", "做好企业信用促进相关工作"⟩
theorem rule_e1917e0f8ae2_6 (x : Record) :
    assess check_e1917e0f8ae2_6 x = .missing ↔
      x.inScope check_e1917e0f8ae2_6.office check_e1917e0f8ae2_6.matter = .yes ∧
      allocation check_e1917e0f8ae2_6 x = .yes ∧ x.performed check_e1917e0f8ae2_6.office check_e1917e0f8ae2_6.matter = .no :=
  missing_iff _ _
example : tests check_e1917e0f8ae2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第五条（节选）　市、县（市、区）住房城乡建设主管部门负责本行政区域内传统村落保护和利用工作的指导、监督和管理。
直接负责事项
-/
def check_eb7ff3bd2059_5 : Rule := ⟨.direct, "市、县（市、区）住房城乡建设主管部门", "本行政区域内传统村落保护和利用工作的指导、监督和管理"⟩
theorem rule_eb7ff3bd2059_5 (x : Record) :
    assess check_eb7ff3bd2059_5 x = .missing ↔
      x.inScope check_eb7ff3bd2059_5.office check_eb7ff3bd2059_5.matter = .yes ∧
      allocation check_eb7ff3bd2059_5 x = .yes ∧ x.performed check_eb7ff3bd2059_5.office check_eb7ff3bd2059_5.matter = .no :=
  missing_iff _ _
example : tests check_eb7ff3bd2059_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十一条（节选）　县（市、区）住房城乡建设主管部门负责对传统建筑工匠免费提供专业技能、安全知识等培训。
直接负责事项
-/
def check_eb7ff3bd2059_21 : Rule := ⟨.direct, "县（市、区）住房城乡建设主管部门", "对传统建筑工匠免费提供专业技能、安全知识等培训"⟩
theorem rule_eb7ff3bd2059_21 (x : Record) :
    assess check_eb7ff3bd2059_21 x = .missing ↔
      x.inScope check_eb7ff3bd2059_21.office check_eb7ff3bd2059_21.matter = .yes ∧
      allocation check_eb7ff3bd2059_21 x = .yes ∧ x.performed check_eb7ff3bd2059_21.office check_eb7ff3bd2059_21.matter = .no :=
  missing_iff _ _
example : tests check_eb7ff3bd2059_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第五条（节选）　市、县（市、区）市容环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_4a0e015fb313_5 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_4a0e015fb313_5 (x : Record) :
    assess check_4a0e015fb313_5 x = .missing ↔
      x.inScope check_4a0e015fb313_5.office check_4a0e015fb313_5.matter = .yes ∧
      allocation check_4a0e015fb313_5 x = .yes ∧ x.performed check_4a0e015fb313_5.office check_4a0e015fb313_5.matter = .no :=
  missing_iff _ _
example : tests check_4a0e015fb313_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第五条（节选）　发展改革、经济和信息化、民政、财政、自然资源和规划、生态环境、交通运输、文化和广电旅游体育、应急管理、人民防空、综合行政执法等部门按照各自职责，共同做好城市更新工作。
职责分工事项
-/
def check_4464008d9449_5 : Rule := ⟨.allocated, "发展改革、经济和信息化、民政、财政、自然资源和规划、生态环境、交通运输、文化和广电旅游体育、应急管理、人民防空、综合行政执法等部门", "共同做好城市更新工作"⟩
theorem rule_4464008d9449_5 (x : Record) :
    assess check_4464008d9449_5 x = .missing ↔
      x.inScope check_4464008d9449_5.office check_4464008d9449_5.matter = .yes ∧
      allocation check_4464008d9449_5 x = .yes ∧ x.performed check_4464008d9449_5.office check_4464008d9449_5.matter = .no :=
  missing_iff _ _
example : tests check_4464008d9449_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第五条（节选）　市交通运输主管部门负责城市轨道交通运营的监督管理工作。
直接负责事项
-/
def check_b709531ec42e_5 : Rule := ⟨.direct, "市交通运输主管部门", "城市轨道交通运营的监督管理工作"⟩
theorem rule_b709531ec42e_5 (x : Record) :
    assess check_b709531ec42e_5 x = .missing ↔
      x.inScope check_b709531ec42e_5.office check_b709531ec42e_5.matter = .yes ∧
      allocation check_b709531ec42e_5 x = .yes ∧ x.performed check_b709531ec42e_5.office check_b709531ec42e_5.matter = .no :=
  missing_iff _ _
example : tests check_b709531ec42e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第四条（节选）　消防管理部门负责居住出租房屋消防安全综合监督管理工作。
直接负责事项
-/
def check_b2492acd9a8e_4 : Rule := ⟨.direct, "消防管理部门", "居住出租房屋消防安全综合监督管理工作"⟩
theorem rule_b2492acd9a8e_4 (x : Record) :
    assess check_b2492acd9a8e_4 x = .missing ↔
      x.inScope check_b2492acd9a8e_4.office check_b2492acd9a8e_4.matter = .yes ∧
      allocation check_b2492acd9a8e_4 x = .yes ∧ x.performed check_b2492acd9a8e_4.office check_b2492acd9a8e_4.matter = .no :=
  missing_iff _ _
example : tests check_b2492acd9a8e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第四条（节选）　人力资源和社会保障部门负责提高技术工人待遇工作的政策制定、综合协调、业务指导、监督检查。
直接负责事项
-/
def check_027ae7662446_4 : Rule := ⟨.direct, "人力资源和社会保障部门", "提高技术工人待遇工作的政策制定、综合协调、业务指导、监督检查"⟩
theorem rule_027ae7662446_4 (x : Record) :
    assess check_027ae7662446_4 x = .missing ↔
      x.inScope check_027ae7662446_4.office check_027ae7662446_4.matter = .yes ∧
      allocation check_027ae7662446_4 x = .yes ∧ x.performed check_027ae7662446_4.office check_027ae7662446_4.matter = .no :=
  missing_iff _ _
example : tests check_027ae7662446_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第四条（节选）　交通运输部门负责指导机场、火车站、汽车客运站、高速公路服务区、城市轨道交通枢纽站等交通运输场所母婴设施的建设管理工作。
直接负责事项
-/
def check_f51160a49b48_4 : Rule := ⟨.direct, "交通运输部门", "指导机场、火车站、汽车客运站、高速公路服务区、城市轨道交通枢纽站等交通运输场所母婴设施的建设管理工作"⟩
theorem rule_f51160a49b48_4 (x : Record) :
    assess check_f51160a49b48_4 x = .missing ↔
      x.inScope check_f51160a49b48_4.office check_f51160a49b48_4.matter = .yes ∧
      allocation check_f51160a49b48_4 x = .yes ∧ x.performed check_f51160a49b48_4.office check_f51160a49b48_4.matter = .no :=
  missing_iff _ _
example : tests check_f51160a49b48_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第五条（节选）　文化旅游主管部门负责组织浙东唐诗之路文化资源的规划编制、调查认定、保护利用、宣传推广以及监督管理等工作。
直接负责事项
-/
def check_ac19a48ff19b_5 : Rule := ⟨.direct, "文化旅游主管部门", "组织浙东唐诗之路文化资源的规划编制、调查认定、保护利用、宣传推广以及监督管理等工作"⟩
theorem rule_ac19a48ff19b_5 (x : Record) :
    assess check_ac19a48ff19b_5 x = .missing ↔
      x.inScope check_ac19a48ff19b_5.office check_ac19a48ff19b_5.matter = .yes ∧
      allocation check_ac19a48ff19b_5 x = .yes ∧ x.performed check_ac19a48ff19b_5.office check_ac19a48ff19b_5.matter = .no :=
  missing_iff _ _
example : tests check_ac19a48ff19b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第四条（节选）　市、县（市、区）特种设备安全监督管理部门负责本辖区内的电梯安全监督管理工作。
直接负责事项
-/
def check_8fe19cdc3d45_4 : Rule := ⟨.direct, "市、县（市、区）特种设备安全监督管理部门", "本辖区内的电梯安全监督管理工作"⟩
theorem rule_8fe19cdc3d45_4 (x : Record) :
    assess check_8fe19cdc3d45_4 x = .missing ↔
      x.inScope check_8fe19cdc3d45_4.office check_8fe19cdc3d45_4.matter = .yes ∧
      allocation check_8fe19cdc3d45_4 x = .yes ∧ x.performed check_8fe19cdc3d45_4.office check_8fe19cdc3d45_4.matter = .no :=
  missing_iff _ _
example : tests check_8fe19cdc3d45_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
