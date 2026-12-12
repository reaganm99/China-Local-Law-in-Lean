import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第四条（节选）　发展改革、自然资源、住房和城乡建设、财政、城市管理、生态环境、交通、水利、民政等主管部门按照各自职责，做好本市绿化工作。
职责分工事项
-/
def check_31bf17b1427c_4 : Rule := ⟨.allocated, "发展改革、自然资源、住房和城乡建设、财政、城市管理、生态环境、交通、水利、民政等主管部门", "做好本市绿化工作"⟩
theorem rule_31bf17b1427c_4 (x : Record) :
    assess check_31bf17b1427c_4 x = .missing ↔
      x.inScope check_31bf17b1427c_4.office check_31bf17b1427c_4.matter = .yes ∧
      allocation check_31bf17b1427c_4 x = .yes ∧ x.performed check_31bf17b1427c_4.office check_31bf17b1427c_4.matter = .no :=
  missing_iff _ _
example : tests check_31bf17b1427c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第五条（节选）　县（区）人民政府市容环境卫生主管部门负责本行政区域内的市容环境卫生管理工作。
直接负责事项
-/
def check_aca150766727_5 : Rule := ⟨.direct, "县（区）人民政府市容环境卫生主管部门", "本行政区域内的市容环境卫生管理工作"⟩
theorem rule_aca150766727_5 (x : Record) :
    assess check_aca150766727_5 x = .missing ↔
      x.inScope check_aca150766727_5.office check_aca150766727_5.matter = .yes ∧
      allocation check_aca150766727_5 x = .yes ∧ x.performed check_aca150766727_5.office check_aca150766727_5.matter = .no :=
  missing_iff _ _
example : tests check_aca150766727_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六条（节选）　市容环境卫生主管部门负责本市区域内跨县（区）行政区域的市容环境卫生执法和重大案件的查处。
直接负责事项
-/
def check_aca150766727_6 : Rule := ⟨.direct, "市容环境卫生主管部门", "本市区域内跨县（区）行政区域的市容环境卫生执法和重大案件的查处"⟩
theorem rule_aca150766727_6 (x : Record) :
    assess check_aca150766727_6 x = .missing ↔
      x.inScope check_aca150766727_6.office check_aca150766727_6.matter = .yes ∧
      allocation check_aca150766727_6 x = .yes ∧ x.performed check_aca150766727_6.office check_aca150766727_6.matter = .no :=
  missing_iff _ _
example : tests check_aca150766727_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第六条（节选）　市、县（区）人民政府文化旅游（文物）主管部门负责组织实施红色资源保护传承工作。
直接负责事项
-/
def check_4524668c2df9_6 : Rule := ⟨.direct, "市、县（区）人民政府文化旅游（文物）主管部门", "组织实施红色资源保护传承工作"⟩
theorem rule_4524668c2df9_6 (x : Record) :
    assess check_4524668c2df9_6 x = .missing ↔
      x.inScope check_4524668c2df9_6.office check_4524668c2df9_6.matter = .yes ∧
      allocation check_4524668c2df9_6 x = .yes ∧ x.performed check_4524668c2df9_6.office check_4524668c2df9_6.matter = .no :=
  missing_iff _ _
example : tests check_4524668c2df9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第五条（节选）　市、芒康县人民政府文化（文物）行政部门负责开展芒康盐井古盐田的保护传承、监督管理工作。
直接负责事项
-/
def check_32a775fc5d39_5 : Rule := ⟨.direct, "市、芒康县人民政府文化（文物）行政部门", "开展芒康盐井古盐田的保护传承、监督管理工作"⟩
theorem rule_32a775fc5d39_5 (x : Record) :
    assess check_32a775fc5d39_5 x = .missing ↔
      x.inScope check_32a775fc5d39_5.office check_32a775fc5d39_5.matter = .yes ∧
      allocation check_32a775fc5d39_5 x = .yes ∧ x.performed check_32a775fc5d39_5.office check_32a775fc5d39_5.matter = .no :=
  missing_iff _ _
example : tests check_32a775fc5d39_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
