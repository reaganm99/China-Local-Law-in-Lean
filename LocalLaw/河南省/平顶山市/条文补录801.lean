import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、农业农村、文化和旅游、林业、消防救援等有关部门按照各自职责，做好传统村落保护相关工作。
职责分工事项
-/
def check_de5ed7ab6582_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、生态环境、农业农村、文化和旅游、林业、消防救援等有关部门", "做好传统村落保护相关工作"⟩
theorem rule_de5ed7ab6582_5 (x : Record) :
    assess check_de5ed7ab6582_5 x = .missing ↔
      x.inScope check_de5ed7ab6582_5.office check_de5ed7ab6582_5.matter = .yes ∧
      allocation check_de5ed7ab6582_5 x = .yes ∧ x.performed check_de5ed7ab6582_5.office check_de5ed7ab6582_5.matter = .no :=
  missing_iff _ _
example : tests check_de5ed7ab6582_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第五条（节选）　市场监督管理主管部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_9e69ad47517e_5 : Rule := ⟨.direct, "市场监督管理主管部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_9e69ad47517e_5 (x : Record) :
    assess check_9e69ad47517e_5 x = .missing ↔
      x.inScope check_9e69ad47517e_5.office check_9e69ad47517e_5.matter = .yes ∧
      allocation check_9e69ad47517e_5 x = .yes ∧ x.performed check_9e69ad47517e_5.office check_9e69ad47517e_5.matter = .no :=
  missing_iff _ _
example : tests check_9e69ad47517e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第五条（节选）　乡镇人民政府负责本行政区域内农村自建住房建设管理和服务工作。
直接负责事项
-/
def check_c797a636dfcc_5 : Rule := ⟨.direct, "乡镇人民政府", "本行政区域内农村自建住房建设管理和服务工作"⟩
theorem rule_c797a636dfcc_5 (x : Record) :
    assess check_c797a636dfcc_5 x = .missing ↔
      x.inScope check_c797a636dfcc_5.office check_c797a636dfcc_5.matter = .yes ∧
      allocation check_c797a636dfcc_5 x = .yes ∧ x.performed check_c797a636dfcc_5.office check_c797a636dfcc_5.matter = .no :=
  missing_iff _ _
example : tests check_c797a636dfcc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第六条（节选）　乡镇人民政府乡村规划委员会负责本行政区域内村庄规划和农村自建住房建设的审查、评议等工作。
直接负责事项
-/
def check_c797a636dfcc_6 : Rule := ⟨.direct, "乡镇人民政府乡村规划委员会", "本行政区域内村庄规划和农村自建住房建设的审查、评议等工作"⟩
theorem rule_c797a636dfcc_6 (x : Record) :
    assess check_c797a636dfcc_6 x = .missing ↔
      x.inScope check_c797a636dfcc_6.office check_c797a636dfcc_6.matter = .yes ∧
      allocation check_c797a636dfcc_6 x = .yes ∧ x.performed check_c797a636dfcc_6.office check_c797a636dfcc_6.matter = .no :=
  missing_iff _ _
example : tests check_c797a636dfcc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第六条（节选）　发展改革、公安、财政、自然资源和规划、住房城乡建设、交通运输、市场监管、行政审批和政务信息管理、消防救援等部门和机构按照各自职责做好机动车停车服务管理相关工作。
职责分工事项
-/
def check_93cc26c20709_6 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、住房城乡建设、交通运输、市场监管、行政审批和政务信息管理、消防救援等部门和机构", "做好机动车停车服务管理相关工作"⟩
theorem rule_93cc26c20709_6 (x : Record) :
    assess check_93cc26c20709_6 x = .missing ↔
      x.inScope check_93cc26c20709_6.office check_93cc26c20709_6.matter = .yes ∧
      allocation check_93cc26c20709_6 x = .yes ∧ x.performed check_93cc26c20709_6.office check_93cc26c20709_6.matter = .no :=
  missing_iff _ _
