import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第五条（节选）　市、县（市）区教育行政主管部门负责协调、指导、监督、检查学校的学生人身伤害事故的预防和处理工作。
直接负责事项
-/
def check_44043b58d5e1_5 : Rule := ⟨.direct, "市、县（市）区教育行政主管部门", "协调、指导、监督、检查学校的学生人身伤害事故的预防和处理工作"⟩
theorem rule_44043b58d5e1_5 (x : Record) :
    assess check_44043b58d5e1_5 x = .missing ↔
      x.inScope check_44043b58d5e1_5.office check_44043b58d5e1_5.matter = .yes ∧
      allocation check_44043b58d5e1_5 x = .yes ∧ x.performed check_44043b58d5e1_5.office check_44043b58d5e1_5.matter = .no :=
  missing_iff _ _
example : tests check_44043b58d5e1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第五条（节选）　高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、安徽巢湖经济开发区管理委员会应当在各自职责范围内依法做好物业管理相关工作。
职责分工事项
-/
def check_acefd529c497_5 : Rule := ⟨.allocated, "高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、安徽巢湖经济开发区管理委员会", "依法做好物业管理相关工作"⟩
theorem rule_acefd529c497_5 (x : Record) :
    assess check_acefd529c497_5 x = .missing ↔
      x.inScope check_acefd529c497_5.office check_acefd529c497_5.matter = .yes ∧
      allocation check_acefd529c497_5 x = .yes ∧ x.performed check_acefd529c497_5.office check_acefd529c497_5.matter = .no :=
  missing_iff _ _
example : tests check_acefd529c497_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第六条（节选）　市、县（市）区体育行政主管部门负责组织本行政区域的全民健身场地设施建设和监督管理工作。
直接负责事项
-/
def check_f42f52b7c44c_6 : Rule := ⟨.direct, "市、县（市）区体育行政主管部门", "组织本行政区域的全民健身场地设施建设和监督管理工作"⟩
theorem rule_f42f52b7c44c_6 (x : Record) :
    assess check_f42f52b7c44c_6 x = .missing ↔
      x.inScope check_f42f52b7c44c_6.office check_f42f52b7c44c_6.matter = .yes ∧
      allocation check_f42f52b7c44c_6 x = .yes ∧ x.performed check_f42f52b7c44c_6.office check_f42f52b7c44c_6.matter = .no :=
  missing_iff _ _
example : tests check_f42f52b7c44c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第五条（节选）　发展和改革、自然资源和规划、生态环境、城乡建设、城市管理、公安、财政、文化和旅游、应急管理、市场监督管理、体育等部门应当按照各自职责，依法做好公园管理相关工作。
职责分工事项
-/
def check_d615cb1ded8d_5 : Rule := ⟨.allocated, "发展和改革、自然资源和规划、生态环境、城乡建设、城市管理、公安、财政、文化和旅游、应急管理、市场监督管理、体育等部门", "依法做好公园管理相关工作"⟩
theorem rule_d615cb1ded8d_5 (x : Record) :
    assess check_d615cb1ded8d_5 x = .missing ↔
      x.inScope check_d615cb1ded8d_5.office check_d615cb1ded8d_5.matter = .yes ∧
      allocation check_d615cb1ded8d_5 x = .yes ∧ x.performed check_d615cb1ded8d_5.office check_d615cb1ded8d_5.matter = .no :=
  missing_iff _ _
example : tests check_d615cb1ded8d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第三条（节选）　建设、公安、商务、卫生、价格、税务、安全生产监督、工商行政管理等有关部门按照各自职责协同做好劳动用工管理工作。
职责分工事项
-/
def check_6b6e6808be09_3 : Rule := ⟨.allocated, "建设、公安、商务、卫生、价格、税务、安全生产监督、工商行政管理等有关部门", "协同做好劳动用工管理工作"⟩
theorem rule_6b6e6808be09_3 (x : Record) :
    assess check_6b6e6808be09_3 x = .missing ↔
      x.inScope check_6b6e6808be09_3.office check_6b6e6808be09_3.matter = .yes ∧
      allocation check_6b6e6808be09_3 x = .yes ∧ x.performed check_6b6e6808be09_3.office check_6b6e6808be09_3.matter = .no :=
  missing_iff _ _
