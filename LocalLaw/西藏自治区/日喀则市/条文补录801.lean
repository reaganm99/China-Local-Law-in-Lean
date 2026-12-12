import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第六条（节选）　市城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_0ad143170747_6 : Rule := ⟨.direct, "市城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_0ad143170747_6 (x : Record) :
    assess check_0ad143170747_6 x = .missing ↔
      x.inScope check_0ad143170747_6.office check_0ad143170747_6.matter = .yes ∧
      allocation check_0ad143170747_6 x = .yes ∧ x.performed check_0ad143170747_6.office check_0ad143170747_6.matter = .no :=
  missing_iff _ _
example : tests check_0ad143170747_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第七条（节选）　城乡规划委员会负责审议城乡规划政策、城乡规划和重要建设项目规划设计方案等城乡规划制定、实施和修改中的重大事项。
直接负责事项
-/
def check_0ad143170747_7 : Rule := ⟨.direct, "城乡规划委员会", "审议城乡规划政策、城乡规划和重要建设项目规划设计方案等城乡规划制定、实施和修改中的重大事项"⟩
theorem rule_0ad143170747_7 (x : Record) :
    assess check_0ad143170747_7 x = .missing ↔
      x.inScope check_0ad143170747_7.office check_0ad143170747_7.matter = .yes ∧
      allocation check_0ad143170747_7 x = .yes ∧ x.performed check_0ad143170747_7.office check_0ad143170747_7.matter = .no :=
  missing_iff _ _
example : tests check_0ad143170747_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第五条（节选）　市、县人民政府城市管理主管部门负责本行政区域内城市公园的监督管理工作。
直接负责事项
-/
def check_59fb2faa2dd2_5 : Rule := ⟨.direct, "市、县人民政府城市管理主管部门", "本行政区域内城市公园的监督管理工作"⟩
theorem rule_59fb2faa2dd2_5 (x : Record) :
    assess check_59fb2faa2dd2_5 x = .missing ↔
      x.inScope check_59fb2faa2dd2_5.office check_59fb2faa2dd2_5.matter = .yes ∧
      allocation check_59fb2faa2dd2_5 x = .yes ∧ x.performed check_59fb2faa2dd2_5.office check_59fb2faa2dd2_5.matter = .no :=
  missing_iff _ _
example : tests check_59fb2faa2dd2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第六条（节选）　市、县（区）供水主管部门负责本行政区域内的供水用水管理和监督工作。
直接负责事项
-/
def check_ce05725505c1_6 : Rule := ⟨.direct, "市、县（区）供水主管部门", "本行政区域内的供水用水管理和监督工作"⟩
theorem rule_ce05725505c1_6 (x : Record) :
    assess check_ce05725505c1_6 x = .missing ↔
      x.inScope check_ce05725505c1_6.office check_ce05725505c1_6.matter = .yes ∧
      allocation check_ce05725505c1_6 x = .yes ∧ x.performed check_ce05725505c1_6.office check_ce05725505c1_6.matter = .no :=
  missing_iff _ _
example : tests check_ce05725505c1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第五条（节选）　住房和城乡建设部门负责本行政区域城镇排水与污水处理规划、建设工作。
直接负责事项
-/
def check_923ae85274b8_5 : Rule := ⟨.direct, "住房和城乡建设部门", "本行政区域城镇排水与污水处理规划、建设工作"⟩
theorem rule_923ae85274b8_5 (x : Record) :
    assess check_923ae85274b8_5 x = .missing ↔
      x.inScope check_923ae85274b8_5.office check_923ae85274b8_5.matter = .yes ∧
      allocation check_923ae85274b8_5 x = .yes ∧ x.performed check_923ae85274b8_5.office check_923ae85274b8_5.matter = .no :=
  missing_iff _ _
example : tests check_923ae85274b8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内河道采砂的统一管理和监督检查工作。
直接负责事项
-/
def check_014df20eb905_6 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内河道采砂的统一管理和监督检查工作"⟩
theorem rule_014df20eb905_6 (x : Record) :
    assess check_014df20eb905_6 x = .missing ↔
      x.inScope check_014df20eb905_6.office check_014df20eb905_6.matter = .yes ∧
      allocation check_014df20eb905_6 x = .yes ∧ x.performed check_014df20eb905_6.office check_014df20eb905_6.matter = .no :=
  missing_iff _ _
example : tests check_014df20eb905_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第五条（节选）　市公安机关负责本行政区域内犬只管理的指导、监督、检查工作。
直接负责事项
-/
def check_9595ac088bfd_5 : Rule := ⟨.direct, "市公安机关", "本行政区域内犬只管理的指导、监督、检查工作"⟩
theorem rule_9595ac088bfd_5 (x : Record) :
    assess check_9595ac088bfd_5 x = .missing ↔
      x.inScope check_9595ac088bfd_5.office check_9595ac088bfd_5.matter = .yes ∧
      allocation check_9595ac088bfd_5 x = .yes ∧ x.performed check_9595ac088bfd_5.office check_9595ac088bfd_5.matter = .no :=
  missing_iff _ _
example : tests check_9595ac088bfd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第五条（节选）　公安机关负责租赁住房的治安和流动人口管理工作。
直接负责事项
-/
def check_9213a3460b02_5 : Rule := ⟨.direct, "公安机关", "租赁住房的治安和流动人口管理工作"⟩
theorem rule_9213a3460b02_5 (x : Record) :
    assess check_9213a3460b02_5 x = .missing ↔
      x.inScope check_9213a3460b02_5.office check_9213a3460b02_5.matter = .yes ∧
      allocation check_9213a3460b02_5 x = .yes ∧ x.performed check_9213a3460b02_5.office check_9213a3460b02_5.matter = .no :=
  missing_iff _ _
example : tests check_9213a3460b02_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第六条（节选）　市、县（区）人民政府有关部门应当按照各自职责做好非物质文化遗产保护、保存和管理工作。
职责分工事项
-/
def check_42c965811658_6 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好非物质文化遗产保护、保存和管理工作"⟩
theorem rule_42c965811658_6 (x : Record) :
    assess check_42c965811658_6 x = .missing ↔
      x.inScope check_42c965811658_6.office check_42c965811658_6.matter = .yes ∧
      allocation check_42c965811658_6 x = .yes ∧ x.performed check_42c965811658_6.office check_42c965811658_6.matter = .no :=
  missing_iff _ _
example : tests check_42c965811658_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
