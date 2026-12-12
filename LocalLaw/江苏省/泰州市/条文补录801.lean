import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四条（节选）　发展和改革、公安、财政、自然资源和规划、生态环境、市场监督管理、城市管理、民政、水利、消防救援等部门、机构按照各自职责，共同做好住宅物业管理相关工作。
职责分工事项
-/
def check_c919c7221288_4 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、生态环境、市场监督管理、城市管理、民政、水利、消防救援等部门、机构", "共同做好住宅物业管理相关工作"⟩
theorem rule_c919c7221288_4 (x : Record) :
    assess check_c919c7221288_4 x = .missing ↔
      x.inScope check_c919c7221288_4.office check_c919c7221288_4.matter = .yes ∧
      allocation check_c919c7221288_4 x = .yes ∧ x.performed check_c919c7221288_4.office check_c919c7221288_4.matter = .no :=
  missing_iff _ _
example : tests check_c919c7221288_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、住房和城乡建设、教育、公安、卫生健康、民政、农业农村、文化广电和旅游、市场监督管理、城市管理等部门应当按照各自职责，共同做好全民健身工作。
职责分工事项
-/
def check_213cdfb1590b_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、住房和城乡建设、教育、公安、卫生健康、民政、农业农村、文化广电和旅游、市场监督管理、城市管理等部门", "共同做好全民健身工作"⟩
theorem rule_213cdfb1590b_5 (x : Record) :
    assess check_213cdfb1590b_5 x = .missing ↔
      x.inScope check_213cdfb1590b_5.office check_213cdfb1590b_5.matter = .yes ∧
      allocation check_213cdfb1590b_5 x = .yes ∧ x.performed check_213cdfb1590b_5.office check_213cdfb1590b_5.matter = .no :=
  missing_iff _ _
example : tests check_213cdfb1590b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第五条（节选）　卫生健康部门负责统筹推进医养康养结合和老年人健康服务工作。
直接负责事项
-/
def check_7ba8c41acfe3_5 : Rule := ⟨.direct, "卫生健康部门", "统筹推进医养康养结合和老年人健康服务工作"⟩
theorem rule_7ba8c41acfe3_5 (x : Record) :
    assess check_7ba8c41acfe3_5 x = .missing ↔
      x.inScope check_7ba8c41acfe3_5.office check_7ba8c41acfe3_5.matter = .yes ∧
      allocation check_7ba8c41acfe3_5 x = .yes ∧ x.performed check_7ba8c41acfe3_5.office check_7ba8c41acfe3_5.matter = .no :=
  missing_iff _ _
example : tests check_7ba8c41acfe3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第九条（节选）　标准化、生态环境、农业农村等部门应当按照各自职责，做好农业面源污染防治和农业清洁生产领域标准化建设的相关工作。
职责分工事项
-/
def check_ffefa8f52340_9 : Rule := ⟨.allocated, "标准化、生态环境、农业农村等部门", "做好农业面源污染防治和农业清洁生产领域标准化建设的相关工作"⟩
theorem rule_ffefa8f52340_9 (x : Record) :
    assess check_ffefa8f52340_9 x = .missing ↔
      x.inScope check_ffefa8f52340_9.office check_ffefa8f52340_9.matter = .yes ∧
      allocation check_ffefa8f52340_9 x = .yes ∧ x.performed check_ffefa8f52340_9.office check_ffefa8f52340_9.matter = .no :=
  missing_iff _ _
example : tests check_ffefa8f52340_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四条（节选）　镇人民政府负责本辖区内历史文化名镇保护工作。
直接负责事项
-/
def check_906544868dc1_4 : Rule := ⟨.direct, "镇人民政府", "本辖区内历史文化名镇保护工作"⟩
theorem rule_906544868dc1_4 (x : Record) :
    assess check_906544868dc1_4 x = .missing ↔
      x.inScope check_906544868dc1_4.office check_906544868dc1_4.matter = .yes ∧
      allocation check_906544868dc1_4 x = .yes ∧ x.performed check_906544868dc1_4.office check_906544868dc1_4.matter = .no :=
  missing_iff _ _