example : tests check_6b6e6808be09_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十九条（节选）　各有关部门在各自的职责范围内协同做好群体性劳动争议处理工作。
职责分工事项
-/
def check_6b6e6808be09_29 : Rule := ⟨.allocated, "各有关部门", "协同做好群体性劳动争议处理工作"⟩
theorem rule_6b6e6808be09_29 (x : Record) :
    assess check_6b6e6808be09_29 x = .missing ↔
      x.inScope check_6b6e6808be09_29.office check_6b6e6808be09_29.matter = .yes ∧
      allocation check_6b6e6808be09_29 x = .yes ∧ x.performed check_6b6e6808be09_29.office check_6b6e6808be09_29.matter = .no :=
  missing_iff _ _
example : tests check_6b6e6808be09_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第五条（节选）　发展改革、自然资源和规划、财政、生态环境、城乡建设、交通运输、农业农村、文化和旅游、城市管理、公安等部门应当在各自职责范围内做好古树名木和古树后备资源保护管理相关工作。
职责分工事项
-/
def check_982f50e8f9d3_5 : Rule := ⟨.allocated, "发展改革、自然资源和规划、财政、生态环境、城乡建设、交通运输、农业农村、文化和旅游、城市管理、公安等部门", "做好古树名木和古树后备资源保护管理相关工作"⟩
theorem rule_982f50e8f9d3_5 (x : Record) :
    assess check_982f50e8f9d3_5 x = .missing ↔
      x.inScope check_982f50e8f9d3_5.office check_982f50e8f9d3_5.matter = .yes ∧
      allocation check_982f50e8f9d3_5 x = .yes ∧ x.performed check_982f50e8f9d3_5.office check_982f50e8f9d3_5.matter = .no :=
  missing_iff _ _
example : tests check_982f50e8f9d3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四条（节选）　城乡建设、交通运输、城市管理、公安机关等部门应当在各自职责范围内，对噪声污染防治实施监督管理。
职责分工事项
-/
def check_c18dfeedc321_4 : Rule := ⟨.allocated, "城乡建设、交通运输、城市管理、公安机关等部门", "对噪声污染防治实施监督管理"⟩
theorem rule_c18dfeedc321_4 (x : Record) :
    assess check_c18dfeedc321_4 x = .missing ↔
      x.inScope check_c18dfeedc321_4.office check_c18dfeedc321_4.matter = .yes ∧
      allocation check_c18dfeedc321_4 x = .yes ∧ x.performed check_c18dfeedc321_4.office check_c18dfeedc321_4.matter = .no :=
  missing_iff _ _
example : tests check_c18dfeedc321_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第五条（节选）　发展和改革、经济和信息化、公安、文化和旅游、数据资源等部门应当按照各自职责监督、协调有关行业管线入廊。
职责分工事项
-/
def check_b6de4ce093af_5 : Rule := ⟨.allocated, "发展和改革、经济和信息化、公安、文化和旅游、数据资源等部门", "监督、协调有关行业管线入廊"⟩
theorem rule_b6de4ce093af_5 (x : Record) :
    assess check_b6de4ce093af_5 x = .missing ↔
      x.inScope check_b6de4ce093af_5.office check_b6de4ce093af_5.matter = .yes ∧
      allocation check_b6de4ce093af_5 x = .yes ∧ x.performed check_b6de4ce093af_5.office check_b6de4ce093af_5.matter = .no :=
  missing_iff _ _
example : tests check_b6de4ce093af_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第六条（节选）　市、县（市）区网格化服务管理主管单位负责网格化服务管理工作的统筹指导和监督管理。
直接负责事项
-/
def check_82f0cc302c97_6 : Rule := ⟨.direct, "市、县（市）区网格化服务管理主管单位", "网格化服务管理工作的统筹指导和监督管理"⟩
theorem rule_82f0cc302c97_6 (x : Record) :
    assess check_82f0cc302c97_6 x = .missing ↔
      x.inScope check_82f0cc302c97_6.office check_82f0cc302c97_6.matter = .yes ∧
      allocation check_82f0cc302c97_6 x = .yes ∧ x.performed check_82f0cc302c97_6.office check_82f0cc302c97_6.matter = .no :=
  missing_iff _ _
example : tests check_82f0cc302c97_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第七条（节选）　市城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_17f0adbb0342_7 : Rule := ⟨.direct, "市城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_17f0adbb0342_7 (x : Record) :
    assess check_17f0adbb0342_7 x = .missing ↔
      x.inScope check_17f0adbb0342_7.office check_17f0adbb0342_7.matter = .yes ∧
      allocation check_17f0adbb0342_7 x = .yes ∧ x.performed check_17f0adbb0342_7.office check_17f0adbb0342_7.matter = .no :=
  missing_iff _ _
