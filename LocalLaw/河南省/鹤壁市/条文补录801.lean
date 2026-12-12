import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第五条（节选）　市、县、区城市管理主管部门负责公园的指导和监督工作。
直接负责事项
-/
def check_5c0c15245c16_5 : Rule := ⟨.direct, "市、县、区城市管理主管部门", "公园的指导和监督工作"⟩
theorem rule_5c0c15245c16_5 (x : Record) :
    assess check_5c0c15245c16_5 x = .missing ↔
      x.inScope check_5c0c15245c16_5.office check_5c0c15245c16_5.matter = .yes ∧
      allocation check_5c0c15245c16_5 x = .yes ∧ x.performed check_5c0c15245c16_5.office check_5c0c15245c16_5.matter = .no :=
  missing_iff _ _
example : tests check_5c0c15245c16_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第五条（节选）　市、县、区人民政府农业农村主管部门负责农村人居环境治理的综合协调、组织推动和监督管理工作。
直接负责事项
-/
def check_7695cffe7983_5 : Rule := ⟨.direct, "市、县、区人民政府农业农村主管部门", "农村人居环境治理的综合协调、组织推动和监督管理工作"⟩
theorem rule_7695cffe7983_5 (x : Record) :
    assess check_7695cffe7983_5 x = .missing ↔
      x.inScope check_7695cffe7983_5.office check_7695cffe7983_5.matter = .yes ∧
      allocation check_7695cffe7983_5 x = .yes ∧ x.performed check_7695cffe7983_5.office check_7695cffe7983_5.matter = .no :=
  missing_iff _ _
example : tests check_7695cffe7983_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第五条（节选）　市人民政府生态环境主管部门负责卫河流域生态保护的统一监督管理工作。
直接负责事项
-/
def check_856b8d6d6417_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "卫河流域生态保护的统一监督管理工作"⟩
theorem rule_856b8d6d6417_5 (x : Record) :
    assess check_856b8d6d6417_5 x = .missing ↔
      x.inScope check_856b8d6d6417_5.office check_856b8d6d6417_5.matter = .yes ∧
      allocation check_856b8d6d6417_5 x = .yes ∧ x.performed check_856b8d6d6417_5.office check_856b8d6d6417_5.matter = .no :=
  missing_iff _ _
example : tests check_856b8d6d6417_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第四条（节选）　市、县（区）水行政主管部门负责本行政区域内地下水的保护和监督工作。
直接负责事项
-/
def check_dbaa281283b3_4 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "本行政区域内地下水的保护和监督工作"⟩
theorem rule_dbaa281283b3_4 (x : Record) :
    assess check_dbaa281283b3_4 x = .missing ↔
      x.inScope check_dbaa281283b3_4.office check_dbaa281283b3_4.matter = .yes ∧
      allocation check_dbaa281283b3_4 x = .yes ∧ x.performed check_dbaa281283b3_4.office check_dbaa281283b3_4.matter = .no :=
  missing_iff _ _
example : tests check_dbaa281283b3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三条（节选）　市、县（区）市容环境卫生行政主管部门负责本行政区域的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_c9df224107f8_3 : Rule := ⟨.direct, "市、县（区）市容环境卫生行政主管部门", "本行政区域的城市市容和环境卫生管理工作"⟩
theorem rule_c9df224107f8_3 (x : Record) :
    assess check_c9df224107f8_3 x = .missing ↔
      x.inScope check_c9df224107f8_3.office check_c9df224107f8_3.matter = .yes ∧
      allocation check_c9df224107f8_3 x = .yes ∧ x.performed check_c9df224107f8_3.office check_c9df224107f8_3.matter = .no :=
  missing_iff _ _
example : tests check_c9df224107f8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第五条（节选）　生态环境部门负责有害垃圾处理的监督管理工作。
直接负责事项
-/
def check_2c08dbbbb647_5 : Rule := ⟨.direct, "生态环境部门", "有害垃圾处理的监督管理工作"⟩
theorem rule_2c08dbbbb647_5 (x : Record) :
    assess check_2c08dbbbb647_5 x = .missing ↔
      x.inScope check_2c08dbbbb647_5.office check_2c08dbbbb647_5.matter = .yes ∧
      allocation check_2c08dbbbb647_5 x = .yes ∧ x.performed check_2c08dbbbb647_5.office check_2c08dbbbb647_5.matter = .no :=
  missing_iff _ _
example : tests check_2c08dbbbb647_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第五条（节选）　市、县（区）精神文明建设工作机构负责本行政区域内文明行为促进工作的规划、组织、协调、指导。
直接负责事项
-/
def check_7ba15b4c85b7_5 : Rule := ⟨.direct, "市、县（区）精神文明建设工作机构", "本行政区域内文明行为促进工作的规划、组织、协调、指导"⟩
theorem rule_7ba15b4c85b7_5 (x : Record) :
    assess check_7ba15b4c85b7_5 x = .missing ↔
      x.inScope check_7ba15b4c85b7_5.office check_7ba15b4c85b7_5.matter = .yes ∧
      allocation check_7ba15b4c85b7_5 x = .yes ∧ x.performed check_7ba15b4c85b7_5.office check_7ba15b4c85b7_5.matter = .no :=
  missing_iff _ _
example : tests check_7ba15b4c85b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第四条（节选）　工业和信息化、市场监管、公安、财政、人力资源社会保障、商务、文化广电和旅游、金融、政务服务大数据、税务等有关部门在各自职责范围内做好民营企业权益保护工作。
职责分工事项
-/
def check_ca5b4197d59e_4 : Rule := ⟨.allocated, "工业和信息化、市场监管、公安、财政、人力资源社会保障、商务、文化广电和旅游、金融、政务服务大数据、税务等有关部门", "做好民营企业权益保护工作"⟩
theorem rule_ca5b4197d59e_4 (x : Record) :
    assess check_ca5b4197d59e_4 x = .missing ↔
      x.inScope check_ca5b4197d59e_4.office check_ca5b4197d59e_4.matter = .yes ∧
      allocation check_ca5b4197d59e_4 x = .yes ∧ x.performed check_ca5b4197d59e_4.office check_ca5b4197d59e_4.matter = .no :=
  missing_iff _ _
example : tests check_ca5b4197d59e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第五条（节选）　市人民政府水行政主管部门负责淇河河道的监督管理。
直接负责事项
-/
def check_b57c8a14ed80_5 : Rule := ⟨.direct, "市人民政府水行政主管部门", "淇河河道的监督管理"⟩
theorem rule_b57c8a14ed80_5 (x : Record) :
    assess check_b57c8a14ed80_5 x = .missing ↔
      x.inScope check_b57c8a14ed80_5.office check_b57c8a14ed80_5.matter = .yes ∧
      allocation check_b57c8a14ed80_5 x = .yes ∧ x.performed check_b57c8a14ed80_5.office check_b57c8a14ed80_5.matter = .no :=
  missing_iff _ _
example : tests check_b57c8a14ed80_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第六条（节选）　公安机关交通管理部门负责电动自行车的注册登记、安装号牌和道路通行管理。
直接负责事项
-/
def check_9360361b7127_6 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的注册登记、安装号牌和道路通行管理"⟩
theorem rule_9360361b7127_6 (x : Record) :
    assess check_9360361b7127_6 x = .missing ↔
      x.inScope check_9360361b7127_6.office check_9360361b7127_6.matter = .yes ∧
      allocation check_9360361b7127_6 x = .yes ∧ x.performed check_9360361b7127_6.office check_9360361b7127_6.matter = .no :=
  missing_iff _ _
example : tests check_9360361b7127_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
