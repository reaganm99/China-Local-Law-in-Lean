import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第六条（节选）　市人民政府住房和城乡建设主管部门负责本市行政区域内物业管理活动的指导、监督和管理。
直接负责事项
-/
def check_59faf37ad97a_6 : Rule := ⟨.direct, "市人民政府住房和城乡建设主管部门", "本市行政区域内物业管理活动的指导、监督和管理"⟩
theorem rule_59faf37ad97a_6 (x : Record) :
    assess check_59faf37ad97a_6 x = .missing ↔
      x.inScope check_59faf37ad97a_6.office check_59faf37ad97a_6.matter = .yes ∧
      allocation check_59faf37ad97a_6 x = .yes ∧ x.performed check_59faf37ad97a_6.office check_59faf37ad97a_6.matter = .no :=
  missing_iff _ _
example : tests check_59faf37ad97a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第四条（节选）　市、县（市、区）人民政府体育主管部门负责本行政区域内公共体育设施的监督管理工作。
直接负责事项
-/
def check_1d4c3836d242_4 : Rule := ⟨.direct, "市、县（市、区）人民政府体育主管部门", "本行政区域内公共体育设施的监督管理工作"⟩
theorem rule_1d4c3836d242_4 (x : Record) :
    assess check_1d4c3836d242_4 x = .missing ↔
      x.inScope check_1d4c3836d242_4.office check_1d4c3836d242_4.matter = .yes ∧
      allocation check_1d4c3836d242_4 x = .yes ∧ x.performed check_1d4c3836d242_4.office check_1d4c3836d242_4.matter = .no :=
  missing_iff _ _
example : tests check_1d4c3836d242_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第四条（节选）　县级以上人民政府文物、发展改革、自然资源、财政、公安、应急管理、市场监督管理、旅游、民政等主管部门按照各自职责做好历史建筑保护的相关工作。
职责分工事项
-/
def check_1df13cb0f7ea_4 : Rule := ⟨.allocated, "县级以上人民政府文物、发展改革、自然资源、财政、公安、应急管理、市场监督管理、旅游、民政等主管部门", "做好历史建筑保护的相关工作"⟩
theorem rule_1df13cb0f7ea_4 (x : Record) :
    assess check_1df13cb0f7ea_4 x = .missing ↔
      x.inScope check_1df13cb0f7ea_4.office check_1df13cb0f7ea_4.matter = .yes ∧
      allocation check_1df13cb0f7ea_4 x = .yes ∧ x.performed check_1df13cb0f7ea_4.office check_1df13cb0f7ea_4.matter = .no :=
  missing_iff _ _
example : tests check_1df13cb0f7ea_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十三条（节选）　县级以上人民政府城市管理主管部门负责城市市政公用设施、市容市貌、环境卫生、城市绿化等方面的全部管理工作以及公共空间秩序、违法建设治理、环境保护、交通和应急等方面的部分管理工作。
直接负责事项
-/
def check_b173d151d448_13 : Rule := ⟨.direct, "县级以上人民政府城市管理主管部门", "城市市政公用设施、市容市貌、环境卫生、城市绿化等方面的全部管理工作以及公共空间秩序、违法建设治理、环境保护、交通和应急等方面的部分管理工作"⟩
theorem rule_b173d151d448_13 (x : Record) :
    assess check_b173d151d448_13 x = .missing ↔
      x.inScope check_b173d151d448_13.office check_b173d151d448_13.matter = .yes ∧
      allocation check_b173d151d448_13 x = .yes ∧ x.performed check_b173d151d448_13.office check_b173d151d448_13.matter = .no :=
  missing_iff _ _
example : tests check_b173d151d448_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内弋阳腔保护传承工作。
直接负责事项
-/
def check_40f0c8934f18_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内弋阳腔保护传承工作"⟩
theorem rule_40f0c8934f18_6 (x : Record) :
    assess check_40f0c8934f18_6 x = .missing ↔
      x.inScope check_40f0c8934f18_6.office check_40f0c8934f18_6.matter = .yes ∧
      allocation check_40f0c8934f18_6 x = .yes ∧ x.performed check_40f0c8934f18_6.office check_40f0c8934f18_6.matter = .no :=
  missing_iff _ _
example : tests check_40f0c8934f18_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源主管部门负责矿产资源利用和保护、矿区生态修复与利用的监督、指导、检查。
直接负责事项
-/
def check_b3860ac16f17_5 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源主管部门", "矿产资源利用和保护、矿区生态修复与利用的监督、指导、检查"⟩
theorem rule_b3860ac16f17_5 (x : Record) :
    assess check_b3860ac16f17_5 x = .missing ↔
      x.inScope check_b3860ac16f17_5.office check_b3860ac16f17_5.matter = .yes ∧
      allocation check_b3860ac16f17_5 x = .yes ∧ x.performed check_b3860ac16f17_5.office check_b3860ac16f17_5.matter = .no :=
  missing_iff _ _
example : tests check_b3860ac16f17_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_5d7f81370d13_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_5d7f81370d13_5 (x : Record) :
    assess check_5d7f81370d13_5 x = .missing ↔
      x.inScope check_5d7f81370d13_5.office check_5d7f81370d13_5.matter = .yes ∧
      allocation check_5d7f81370d13_5 x = .yes ∧ x.performed check_5d7f81370d13_5.office check_5d7f81370d13_5.matter = .no :=
  missing_iff _ _
example : tests check_5d7f81370d13_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