example : tests check_17f0adbb0342_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第五条（节选）　城乡建设、自然资源和规划、生态环境、卫生健康、市场监管、公安、发展改革、住房保障和房产管理、城市管理等有关部门应当在各自的职责范围内，做好供水、用水管理的相关工作。
职责分工事项
-/
def check_26073ceee461_5 : Rule := ⟨.allocated, "城乡建设、自然资源和规划、生态环境、卫生健康、市场监管、公安、发展改革、住房保障和房产管理、城市管理等有关部门", "做好供水、用水管理的相关工作"⟩
theorem rule_26073ceee461_5 (x : Record) :
    assess check_26073ceee461_5 x = .missing ↔
      x.inScope check_26073ceee461_5.office check_26073ceee461_5.matter = .yes ∧
      allocation check_26073ceee461_5 x = .yes ∧ x.performed check_26073ceee461_5.office check_26073ceee461_5.matter = .no :=
  missing_iff _ _
example : tests check_26073ceee461_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第五条（节选）　自然资源和规划部门负责城市更新相关的国土空间规划、土地管理、不动产登记等工作。
直接负责事项
-/
def check_efbf6f3cbffc_5 : Rule := ⟨.direct, "自然资源和规划部门", "城市更新相关的国土空间规划、土地管理、不动产登记等工作"⟩
theorem rule_efbf6f3cbffc_5 (x : Record) :
    assess check_efbf6f3cbffc_5 x = .missing ↔
      x.inScope check_efbf6f3cbffc_5.office check_efbf6f3cbffc_5.matter = .yes ∧
      allocation check_efbf6f3cbffc_5 x = .yes ∧ x.performed check_efbf6f3cbffc_5.office check_efbf6f3cbffc_5.matter = .no :=
  missing_iff _ _
example : tests check_efbf6f3cbffc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第四条（节选）　县（市）区绿化行政主管部门负责各自区域内的绿化管理工作。
直接负责事项
-/
def check_b01603cd0151_4 : Rule := ⟨.direct, "县（市）区绿化行政主管部门", "各自区域内的绿化管理工作"⟩
theorem rule_b01603cd0151_4 (x : Record) :
    assess check_b01603cd0151_4 x = .missing ↔
      x.inScope check_b01603cd0151_4.office check_b01603cd0151_4.matter = .yes ∧
      allocation check_b01603cd0151_4 x = .yes ∧ x.performed check_b01603cd0151_4.office check_b01603cd0151_4.matter = .no :=
  missing_iff _ _
example : tests check_b01603cd0151_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第三条（节选）　市人民政府有关部门应当按照各自职责，协同市城乡建设行政主管部门做好城市节约用水管理工作。
职责分工事项
-/
def check_218386b4a27e_3 : Rule := ⟨.allocated, "市人民政府有关部门", "协同市城乡建设行政主管部门做好城市节约用水管理工作"⟩
theorem rule_218386b4a27e_3 (x : Record) :
    assess check_218386b4a27e_3 x = .missing ↔
      x.inScope check_218386b4a27e_3.office check_218386b4a27e_3.matter = .yes ∧
      allocation check_218386b4a27e_3 x = .yes ∧ x.performed check_218386b4a27e_3.office check_218386b4a27e_3.matter = .no :=
  missing_iff _ _
example : tests check_218386b4a27e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第五条（节选）　发展和改革、经济和信息化、国有资产管理、自然资源和规划、住房保障和房产管理、生态环境、应急管理、市场监督管理、财政、公安等有关部门在各自职责范围内，做好集中供热管理相关工作。
职责分工事项
-/
def check_ee7cbd50941c_5 : Rule := ⟨.allocated, "发展和改革、经济和信息化、国有资产管理、自然资源和规划、住房保障和房产管理、生态环境、应急管理、市场监督管理、财政、公安等有关部门", "做好集中供热管理相关工作"⟩
theorem rule_ee7cbd50941c_5 (x : Record) :
    assess check_ee7cbd50941c_5 x = .missing ↔
      x.inScope check_ee7cbd50941c_5.office check_ee7cbd50941c_5.matter = .yes ∧
      allocation check_ee7cbd50941c_5 x = .yes ∧ x.performed check_ee7cbd50941c_5.office check_ee7cbd50941c_5.matter = .no :=
  missing_iff _ _
