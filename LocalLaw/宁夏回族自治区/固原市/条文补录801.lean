import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第六条（节选）　固原市人民政府文物行政主管部门负责固原古城遗址保护工作的监督指导、行政执法等工作。
直接负责事项
-/
def check_0f3af937d1a9_6 : Rule := ⟨.direct, "固原市人民政府文物行政主管部门", "固原古城遗址保护工作的监督指导、行政执法等工作"⟩
theorem rule_0f3af937d1a9_6 (x : Record) :
    assess check_0f3af937d1a9_6 x = .missing ↔
      x.inScope check_0f3af937d1a9_6.office check_0f3af937d1a9_6.matter = .yes ∧
      allocation check_0f3af937d1a9_6 x = .yes ∧ x.performed check_0f3af937d1a9_6.office check_0f3af937d1a9_6.matter = .no :=
  missing_iff _ _
example : tests check_0f3af937d1a9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四十九条（节选）　常务委员会负责对人民代表大会及其常务委员会制定的法规进行解释。
直接负责事项
-/
def check_c1a3abfdb4f8_49 : Rule := ⟨.direct, "常务委员会", "对人民代表大会及其常务委员会制定的法规进行解释"⟩
theorem rule_c1a3abfdb4f8_49 (x : Record) :
    assess check_c1a3abfdb4f8_49 x = .missing ↔
      x.inScope check_c1a3abfdb4f8_49.office check_c1a3abfdb4f8_49.matter = .yes ∧
      allocation check_c1a3abfdb4f8_49 x = .yes ∧ x.performed check_c1a3abfdb4f8_49.office check_c1a3abfdb4f8_49.matter = .no :=
  missing_iff _ _
example : tests check_c1a3abfdb4f8_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第七条（节选）　发改、财政、自然资源、住建、交通、规划、水务、林业、应急管理、公安等有关部门在各自职责范围内，做好墓地保护、管理及利用的有关工作。
职责分工事项
-/
def check_0562b9d3673a_7 : Rule := ⟨.allocated, "发改、财政、自然资源、住建、交通、规划、水务、林业、应急管理、公安等有关部门", "做好墓地保护、管理及利用的有关工作"⟩
theorem rule_0562b9d3673a_7 (x : Record) :
    assess check_0562b9d3673a_7 x = .missing ↔
      x.inScope check_0562b9d3673a_7.office check_0562b9d3673a_7.matter = .yes ∧
      allocation check_0562b9d3673a_7 x = .yes ∧ x.performed check_0562b9d3673a_7.office check_0562b9d3673a_7.matter = .no :=
  missing_iff _ _
example : tests check_0562b9d3673a_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三条（节选）　市人民政府城市管理部门负责本行政区域内城市环境卫生监督管理工作。
直接负责事项
-/
def check_e7fe43f9acce_3 : Rule := ⟨.direct, "市人民政府城市管理部门", "本行政区域内城市环境卫生监督管理工作"⟩
theorem rule_e7fe43f9acce_3 (x : Record) :
    assess check_e7fe43f9acce_3 x = .missing ↔
      x.inScope check_e7fe43f9acce_3.office check_e7fe43f9acce_3.matter = .yes ∧
      allocation check_e7fe43f9acce_3 x = .yes ∧ x.performed check_e7fe43f9acce_3.office check_e7fe43f9acce_3.matter = .no :=
  missing_iff _ _
example : tests check_e7fe43f9acce_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第六条（节选）　市人民政府和清水河流域县（区）人民政府水行政主管部门负责清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作。
直接负责事项
-/
def check_d2570a9d85b9_6 : Rule := ⟨.direct, "市人民政府和清水河流域县（区）人民政府水行政主管部门", "清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作"⟩
theorem rule_d2570a9d85b9_6 (x : Record) :
    assess check_d2570a9d85b9_6 x = .missing ↔
      x.inScope check_d2570a9d85b9_6.office check_d2570a9d85b9_6.matter = .yes ∧
      allocation check_d2570a9d85b9_6 x = .yes ∧ x.performed check_d2570a9d85b9_6.office check_d2570a9d85b9_6.matter = .no :=
  missing_iff _ _
example : tests check_d2570a9d85b9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文节选
第四条（节选）　安全生产监督管理、市场监管、交通、环保、住建、教育、民政、供销等部门按照各自职责，负责做好烟花爆竹燃放管理的相关工作。
职责分工事项
-/
def check_a9c585dd134f_4 : Rule := ⟨.allocated, "安全生产监督管理、市场监管、交通、环保、住建、教育、民政、供销等部门", "负责做好烟花爆竹燃放管理的相关工作"⟩
theorem rule_a9c585dd134f_4 (x : Record) :
    assess check_a9c585dd134f_4 x = .missing ↔
      x.inScope check_a9c585dd134f_4.office check_a9c585dd134f_4.matter = .yes ∧
      allocation check_a9c585dd134f_4 x = .yes ∧ x.performed check_a9c585dd134f_4.office check_a9c585dd134f_4.matter = .no :=
  missing_iff _ _
example : tests check_a9c585dd134f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第五条（节选）　市人民政府文化行政主管部门负责指导和监督红色文化遗址保护管理工作。
直接负责事项
-/
def check_131dc940e8c6_5 : Rule := ⟨.direct, "市人民政府文化行政主管部门", "指导和监督红色文化遗址保护管理工作"⟩
theorem rule_131dc940e8c6_5 (x : Record) :
    assess check_131dc940e8c6_5 x = .missing ↔
      x.inScope check_131dc940e8c6_5.office check_131dc940e8c6_5.matter = .yes ∧
      allocation check_131dc940e8c6_5 x = .yes ∧ x.performed check_131dc940e8c6_5.office check_131dc940e8c6_5.matter = .no :=
  missing_iff _ _
example : tests check_131dc940e8c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