example : tests check_93cc26c20709_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第六条（节选）　市、县（市）、石龙区交通运输主管部门负责本行政区域内城市公共汽车客运发展和监督管理工作。
直接负责事项
-/
def check_010104d99d63_6 : Rule := ⟨.direct, "市、县（市）、石龙区交通运输主管部门", "本行政区域内城市公共汽车客运发展和监督管理工作"⟩
theorem rule_010104d99d63_6 (x : Record) :
    assess check_010104d99d63_6 x = .missing ↔
      x.inScope check_010104d99d63_6.office check_010104d99d63_6.matter = .yes ∧
      allocation check_010104d99d63_6 x = .yes ∧ x.performed check_010104d99d63_6.office check_010104d99d63_6.matter = .no :=
  missing_iff _ _
example : tests check_010104d99d63_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第五条（节选）　市、县（市、区）城市市容和环境卫生行政主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_f98936faa82b_5 : Rule := ⟨.direct, "市、县（市、区）城市市容和环境卫生行政主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_f98936faa82b_5 (x : Record) :
    assess check_f98936faa82b_5 x = .missing ↔
      x.inScope check_f98936faa82b_5.office check_f98936faa82b_5.matter = .yes ∧
      allocation check_f98936faa82b_5 x = .yes ∧ x.performed check_f98936faa82b_5.office check_f98936faa82b_5.matter = .no :=
  missing_iff _ _
example : tests check_f98936faa82b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第四条（节选）　有关行政主管部门应当按照各自职责，共同做好城市绿化相关工作。
职责分工事项
-/
def check_64d87ce544c6_4 : Rule := ⟨.allocated, "有关行政主管部门", "共同做好城市绿化相关工作"⟩
theorem rule_64d87ce544c6_4 (x : Record) :
    assess check_64d87ce544c6_4 x = .missing ↔
      x.inScope check_64d87ce544c6_4.office check_64d87ce544c6_4.matter = .yes ∧
      allocation check_64d87ce544c6_4 x = .yes ∧ x.performed check_64d87ce544c6_4.office check_64d87ce544c6_4.matter = .no :=
  missing_iff _ _
example : tests check_64d87ce544c6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第四条（节选）　市、县（市）、区人民政府负责本行政区域内的居民住宅区消防安全工作。
直接负责事项
-/
def check_9665922ead78_4 : Rule := ⟨.direct, "市、县（市）、区人民政府", "本行政区域内的居民住宅区消防安全工作"⟩
theorem rule_9665922ead78_4 (x : Record) :
    assess check_9665922ead78_4 x = .missing ↔
      x.inScope check_9665922ead78_4.office check_9665922ead78_4.matter = .yes ∧
      allocation check_9665922ead78_4 x = .yes ∧ x.performed check_9665922ead78_4.office check_9665922ead78_4.matter = .no :=
  missing_iff _ _
example : tests check_9665922ead78_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第五条（节选）　各级人民政府负责本行政区域内建设工地扬尘污染防治工作。
直接负责事项
-/
def check_a44181cdb2bd_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内建设工地扬尘污染防治工作"⟩
theorem rule_a44181cdb2bd_5 (x : Record) :
    assess check_a44181cdb2bd_5 x = .missing ↔
      x.inScope check_a44181cdb2bd_5.office check_a44181cdb2bd_5.matter = .yes ∧
      allocation check_a44181cdb2bd_5 x = .yes ∧ x.performed check_a44181cdb2bd_5.office check_a44181cdb2bd_5.matter = .no :=
  missing_iff _ _
example : tests check_a44181cdb2bd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第六条（节选）　市、县（市）、区文化和旅游主管部门负责本行政区内汝瓷文化保护发展工作。
直接负责事项
-/
def check_501c16c9925d_6 : Rule := ⟨.direct, "市、县（市）、区文化和旅游主管部门", "本行政区内汝瓷文化保护发展工作"⟩
theorem rule_501c16c9925d_6 (x : Record) :
    assess check_501c16c9925d_6 x = .missing ↔
      x.inScope check_501c16c9925d_6.office check_501c16c9925d_6.matter = .yes ∧
      allocation check_501c16c9925d_6 x = .yes ∧ x.performed check_501c16c9925d_6.office check_501c16c9925d_6.matter = .no :=
  missing_iff _ _
example : tests check_501c16c9925d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