example : tests check_ee7cbd50941c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第六条（节选）　乡（镇）人民政府负责本行政区域内的基本农田保护工作。
直接负责事项
-/
def check_3f953737490f_6 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内的基本农田保护工作"⟩
theorem rule_3f953737490f_6 (x : Record) :
    assess check_3f953737490f_6 x = .missing ↔
      x.inScope check_3f953737490f_6.office check_3f953737490f_6.matter = .yes ∧
      allocation check_3f953737490f_6 x = .yes ∧ x.performed check_3f953737490f_6.office check_3f953737490f_6.matter = .no :=
  missing_iff _ _
example : tests check_3f953737490f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第四条（节选）　市、县（市）区人民政府有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_efcd18cdaea5_4 : Rule := ⟨.allocated, "市、县（市）区人民政府有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_efcd18cdaea5_4 (x : Record) :
    assess check_efcd18cdaea5_4 x = .missing ↔
      x.inScope check_efcd18cdaea5_4.office check_efcd18cdaea5_4.matter = .yes ∧
      allocation check_efcd18cdaea5_4 x = .yes ∧ x.performed check_efcd18cdaea5_4.office check_efcd18cdaea5_4.matter = .no :=
  missing_iff _ _
example : tests check_efcd18cdaea5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第四条（节选）　市、区人民政府负责组织本规定的实施。
直接负责事项
-/
def check_86919fe9a9e0_4 : Rule := ⟨.direct, "市、区人民政府", "组织本规定的实施"⟩
theorem rule_86919fe9a9e0_4 (x : Record) :
    assess check_86919fe9a9e0_4 x = .missing ↔
      x.inScope check_86919fe9a9e0_4.office check_86919fe9a9e0_4.matter = .yes ∧
      allocation check_86919fe9a9e0_4 x = .yes ∧ x.performed check_86919fe9a9e0_4.office check_86919fe9a9e0_4.matter = .no :=
  missing_iff _ _
example : tests check_86919fe9a9e0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十六条（节选）　市教育行政主管部门负责学校建设的管理工作。
直接负责事项
-/
def check_86919fe9a9e0_16 : Rule := ⟨.direct, "市教育行政主管部门", "学校建设的管理工作"⟩
theorem rule_86919fe9a9e0_16 (x : Record) :
    assess check_86919fe9a9e0_16 x = .missing ↔
      x.inScope check_86919fe9a9e0_16.office check_86919fe9a9e0_16.matter = .yes ∧
      allocation check_86919fe9a9e0_16 x = .yes ∧ x.performed check_86919fe9a9e0_16.office check_86919fe9a9e0_16.matter = .no :=
  missing_iff _ _
example : tests check_86919fe9a9e0_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四条（节选）　自然资源和规划、建设、公安、市场监管、林业和园林、住房保障和房产、生态环境、卫生健康等部门按照各自的职责共同做好市容和环境卫生管理工作。
职责分工事项
-/
def check_de04d8fbddfd_4 : Rule := ⟨.allocated, "自然资源和规划、建设、公安、市场监管、林业和园林、住房保障和房产、生态环境、卫生健康等部门", "共同做好市容和环境卫生管理工作"⟩
theorem rule_de04d8fbddfd_4 (x : Record) :
    assess check_de04d8fbddfd_4 x = .missing ↔
      x.inScope check_de04d8fbddfd_4.office check_de04d8fbddfd_4.matter = .yes ∧
      allocation check_de04d8fbddfd_4 x = .yes ∧ x.performed check_de04d8fbddfd_4.office check_de04d8fbddfd_4.matter = .no :=
  missing_iff _ _
example : tests check_de04d8fbddfd_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三条（节选）　规划、公安、市容、工商、环保、园林等部门按照各自职责，协同做好市政设施管理工作。
职责分工事项
-/
def check_bf2c6b460b4e_3 : Rule := ⟨.allocated, "规划、公安、市容、工商、环保、园林等部门", "协同做好市政设施管理工作"⟩
theorem rule_bf2c6b460b4e_3 (x : Record) :
    assess check_bf2c6b460b4e_3 x = .missing ↔
      x.inScope check_bf2c6b460b4e_3.office check_bf2c6b460b4e_3.matter = .yes ∧
      allocation check_bf2c6b460b4e_3 x = .yes ∧ x.performed check_bf2c6b460b4e_3.office check_bf2c6b460b4e_3.matter = .no :=
  missing_iff _ _
