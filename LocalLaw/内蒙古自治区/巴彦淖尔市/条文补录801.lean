import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第七条（节选）　市、旗县区人民政府发展改革部门负责流域生态保护治理规划等相关规划的编制工作。
直接负责事项
-/
def check_48e279dddc45_7 : Rule := ⟨.direct, "市、旗县区人民政府发展改革部门", "流域生态保护治理规划等相关规划的编制工作"⟩
theorem rule_48e279dddc45_7 (x : Record) :
    assess check_48e279dddc45_7 x = .missing ↔
      x.inScope check_48e279dddc45_7.office check_48e279dddc45_7.matter = .yes ∧
      allocation check_48e279dddc45_7 x = .yes ∧ x.performed check_48e279dddc45_7.office check_48e279dddc45_7.matter = .no :=
  missing_iff _ _
example : tests check_48e279dddc45_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第五条（节选）　市、旗县区人民政府农牧主管部门负责田间灌排工程或者设施建设、种植结构调整、田间节水技术推广应用等工作。
直接负责事项
-/
def check_9230279037de_5 : Rule := ⟨.direct, "市、旗县区人民政府农牧主管部门", "田间灌排工程或者设施建设、种植结构调整、田间节水技术推广应用等工作"⟩
theorem rule_9230279037de_5 (x : Record) :
    assess check_9230279037de_5 x = .missing ↔
      x.inScope check_9230279037de_5.office check_9230279037de_5.matter = .yes ∧
      allocation check_9230279037de_5 x = .yes ∧ x.performed check_9230279037de_5.office check_9230279037de_5.matter = .no :=
  missing_iff _ _
example : tests check_9230279037de_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第五条（节选）　市、旗县区人民政府林业草原、市场监管、卫生健康、发展改革等有关部门在各自职责范围内负责有关的农药污染防治监督管理工作。
职责分工事项
-/
def check_96e963d41a3b_5 : Rule := ⟨.allocated, "市、旗县区人民政府林业草原、市场监管、卫生健康、发展改革等有关部门", "负责有关的农药污染防治监督管理工作"⟩
theorem rule_96e963d41a3b_5 (x : Record) :
    assess check_96e963d41a3b_5 x = .missing ↔
      x.inScope check_96e963d41a3b_5.office check_96e963d41a3b_5.matter = .yes ∧
      allocation check_96e963d41a3b_5 x = .yes ∧ x.performed check_96e963d41a3b_5.office check_96e963d41a3b_5.matter = .no :=
  missing_iff _ _
example : tests check_96e963d41a3b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十六条（节选）　生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门应当在各自职责范围内进行监督检查。
职责分工事项
-/
def check_96e963d41a3b_26 : Rule := ⟨.allocated, "生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门", "进行监督检查"⟩
theorem rule_96e963d41a3b_26 (x : Record) :
    assess check_96e963d41a3b_26 x = .missing ↔
      x.inScope check_96e963d41a3b_26.office check_96e963d41a3b_26.matter = .yes ∧
      allocation check_96e963d41a3b_26 x = .yes ∧ x.performed check_96e963d41a3b_26.office check_96e963d41a3b_26.matter = .no :=
  missing_iff _ _
example : tests check_96e963d41a3b_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第五条（节选）　市人民政府交通运输主管部门负责监督指导本市城市客运交通管理工作。
直接负责事项
-/
def check_b15b544c0e05_5 : Rule := ⟨.direct, "市人民政府交通运输主管部门", "监督指导本市城市客运交通管理工作"⟩
theorem rule_b15b544c0e05_5 (x : Record) :
    assess check_b15b544c0e05_5 x = .missing ↔
      x.inScope check_b15b544c0e05_5.office check_b15b544c0e05_5.matter = .yes ∧
      allocation check_b15b544c0e05_5 x = .yes ∧ x.performed check_b15b544c0e05_5.office check_b15b544c0e05_5.matter = .no :=
  missing_iff _ _
example : tests check_b15b544c0e05_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第五条（节选）　市、旗县区人民政府城市市容和环境卫生行政主管部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_08783636acd4_5 : Rule := ⟨.direct, "市、旗县区人民政府城市市容和环境卫生行政主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_08783636acd4_5 (x : Record) :
    assess check_08783636acd4_5 x = .missing ↔
      x.inScope check_08783636acd4_5.office check_08783636acd4_5.matter = .yes ∧
      allocation check_08783636acd4_5 x = .yes ∧ x.performed check_08783636acd4_5.office check_08783636acd4_5.matter = .no :=
  missing_iff _ _
example : tests check_08783636acd4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第七条（节选）　市、旗县区人民政府公安、市场监督管理、住房和城乡建设、林业和草原、交通运输、生态环境、自然资源等有关部门在各自的职责范围内，负责阴山岩画保护有关工作。
职责分工事项
-/
def check_fdd9be111385_7 : Rule := ⟨.allocated, "市、旗县区人民政府公安、市场监督管理、住房和城乡建设、林业和草原、交通运输、生态环境、自然资源等有关部门", "负责阴山岩画保护有关工作"⟩
theorem rule_fdd9be111385_7 (x : Record) :
    assess check_fdd9be111385_7 x = .missing ↔
      x.inScope check_fdd9be111385_7.office check_fdd9be111385_7.matter = .yes ∧
      allocation check_fdd9be111385_7 x = .yes ∧ x.performed check_fdd9be111385_7.office check_fdd9be111385_7.matter = .no :=
  missing_iff _ _
example : tests check_fdd9be111385_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第五条（节选）　市、旗县区人民政府住房城乡建设、农牧、林业草原、卫生健康、自然资源、交通运输、公安、应急管理等有关部门在各自职责范围内，做好饮用水水源保护与监督管理相关工作。
职责分工事项
-/
def check_53f7e8d3f7b3_5 : Rule := ⟨.allocated, "市、旗县区人民政府住房城乡建设、农牧、林业草原、卫生健康、自然资源、交通运输、公安、应急管理等有关部门", "做好饮用水水源保护与监督管理相关工作"⟩
theorem rule_53f7e8d3f7b3_5 (x : Record) :
    assess check_53f7e8d3f7b3_5 x = .missing ↔
      x.inScope check_53f7e8d3f7b3_5.office check_53f7e8d3f7b3_5.matter = .yes ∧
      allocation check_53f7e8d3f7b3_5 x = .yes ∧ x.performed check_53f7e8d3f7b3_5.office check_53f7e8d3f7b3_5.matter = .no :=
  missing_iff _ _
example : tests check_53f7e8d3f7b3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