example : tests check_906544868dc1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第六条（节选）　市、县级市（区）文化（文物）主管部门负责历史文化名城名镇保护范围内文物保护单位、登记的不可移动文物和非物质文化遗产的保护与监督管理。
直接负责事项
-/
def check_906544868dc1_6 : Rule := ⟨.direct, "市、县级市（区）文化（文物）主管部门", "历史文化名城名镇保护范围内文物保护单位、登记的不可移动文物和非物质文化遗产的保护与监督管理"⟩
theorem rule_906544868dc1_6 (x : Record) :
    assess check_906544868dc1_6 x = .missing ↔
      x.inScope check_906544868dc1_6.office check_906544868dc1_6.matter = .yes ∧
      allocation check_906544868dc1_6 x = .yes ∧ x.performed check_906544868dc1_6.office check_906544868dc1_6.matter = .no :=
  missing_iff _ _
example : tests check_906544868dc1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第六条（节选）　市和兴化市、海陵区、姜堰区农业农村主管部门负责垛田保护的组织、协调、指导和监督工作。
直接负责事项
-/
def check_3da8cfe813da_6 : Rule := ⟨.direct, "市和兴化市、海陵区、姜堰区农业农村主管部门", "垛田保护的组织、协调、指导和监督工作"⟩
theorem rule_3da8cfe813da_6 (x : Record) :
    assess check_3da8cfe813da_6 x = .missing ↔
      x.inScope check_3da8cfe813da_6.office check_3da8cfe813da_6.matter = .yes ∧
      allocation check_3da8cfe813da_6 x = .yes ∧ x.performed check_3da8cfe813da_6.office check_3da8cfe813da_6.matter = .no :=
  missing_iff _ _
example : tests check_3da8cfe813da_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第五条（节选）　市、区公安机关负责烟花爆竹燃放的监督管理工作。
直接负责事项
-/
def check_2141999e58a5_5 : Rule := ⟨.direct, "市、区公安机关", "烟花爆竹燃放的监督管理工作"⟩
theorem rule_2141999e58a5_5 (x : Record) :
    assess check_2141999e58a5_5 x = .missing ↔
      x.inScope check_2141999e58a5_5.office check_2141999e58a5_5.matter = .yes ∧
      allocation check_2141999e58a5_5 x = .yes ∧ x.performed check_2141999e58a5_5.office check_2141999e58a5_5.matter = .no :=
  missing_iff _ _
example : tests check_2141999e58a5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第四条（节选）　县级市（区）人民政府负责组织实施本行政区域内水环境保护工作。
直接负责事项
-/
def check_91529792f64c_4 : Rule := ⟨.direct, "县级市（区）人民政府", "组织实施本行政区域内水环境保护工作"⟩
theorem rule_91529792f64c_4 (x : Record) :
    assess check_91529792f64c_4 x = .missing ↔
      x.inScope check_91529792f64c_4.office check_91529792f64c_4.matter = .yes ∧
      allocation check_91529792f64c_4 x = .yes ∧ x.performed check_91529792f64c_4.office check_91529792f64c_4.matter = .no :=
  missing_iff _ _
example : tests check_91529792f64c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第五条（节选）　水行政主管部门负责水资源管理、河湖整治、水量调度、水文化工程建设、涉水文化遗产保护等监督管理工作。
直接负责事项
-/
def check_91529792f64c_5 : Rule := ⟨.direct, "水行政主管部门", "水资源管理、河湖整治、水量调度、水文化工程建设、涉水文化遗产保护等监督管理工作"⟩
theorem rule_91529792f64c_5 (x : Record) :
    assess check_91529792f64c_5 x = .missing ↔
      x.inScope check_91529792f64c_5.office check_91529792f64c_5.matter = .yes ∧
      allocation check_91529792f64c_5 x = .yes ∧ x.performed check_91529792f64c_5.office check_91529792f64c_5.matter = .no :=
  missing_iff _ _