example : tests check_bf2c6b460b4e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第五条（节选）　生态环境部门负责建筑垃圾利用、处置场所的环境影响评价审批、排污许可管理以及污染防治设施运行情况的监督工作。
直接负责事项
-/
def check_5a8f058c4f93_5 : Rule := ⟨.direct, "生态环境部门", "建筑垃圾利用、处置场所的环境影响评价审批、排污许可管理以及污染防治设施运行情况的监督工作"⟩
theorem rule_5a8f058c4f93_5 (x : Record) :
    assess check_5a8f058c4f93_5 x = .missing ↔
      x.inScope check_5a8f058c4f93_5.office check_5a8f058c4f93_5.matter = .yes ∧
      allocation check_5a8f058c4f93_5 x = .yes ∧ x.performed check_5a8f058c4f93_5.office check_5a8f058c4f93_5.matter = .no :=
  missing_iff _ _
example : tests check_5a8f058c4f93_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第四条（节选）　发展改革、教育、工业和信息化、财政、人力资源社会保障、市场监管等有关部门在各自职责范围内，做好技术经理人培育发展有关工作。
职责分工事项
-/
def check_efe234ed0d7d_4 : Rule := ⟨.allocated, "发展改革、教育、工业和信息化、财政、人力资源社会保障、市场监管等有关部门", "做好技术经理人培育发展有关工作"⟩
theorem rule_efe234ed0d7d_4 (x : Record) :
    assess check_efe234ed0d7d_4 x = .missing ↔
      x.inScope check_efe234ed0d7d_4.office check_efe234ed0d7d_4.matter = .yes ∧
      allocation check_efe234ed0d7d_4 x = .yes ∧ x.performed check_efe234ed0d7d_4.office check_efe234ed0d7d_4.matter = .no :=
  missing_iff _ _
example : tests check_efe234ed0d7d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第四条（节选）　其他有关部门按照各自的职责配合民政部门做好拥军优属工作。
职责分工事项
-/
def check_2947e2d52673_4 : Rule := ⟨.allocated, "其他有关部门", "配合民政部门做好拥军优属工作"⟩
theorem rule_2947e2d52673_4 (x : Record) :
    assess check_2947e2d52673_4 x = .missing ↔
      x.inScope check_2947e2d52673_4.office check_2947e2d52673_4.matter = .yes ∧
      allocation check_2947e2d52673_4 x = .yes ∧ x.performed check_2947e2d52673_4.office check_2947e2d52673_4.matter = .no :=
  missing_iff _ _
example : tests check_2947e2d52673_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第八条（节选）　高新技术产业开发区管理委员会、经济技术开发区管理委员会、新站高新技术产业开发区管理委员会、安徽巢湖经济开发区管理委员会应当在各自职责范围内做好文明行为促进有关工作。
职责分工事项
-/
def check_78a127bf9176_8 : Rule := ⟨.allocated, "高新技术产业开发区管理委员会、经济技术开发区管理委员会、新站高新技术产业开发区管理委员会、安徽巢湖经济开发区管理委员会", "做好文明行为促进有关工作"⟩
theorem rule_78a127bf9176_8 (x : Record) :
    assess check_78a127bf9176_8 x = .missing ↔
      x.inScope check_78a127bf9176_8.office check_78a127bf9176_8.matter = .yes ∧
      allocation check_78a127bf9176_8 x = .yes ∧ x.performed check_78a127bf9176_8.office check_78a127bf9176_8.matter = .no :=
  missing_iff _ _
example : tests check_78a127bf9176_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第四条（节选）　市、县（市、区）、乡镇人民政府负责本行政区域内的文物保护和管理工作。
直接负责事项
-/
def check_c88ce677dfa7_4 : Rule := ⟨.direct, "市、县（市、区）、乡镇人民政府", "本行政区域内的文物保护和管理工作"⟩
theorem rule_c88ce677dfa7_4 (x : Record) :
    assess check_c88ce677dfa7_4 x = .missing ↔
      x.inScope check_c88ce677dfa7_4.office check_c88ce677dfa7_4.matter = .yes ∧
      allocation check_c88ce677dfa7_4 x = .yes ∧ x.performed check_c88ce677dfa7_4.office check_c88ce677dfa7_4.matter = .no :=
  missing_iff _ _
