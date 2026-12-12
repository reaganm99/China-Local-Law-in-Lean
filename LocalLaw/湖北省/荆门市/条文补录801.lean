import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第六条（节选）　县级以上农业农村部门负责本行政区域内的农业投入品科学使用、废弃物资源化利用、清洁生产推广等农业面源污染防治工作。
直接负责事项
-/
def check_ac4e1145cbad_6 : Rule := ⟨.direct, "县级以上农业农村部门", "本行政区域内的农业投入品科学使用、废弃物资源化利用、清洁生产推广等农业面源污染防治工作"⟩
theorem rule_ac4e1145cbad_6 (x : Record) :
    assess check_ac4e1145cbad_6 x = .missing ↔
      x.inScope check_ac4e1145cbad_6.office check_ac4e1145cbad_6.matter = .yes ∧
      allocation check_ac4e1145cbad_6 x = .yes ∧ x.performed check_ac4e1145cbad_6.office check_ac4e1145cbad_6.matter = .no :=
  missing_iff _ _
example : tests check_ac4e1145cbad_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第十九条（节选）　城市管理主管部门负责景观照明设施的规划设计、组织实施和监督管理工作。
直接负责事项
-/
def check_0369012b6af4_19 : Rule := ⟨.direct, "城市管理主管部门", "景观照明设施的规划设计、组织实施和监督管理工作"⟩
theorem rule_0369012b6af4_19 (x : Record) :
    assess check_0369012b6af4_19 x = .missing ↔
      x.inScope check_0369012b6af4_19.office check_0369012b6af4_19.matter = .yes ∧
      allocation check_0369012b6af4_19 x = .yes ∧ x.performed check_0369012b6af4_19.office check_0369012b6af4_19.matter = .no :=
  missing_iff _ _
example : tests check_0369012b6af4_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第五条（节选）　规划主管部门负责既有住宅加装电梯的规划审查工作。
直接负责事项
-/
def check_4f107cc1857d_5 : Rule := ⟨.direct, "规划主管部门", "既有住宅加装电梯的规划审查工作"⟩
theorem rule_4f107cc1857d_5 (x : Record) :
    assess check_4f107cc1857d_5 x = .missing ↔
      x.inScope check_4f107cc1857d_5.office check_4f107cc1857d_5.matter = .yes ∧
      allocation check_4f107cc1857d_5 x = .yes ∧ x.performed check_4f107cc1857d_5.office check_4f107cc1857d_5.matter = .no :=
  missing_iff _ _
example : tests check_4f107cc1857d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十条（节选）　县级人民政府城乡建设、应急管理、市场监督管理等相关部门应当按照各自职责，加强对既有住宅加装电梯工程施工和安装过程的质量、安全监督管理；
职责分工事项
-/
def check_4f107cc1857d_20 : Rule := ⟨.allocated, "县级人民政府城乡建设、应急管理、市场监督管理等相关部门", "加强对既有住宅加装电梯工程施工和安装过程的质量、安全监督管理"⟩
theorem rule_4f107cc1857d_20 (x : Record) :
    assess check_4f107cc1857d_20 x = .missing ↔
      x.inScope check_4f107cc1857d_20.office check_4f107cc1857d_20.matter = .yes ∧
      allocation check_4f107cc1857d_20 x = .yes ∧ x.performed check_4f107cc1857d_20.office check_4f107cc1857d_20.matter = .no :=
  missing_iff _ _
example : tests check_4f107cc1857d_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五条（节选）　水行政主管部门负责流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作。
直接负责事项
-/
def check_ba0116bd5c90_5 : Rule := ⟨.direct, "水行政主管部门", "流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作"⟩
theorem rule_ba0116bd5c90_5 (x : Record) :
    assess check_ba0116bd5c90_5 x = .missing ↔
      x.inScope check_ba0116bd5c90_5.office check_ba0116bd5c90_5.matter = .yes ∧
      allocation check_ba0116bd5c90_5 x = .yes ∧ x.performed check_ba0116bd5c90_5.office check_ba0116bd5c90_5.matter = .no :=
  missing_iff _ _
example : tests check_ba0116bd5c90_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
