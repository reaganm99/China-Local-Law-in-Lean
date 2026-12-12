import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第四条（节选）　市农业农村主管部门负责全市人参产业管理工作。
直接负责事项
-/
def check_85df2b7f3237_4 : Rule := ⟨.direct, "市农业农村主管部门", "全市人参产业管理工作"⟩
theorem rule_85df2b7f3237_4 (x : Record) :
    assess check_85df2b7f3237_4 x = .missing ↔
      x.inScope check_85df2b7f3237_4.office check_85df2b7f3237_4.matter = .yes ∧
      allocation check_85df2b7f3237_4 x = .yes ∧ x.performed check_85df2b7f3237_4.office check_85df2b7f3237_4.matter = .no :=
  missing_iff _ _
example : tests check_85df2b7f3237_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第七条（节选）　其他部门按照各自职责，依法进行监督管理。
职责分工事项
-/
def check_60b93c32470a_7 : Rule := ⟨.allocated, "其他部门", "依法进行监督管理"⟩
theorem rule_60b93c32470a_7 (x : Record) :
    assess check_60b93c32470a_7 x = .missing ↔
      x.inScope check_60b93c32470a_7.office check_60b93c32470a_7.matter = .yes ∧
      allocation check_60b93c32470a_7 x = .yes ∧ x.performed check_60b93c32470a_7.office check_60b93c32470a_7.matter = .no :=
  missing_iff _ _
example : tests check_60b93c32470a_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四条（节选）　市、区人民政府负责本行政区域内的房屋征收与补偿工作。
直接负责事项
-/
def check_bd5c2bb2fe08_4 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内的房屋征收与补偿工作"⟩
theorem rule_bd5c2bb2fe08_4 (x : Record) :
    assess check_bd5c2bb2fe08_4 x = .missing ↔
      x.inScope check_bd5c2bb2fe08_4.office check_bd5c2bb2fe08_4.matter = .yes ∧
      allocation check_bd5c2bb2fe08_4 x = .yes ∧ x.performed check_bd5c2bb2fe08_4.office check_bd5c2bb2fe08_4.matter = .no :=
  missing_iff _ _
example : tests check_bd5c2bb2fe08_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三条（节选）　市、县（市）人民政府城乡规划主管部门负责本行政区域内城乡规划管理工作。
直接负责事项
-/
def check_b6e1b55a61ba_3 : Rule := ⟨.direct, "市、县（市）人民政府城乡规划主管部门", "本行政区域内城乡规划管理工作"⟩
theorem rule_b6e1b55a61ba_3 (x : Record) :
    assess check_b6e1b55a61ba_3 x = .missing ↔
      x.inScope check_b6e1b55a61ba_3.office check_b6e1b55a61ba_3.matter = .yes ∧
      allocation check_b6e1b55a61ba_3 x = .yes ∧ x.performed check_b6e1b55a61ba_3.office check_b6e1b55a61ba_3.matter = .no :=
  missing_iff _ _
example : tests check_b6e1b55a61ba_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第五条（节选）　市城市市容和环境卫生主管部门负责全市城市市容和环境卫生的监督管理工作。
直接负责事项
-/
def check_9af5cc345bba_5 : Rule := ⟨.direct, "市城市市容和环境卫生主管部门", "全市城市市容和环境卫生的监督管理工作"⟩
theorem rule_9af5cc345bba_5 (x : Record) :
    assess check_9af5cc345bba_5 x = .missing ↔
      x.inScope check_9af5cc345bba_5.office check_9af5cc345bba_5.matter = .yes ∧
      allocation check_9af5cc345bba_5 x = .yes ∧ x.performed check_9af5cc345bba_5.office check_9af5cc345bba_5.matter = .no :=
  missing_iff _ _
example : tests check_9af5cc345bba_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十七条（节选）　市、县两级人民政府负责组织浑江流域河道清淤疏浚、清理水域漂浮物、垃圾等废弃物。
直接负责事项
-/
def check_8f5c0d76b74b_27 : Rule := ⟨.direct, "市、县两级人民政府", "组织浑江流域河道清淤疏浚、清理水域漂浮物、垃圾等废弃物"⟩
theorem rule_8f5c0d76b74b_27 (x : Record) :
    assess check_8f5c0d76b74b_27 x = .missing ↔
      x.inScope check_8f5c0d76b74b_27.office check_8f5c0d76b74b_27.matter = .yes ∧
      allocation check_8f5c0d76b74b_27 x = .yes ∧ x.performed check_8f5c0d76b74b_27.office check_8f5c0d76b74b_27.matter = .no :=
  missing_iff _ _
example : tests check_8f5c0d76b74b_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文节选
第四条（节选）　公安机关负责烟花爆竹的公共安全管理；
直接负责事项
-/
def check_4d41473c0382_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹的公共安全管理"⟩
theorem rule_4d41473c0382_4 (x : Record) :
    assess check_4d41473c0382_4 x = .missing ↔
      x.inScope check_4d41473c0382_4.office check_4d41473c0382_4.matter = .yes ∧
      allocation check_4d41473c0382_4 x = .yes ∧ x.performed check_4d41473c0382_4.office check_4d41473c0382_4.matter = .no :=
  missing_iff _ _
example : tests check_4d41473c0382_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第五条（节选）　市、县两级人民政府文化和旅游主管部门负责本行政区域内红色旅游的规划编制实施、整体形象推广、产业促进和监督管理等工作。
直接负责事项
-/
def check_910aefe264df_5 : Rule := ⟨.direct, "市、县两级人民政府文化和旅游主管部门", "本行政区域内红色旅游的规划编制实施、整体形象推广、产业促进和监督管理等工作"⟩
theorem rule_910aefe264df_5 (x : Record) :
    assess check_910aefe264df_5 x = .missing ↔
      x.inScope check_910aefe264df_5.office check_910aefe264df_5.matter = .yes ∧
      allocation check_910aefe264df_5 x = .yes ∧ x.performed check_910aefe264df_5.office check_910aefe264df_5.matter = .no :=
  missing_iff _ _
example : tests check_910aefe264df_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
