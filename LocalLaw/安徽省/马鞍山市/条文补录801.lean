import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第五条（节选）　文化和旅游部门负责本行政区域内乡村旅游工作的统筹协调、政策指导、宣传推介和监督管理等工作。
直接负责事项
-/
def check_d7957285c5c0_5 : Rule := ⟨.direct, "文化和旅游部门", "本行政区域内乡村旅游工作的统筹协调、政策指导、宣传推介和监督管理等工作"⟩
theorem rule_d7957285c5c0_5 (x : Record) :
    assess check_d7957285c5c0_5 x = .missing ↔
      x.inScope check_d7957285c5c0_5.office check_d7957285c5c0_5.matter = .yes ∧
      allocation check_d7957285c5c0_5 x = .yes ∧ x.performed check_d7957285c5c0_5.office check_d7957285c5c0_5.matter = .no :=
  missing_iff _ _
example : tests check_d7957285c5c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第六条（节选）　市、县（区）人民政府卫生健康主管部门负责本行政区域内健康影响评估工作的统筹协调、政策指导、宣传倡导和监督管理等工作。
直接负责事项
-/
def check_7ec458a6a509_6 : Rule := ⟨.direct, "市、县（区）人民政府卫生健康主管部门", "本行政区域内健康影响评估工作的统筹协调、政策指导、宣传倡导和监督管理等工作"⟩
theorem rule_7ec458a6a509_6 (x : Record) :
    assess check_7ec458a6a509_6 x = .missing ↔
      x.inScope check_7ec458a6a509_6.office check_7ec458a6a509_6.matter = .yes ∧
      allocation check_7ec458a6a509_6 x = .yes ∧ x.performed check_7ec458a6a509_6.office check_7ec458a6a509_6.matter = .no :=
  missing_iff _ _
example : tests check_7ec458a6a509_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五条（节选）　卫生健康部门负责推进医养结合和老年健康服务工作。
直接负责事项
-/
def check_9fdd23174186_5 : Rule := ⟨.direct, "卫生健康部门", "推进医养结合和老年健康服务工作"⟩
theorem rule_9fdd23174186_5 (x : Record) :
    assess check_9fdd23174186_5 x = .missing ↔
      x.inScope check_9fdd23174186_5.office check_9fdd23174186_5.matter = .yes ∧
      allocation check_9fdd23174186_5 x = .yes ∧ x.performed check_9fdd23174186_5.office check_9fdd23174186_5.matter = .no :=
  missing_iff _ _
example : tests check_9fdd23174186_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第六条（节选）　自然资源和规划部门负责城市更新相关的国土空间详细规划、用地保障等工作。
直接负责事项
-/
def check_3c89a3d34a41_6 : Rule := ⟨.direct, "自然资源和规划部门", "城市更新相关的国土空间详细规划、用地保障等工作"⟩
theorem rule_3c89a3d34a41_6 (x : Record) :
    assess check_3c89a3d34a41_6 x = .missing ↔
      x.inScope check_3c89a3d34a41_6.office check_3c89a3d34a41_6.matter = .yes ∧
      allocation check_3c89a3d34a41_6 x = .yes ∧ x.performed check_3c89a3d34a41_6.office check_3c89a3d34a41_6.matter = .no :=
  missing_iff _ _
example : tests check_3c89a3d34a41_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三十二条（节选）　公安机关、城市管理部门应当按照各自职责合理设置机动车和非机动车停放点位。
职责分工事项
-/
def check_7a374cbff06e_32 : Rule := ⟨.allocated, "公安机关、城市管理部门", "合理设置机动车和非机动车停放点位"⟩
theorem rule_7a374cbff06e_32 (x : Record) :
    assess check_7a374cbff06e_32 x = .missing ↔
      x.inScope check_7a374cbff06e_32.office check_7a374cbff06e_32.matter = .yes ∧
      allocation check_7a374cbff06e_32 x = .yes ∧ x.performed check_7a374cbff06e_32.office check_7a374cbff06e_32.matter = .no :=
  missing_iff _ _
