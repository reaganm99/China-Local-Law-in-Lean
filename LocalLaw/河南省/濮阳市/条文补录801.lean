import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第五条（节选）　生态环境主管部门负责不可降解一次性塑料制品污染防治的日常监督管理。
直接负责事项
-/
def check_d798d109d404_5 : Rule := ⟨.direct, "生态环境主管部门", "不可降解一次性塑料制品污染防治的日常监督管理"⟩
theorem rule_d798d109d404_5 (x : Record) :
    assess check_d798d109d404_5 x = .missing ↔
      x.inScope check_d798d109d404_5.office check_d798d109d404_5.matter = .yes ∧
      allocation check_d798d109d404_5 x = .yes ∧ x.performed check_d798d109d404_5.office check_d798d109d404_5.matter = .no :=
  missing_iff _ _
example : tests check_d798d109d404_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第五条（节选）　发展改革、公安、财政、生态环境、城市管理、交通运输、文广旅体、应急管理、市场监督管理、人防、地震等相关部门应当按照各自职责，做好中小学校、幼儿园规划和建设的相关工作。
职责分工事项
-/
def check_27540e950a77_5 : Rule := ⟨.allocated, "发展改革、公安、财政、生态环境、城市管理、交通运输、文广旅体、应急管理、市场监督管理、人防、地震等相关部门", "做好中小学校、幼儿园规划和建设的相关工作"⟩
theorem rule_27540e950a77_5 (x : Record) :
    assess check_27540e950a77_5 x = .missing ↔
      x.inScope check_27540e950a77_5.office check_27540e950a77_5.matter = .yes ∧
      allocation check_27540e950a77_5 x = .yes ∧ x.performed check_27540e950a77_5.office check_27540e950a77_5.matter = .no :=
  missing_iff _ _
example : tests check_27540e950a77_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第六条（节选）　自然资源和规划部门负责停车设施的规划管理以及用地保障等工作；
直接负责事项
-/
def check_7ae6a03363fe_6 : Rule := ⟨.direct, "自然资源和规划部门", "停车设施的规划管理以及用地保障等工作"⟩
theorem rule_7ae6a03363fe_6 (x : Record) :
    assess check_7ae6a03363fe_6 x = .missing ↔
      x.inScope check_7ae6a03363fe_6.office check_7ae6a03363fe_6.matter = .yes ∧
      allocation check_7ae6a03363fe_6 x = .yes ∧ x.performed check_7ae6a03363fe_6.office check_7ae6a03363fe_6.matter = .no :=
  missing_iff _ _
example : tests check_7ae6a03363fe_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第三十一条（节选）　城市管理部门负责路沿石以上非机动车停放的规范管理工作。
直接负责事项
-/
def check_7ae6a03363fe_31 : Rule := ⟨.direct, "城市管理部门", "路沿石以上非机动车停放的规范管理工作"⟩
theorem rule_7ae6a03363fe_31 (x : Record) :
    assess check_7ae6a03363fe_31 x = .missing ↔
      x.inScope check_7ae6a03363fe_31.office check_7ae6a03363fe_31.matter = .yes ∧
      allocation check_7ae6a03363fe_31 x = .yes ∧ x.performed check_7ae6a03363fe_31.office check_7ae6a03363fe_31.matter = .no :=
  missing_iff _ _
example : tests check_7ae6a03363fe_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第五条（节选）　市人民政府住房和城乡建设主管部门负责农村生活垃圾治理的综合协调、督促指导和监督管理工作。
直接负责事项
-/
def check_409e03e541f8_5 : Rule := ⟨.direct, "市人民政府住房和城乡建设主管部门", "农村生活垃圾治理的综合协调、督促指导和监督管理工作"⟩
theorem rule_409e03e541f8_5 (x : Record) :
    assess check_409e03e541f8_5 x = .missing ↔
      x.inScope check_409e03e541f8_5.office check_409e03e541f8_5.matter = .yes ∧
      allocation check_409e03e541f8_5 x = .yes ∧ x.performed check_409e03e541f8_5.office check_409e03e541f8_5.matter = .no :=
  missing_iff _ _
example : tests check_409e03e541f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十三条（节选）　村民委员会负责本村农村生活垃圾收集点的设置。
直接负责事项
-/
def check_409e03e541f8_13 : Rule := ⟨.direct, "村民委员会", "本村农村生活垃圾收集点的设置"⟩
theorem rule_409e03e541f8_13 (x : Record) :
    assess check_409e03e541f8_13 x = .missing ↔
      x.inScope check_409e03e541f8_13.office check_409e03e541f8_13.matter = .yes ∧
      allocation check_409e03e541f8_13 x = .yes ∧ x.performed check_409e03e541f8_13.office check_409e03e541f8_13.matter = .no :=
  missing_iff _ _
example : tests check_409e03e541f8_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第五条（节选）　生态环境主管部门负责卫河流域生态环境监督管理相关工作。
直接负责事项
-/
def check_ade3587b5d82_5 : Rule := ⟨.direct, "生态环境主管部门", "卫河流域生态环境监督管理相关工作"⟩
theorem rule_ade3587b5d82_5 (x : Record) :
    assess check_ade3587b5d82_5 x = .missing ↔
      x.inScope check_ade3587b5d82_5.office check_ade3587b5d82_5.matter = .yes ∧
      allocation check_ade3587b5d82_5 x = .yes ∧ x.performed check_ade3587b5d82_5.office check_ade3587b5d82_5.matter = .no :=
  missing_iff _ _
