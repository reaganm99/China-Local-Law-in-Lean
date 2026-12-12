import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三条（节选）　区（县）城市供水行政主管部门负责各自辖区内城市供水用水的管理工作。
直接负责事项
-/
def check_1483ca679844_3 : Rule := ⟨.direct, "区（县）城市供水行政主管部门", "各自辖区内城市供水用水的管理工作"⟩
theorem rule_1483ca679844_3 (x : Record) :
    assess check_1483ca679844_3 x = .missing ↔
      x.inScope check_1483ca679844_3.office check_1483ca679844_3.matter = .yes ∧
      allocation check_1483ca679844_3 x = .yes ∧ x.performed check_1483ca679844_3.office check_1483ca679844_3.matter = .no :=
  missing_iff _ _
example : tests check_1483ca679844_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第五条（节选）　有关行政管理部门按照各自职责，做好市容环境卫生管理相关工作。
职责分工事项
-/
def check_e05c9160648f_5 : Rule := ⟨.allocated, "有关行政管理部门", "做好市容环境卫生管理相关工作"⟩
theorem rule_e05c9160648f_5 (x : Record) :
    assess check_e05c9160648f_5 x = .missing ↔
      x.inScope check_e05c9160648f_5.office check_e05c9160648f_5.matter = .yes ∧
      allocation check_e05c9160648f_5 x = .yes ∧ x.performed check_e05c9160648f_5.office check_e05c9160648f_5.matter = .no :=
  missing_iff _ _
example : tests check_e05c9160648f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第三条（节选）　财政、发展和改革、价格、审计、监察、人事、劳动与社会保障、民政、税务、国土、规划、建设、农业、统计等行政主管部门应当按照各自职责，协同做好基础教育投入保障工作。
职责分工事项
-/
def check_807c81afc841_3 : Rule := ⟨.allocated, "财政、发展和改革、价格、审计、监察、人事、劳动与社会保障、民政、税务、国土、规划、建设、农业、统计等行政主管部门", "协同做好基础教育投入保障工作"⟩
theorem rule_807c81afc841_3 (x : Record) :
    assess check_807c81afc841_3 x = .missing ↔
      x.inScope check_807c81afc841_3.office check_807c81afc841_3.matter = .yes ∧
      allocation check_807c81afc841_3 x = .yes ∧ x.performed check_807c81afc841_3.office check_807c81afc841_3.matter = .no :=
  missing_iff _ _
example : tests check_807c81afc841_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四条（节选）　区（县）市政设施管理行政主管部门负责本辖区承担的市政设施管理工作。
直接负责事项
-/
def check_cd6c3d1270a5_4 : Rule := ⟨.direct, "区（县）市政设施管理行政主管部门", "本辖区承担的市政设施管理工作"⟩
theorem rule_cd6c3d1270a5_4 (x : Record) :
    assess check_cd6c3d1270a5_4 x = .missing ↔
      x.inScope check_cd6c3d1270a5_4.office check_cd6c3d1270a5_4.matter = .yes ∧
      allocation check_cd6c3d1270a5_4 x = .yes ∧ x.performed check_cd6c3d1270a5_4.office check_cd6c3d1270a5_4.matter = .no :=
  missing_iff _ _
example : tests check_cd6c3d1270a5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第三条（节选）　区（县）电力行政主管部门负责本辖区内电力设施建设与保护的监督管理。
直接负责事项
-/
def check_efe8b96558f0_3 : Rule := ⟨.direct, "区（县）电力行政主管部门", "本辖区内电力设施建设与保护的监督管理"⟩
theorem rule_efe8b96558f0_3 (x : Record) :
    assess check_efe8b96558f0_3 x = .missing ↔
      x.inScope check_efe8b96558f0_3.office check_efe8b96558f0_3.matter = .yes ∧
      allocation check_efe8b96558f0_3 x = .yes ∧ x.performed check_efe8b96558f0_3.office check_efe8b96558f0_3.matter = .no :=
  missing_iff _ _
example : tests check_efe8b96558f0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第五条（节选）　市气象主管机构负责组织管理和指导监督全市的雷电灾害防御工作。
直接负责事项
-/
def check_07793d49dbc8_5 : Rule := ⟨.direct, "市气象主管机构", "组织管理和指导监督全市的雷电灾害防御工作"⟩
theorem rule_07793d49dbc8_5 (x : Record) :
    assess check_07793d49dbc8_5 x = .missing ↔
      x.inScope check_07793d49dbc8_5.office check_07793d49dbc8_5.matter = .yes ∧
      allocation check_07793d49dbc8_5 x = .yes ∧ x.performed check_07793d49dbc8_5.office check_07793d49dbc8_5.matter = .no :=
  missing_iff _ _
example : tests check_07793d49dbc8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第五条（节选）　市电力行政主管部门负责本市预防和查处窃电行为的监督管理；
直接负责事项
-/
def check_a2babab9d3f5_5 : Rule := ⟨.direct, "市电力行政主管部门", "本市预防和查处窃电行为的监督管理"⟩
theorem rule_a2babab9d3f5_5 (x : Record) :
    assess check_a2babab9d3f5_5 x = .missing ↔
      x.inScope check_a2babab9d3f5_5.office check_a2babab9d3f5_5.matter = .yes ∧
      allocation check_a2babab9d3f5_5 x = .yes ∧ x.performed check_a2babab9d3f5_5.office check_a2babab9d3f5_5.matter = .no :=
  missing_iff _ _
example : tests check_a2babab9d3f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