example : tests check_c88ce677dfa7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第五条（节选）　市、县（市）区城市管理主管部门负责机动车公共停车场管理的指导、协调和监督工作。
直接负责事项
-/
def check_f48c7f0b6012_5 : Rule := ⟨.direct, "市、县（市）区城市管理主管部门", "机动车公共停车场管理的指导、协调和监督工作"⟩
theorem rule_f48c7f0b6012_5 (x : Record) :
    assess check_f48c7f0b6012_5 x = .missing ↔
      x.inScope check_f48c7f0b6012_5.office check_f48c7f0b6012_5.matter = .yes ∧
      allocation check_f48c7f0b6012_5 x = .yes ∧ x.performed check_f48c7f0b6012_5.office check_f48c7f0b6012_5.matter = .no :=
  missing_iff _ _
example : tests check_f48c7f0b6012_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第三条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内的水工程行政管理工作。
直接负责事项
-/
def check_5f508ca6ec35_3 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内的水工程行政管理工作"⟩
theorem rule_5f508ca6ec35_3 (x : Record) :
    assess check_5f508ca6ec35_3 x = .missing ↔
      x.inScope check_5f508ca6ec35_3.office check_5f508ca6ec35_3.matter = .yes ∧
      allocation check_5f508ca6ec35_3 x = .yes ∧ x.performed check_5f508ca6ec35_3.office check_5f508ca6ec35_3.matter = .no :=
  missing_iff _ _
example : tests check_5f508ca6ec35_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十五条（节选）　市、县（市）区水行政主管部门负责本行政区域内节约用水工作的组织、指导和监督。
直接负责事项
-/
def check_c6737056e579_25 : Rule := ⟨.direct, "市、县（市）区水行政主管部门", "本行政区域内节约用水工作的组织、指导和监督"⟩
theorem rule_c6737056e579_25 (x : Record) :
    assess check_c6737056e579_25 x = .missing ↔
      x.inScope check_c6737056e579_25.office check_c6737056e579_25.matter = .yes ∧
      allocation check_c6737056e579_25 x = .yes ∧ x.performed check_c6737056e579_25.office check_c6737056e579_25.matter = .no :=
  missing_iff _ _
example : tests check_c6737056e579_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十二条（节选）　生态环境部门负责入河排污口设置和使用监督管理工作。
直接负责事项
-/
def check_537a7c9d3a5a_22 : Rule := ⟨.direct, "生态环境部门", "入河排污口设置和使用监督管理工作"⟩
theorem rule_537a7c9d3a5a_22 (x : Record) :
    assess check_537a7c9d3a5a_22 x = .missing ↔
      x.inScope check_537a7c9d3a5a_22.office check_537a7c9d3a5a_22.matter = .yes ∧
      allocation check_537a7c9d3a5a_22 x = .yes ∧ x.performed check_537a7c9d3a5a_22.office check_537a7c9d3a5a_22.matter = .no :=
  missing_iff _ _
example : tests check_537a7c9d3a5a_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三条（节选）　高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、安徽巢湖经济开发区管理委员会应当在各自职责范围内依法做好消防工作。
职责分工事项
-/
def check_d236f17a97c9_3 : Rule := ⟨.allocated, "高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、安徽巢湖经济开发区管理委员会", "依法做好消防工作"⟩
theorem rule_d236f17a97c9_3 (x : Record) :
    assess check_d236f17a97c9_3 x = .missing ↔
      x.inScope check_d236f17a97c9_3.office check_d236f17a97c9_3.matter = .yes ∧
      allocation check_d236f17a97c9_3 x = .yes ∧ x.performed check_d236f17a97c9_3.office check_d236f17a97c9_3.matter = .no :=
  missing_iff _ _
example : tests check_d236f17a97c9_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四条（节选）　市、县（市）区人民政府有关部门在各自职责范围内，依法做好消防工作。
职责分工事项
-/
def check_d236f17a97c9_4 : Rule := ⟨.allocated, "市、县（市）区人民政府有关部门", "依法做好消防工作"⟩
theorem rule_d236f17a97c9_4 (x : Record) :
    assess check_d236f17a97c9_4 x = .missing ↔
      x.inScope check_d236f17a97c9_4.office check_d236f17a97c9_4.matter = .yes ∧
      allocation check_d236f17a97c9_4 x = .yes ∧ x.performed check_d236f17a97c9_4.office check_d236f17a97c9_4.matter = .no :=
  missing_iff _ _