example : tests check_ade3587b5d82_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第四条（节选）　交通运输主管部门负责组织实施危险化学品运输车辆安全监督管理工作。
直接负责事项
-/
def check_0af0aa08bbe7_4 : Rule := ⟨.direct, "交通运输主管部门", "组织实施危险化学品运输车辆安全监督管理工作"⟩
theorem rule_0af0aa08bbe7_4 (x : Record) :
    assess check_0af0aa08bbe7_4 x = .missing ↔
      x.inScope check_0af0aa08bbe7_4.office check_0af0aa08bbe7_4.matter = .yes ∧
      allocation check_0af0aa08bbe7_4 x = .yes ∧ x.performed check_0af0aa08bbe7_4.office check_0af0aa08bbe7_4.matter = .no :=
  missing_iff _ _
example : tests check_0af0aa08bbe7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、城市管理、文广体旅、市场监管、公安、消防救援等有关部门和机构应当按照各自职责，做好历史建筑保护相关工作。
职责分工事项
-/
def check_453af2a7422d_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、城市管理、文广体旅、市场监管、公安、消防救援等有关部门和机构", "做好历史建筑保护相关工作"⟩
theorem rule_453af2a7422d_5 (x : Record) :
    assess check_453af2a7422d_5 x = .missing ↔
      x.inScope check_453af2a7422d_5.office check_453af2a7422d_5.matter = .yes ∧
      allocation check_453af2a7422d_5 x = .yes ∧ x.performed check_453af2a7422d_5.office check_453af2a7422d_5.matter = .no :=
  missing_iff _ _
example : tests check_453af2a7422d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十四条（节选）　市人民代表大会常务委员会有关工作机构在各自职责范围内督促立法规划、立法计划的落实。
职责分工事项
-/
def check_8197d3d17f94_14 : Rule := ⟨.allocated, "市人民代表大会常务委员会有关工作机构", "督促立法规划、立法计划的落实"⟩
theorem rule_8197d3d17f94_14 (x : Record) :
    assess check_8197d3d17f94_14 x = .missing ↔
      x.inScope check_8197d3d17f94_14.office check_8197d3d17f94_14.matter = .yes ∧
      allocation check_8197d3d17f94_14 x = .yes ∧ x.performed check_8197d3d17f94_14.office check_8197d3d17f94_14.matter = .no :=
  missing_iff _ _
example : tests check_8197d3d17f94_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、生态环境、住房城乡建设、农业农村、卫生健康、应急管理、乡村振兴等部门应当按照各自职责，共同做好城乡供水监督管理工作。
职责分工事项
-/
def check_076c07539ec0_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、生态环境、住房城乡建设、农业农村、卫生健康、应急管理、乡村振兴等部门", "共同做好城乡供水监督管理工作"⟩
theorem rule_076c07539ec0_5 (x : Record) :
    assess check_076c07539ec0_5 x = .missing ↔
      x.inScope check_076c07539ec0_5.office check_076c07539ec0_5.matter = .yes ∧
      allocation check_076c07539ec0_5 x = .yes ∧ x.performed check_076c07539ec0_5.office check_076c07539ec0_5.matter = .no :=
  missing_iff _ _
example : tests check_076c07539ec0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第四条（节选）　民政部门负责本行政区域内居家社区养老服务设施建设的统筹指导和监督管理。
直接负责事项
-/
def check_5d1db6630303_4 : Rule := ⟨.direct, "民政部门", "本行政区域内居家社区养老服务设施建设的统筹指导和监督管理"⟩
theorem rule_5d1db6630303_4 (x : Record) :
    assess check_5d1db6630303_4 x = .missing ↔
      x.inScope check_5d1db6630303_4.office check_5d1db6630303_4.matter = .yes ∧
      allocation check_5d1db6630303_4 x = .yes ∧ x.performed check_5d1db6630303_4.office check_5d1db6630303_4.matter = .no :=
  missing_iff _ _
example : tests check_5d1db6630303_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第四条（节选）　市人民政府负责戚城遗址的保护工作。
直接负责事项
-/
def check_282153c93621_4 : Rule := ⟨.direct, "市人民政府", "戚城遗址的保护工作"⟩
theorem rule_282153c93621_4 (x : Record) :
    assess check_282153c93621_4 x = .missing ↔
      x.inScope check_282153c93621_4.office check_282153c93621_4.matter = .yes ∧
      allocation check_282153c93621_4 x = .yes ∧ x.performed check_282153c93621_4.office check_282153c93621_4.matter = .no :=
  missing_iff _ _
example : tests check_282153c93621_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第五条（节选）　住房城乡建设主管部门负责预拌混凝土生产企业、建筑施工工地、市政基础设施建设工地等扬尘污染防治的监督管理。
直接负责事项
-/
def check_3577e14b683f_5 : Rule := ⟨.direct, "住房城乡建设主管部门", "预拌混凝土生产企业、建筑施工工地、市政基础设施建设工地等扬尘污染防治的监督管理"⟩
theorem rule_3577e14b683f_5 (x : Record) :
    assess check_3577e14b683f_5 x = .missing ↔
      x.inScope check_3577e14b683f_5.office check_3577e14b683f_5.matter = .yes ∧
      allocation check_3577e14b683f_5 x = .yes ∧ x.performed check_3577e14b683f_5.office check_3577e14b683f_5.matter = .no :=
  missing_iff _ _
example : tests check_3577e14b683f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