example : tests check_7a374cbff06e_32 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第三条（节选）　市、县（区）、乡镇人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_ca0e308ea003_3 : Rule := ⟨.direct, "市、县（区）、乡镇人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_ca0e308ea003_3 (x : Record) :
    assess check_ca0e308ea003_3 x = .missing ↔
      x.inScope check_ca0e308ea003_3.office check_ca0e308ea003_3.matter = .yes ∧
      allocation check_ca0e308ea003_3 x = .yes ∧ x.performed check_ca0e308ea003_3.office check_ca0e308ea003_3.matter = .no :=
  missing_iff _ _
example : tests check_ca0e308ea003_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第五条（节选）　公安机关交通管理部门负责道路红线以内的机动车停车泊位管理和停车行为管理。
直接负责事项
-/
def check_c77c1758e643_5 : Rule := ⟨.direct, "公安机关交通管理部门", "道路红线以内的机动车停车泊位管理和停车行为管理"⟩
theorem rule_c77c1758e643_5 (x : Record) :
    assess check_c77c1758e643_5 x = .missing ↔
      x.inScope check_c77c1758e643_5.office check_c77c1758e643_5.matter = .yes ∧
      allocation check_c77c1758e643_5 x = .yes ∧ x.performed check_c77c1758e643_5.office check_c77c1758e643_5.matter = .no :=
  missing_iff _ _
example : tests check_c77c1758e643_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文节选
第九条（节选）　城市管理行政执法部门负责依法查处燃放烟花爆竹影响环境卫生、毁坏城市绿化和市政设施等行为。
直接负责事项
-/
def check_84c167969dd8_9 : Rule := ⟨.direct, "城市管理行政执法部门", "依法查处燃放烟花爆竹影响环境卫生、毁坏城市绿化和市政设施等行为"⟩
theorem rule_84c167969dd8_9 (x : Record) :
    assess check_84c167969dd8_9 x = .missing ↔
      x.inScope check_84c167969dd8_9.office check_84c167969dd8_9.matter = .yes ∧
      allocation check_84c167969dd8_9 x = .yes ∧ x.performed check_84c167969dd8_9.office check_84c167969dd8_9.matter = .no :=
  missing_iff _ _
example : tests check_84c167969dd8_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第六条（节选）　生态环境部门负责生活垃圾处理污染防治工作的统一监督管理。
直接负责事项
-/
def check_4bf8addc7eae_6 : Rule := ⟨.direct, "生态环境部门", "生活垃圾处理污染防治工作的统一监督管理"⟩
theorem rule_4bf8addc7eae_6 (x : Record) :
    assess check_4bf8addc7eae_6 x = .missing ↔
      x.inScope check_4bf8addc7eae_6.office check_4bf8addc7eae_6.matter = .yes ∧
      allocation check_4bf8addc7eae_6 x = .yes ∧ x.performed check_4bf8addc7eae_6.office check_4bf8addc7eae_6.matter = .no :=
  missing_iff _ _
example : tests check_4bf8addc7eae_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_65c545c4f346_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_65c545c4f346_5 (x : Record) :
    assess check_65c545c4f346_5 x = .missing ↔
      x.inScope check_65c545c4f346_5.office check_65c545c4f346_5.matter = .yes ∧
      allocation check_65c545c4f346_5 x = .yes ∧ x.performed check_65c545c4f346_5.office check_65c545c4f346_5.matter = .no :=
  missing_iff _ _
example : tests check_65c545c4f346_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第五条（节选）　市、县（区）人民政府各有关职能部门在各自职责范围内，负责有关非物质文化遗产工作。
职责分工事项
-/
def check_db93bfc20414_5 : Rule := ⟨.allocated, "市、县（区）人民政府各有关职能部门", "负责有关非物质文化遗产工作"⟩
theorem rule_db93bfc20414_5 (x : Record) :
    assess check_db93bfc20414_5 x = .missing ↔
      x.inScope check_db93bfc20414_5.office check_db93bfc20414_5.matter = .yes ∧
      allocation check_db93bfc20414_5 x = .yes ∧ x.performed check_db93bfc20414_5.office check_db93bfc20414_5.matter = .no :=
  missing_iff _ _
example : tests check_db93bfc20414_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
