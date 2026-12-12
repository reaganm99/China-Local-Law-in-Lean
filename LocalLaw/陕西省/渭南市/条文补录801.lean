import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第四条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门负责传统村落保护和利用工作的指导、协调、监督和管理。
直接负责事项
-/
def check_6bd8705c5241_4 : Rule := ⟨.direct, "市、县（市、区）人民政府住房和城乡建设主管部门", "传统村落保护和利用工作的指导、协调、监督和管理"⟩
theorem rule_6bd8705c5241_4 (x : Record) :
    assess check_6bd8705c5241_4 x = .missing ↔
      x.inScope check_6bd8705c5241_4.office check_6bd8705c5241_4.matter = .yes ∧
      allocation check_6bd8705c5241_4 x = .yes ∧ x.performed check_6bd8705c5241_4.office check_6bd8705c5241_4.matter = .no :=
  missing_iff _ _
example : tests check_6bd8705c5241_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第五条（节选）　市、县（市、区）体育主管部门负责本区域内全民健身工作。
直接负责事项
-/
def check_c77e3f17aa62_5 : Rule := ⟨.direct, "市、县（市、区）体育主管部门", "本区域内全民健身工作"⟩
theorem rule_c77e3f17aa62_5 (x : Record) :
    assess check_c77e3f17aa62_5 x = .missing ↔
      x.inScope check_c77e3f17aa62_5.office check_c77e3f17aa62_5.matter = .yes ∧
      allocation check_c77e3f17aa62_5 x = .yes ∧ x.performed check_c77e3f17aa62_5.office check_c77e3f17aa62_5.matter = .no :=
  missing_iff _ _
example : tests check_c77e3f17aa62_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三条（节选）　市、县（市、区）人民政府市容环境卫生行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_b8fd2ca845e3_3 : Rule := ⟨.direct, "市、县（市、区）人民政府市容环境卫生行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_b8fd2ca845e3_3 (x : Record) :
    assess check_b8fd2ca845e3_3 x = .missing ↔
      x.inScope check_b8fd2ca845e3_3.office check_b8fd2ca845e3_3.matter = .yes ∧
      allocation check_b8fd2ca845e3_3 x = .yes ∧ x.performed check_b8fd2ca845e3_3.office check_b8fd2ca845e3_3.matter = .no :=
  missing_iff _ _
example : tests check_b8fd2ca845e3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第六条（节选）　发展和改革、财政、自然资源和规划、生态环境、交通运输、水务、应急管理、市场监督管理、林业、城市管理执法、行政审批、气象等部门在各自职责范围内做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_8e637a517c4f_6 : Rule := ⟨.allocated, "发展和改革、财政、自然资源和规划、生态环境、交通运输、水务、应急管理、市场监督管理、林业、城市管理执法、行政审批、气象等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_8e637a517c4f_6 (x : Record) :
    assess check_8e637a517c4f_6 x = .missing ↔
      x.inScope check_8e637a517c4f_6.office check_8e637a517c4f_6.matter = .yes ∧
      allocation check_8e637a517c4f_6 x = .yes ∧ x.performed check_8e637a517c4f_6.office check_8e637a517c4f_6.matter = .no :=
  missing_iff _ _
example : tests check_8e637a517c4f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第五条（节选）　发展和改革、公安、财政、规划、卫生健康、市场监管等有关部门按照各自职责，做好二次供水相关工作。
职责分工事项
-/
def check_ce0b0a05f96d_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、规划、卫生健康、市场监管等有关部门", "做好二次供水相关工作"⟩
theorem rule_ce0b0a05f96d_5 (x : Record) :
    assess check_ce0b0a05f96d_5 x = .missing ↔
      x.inScope check_ce0b0a05f96d_5.office check_ce0b0a05f96d_5.matter = .yes ∧
      allocation check_ce0b0a05f96d_5 x = .yes ∧ x.performed check_ce0b0a05f96d_5.office check_ce0b0a05f96d_5.matter = .no :=
  missing_iff _ _
example : tests check_ce0b0a05f96d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第五条（节选）　大荔县人民政府负责沙苑保护、修复、治理等工作。
直接负责事项
-/
def check_00025105e10a_5 : Rule := ⟨.direct, "大荔县人民政府", "沙苑保护、修复、治理等工作"⟩
theorem rule_00025105e10a_5 (x : Record) :
    assess check_00025105e10a_5 x = .missing ↔
      x.inScope check_00025105e10a_5.office check_00025105e10a_5.matter = .yes ∧
      allocation check_00025105e10a_5 x = .yes ∧ x.performed check_00025105e10a_5.office check_00025105e10a_5.matter = .no :=
  missing_iff _ _
example : tests check_00025105e10a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第六条（节选）　市、县（市、区）人民政府生态环境保护、公安、交通运输、自然资源和规划等部门按照各自职责，负责建筑工地扬尘污染防治相关工作。
职责分工事项
-/
def check_f964e7431002_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府生态环境保护、公安、交通运输、自然资源和规划等部门", "负责建筑工地扬尘污染防治相关工作"⟩
theorem rule_f964e7431002_6 (x : Record) :
    assess check_f964e7431002_6 x = .missing ↔
      x.inScope check_f964e7431002_6.office check_f964e7431002_6.matter = .yes ∧
      allocation check_f964e7431002_6 x = .yes ∧ x.performed check_f964e7431002_6.office check_f964e7431002_6.matter = .no :=
  missing_iff _ _
example : tests check_f964e7431002_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第五条（节选）　商务、发展改革、市场监督管理、农业农村、工业和信息化、文化和旅游、人力资源和社会保障、财政、卫健、科技等部门应当按照各自职责，做好潼关肉夹馍产业发展的相关工作。
职责分工事项
-/
def check_8836b28851b8_5 : Rule := ⟨.allocated, "商务、发展改革、市场监督管理、农业农村、工业和信息化、文化和旅游、人力资源和社会保障、财政、卫健、科技等部门", "做好潼关肉夹馍产业发展的相关工作"⟩
theorem rule_8836b28851b8_5 (x : Record) :
    assess check_8836b28851b8_5 x = .missing ↔
      x.inScope check_8836b28851b8_5.office check_8836b28851b8_5.matter = .yes ∧
      allocation check_8836b28851b8_5 x = .yes ∧ x.performed check_8836b28851b8_5.office check_8836b28851b8_5.matter = .no :=
  missing_iff _ _
example : tests check_8836b28851b8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第四条（节选）　市人民政府文物主管部门负责魏长城保护工作的统筹协调和监督管理、指导。
直接负责事项
-/
def check_96824477e22c_4 : Rule := ⟨.direct, "市人民政府文物主管部门", "魏长城保护工作的统筹协调和监督管理、指导"⟩
theorem rule_96824477e22c_4 (x : Record) :
    assess check_96824477e22c_4 x = .missing ↔
      x.inScope check_96824477e22c_4.office check_96824477e22c_4.matter = .yes ∧
      allocation check_96824477e22c_4 x = .yes ∧ x.performed check_96824477e22c_4.office check_96824477e22c_4.matter = .no :=
  missing_iff _ _
example : tests check_96824477e22c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
