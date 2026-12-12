import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四条（节选）　市城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_751fefcb07a5_4 : Rule := ⟨.direct, "市城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_751fefcb07a5_4 (x : Record) :
    assess check_751fefcb07a5_4 x = .missing ↔
      x.inScope check_751fefcb07a5_4.office check_751fefcb07a5_4.matter = .yes ∧
      allocation check_751fefcb07a5_4 x = .yes ∧ x.performed check_751fefcb07a5_4.office check_751fefcb07a5_4.matter = .no :=
  missing_iff _ _
example : tests check_751fefcb07a5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第四条（节选）　市、县（市）、区市容环境卫生行政主管部门负责本行政区域的市容和环境卫生管理工作。
直接负责事项
-/
def check_9835f3a0e0aa_4 : Rule := ⟨.direct, "市、县（市）、区市容环境卫生行政主管部门", "本行政区域的市容和环境卫生管理工作"⟩
theorem rule_9835f3a0e0aa_4 (x : Record) :
    assess check_9835f3a0e0aa_4 x = .missing ↔
      x.inScope check_9835f3a0e0aa_4.office check_9835f3a0e0aa_4.matter = .yes ∧
      allocation check_9835f3a0e0aa_4 x = .yes ∧ x.performed check_9835f3a0e0aa_4.office check_9835f3a0e0aa_4.matter = .no :=
  missing_iff _ _
example : tests check_9835f3a0e0aa_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第六条（节选）　市、县（市、区）人民政府环境卫生主管部门负责建筑垃圾管理工作。
直接负责事项
-/
def check_8a509f1694d2_6 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "建筑垃圾管理工作"⟩
theorem rule_8a509f1694d2_6 (x : Record) :
    assess check_8a509f1694d2_6 x = .missing ↔
      x.inScope check_8a509f1694d2_6.office check_8a509f1694d2_6.matter = .yes ∧
      allocation check_8a509f1694d2_6 x = .yes ∧ x.performed check_8a509f1694d2_6.office check_8a509f1694d2_6.matter = .no :=
  missing_iff _ _
example : tests check_8a509f1694d2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第七条（节选）　生态环境、住房城乡建设、公安、交通运输、自然资源和规划、水利等部门应当按照各自职责及时向信息平台提供相关信息。
职责分工事项
-/
def check_8a509f1694d2_7 : Rule := ⟨.allocated, "生态环境、住房城乡建设、公安、交通运输、自然资源和规划、水利等部门", "及时向信息平台提供相关信息"⟩
theorem rule_8a509f1694d2_7 (x : Record) :
    assess check_8a509f1694d2_7 x = .missing ↔
      x.inScope check_8a509f1694d2_7.office check_8a509f1694d2_7.matter = .yes ∧
      allocation check_8a509f1694d2_7 x = .yes ∧ x.performed check_8a509f1694d2_7.office check_8a509f1694d2_7.matter = .no :=
  missing_iff _ _
example : tests check_8a509f1694d2_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第五条（节选）　市、县（市、区）城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_a4212af67cb9_5 : Rule := ⟨.direct, "市、县（市、区）城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_a4212af67cb9_5 (x : Record) :
    assess check_a4212af67cb9_5 x = .missing ↔
      x.inScope check_a4212af67cb9_5.office check_a4212af67cb9_5.matter = .yes ∧
      allocation check_a4212af67cb9_5 x = .yes ∧ x.performed check_a4212af67cb9_5.office check_a4212af67cb9_5.matter = .no :=
  missing_iff _ _
example : tests check_a4212af67cb9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文节选
第三条（节选）　各级人民政府负责本行政区域内的居民住宅区消防安全工作。
直接负责事项
-/
def check_61699d00a318_3 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的居民住宅区消防安全工作"⟩
theorem rule_61699d00a318_3 (x : Record) :
    assess check_61699d00a318_3 x = .missing ↔
      x.inScope check_61699d00a318_3.office check_61699d00a318_3.matter = .yes ∧
      allocation check_61699d00a318_3 x = .yes ∧ x.performed check_61699d00a318_3.office check_61699d00a318_3.matter = .no :=
  missing_iff _ _