example : tests check_91529792f64c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十条（节选）　县级市（区）人民政府负责组织实施本行政区域内水面漂浮物的清理工作。
直接负责事项
-/
def check_91529792f64c_20 : Rule := ⟨.direct, "县级市（区）人民政府", "组织实施本行政区域内水面漂浮物的清理工作"⟩
theorem rule_91529792f64c_20 (x : Record) :
    assess check_91529792f64c_20 x = .missing ↔
      x.inScope check_91529792f64c_20.office check_91529792f64c_20.matter = .yes ∧
      allocation check_91529792f64c_20 x = .yes ∧ x.performed check_91529792f64c_20.office check_91529792f64c_20.matter = .no :=
  missing_iff _ _
example : tests check_91529792f64c_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第四条（节选）　市、县级市（区）人民政府消防救援机构负责实施本行政区域内的消防监督管理工作。
直接负责事项
-/
def check_4aaa91f4290a_4 : Rule := ⟨.direct, "市、县级市（区）人民政府消防救援机构", "实施本行政区域内的消防监督管理工作"⟩
theorem rule_4aaa91f4290a_4 (x : Record) :
    assess check_4aaa91f4290a_4 x = .missing ↔
      x.inScope check_4aaa91f4290a_4.office check_4aaa91f4290a_4.matter = .yes ∧
      allocation check_4aaa91f4290a_4 x = .yes ∧ x.performed check_4aaa91f4290a_4.office check_4aaa91f4290a_4.matter = .no :=
  missing_iff _ _
example : tests check_4aaa91f4290a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第四条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_1fbe2c8d7213_4 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_1fbe2c8d7213_4 (x : Record) :
    assess check_1fbe2c8d7213_4 x = .missing ↔
      x.inScope check_1fbe2c8d7213_4.office check_1fbe2c8d7213_4.matter = .yes ∧
      allocation check_1fbe2c8d7213_4 x = .yes ∧ x.performed check_1fbe2c8d7213_4.office check_1fbe2c8d7213_4.matter = .no :=
  missing_iff _ _
example : tests check_1fbe2c8d7213_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第五条（节选）　市场监督管理（知识产权）、农业农村、文化广电旅游、林业等部门按照各自职责，依法查处专利、商标、地理标志、商业秘密、著作权、植物新品种等领域的知识产权违法行为。
职责分工事项
-/
def check_d96ca45a26fa_5 : Rule := ⟨.allocated, "市场监督管理（知识产权）、农业农村、文化广电旅游、林业等部门", "依法查处专利、商标、地理标志、商业秘密、著作权、植物新品种等领域的知识产权违法行为"⟩
theorem rule_d96ca45a26fa_5 (x : Record) :
    assess check_d96ca45a26fa_5 x = .missing ↔
      x.inScope check_d96ca45a26fa_5.office check_d96ca45a26fa_5.matter = .yes ∧
      allocation check_d96ca45a26fa_5 x = .yes ∧ x.performed check_d96ca45a26fa_5.office check_d96ca45a26fa_5.matter = .no :=
  missing_iff _ _
example : tests check_d96ca45a26fa_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源规划、生态环境、城市管理、交通运输、水利等部门按照各自职责，协同做好绿化工作。
职责分工事项
-/
def check_737f61e9ffd7_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源规划、生态环境、城市管理、交通运输、水利等部门", "协同做好绿化工作"⟩
theorem rule_737f61e9ffd7_5 (x : Record) :
    assess check_737f61e9ffd7_5 x = .missing ↔
      x.inScope check_737f61e9ffd7_5.office check_737f61e9ffd7_5.matter = .yes ∧
      allocation check_737f61e9ffd7_5 x = .yes ∧ x.performed check_737f61e9ffd7_5.office check_737f61e9ffd7_5.matter = .no :=
  missing_iff _ _
example : tests check_737f61e9ffd7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