example : tests check_d236f17a97c9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文节选
第四条（节选）　交通运输、工商行政管理、质量技术监督等部门应当在各自职责范围内，协同做好燃放烟花爆竹安全管理相关工作。
职责分工事项
-/
def check_4538fa36d0d2_4 : Rule := ⟨.allocated, "交通运输、工商行政管理、质量技术监督等部门", "协同做好燃放烟花爆竹安全管理相关工作"⟩
theorem rule_4538fa36d0d2_4 (x : Record) :
    assess check_4538fa36d0d2_4 x = .missing ↔
      x.inScope check_4538fa36d0d2_4.office check_4538fa36d0d2_4.matter = .yes ∧
      allocation check_4538fa36d0d2_4 x = .yes ∧ x.performed check_4538fa36d0d2_4.office check_4538fa36d0d2_4.matter = .no :=
  missing_iff _ _
example : tests check_4538fa36d0d2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第五条（节选）　其他有关部门在各自职责范围内，依法做好燃气管理工作。
职责分工事项
-/
def check_4025f028eb97_5 : Rule := ⟨.allocated, "其他有关部门", "依法做好燃气管理工作"⟩
theorem rule_4025f028eb97_5 (x : Record) :
    assess check_4025f028eb97_5 x = .missing ↔
      x.inScope check_4025f028eb97_5.office check_4025f028eb97_5.matter = .yes ∧
      allocation check_4025f028eb97_5 x = .yes ∧ x.performed check_4025f028eb97_5.office check_4025f028eb97_5.matter = .no :=
  missing_iff _ _
example : tests check_4025f028eb97_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第五条（节选）　市建设、规划、市容、国土、工商、环保、公安、城市管理行政执法等有关部门应当按照各自职责，负责环城公园有关监督管理工作。
职责分工事项
-/
def check_f0ff3d26269a_5 : Rule := ⟨.allocated, "市建设、规划、市容、国土、工商、环保、公安、城市管理行政执法等有关部门", "负责环城公园有关监督管理工作"⟩
theorem rule_f0ff3d26269a_5 (x : Record) :
    assess check_f0ff3d26269a_5 x = .missing ↔
      x.inScope check_f0ff3d26269a_5.office check_f0ff3d26269a_5.matter = .yes ∧
      allocation check_f0ff3d26269a_5 x = .yes ∧ x.performed check_f0ff3d26269a_5.office check_f0ff3d26269a_5.matter = .no :=
  missing_iff _ _
example : tests check_f0ff3d26269a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第六条（节选）　发展和改革、经济和信息化、生态环境、自然资源和规划、城乡建设、公安、卫生健康、文化和旅游、财政、农业农村、机关事务管理等部门在各自职责范围内做好生活垃圾分类管理相关工作。
职责分工事项
-/
def check_e29b95f24a95_6 : Rule := ⟨.allocated, "发展和改革、经济和信息化、生态环境、自然资源和规划、城乡建设、公安、卫生健康、文化和旅游、财政、农业农村、机关事务管理等部门", "做好生活垃圾分类管理相关工作"⟩
theorem rule_e29b95f24a95_6 (x : Record) :
    assess check_e29b95f24a95_6 x = .missing ↔
      x.inScope check_e29b95f24a95_6.office check_e29b95f24a95_6.matter = .yes ∧
      allocation check_e29b95f24a95_6 x = .yes ∧ x.performed check_e29b95f24a95_6.office check_e29b95f24a95_6.matter = .no :=
  missing_iff _ _
example : tests check_e29b95f24a95_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第五条（节选）　发展和改革、教育、科技、经济和信息化、司法行政、财政、人力资源和社会保障、商务、卫生健康、金融监督管理、海关等部门按照各自职责做好知识产权保护与促进相关工作。
职责分工事项
-/
def check_f5d3abf38a96_5 : Rule := ⟨.allocated, "发展和改革、教育、科技、经济和信息化、司法行政、财政、人力资源和社会保障、商务、卫生健康、金融监督管理、海关等部门", "做好知识产权保护与促进相关工作"⟩
theorem rule_f5d3abf38a96_5 (x : Record) :
    assess check_f5d3abf38a96_5 x = .missing ↔
      x.inScope check_f5d3abf38a96_5.office check_f5d3abf38a96_5.matter = .yes ∧
      allocation check_f5d3abf38a96_5 x = .yes ∧ x.performed check_f5d3abf38a96_5.office check_f5d3abf38a96_5.matter = .no :=
  missing_iff _ _
