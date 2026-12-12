import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第五条（节选）　市、县（市、区）人民政府其他有关行政管理部门应当按照各自职责，协同做好农村生活垃圾分类及资源化利用工作。
职责分工事项
-/
def check_50c6c4896d6c_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关行政管理部门", "协同做好农村生活垃圾分类及资源化利用工作"⟩
theorem rule_50c6c4896d6c_5 (x : Record) :
    assess check_50c6c4896d6c_5 x = .missing ↔
      x.inScope check_50c6c4896d6c_5.office check_50c6c4896d6c_5.matter = .yes ∧
      allocation check_50c6c4896d6c_5 x = .yes ∧ x.performed check_50c6c4896d6c_5.office check_50c6c4896d6c_5.matter = .no :=
  missing_iff _ _
example : tests check_50c6c4896d6c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第五条（节选）　市、县（市、区）人民政府的有关行政管理部门按照各自职责，共同做好城市市容和环境卫生管理工作。
职责分工事项
-/
def check_833ce8ac83b0_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府的有关行政管理部门", "共同做好城市市容和环境卫生管理工作"⟩
theorem rule_833ce8ac83b0_5 (x : Record) :
    assess check_833ce8ac83b0_5 x = .missing ↔
      x.inScope check_833ce8ac83b0_5.office check_833ce8ac83b0_5.matter = .yes ∧
      allocation check_833ce8ac83b0_5 x = .yes ∧ x.performed check_833ce8ac83b0_5.office check_833ce8ac83b0_5.matter = .no :=
  missing_iff _ _
example : tests check_833ce8ac83b0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第五条（节选）　公安机关交通管理部门负责道路停车泊位和公共停车泊位的设置、停车秩序的监督管理工作。
直接负责事项
-/
def check_b2fa615ae99b_5 : Rule := ⟨.direct, "公安机关交通管理部门", "道路停车泊位和公共停车泊位的设置、停车秩序的监督管理工作"⟩
theorem rule_b2fa615ae99b_5 (x : Record) :
    assess check_b2fa615ae99b_5 x = .missing ↔
      x.inScope check_b2fa615ae99b_5.office check_b2fa615ae99b_5.matter = .yes ∧
      allocation check_b2fa615ae99b_5 x = .yes ∧ x.performed check_b2fa615ae99b_5.office check_b2fa615ae99b_5.matter = .no :=
  missing_iff _ _
example : tests check_b2fa615ae99b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第五条（节选）　市、县（市、区）发展改革部门负责本行政区域内新能源开发利用的管理工作。
直接负责事项
-/
def check_4799a4c8793f_5 : Rule := ⟨.direct, "市、县（市、区）发展改革部门", "本行政区域内新能源开发利用的管理工作"⟩
theorem rule_4799a4c8793f_5 (x : Record) :
    assess check_4799a4c8793f_5 x = .missing ↔
      x.inScope check_4799a4c8793f_5.office check_4799a4c8793f_5.matter = .yes ∧
      allocation check_4799a4c8793f_5 x = .yes ∧ x.performed check_4799a4c8793f_5.office check_4799a4c8793f_5.matter = .no :=
  missing_iff _ _
example : tests check_4799a4c8793f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第八条（节选）　市、县（市、区）发展改革部门负责组织和协调本行政区域新能源资源的调查。
直接负责事项
-/
def check_4799a4c8793f_8 : Rule := ⟨.direct, "市、县（市、区）发展改革部门", "组织和协调本行政区域新能源资源的调查"⟩
theorem rule_4799a4c8793f_8 (x : Record) :
    assess check_4799a4c8793f_8 x = .missing ↔
      x.inScope check_4799a4c8793f_8.office check_4799a4c8793f_8.matter = .yes ∧
      allocation check_4799a4c8793f_8 x = .yes ∧ x.performed check_4799a4c8793f_8.office check_4799a4c8793f_8.matter = .no :=
  missing_iff _ _
example : tests check_4799a4c8793f_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第五条（节选）　市、县（市、区）气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作。
直接负责事项
-/
def check_fb081004fcea_5 : Rule := ⟨.direct, "市、县（市、区）气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作"⟩
theorem rule_fb081004fcea_5 (x : Record) :
    assess check_fb081004fcea_5 x = .missing ↔
      x.inScope check_fb081004fcea_5.office check_fb081004fcea_5.matter = .yes ∧
      allocation check_fb081004fcea_5 x = .yes ∧ x.performed check_fb081004fcea_5.office check_fb081004fcea_5.matter = .no :=
  missing_iff _ _
example : tests check_fb081004fcea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第四条（节选）　市、县（市、区）公安机关交通管理部门负责电动车交通安全管理工作。
直接负责事项
-/
def check_9eb4f95aee79_4 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "电动车交通安全管理工作"⟩
theorem rule_9eb4f95aee79_4 (x : Record) :
    assess check_9eb4f95aee79_4 x = .missing ↔
      x.inScope check_9eb4f95aee79_4.office check_9eb4f95aee79_4.matter = .yes ∧
      allocation check_9eb4f95aee79_4 x = .yes ∧ x.performed check_9eb4f95aee79_4.office check_9eb4f95aee79_4.matter = .no :=
  missing_iff _ _
example : tests check_9eb4f95aee79_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第五条（节选）　市人民政府生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_94e0c61a0ba0_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_94e0c61a0ba0_5 (x : Record) :
    assess check_94e0c61a0ba0_5 x = .missing ↔
      x.inScope check_94e0c61a0ba0_5.office check_94e0c61a0ba0_5.matter = .yes ∧
      allocation check_94e0c61a0ba0_5 x = .yes ∧ x.performed check_94e0c61a0ba0_5.office check_94e0c61a0ba0_5.matter = .no :=
  missing_iff _ _
example : tests check_94e0c61a0ba0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第四条（节选）　市人民政府负责湿地公园的保护管理工作。
直接负责事项
-/
def check_09a088c37066_4 : Rule := ⟨.direct, "市人民政府", "湿地公园的保护管理工作"⟩
theorem rule_09a088c37066_4 (x : Record) :
    assess check_09a088c37066_4 x = .missing ↔
      x.inScope check_09a088c37066_4.office check_09a088c37066_4.matter = .yes ∧
      allocation check_09a088c37066_4 x = .yes ∧ x.performed check_09a088c37066_4.office check_09a088c37066_4.matter = .no :=
  missing_iff _ _
example : tests check_09a088c37066_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
