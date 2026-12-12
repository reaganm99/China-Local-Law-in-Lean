import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《阜新市互联网租赁自行车投放停放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
原文节选
第三条（节选）　市、县住房城乡建设主管部门负责互联网租赁自行车投放停放的监督管理工作。
直接负责事项
-/
def check_7913bbd32ba7_3 : Rule := ⟨.direct, "市、县住房城乡建设主管部门", "互联网租赁自行车投放停放的监督管理工作"⟩
theorem rule_7913bbd32ba7_3 (x : Record) :
    assess check_7913bbd32ba7_3 x = .missing ↔
      x.inScope check_7913bbd32ba7_3.office check_7913bbd32ba7_3.matter = .yes ∧
      allocation check_7913bbd32ba7_3 x = .yes ∧ x.performed check_7913bbd32ba7_3.office check_7913bbd32ba7_3.matter = .no :=
  missing_iff _ _
example : tests check_7913bbd32ba7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第四条（节选）　乡镇人民政府负责组织实施本行政区域内的农村垃圾治理工作。
直接负责事项
-/
def check_d37c537ce573_4 : Rule := ⟨.direct, "乡镇人民政府", "组织实施本行政区域内的农村垃圾治理工作"⟩
theorem rule_d37c537ce573_4 (x : Record) :
    assess check_d37c537ce573_4 x = .missing ↔
      x.inScope check_d37c537ce573_4.office check_d37c537ce573_4.matter = .yes ∧
      allocation check_d37c537ce573_4 x = .yes ∧ x.performed check_d37c537ce573_4.office check_d37c537ce573_4.matter = .no :=
  missing_iff _ _
example : tests check_d37c537ce573_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第五条（节选）　市、县环境卫生行政主管部门负责指导、监督农村垃圾清扫、分类、投放、收集、运输、处理等工作。
直接负责事项
-/
def check_d37c537ce573_5 : Rule := ⟨.direct, "市、县环境卫生行政主管部门", "指导、监督农村垃圾清扫、分类、投放、收集、运输、处理等工作"⟩
theorem rule_d37c537ce573_5 (x : Record) :
    assess check_d37c537ce573_5 x = .missing ↔
      x.inScope check_d37c537ce573_5.office check_d37c537ce573_5.matter = .yes ∧
      allocation check_d37c537ce573_5 x = .yes ∧ x.performed check_d37c537ce573_5.office check_d37c537ce573_5.matter = .no :=
  missing_iff _ _
example : tests check_d37c537ce573_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第五条（节选）　自然资源、财政、公安、市场监管、卫生健康、交通、生态环境等部门在各自职责范围内，共同做好城市市容和环境卫生管理工作。
职责分工事项
-/
def check_7e4537d1923e_5 : Rule := ⟨.allocated, "自然资源、财政、公安、市场监管、卫生健康、交通、生态环境等部门", "共同做好城市市容和环境卫生管理工作"⟩
theorem rule_7e4537d1923e_5 (x : Record) :
    assess check_7e4537d1923e_5 x = .missing ↔
      x.inScope check_7e4537d1923e_5.office check_7e4537d1923e_5.matter = .yes ∧
      allocation check_7e4537d1923e_5 x = .yes ∧ x.performed check_7e4537d1923e_5.office check_7e4537d1923e_5.matter = .no :=
  missing_iff _ _
example : tests check_7e4537d1923e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第五条（节选）　市、区住房城乡建设部门负责指导物业服务人做好物业管理区域内停车设施的日常管理等工作。
直接负责事项
-/
def check_51a6279df315_5 : Rule := ⟨.direct, "市、区住房城乡建设部门", "指导物业服务人做好物业管理区域内停车设施的日常管理等工作"⟩
theorem rule_51a6279df315_5 (x : Record) :
    assess check_51a6279df315_5 x = .missing ↔
      x.inScope check_51a6279df315_5.office check_51a6279df315_5.matter = .yes ∧
      allocation check_51a6279df315_5 x = .yes ∧ x.performed check_51a6279df315_5.office check_51a6279df315_5.matter = .no :=
  missing_iff _ _
example : tests check_51a6279df315_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第六条（节选）　文物行政主管部门负责查海文化遗址保护的监督管理。
直接负责事项
-/
def check_f1358fea9ff0_6 : Rule := ⟨.direct, "文物行政主管部门", "查海文化遗址保护的监督管理"⟩
theorem rule_f1358fea9ff0_6 (x : Record) :
    assess check_f1358fea9ff0_6 x = .missing ↔
      x.inScope check_f1358fea9ff0_6.office check_f1358fea9ff0_6.matter = .yes ∧
      allocation check_f1358fea9ff0_6 x = .yes ∧ x.performed check_f1358fea9ff0_6.office check_f1358fea9ff0_6.matter = .no :=
  missing_iff _ _