example : tests check_f5d3abf38a96_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第八条（节选）　市知识产权部门负责做好科技创新工作中知识产权保护等工作。
直接负责事项
-/
def check_9f4cb42d018c_8 : Rule := ⟨.direct, "市知识产权部门", "做好科技创新工作中知识产权保护等工作"⟩
theorem rule_9f4cb42d018c_8 (x : Record) :
    assess check_9f4cb42d018c_8 x = .missing ↔
      x.inScope check_9f4cb42d018c_8.office check_9f4cb42d018c_8.matter = .yes ∧
      allocation check_9f4cb42d018c_8 x = .yes ∧ x.performed check_9f4cb42d018c_8.office check_9f4cb42d018c_8.matter = .no :=
  missing_iff _ _
example : tests check_9f4cb42d018c_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第六条（节选）　发展改革、规划、财政、经济和信息化、国土资源、房产、地震、水务、林业和园林、环境保护、统计、税务、公安消防等行政主管部门在各自职责范围内，共同做好绿色建筑发展工作。
职责分工事项
-/
def check_70211215ceab_6 : Rule := ⟨.allocated, "发展改革、规划、财政、经济和信息化、国土资源、房产、地震、水务、林业和园林、环境保护、统计、税务、公安消防等行政主管部门", "共同做好绿色建筑发展工作"⟩
theorem rule_70211215ceab_6 (x : Record) :
    assess check_70211215ceab_6 x = .missing ↔
      x.inScope check_70211215ceab_6.office check_70211215ceab_6.matter = .yes ∧
      allocation check_70211215ceab_6 x = .yes ∧ x.performed check_70211215ceab_6.office check_70211215ceab_6.matter = .no :=
  missing_iff _ _
example : tests check_70211215ceab_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十七条（节选）　市、县（市）区人民政府机关事务管理部门负责组织实施公共机构办公建筑绿色节能改造工作。
直接负责事项
-/
def check_70211215ceab_27 : Rule := ⟨.direct, "市、县（市）区人民政府机关事务管理部门", "组织实施公共机构办公建筑绿色节能改造工作"⟩
theorem rule_70211215ceab_27 (x : Record) :
    assess check_70211215ceab_27 x = .missing ↔
      x.inScope check_70211215ceab_27.office check_70211215ceab_27.matter = .yes ∧
      allocation check_70211215ceab_27 x = .yes ∧ x.performed check_70211215ceab_27.office check_70211215ceab_27.matter = .no :=
  missing_iff _ _
example : tests check_70211215ceab_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四条（节选）　市、县（市）区人民政府公安机关交通管理部门以及相当于同级的公安机关交通管理部门负责本辖区内的道路交通安全管理工作。
直接负责事项
-/
def check_c8b59d605363_4 : Rule := ⟨.direct, "市、县（市）区人民政府公安机关交通管理部门以及相当于同级的公安机关交通管理部门", "本辖区内的道路交通安全管理工作"⟩
theorem rule_c8b59d605363_4 (x : Record) :
    assess check_c8b59d605363_4 x = .missing ↔
      x.inScope check_c8b59d605363_4.office check_c8b59d605363_4.matter = .yes ∧
      allocation check_c8b59d605363_4 x = .yes ∧ x.performed check_c8b59d605363_4.office check_c8b59d605363_4.matter = .no :=
  missing_iff _ _
example : tests check_c8b59d605363_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第四条（节选）　市场监督管理部门负责非机动车生产、销售以及相关产品质量的监督管理。
直接负责事项
-/
def check_a761f4bb454d_4 : Rule := ⟨.direct, "市场监督管理部门", "非机动车生产、销售以及相关产品质量的监督管理"⟩
theorem rule_a761f4bb454d_4 (x : Record) :
    assess check_a761f4bb454d_4 x = .missing ↔
      x.inScope check_a761f4bb454d_4.office check_a761f4bb454d_4.matter = .yes ∧
      allocation check_a761f4bb454d_4 x = .yes ∧ x.performed check_a761f4bb454d_4.office check_a761f4bb454d_4.matter = .no :=
  missing_iff _ _
example : tests check_a761f4bb454d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
