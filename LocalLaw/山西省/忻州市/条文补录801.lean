import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第五条（节选）　市、县（市、区）人民政府乡村人居环境治理工作主管部门负责本行政区域内乡村人居环境治理的综合协调和监督管理工作。
直接负责事项
-/
def check_e42f7b6b9aee_5 : Rule := ⟨.direct, "市、县（市、区）人民政府乡村人居环境治理工作主管部门", "本行政区域内乡村人居环境治理的综合协调和监督管理工作"⟩
theorem rule_e42f7b6b9aee_5 (x : Record) :
    assess check_e42f7b6b9aee_5 x = .missing ↔
      x.inScope check_e42f7b6b9aee_5.office check_e42f7b6b9aee_5.matter = .yes ∧
      allocation check_e42f7b6b9aee_5 x = .yes ∧ x.performed check_e42f7b6b9aee_5.office check_e42f7b6b9aee_5.matter = .no :=
  missing_iff _ _
example : tests check_e42f7b6b9aee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第四条（节选）　市人民政府有关部门在各自职责范围内，负责五台山风景名胜区的监督和管理工作。
职责分工事项
-/
def check_0862ef7bf1b2_4 : Rule := ⟨.allocated, "市人民政府有关部门", "负责五台山风景名胜区的监督和管理工作"⟩
theorem rule_0862ef7bf1b2_4 (x : Record) :
    assess check_0862ef7bf1b2_4 x = .missing ↔
      x.inScope check_0862ef7bf1b2_4.office check_0862ef7bf1b2_4.matter = .yes ∧
      allocation check_0862ef7bf1b2_4 x = .yes ∧ x.performed check_0862ef7bf1b2_4.office check_0862ef7bf1b2_4.matter = .no :=
  missing_iff _ _
example : tests check_0862ef7bf1b2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第五条（节选）　市人民政府草原行政主管部门负责亚高山草甸保护的监督管理工作。
直接负责事项
-/
def check_a749ce24d6e2_5 : Rule := ⟨.direct, "市人民政府草原行政主管部门", "亚高山草甸保护的监督管理工作"⟩
theorem rule_a749ce24d6e2_5 (x : Record) :
    assess check_a749ce24d6e2_5 x = .missing ↔
      x.inScope check_a749ce24d6e2_5.office check_a749ce24d6e2_5.matter = .yes ∧
      allocation check_a749ce24d6e2_5 x = .yes ∧ x.performed check_a749ce24d6e2_5.office check_a749ce24d6e2_5.matter = .no :=
  missing_iff _ _
example : tests check_a749ce24d6e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第四条（节选）　代县人民政府负责代县历史文化名城的规划、保护、修复、利用和监督管理等工作；
直接负责事项
-/
def check_726f3aaf580b_4 : Rule := ⟨.direct, "代县人民政府", "代县历史文化名城的规划、保护、修复、利用和监督管理等工作"⟩
theorem rule_726f3aaf580b_4 (x : Record) :
    assess check_726f3aaf580b_4 x = .missing ↔
      x.inScope check_726f3aaf580b_4.office check_726f3aaf580b_4.matter = .yes ∧
      allocation check_726f3aaf580b_4 x = .yes ∧ x.performed check_726f3aaf580b_4.office check_726f3aaf580b_4.matter = .no :=
  missing_iff _ _
example : tests check_726f3aaf580b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第四条（节选）　市、县（市、区）人民政府农业农村、规划和自然资源、住房和城乡建设、行政审批、市场监督管理等有关部门按照各自职责负责农村自建房屋的指导和监督管理工作。
职责分工事项
-/
def check_43854c23a3e5_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府农业农村、规划和自然资源、住房和城乡建设、行政审批、市场监督管理等有关部门", "负责农村自建房屋的指导和监督管理工作"⟩
theorem rule_43854c23a3e5_4 (x : Record) :
    assess check_43854c23a3e5_4 x = .missing ↔
      x.inScope check_43854c23a3e5_4.office check_43854c23a3e5_4.matter = .yes ∧
      allocation check_43854c23a3e5_4 x = .yes ∧ x.performed check_43854c23a3e5_4.office check_43854c23a3e5_4.matter = .no :=
  missing_iff _ _
example : tests check_43854c23a3e5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第七条（节选）　发展和改革、财政、住房和城乡建设、生态环境、卫生和健康、能源、地震等部门按照各自职责依法做好相关工作。
职责分工事项
-/
def check_dd9d1d476297_7 : Rule := ⟨.allocated, "发展和改革、财政、住房和城乡建设、生态环境、卫生和健康、能源、地震等部门", "依法做好相关工作"⟩
theorem rule_dd9d1d476297_7 (x : Record) :
    assess check_dd9d1d476297_7 x = .missing ↔
      x.inScope check_dd9d1d476297_7.office check_dd9d1d476297_7.matter = .yes ∧
      allocation check_dd9d1d476297_7 x = .yes ∧ x.performed check_dd9d1d476297_7.office check_dd9d1d476297_7.matter = .no :=
  missing_iff _ _
example : tests check_dd9d1d476297_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第五条（节选）　市、县（市、区）人民政府商务主管部门负责本行政区域内家政服务业监督管理工作。
直接负责事项
-/
def check_bbe16b5affee_5 : Rule := ⟨.direct, "市、县（市、区）人民政府商务主管部门", "本行政区域内家政服务业监督管理工作"⟩
theorem rule_bbe16b5affee_5 (x : Record) :
    assess check_bbe16b5affee_5 x = .missing ↔
      x.inScope check_bbe16b5affee_5.office check_bbe16b5affee_5.matter = .yes ∧
      allocation check_bbe16b5affee_5 x = .yes ∧ x.performed check_bbe16b5affee_5.office check_bbe16b5affee_5.matter = .no :=
  missing_iff _ _
