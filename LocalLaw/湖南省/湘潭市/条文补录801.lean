import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第二条（节选）　卫生健康行政部门负责开展学生营养膳食指导、学生营养健康监测与食源性疾病防控工作。
直接负责事项
-/
def check_c987b08b0e09_2 : Rule := ⟨.direct, "卫生健康行政部门", "开展学生营养膳食指导、学生营养健康监测与食源性疾病防控工作"⟩
theorem rule_c987b08b0e09_2 (x : Record) :
    assess check_c987b08b0e09_2 x = .missing ↔
      x.inScope check_c987b08b0e09_2.office check_c987b08b0e09_2.matter = .yes ∧
      allocation check_c987b08b0e09_2 x = .yes ∧ x.performed check_c987b08b0e09_2.office check_c987b08b0e09_2.matter = .no :=
  missing_iff _ _
example : tests check_c987b08b0e09_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第五条（节选）　城市管理、文化旅游、自然资源和规划、财政、公安、消防救援、生态环境、市场监管、教育、民族宗教等有关行政主管部门按照各自职责，共同做好历史建筑和历史文化街区保护工作。
职责分工事项
-/
def check_082a4fa46c50_5 : Rule := ⟨.allocated, "城市管理、文化旅游、自然资源和规划、财政、公安、消防救援、生态环境、市场监管、教育、民族宗教等有关行政主管部门", "共同做好历史建筑和历史文化街区保护工作"⟩
theorem rule_082a4fa46c50_5 (x : Record) :
    assess check_082a4fa46c50_5 x = .missing ↔
      x.inScope check_082a4fa46c50_5.office check_082a4fa46c50_5.matter = .yes ∧
      allocation check_082a4fa46c50_5 x = .yes ∧ x.performed check_082a4fa46c50_5.office check_082a4fa46c50_5.matter = .no :=
  missing_iff _ _
example : tests check_082a4fa46c50_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第五条（节选）　县(市、区)城市绿化行政主管部门在各自职责范围内负责辖区内的城市绿化工作。
职责分工事项
-/
def check_5ac078019551_5 : Rule := ⟨.allocated, "县(市、区)城市绿化行政主管部门", "负责辖区内的城市绿化工作"⟩
theorem rule_5ac078019551_5 (x : Record) :
    assess check_5ac078019551_5 x = .missing ↔
      x.inScope check_5ac078019551_5.office check_5ac078019551_5.matter = .yes ∧
      allocation check_5ac078019551_5 x = .yes ∧ x.performed check_5ac078019551_5.office check_5ac078019551_5.matter = .no :=
  missing_iff _ _
example : tests check_5ac078019551_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第二条（节选）　乡（镇）人民政府负责本辖区职责范围内风景名胜区日常管理工作及上级政府交办的工作。
直接负责事项
-/
def check_56c02e8356cb_2 : Rule := ⟨.direct, "乡（镇）人民政府", "本辖区职责范围内风景名胜区日常管理工作及上级政府交办的工作"⟩
theorem rule_56c02e8356cb_2 (x : Record) :
    assess check_56c02e8356cb_2 x = .missing ↔
      x.inScope check_56c02e8356cb_2.office check_56c02e8356cb_2.matter = .yes ∧
      allocation check_56c02e8356cb_2 x = .yes ∧ x.performed check_56c02e8356cb_2.office check_56c02e8356cb_2.matter = .no :=
  missing_iff _ _
example : tests check_56c02e8356cb_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第四条（节选）　市、县级人民政府民政部门负责居家养老服务的统筹推进、督促指导和监督管理等工作。
直接负责事项
-/
def check_1dd55f92e894_4 : Rule := ⟨.direct, "市、县级人民政府民政部门", "居家养老服务的统筹推进、督促指导和监督管理等工作"⟩
theorem rule_1dd55f92e894_4 (x : Record) :
    assess check_1dd55f92e894_4 x = .missing ↔
      x.inScope check_1dd55f92e894_4.office check_1dd55f92e894_4.matter = .yes ∧
      allocation check_1dd55f92e894_4 x = .yes ∧ x.performed check_1dd55f92e894_4.office check_1dd55f92e894_4.matter = .no :=
  missing_iff _ _
example : tests check_1dd55f92e894_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第五条（节选）　市、县（市、区）自然资源主管部门负责村庄规划、农用地转用、不动产登记等监督管理工作。
直接负责事项
-/
def check_ff5879871bbb_5 : Rule := ⟨.direct, "市、县（市、区）自然资源主管部门", "村庄规划、农用地转用、不动产登记等监督管理工作"⟩
theorem rule_ff5879871bbb_5 (x : Record) :
    assess check_ff5879871bbb_5 x = .missing ↔
      x.inScope check_ff5879871bbb_5.office check_ff5879871bbb_5.matter = .yes ∧
      allocation check_ff5879871bbb_5 x = .yes ∧ x.performed check_ff5879871bbb_5.office check_ff5879871bbb_5.matter = .no :=
  missing_iff _ _
example : tests check_ff5879871bbb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第五条（节选）　县（市、区）卫生健康主管部门在各自职责范围内负责辖区内的爱国卫生工作。
职责分工事项
-/
def check_5665a8b31a23_5 : Rule := ⟨.allocated, "县（市、区）卫生健康主管部门", "负责辖区内的爱国卫生工作"⟩
theorem rule_5665a8b31a23_5 (x : Record) :
    assess check_5665a8b31a23_5 x = .missing ↔
      x.inScope check_5665a8b31a23_5.office check_5665a8b31a23_5.matter = .yes ∧
      allocation check_5665a8b31a23_5 x = .yes ∧ x.performed check_5665a8b31a23_5.office check_5665a8b31a23_5.matter = .no :=
  missing_iff _ _
example : tests check_5665a8b31a23_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十二条（节选）　市、县（市、区）卫生健康主管部门负责管理本行政区域内农村饮用水水质卫生监测工作。
直接负责事项
-/
def check_5665a8b31a23_22 : Rule := ⟨.direct, "市、县（市、区）卫生健康主管部门", "管理本行政区域内农村饮用水水质卫生监测工作"⟩
theorem rule_5665a8b31a23_22 (x : Record) :
    assess check_5665a8b31a23_22 x = .missing ↔
      x.inScope check_5665a8b31a23_22.office check_5665a8b31a23_22.matter = .yes ∧
      allocation check_5665a8b31a23_22 x = .yes ∧ x.performed check_5665a8b31a23_22.office check_5665a8b31a23_22.matter = .no :=
  missing_iff _ _
example : tests check_5665a8b31a23_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第四条（节选）　市人民政府负责组织协调灌区内属于本市管理权限范围的跨地域、多部门、多领域的重大事项决策、重要专项工作推进、综合执法检查等工作或者事项。
直接负责事项
-/
def check_21aae30947d7_4 : Rule := ⟨.direct, "市人民政府", "组织协调灌区内属于本市管理权限范围的跨地域、多部门、多领域的重大事项决策、重要专项工作推进、综合执法检查等工作或者事项"⟩
theorem rule_21aae30947d7_4 (x : Record) :
    assess check_21aae30947d7_4 x = .missing ↔
      x.inScope check_21aae30947d7_4.office check_21aae30947d7_4.matter = .yes ∧
      allocation check_21aae30947d7_4 x = .yes ∧ x.performed check_21aae30947d7_4.office check_21aae30947d7_4.matter = .no :=
  missing_iff _ _
example : tests check_21aae30947d7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
