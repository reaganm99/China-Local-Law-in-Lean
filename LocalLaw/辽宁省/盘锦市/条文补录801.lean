import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第三条（节选）　市住房和城乡建设行政主管部门负责全市城镇规划区内的城镇绿化工作。
直接负责事项
-/
def check_31bcd5be220a_3 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市城镇规划区内的城镇绿化工作"⟩
theorem rule_31bcd5be220a_3 (x : Record) :
    assess check_31bcd5be220a_3 x = .missing ↔
      x.inScope check_31bcd5be220a_3.office check_31bcd5be220a_3.matter = .yes ∧
      allocation check_31bcd5be220a_3 x = .yes ∧ x.performed check_31bcd5be220a_3.office check_31bcd5be220a_3.matter = .no :=
  missing_iff _ _
example : tests check_31bcd5be220a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第四条（节选）　市住房和城乡建设行政主管部门负责全市工程质量监督管理工作。
直接负责事项
-/
def check_8dc7d9afe504_4 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市工程质量监督管理工作"⟩
theorem rule_8dc7d9afe504_4 (x : Record) :
    assess check_8dc7d9afe504_4 x = .missing ↔
      x.inScope check_8dc7d9afe504_4.office check_8dc7d9afe504_4.matter = .yes ∧
      allocation check_8dc7d9afe504_4 x = .yes ∧ x.performed check_8dc7d9afe504_4.office check_8dc7d9afe504_4.matter = .no :=
  missing_iff _ _
example : tests check_8dc7d9afe504_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第四条（节选）　县（区）人民政府负责统筹协调和组织实施本辖区内机动车停放设施的规划、建设、管理和机动车停放行为的管理。
直接负责事项
-/
def check_0fe9c2265cb7_4 : Rule := ⟨.direct, "县（区）人民政府", "统筹协调和组织实施本辖区内机动车停放设施的规划、建设、管理和机动车停放行为的管理"⟩
theorem rule_0fe9c2265cb7_4 (x : Record) :
    assess check_0fe9c2265cb7_4 x = .missing ↔
      x.inScope check_0fe9c2265cb7_4.office check_0fe9c2265cb7_4.matter = .yes ∧
      allocation check_0fe9c2265cb7_4 x = .yes ∧ x.performed check_0fe9c2265cb7_4.office check_0fe9c2265cb7_4.matter = .no :=
  missing_iff _ _
example : tests check_0fe9c2265cb7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第四条（节选）　市、县（区）民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_dad7e0fe9aa0_4 : Rule := ⟨.direct, "市、县（区）民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_dad7e0fe9aa0_4 (x : Record) :
    assess check_dad7e0fe9aa0_4 x = .missing ↔
      x.inScope check_dad7e0fe9aa0_4.office check_dad7e0fe9aa0_4.matter = .yes ∧
      allocation check_dad7e0fe9aa0_4 x = .yes ∧ x.performed check_dad7e0fe9aa0_4.office check_dad7e0fe9aa0_4.matter = .no :=
  missing_iff _ _
example : tests check_dad7e0fe9aa0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第五条（节选）　市、县（区）气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作。
直接负责事项
-/
def check_5f91d40d7d95_5 : Rule := ⟨.direct, "市、县（区）气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作"⟩
theorem rule_5f91d40d7d95_5 (x : Record) :
    assess check_5f91d40d7d95_5 x = .missing ↔
      x.inScope check_5f91d40d7d95_5.office check_5f91d40d7d95_5.matter = .yes ∧
      allocation check_5f91d40d7d95_5 x = .yes ∧ x.performed check_5f91d40d7d95_5.office check_5f91d40d7d95_5.matter = .no :=
  missing_iff _ _
example : tests check_5f91d40d7d95_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内的湿地保护工作。
直接负责事项
-/
def check_5cacc39e9402_4 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内的湿地保护工作"⟩
theorem rule_5cacc39e9402_4 (x : Record) :
    assess check_5cacc39e9402_4 x = .missing ↔
      x.inScope check_5cacc39e9402_4.office check_5cacc39e9402_4.matter = .yes ∧
      allocation check_5cacc39e9402_4 x = .yes ∧ x.performed check_5cacc39e9402_4.office check_5cacc39e9402_4.matter = .no :=
  missing_iff _ _
example : tests check_5cacc39e9402_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第五条（节选）　市住房和城乡建设行政主管部门负责本市物业管理工作的指导、监督和管理工作。
直接负责事项
-/
def check_7ec2117abf3f_5 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "本市物业管理工作的指导、监督和管理工作"⟩
theorem rule_7ec2117abf3f_5 (x : Record) :
    assess check_7ec2117abf3f_5 x = .missing ↔
      x.inScope check_7ec2117abf3f_5.office check_7ec2117abf3f_5.matter = .yes ∧
      allocation check_7ec2117abf3f_5 x = .yes ∧ x.performed check_7ec2117abf3f_5.office check_7ec2117abf3f_5.matter = .no :=
  missing_iff _ _
example : tests check_7ec2117abf3f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第七条（节选）　生态环境行政主管部门负责对有害垃圾的利用、处置实施监督管理。
直接负责事项
-/
def check_89320eefb500_7 : Rule := ⟨.direct, "生态环境行政主管部门", "对有害垃圾的利用、处置实施监督管理"⟩
theorem rule_89320eefb500_7 (x : Record) :
    assess check_89320eefb500_7 x = .missing ↔
      x.inScope check_89320eefb500_7.office check_89320eefb500_7.matter = .yes ∧
      allocation check_89320eefb500_7 x = .yes ∧ x.performed check_89320eefb500_7.office check_89320eefb500_7.matter = .no :=
  missing_iff _ _
example : tests check_89320eefb500_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