example : tests check_61699d00a318_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第六条（节选）　市、县（市）、区人民政府有关部门按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_f5baf8e9b95c_6 : Rule := ⟨.allocated, "市、县（市）、区人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_f5baf8e9b95c_6 (x : Record) :
    assess check_f5baf8e9b95c_6 x = .missing ↔
      x.inScope check_f5baf8e9b95c_6.office check_f5baf8e9b95c_6.matter = .yes ∧
      allocation check_f5baf8e9b95c_6 x = .yes ∧ x.performed check_f5baf8e9b95c_6.office check_f5baf8e9b95c_6.matter = .no :=
  missing_iff _ _
example : tests check_f5baf8e9b95c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第四条（节选）　发展改革、教育、工业和信息化、公安、财政、人力资源社会保障、交通运输、应急管理、城市管理等有关部门按照各自职责，做好电动车停放、充电消防安全相关工作。
职责分工事项
-/
def check_683f9d47e9aa_4 : Rule := ⟨.allocated, "发展改革、教育、工业和信息化、公安、财政、人力资源社会保障、交通运输、应急管理、城市管理等有关部门", "做好电动车停放、充电消防安全相关工作"⟩
theorem rule_683f9d47e9aa_4 (x : Record) :
    assess check_683f9d47e9aa_4 x = .missing ↔
      x.inScope check_683f9d47e9aa_4.office check_683f9d47e9aa_4.matter = .yes ∧
      allocation check_683f9d47e9aa_4 x = .yes ∧ x.performed check_683f9d47e9aa_4.office check_683f9d47e9aa_4.matter = .no :=
  missing_iff _ _
example : tests check_683f9d47e9aa_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第五条（节选）　科学技术主管部门负责本行政区域内的科技创新促进工作。
直接负责事项
-/
def check_feeca2d03bf8_5 : Rule := ⟨.direct, "科学技术主管部门", "本行政区域内的科技创新促进工作"⟩
theorem rule_feeca2d03bf8_5 (x : Record) :
    assess check_feeca2d03bf8_5 x = .missing ↔
      x.inScope check_feeca2d03bf8_5.office check_feeca2d03bf8_5.matter = .yes ∧
      allocation check_feeca2d03bf8_5 x = .yes ∧ x.performed check_feeca2d03bf8_5.office check_feeca2d03bf8_5.matter = .no :=
  missing_iff _ _
example : tests check_feeca2d03bf8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第四条（节选）　贾鲁河流域县级人民政府负责本行政区域内贾鲁河流域保护管理工作。
直接负责事项
-/
def check_603d82e533de_4 : Rule := ⟨.direct, "贾鲁河流域县级人民政府", "本行政区域内贾鲁河流域保护管理工作"⟩
theorem rule_603d82e533de_4 (x : Record) :
    assess check_603d82e533de_4 x = .missing ↔
      x.inScope check_603d82e533de_4.office check_603d82e533de_4.matter = .yes ∧
      allocation check_603d82e533de_4 x = .yes ∧ x.performed check_603d82e533de_4.office check_603d82e533de_4.matter = .no :=
  missing_iff _ _
example : tests check_603d82e533de_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第五条（节选）　市、贾鲁河流域县级人民政府水行政主管部门负责贾鲁河流域水行政监督管理工作。
直接负责事项
-/
def check_603d82e533de_5 : Rule := ⟨.direct, "市、贾鲁河流域县级人民政府水行政主管部门", "贾鲁河流域水行政监督管理工作"⟩
theorem rule_603d82e533de_5 (x : Record) :
    assess check_603d82e533de_5 x = .missing ↔
      x.inScope check_603d82e533de_5.office check_603d82e533de_5.matter = .yes ∧
      allocation check_603d82e533de_5 x = .yes ∧ x.performed check_603d82e533de_5.office check_603d82e533de_5.matter = .no :=
  missing_iff _ _
example : tests check_603d82e533de_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第六条（节选）　市场监督管理部门负责依法查处以餐厨垃圾为原料生产、加工食品的违法行为。
直接负责事项
-/
def check_00fb21695229_6 : Rule := ⟨.direct, "市场监督管理部门", "依法查处以餐厨垃圾为原料生产、加工食品的违法行为"⟩
theorem rule_00fb21695229_6 (x : Record) :
    assess check_00fb21695229_6 x = .missing ↔
      x.inScope check_00fb21695229_6.office check_00fb21695229_6.matter = .yes ∧
      allocation check_00fb21695229_6 x = .yes ∧ x.performed check_00fb21695229_6.office check_00fb21695229_6.matter = .no :=
  missing_iff _ _
example : tests check_00fb21695229_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
