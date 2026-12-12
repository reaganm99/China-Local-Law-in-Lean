import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十二条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_ccda66aa0b63_52 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_ccda66aa0b63_52 (x : Record) :
    assess check_ccda66aa0b63_52 x = .missing ↔
      x.inScope check_ccda66aa0b63_52.office check_ccda66aa0b63_52.matter = .yes ∧
      allocation check_ccda66aa0b63_52 x = .yes ∧ x.performed check_ccda66aa0b63_52.office check_ccda66aa0b63_52.matter = .no :=
  missing_iff _ _
example : tests check_ccda66aa0b63_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第四条（节选）　乡（镇）人民政府负责乡（镇）国土空间规划、村庄规划编制和宅基地审批、农村住房质量安全管理以及监督执法工作。
直接负责事项
-/
def check_f78c0f63a0fc_4 : Rule := ⟨.direct, "乡（镇）人民政府", "乡（镇）国土空间规划、村庄规划编制和宅基地审批、农村住房质量安全管理以及监督执法工作"⟩
theorem rule_f78c0f63a0fc_4 (x : Record) :
    assess check_f78c0f63a0fc_4 x = .missing ↔
      x.inScope check_f78c0f63a0fc_4.office check_f78c0f63a0fc_4.matter = .yes ∧
      allocation check_f78c0f63a0fc_4 x = .yes ∧ x.performed check_f78c0f63a0fc_4.office check_f78c0f63a0fc_4.matter = .no :=
  missing_iff _ _
example : tests check_f78c0f63a0fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第五条（节选）　市、县（区）人民政府自然资源主管部门负责乡（镇）国土空间规划、村庄规划编制的指导审查以及农用地转用、房屋权属登记等监督管理工作。
直接负责事项
-/
def check_f78c0f63a0fc_5 : Rule := ⟨.direct, "市、县（区）人民政府自然资源主管部门", "乡（镇）国土空间规划、村庄规划编制的指导审查以及农用地转用、房屋权属登记等监督管理工作"⟩
theorem rule_f78c0f63a0fc_5 (x : Record) :
    assess check_f78c0f63a0fc_5 x = .missing ↔
      x.inScope check_f78c0f63a0fc_5.office check_f78c0f63a0fc_5.matter = .yes ∧
      allocation check_f78c0f63a0fc_5 x = .yes ∧ x.performed check_f78c0f63a0fc_5.office check_f78c0f63a0fc_5.matter = .no :=
  missing_iff _ _
example : tests check_f78c0f63a0fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第五条（节选）　其他相关部门按照各自职责，负责机动车停车设施规划建设和停放管理相关工作。
职责分工事项
-/
def check_75c11ec3df8f_5 : Rule := ⟨.allocated, "其他相关部门", "负责机动车停车设施规划建设和停放管理相关工作"⟩
theorem rule_75c11ec3df8f_5 (x : Record) :
    assess check_75c11ec3df8f_5 x = .missing ↔
      x.inScope check_75c11ec3df8f_5.office check_75c11ec3df8f_5.matter = .yes ∧
      allocation check_75c11ec3df8f_5 x = .yes ∧ x.performed check_75c11ec3df8f_5.office check_75c11ec3df8f_5.matter = .no :=
  missing_iff _ _
example : tests check_75c11ec3df8f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四条（节选）　市、县（区）住房和城乡建设部门负责本行政区域内燃气监督管理工作。
直接负责事项
-/
def check_a9765f70e928_4 : Rule := ⟨.direct, "市、县（区）住房和城乡建设部门", "本行政区域内燃气监督管理工作"⟩
theorem rule_a9765f70e928_4 (x : Record) :
    assess check_a9765f70e928_4 x = .missing ↔
      x.inScope check_a9765f70e928_4.office check_a9765f70e928_4.matter = .yes ∧
      allocation check_a9765f70e928_4 x = .yes ∧ x.performed check_a9765f70e928_4.office check_a9765f70e928_4.matter = .no :=
  missing_iff _ _
example : tests check_a9765f70e928_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第八条（节选）　水土保持机构负责管理划定的封禁的山区、丘陵区、风沙区以及容易发生水土流失的其他区域。
直接负责事项
-/
def check_bfba18517205_8 : Rule := ⟨.direct, "水土保持机构", "管理划定的封禁的山区、丘陵区、风沙区以及容易发生水土流失的其他区域"⟩
theorem rule_bfba18517205_8 (x : Record) :
    assess check_bfba18517205_8 x = .missing ↔
      x.inScope check_bfba18517205_8.office check_bfba18517205_8.matter = .yes ∧
      allocation check_bfba18517205_8 x = .yes ∧ x.performed check_bfba18517205_8.office check_bfba18517205_8.matter = .no :=
  missing_iff _ _
example : tests check_bfba18517205_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第五条（节选）　财政、自然资源、生态环境、农业农村、卫生健康、工业和信息化、能源、气象等部门在各自职责范围内，共同做好董志塬保护工作。
职责分工事项
-/
def check_56798317ad8d_5 : Rule := ⟨.allocated, "财政、自然资源、生态环境、农业农村、卫生健康、工业和信息化、能源、气象等部门", "共同做好董志塬保护工作"⟩
theorem rule_56798317ad8d_5 (x : Record) :
    assess check_56798317ad8d_5 x = .missing ↔
      x.inScope check_56798317ad8d_5.office check_56798317ad8d_5.matter = .yes ∧
      allocation check_56798317ad8d_5 x = .yes ∧ x.performed check_56798317ad8d_5.office check_56798317ad8d_5.matter = .no :=
  missing_iff _ _
example : tests check_56798317ad8d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