example : tests check_bbe16b5affee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第五条（节选）　城市管理主管部门负责户外广告设施和招牌设置的监督管理工作。
直接负责事项
-/
def check_67704c2485db_5 : Rule := ⟨.direct, "城市管理主管部门", "户外广告设施和招牌设置的监督管理工作"⟩
theorem rule_67704c2485db_5 (x : Record) :
    assess check_67704c2485db_5 x = .missing ↔
      x.inScope check_67704c2485db_5.office check_67704c2485db_5.matter = .yes ∧
      allocation check_67704c2485db_5 x = .yes ∧ x.performed check_67704c2485db_5.office check_67704c2485db_5.matter = .no :=
  missing_iff _ _
example : tests check_67704c2485db_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第六条（节选）　规划、住建、城管、发展改革、市场监管、财政、税务、应急管理、消防、人防等部门按照各自职责，做好机动车停车管理相关工作。
职责分工事项
-/
def check_e15bc0ea569d_6 : Rule := ⟨.allocated, "规划、住建、城管、发展改革、市场监管、财政、税务、应急管理、消防、人防等部门", "做好机动车停车管理相关工作"⟩
theorem rule_e15bc0ea569d_6 (x : Record) :
    assess check_e15bc0ea569d_6 x = .missing ↔
      x.inScope check_e15bc0ea569d_6.office check_e15bc0ea569d_6.matter = .yes ∧
      allocation check_e15bc0ea569d_6 x = .yes ∧ x.performed check_e15bc0ea569d_6.office check_e15bc0ea569d_6.matter = .no :=
  missing_iff _ _
example : tests check_e15bc0ea569d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十二条（节选）　公安机关交通管理部门负责组织协调在待建土地、空闲厂区、边角空地等闲置场所建设临时停车场。
直接负责事项
-/
def check_e15bc0ea569d_12 : Rule := ⟨.direct, "公安机关交通管理部门", "组织协调在待建土地、空闲厂区、边角空地等闲置场所建设临时停车场"⟩
theorem rule_e15bc0ea569d_12 (x : Record) :
    assess check_e15bc0ea569d_12 x = .missing ↔
      x.inScope check_e15bc0ea569d_12.office check_e15bc0ea569d_12.matter = .yes ∧
      allocation check_e15bc0ea569d_12 x = .yes ∧ x.performed check_e15bc0ea569d_12.office check_e15bc0ea569d_12.matter = .no :=
  missing_iff _ _
example : tests check_e15bc0ea569d_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第五条（节选）　市、相关县（市、区）人民政府工业和信息化主管部门负责本行政区域内法兰产业发展的组织、协调、促进等工作。
直接负责事项
-/
def check_30a8bf37de5d_5 : Rule := ⟨.direct, "市、相关县（市、区）人民政府工业和信息化主管部门", "本行政区域内法兰产业发展的组织、协调、促进等工作"⟩
theorem rule_30a8bf37de5d_5 (x : Record) :
    assess check_30a8bf37de5d_5 x = .missing ↔
      x.inScope check_30a8bf37de5d_5.office check_30a8bf37de5d_5.matter = .yes ∧
      allocation check_30a8bf37de5d_5 x = .yes ∧ x.performed check_30a8bf37de5d_5.office check_30a8bf37de5d_5.matter = .no :=
  missing_iff _ _
example : tests check_30a8bf37de5d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动车的登记和道路交通安全管理工作。
直接负责事项
-/
def check_b9a31a5a3abc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动车的登记和道路交通安全管理工作"⟩
theorem rule_b9a31a5a3abc_5 (x : Record) :
    assess check_b9a31a5a3abc_5 x = .missing ↔
      x.inScope check_b9a31a5a3abc_5.office check_b9a31a5a3abc_5.matter = .yes ∧
      allocation check_b9a31a5a3abc_5 x = .yes ∧ x.performed check_b9a31a5a3abc_5.office check_b9a31a5a3abc_5.matter = .no :=
  missing_iff _ _
example : tests check_b9a31a5a3abc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第五条（节选）　市、县（市、区）人民政府卫生健康主管部门负责本行政区域内社区医疗服务的统筹协调和监督管理工作。
直接负责事项
-/
def check_84180c84804b_5 : Rule := ⟨.direct, "市、县（市、区）人民政府卫生健康主管部门", "本行政区域内社区医疗服务的统筹协调和监督管理工作"⟩
theorem rule_84180c84804b_5 (x : Record) :
    assess check_84180c84804b_5 x = .missing ↔
      x.inScope check_84180c84804b_5.office check_84180c84804b_5.matter = .yes ∧
      allocation check_84180c84804b_5 x = .yes ∧ x.performed check_84180c84804b_5.office check_84180c84804b_5.matter = .no :=
  missing_iff _ _
example : tests check_84180c84804b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第五条（节选）　市、县（市、区）人民政府市场监督管理部门负责本行政区域内食品小作坊、小经营店和小摊点食品安全监督管理等相关工作。
直接负责事项
-/
def check_c120e6d173dc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "本行政区域内食品小作坊、小经营店和小摊点食品安全监督管理等相关工作"⟩
theorem rule_c120e6d173dc_5 (x : Record) :
    assess check_c120e6d173dc_5 x = .missing ↔
      x.inScope check_c120e6d173dc_5.office check_c120e6d173dc_5.matter = .yes ∧
      allocation check_c120e6d173dc_5 x = .yes ∧ x.performed check_c120e6d173dc_5.office check_c120e6d173dc_5.matter = .no :=
  missing_iff _ _
example : tests check_c120e6d173dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
