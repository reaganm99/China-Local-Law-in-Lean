import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第五条（节选）　发展和改革、国土资源、规划、财政、公安、城市管理、价格、环境保护、质量技术监督等主管部门按照各自职责，共同做好公共汽车客运管理工作。
职责分工事项
-/
def check_3ef4a50c3a1c_5 : Rule := ⟨.allocated, "发展和改革、国土资源、规划、财政、公安、城市管理、价格、环境保护、质量技术监督等主管部门", "共同做好公共汽车客运管理工作"⟩
theorem rule_3ef4a50c3a1c_5 (x : Record) :
    assess check_3ef4a50c3a1c_5 x = .missing ↔
      x.inScope check_3ef4a50c3a1c_5.office check_3ef4a50c3a1c_5.matter = .yes ∧
      allocation check_3ef4a50c3a1c_5 x = .yes ∧ x.performed check_3ef4a50c3a1c_5.office check_3ef4a50c3a1c_5.matter = .no :=
  missing_iff _ _
example : tests check_3ef4a50c3a1c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第五条（节选）　市、县（市、区）人民政府负责组织领导、统筹协调农贸市场的监督管理工作。
直接负责事项
-/
def check_46ffe9ea3ee1_5 : Rule := ⟨.direct, "市、县（市、区）人民政府", "组织领导、统筹协调农贸市场的监督管理工作"⟩
theorem rule_46ffe9ea3ee1_5 (x : Record) :
    assess check_46ffe9ea3ee1_5 x = .missing ↔
      x.inScope check_46ffe9ea3ee1_5.office check_46ffe9ea3ee1_5.matter = .yes ∧
      allocation check_46ffe9ea3ee1_5 x = .yes ∧ x.performed check_46ffe9ea3ee1_5.office check_46ffe9ea3ee1_5.matter = .no :=
  missing_iff _ _
example : tests check_46ffe9ea3ee1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第六条（节选）　城市管理部门负责农贸市场周边市容和环境卫生、跨门槛经营等的监督管理工作。
直接负责事项
-/
def check_46ffe9ea3ee1_6 : Rule := ⟨.direct, "城市管理部门", "农贸市场周边市容和环境卫生、跨门槛经营等的监督管理工作"⟩
theorem rule_46ffe9ea3ee1_6 (x : Record) :
    assess check_46ffe9ea3ee1_6 x = .missing ↔
      x.inScope check_46ffe9ea3ee1_6.office check_46ffe9ea3ee1_6.matter = .yes ∧
      allocation check_46ffe9ea3ee1_6 x = .yes ∧ x.performed check_46ffe9ea3ee1_6.office check_46ffe9ea3ee1_6.matter = .no :=
  missing_iff _ _
example : tests check_46ffe9ea3ee1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第五条（节选）　市容和环境卫生行政主管部门负责本辖区的市容和环境卫生管理工作。
直接负责事项
-/
def check_4ea739918036_5 : Rule := ⟨.direct, "市容和环境卫生行政主管部门", "本辖区的市容和环境卫生管理工作"⟩
theorem rule_4ea739918036_5 (x : Record) :
    assess check_4ea739918036_5 x = .missing ↔
      x.inScope check_4ea739918036_5.office check_4ea739918036_5.matter = .yes ∧
      allocation check_4ea739918036_5 x = .yes ∧ x.performed check_4ea739918036_5.office check_4ea739918036_5.matter = .no :=
  missing_iff _ _
example : tests check_4ea739918036_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第六条（节选）　城市管理主管部门负责本行政区域内建筑垃圾日常管理工作。
直接负责事项
-/
def check_896600d8b3fc_6 : Rule := ⟨.direct, "城市管理主管部门", "本行政区域内建筑垃圾日常管理工作"⟩
theorem rule_896600d8b3fc_6 (x : Record) :
    assess check_896600d8b3fc_6 x = .missing ↔
      x.inScope check_896600d8b3fc_6.office check_896600d8b3fc_6.matter = .yes ∧
      allocation check_896600d8b3fc_6 x = .yes ∧ x.performed check_896600d8b3fc_6.office check_896600d8b3fc_6.matter = .no :=
  missing_iff _ _
example : tests check_896600d8b3fc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第六条（节选）　市场监督管理部门负责小广告发布内容的监督管理。
直接负责事项
-/
def check_f2f61df2a5ee_6 : Rule := ⟨.direct, "市场监督管理部门", "小广告发布内容的监督管理"⟩
theorem rule_f2f61df2a5ee_6 (x : Record) :
    assess check_f2f61df2a5ee_6 x = .missing ↔
      x.inScope check_f2f61df2a5ee_6.office check_f2f61df2a5ee_6.matter = .yes ∧
      allocation check_f2f61df2a5ee_6 x = .yes ∧ x.performed check_f2f61df2a5ee_6.office check_f2f61df2a5ee_6.matter = .no :=
  missing_iff _ _
example : tests check_f2f61df2a5ee_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第十一条（节选）　街道办事处、乡镇人民政府负责其辖区内小广告发布管理工作。
直接负责事项
-/
def check_f2f61df2a5ee_11 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "其辖区内小广告发布管理工作"⟩
theorem rule_f2f61df2a5ee_11 (x : Record) :
    assess check_f2f61df2a5ee_11 x = .missing ↔
      x.inScope check_f2f61df2a5ee_11.office check_f2f61df2a5ee_11.matter = .yes ∧
      allocation check_f2f61df2a5ee_11 x = .yes ∧ x.performed check_f2f61df2a5ee_11.office check_f2f61df2a5ee_11.matter = .no :=
  missing_iff _ _
example : tests check_f2f61df2a5ee_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第五条（节选）　海洋主管部门负责海岸线向海一侧海岸带的保护和监督管理工作。
直接负责事项
-/
def check_dde4cba85065_5 : Rule := ⟨.direct, "海洋主管部门", "海岸线向海一侧海岸带的保护和监督管理工作"⟩
theorem rule_dde4cba85065_5 (x : Record) :
    assess check_dde4cba85065_5 x = .missing ↔
      x.inScope check_dde4cba85065_5.office check_dde4cba85065_5.matter = .yes ∧
      allocation check_dde4cba85065_5 x = .yes ∧ x.performed check_dde4cba85065_5.office check_dde4cba85065_5.matter = .no :=
  missing_iff _ _
example : tests check_dde4cba85065_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十四条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编的审定工作。
直接负责事项
-/
def check_738e59bdae18_64 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编的审定工作"⟩
theorem rule_738e59bdae18_64 (x : Record) :
    assess check_738e59bdae18_64 x = .missing ↔
      x.inScope check_738e59bdae18_64.office check_738e59bdae18_64.matter = .yes ∧
      allocation check_738e59bdae18_64 x = .yes ∧ x.performed check_738e59bdae18_64.office check_738e59bdae18_64.matter = .no :=
  missing_iff _ _
example : tests check_738e59bdae18_64 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