example : tests check_f1358fea9ff0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第五条（节选）　市、县气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务、监督以及气候资源利用的指导、服务等工作。
直接负责事项
-/
def check_8191661c3847_5 : Rule := ⟨.direct, "市、县气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务、监督以及气候资源利用的指导、服务等工作"⟩
theorem rule_8191661c3847_5 (x : Record) :
    assess check_8191661c3847_5 x = .missing ↔
      x.inScope check_8191661c3847_5.office check_8191661c3847_5.matter = .yes ∧
      allocation check_8191661c3847_5 x = .yes ∧ x.performed check_8191661c3847_5.office check_8191661c3847_5.matter = .no :=
  missing_iff _ _
example : tests check_8191661c3847_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第五条（节选）　发展改革、国土资源、环保、财政、住房城乡建设、公安、旅游、卫计等部门按照各自职责，依法做好温泉水资源的相关保护和管理工作。
职责分工事项
-/
def check_690f2cf3bbcb_5 : Rule := ⟨.allocated, "发展改革、国土资源、环保、财政、住房城乡建设、公安、旅游、卫计等部门", "依法做好温泉水资源的相关保护和管理工作"⟩
theorem rule_690f2cf3bbcb_5 (x : Record) :
    assess check_690f2cf3bbcb_5 x = .missing ↔
      x.inScope check_690f2cf3bbcb_5.office check_690f2cf3bbcb_5.matter = .yes ∧
      allocation check_690f2cf3bbcb_5 x = .yes ∧ x.performed check_690f2cf3bbcb_5.office check_690f2cf3bbcb_5.matter = .no :=
  missing_iff _ _
example : tests check_690f2cf3bbcb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四条（节选）　市、细河流域县人民政府负责本行政区域内细河流域生态保护和高质量发展工作。
直接负责事项
-/
def check_99b2301e1739_4 : Rule := ⟨.direct, "市、细河流域县人民政府", "本行政区域内细河流域生态保护和高质量发展工作"⟩
theorem rule_99b2301e1739_4 (x : Record) :
    assess check_99b2301e1739_4 x = .missing ↔
      x.inScope check_99b2301e1739_4.office check_99b2301e1739_4.matter = .yes ∧
      allocation check_99b2301e1739_4 x = .yes ∧ x.performed check_99b2301e1739_4.office check_99b2301e1739_4.matter = .no :=
  missing_iff _ _
example : tests check_99b2301e1739_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第五条（节选）　市、细河流域县水行政主管部门负责细河流域水资源、水土保持、河道、水域岸线、水利工程建设、生态补水以及细河非城市段水系景观、绿化、环境卫生等监督管理工作。
直接负责事项
-/
def check_99b2301e1739_5 : Rule := ⟨.direct, "市、细河流域县水行政主管部门", "细河流域水资源、水土保持、河道、水域岸线、水利工程建设、生态补水以及细河非城市段水系景观、绿化、环境卫生等监督管理工作"⟩
theorem rule_99b2301e1739_5 (x : Record) :
    assess check_99b2301e1739_5 x = .missing ↔
      x.inScope check_99b2301e1739_5.office check_99b2301e1739_5.matter = .yes ∧
      allocation check_99b2301e1739_5 x = .yes ∧ x.performed check_99b2301e1739_5.office check_99b2301e1739_5.matter = .no :=
  missing_iff _ _
example : tests check_99b2301e1739_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第五条（节选）　市、县人民政府林业和草原行政主管部门负责本行政区域内草原监督管理工作。
直接负责事项
-/
def check_bdeef2c0502c_5 : Rule := ⟨.direct, "市、县人民政府林业和草原行政主管部门", "本行政区域内草原监督管理工作"⟩
theorem rule_bdeef2c0502c_5 (x : Record) :
    assess check_bdeef2c0502c_5 x = .missing ↔
      x.inScope check_bdeef2c0502c_5.office check_bdeef2c0502c_5.matter = .yes ∧
      allocation check_bdeef2c0502c_5 x = .yes ∧ x.performed check_bdeef2c0502c_5.office check_bdeef2c0502c_5.matter = .no :=
  missing_iff _ _
example : tests check_bdeef2c0502c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第五条（节选）　市、县林业和草原行政主管部门负责组织、协调、指导、监督本行政区域内的防沙治沙工作。
直接负责事项
-/
def check_b8d03d69c54a_5 : Rule := ⟨.direct, "市、县林业和草原行政主管部门", "组织、协调、指导、监督本行政区域内的防沙治沙工作"⟩
theorem rule_b8d03d69c54a_5 (x : Record) :
    assess check_b8d03d69c54a_5 x = .missing ↔
      x.inScope check_b8d03d69c54a_5.office check_b8d03d69c54a_5.matter = .yes ∧
      allocation check_b8d03d69c54a_5 x = .yes ∧ x.performed check_b8d03d69c54a_5.office check_b8d03d69c54a_5.matter = .no :=
  missing_iff _ _
example : tests check_b8d03d69c54a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
