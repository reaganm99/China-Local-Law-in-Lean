import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第五条（节选）　市、区（县）住房和城乡建设主管部门负责本市行政区域内的城市供热用热统一管理和监督工作。
直接负责事项
-/
def check_6b3f4aedbbce_5 : Rule := ⟨.direct, "市、区（县）住房和城乡建设主管部门", "本市行政区域内的城市供热用热统一管理和监督工作"⟩
theorem rule_6b3f4aedbbce_5 (x : Record) :
    assess check_6b3f4aedbbce_5 x = .missing ↔
      x.inScope check_6b3f4aedbbce_5.office check_6b3f4aedbbce_5.matter = .yes ∧
      allocation check_6b3f4aedbbce_5 x = .yes ∧ x.performed check_6b3f4aedbbce_5.office check_6b3f4aedbbce_5.matter = .no :=
  missing_iff _ _
example : tests check_6b3f4aedbbce_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第六条（节选）　生态环境主管部门负责本行政区域内戈壁生态环境监督管理相关工作。
直接负责事项
-/
def check_5fe796f193c5_6 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内戈壁生态环境监督管理相关工作"⟩
theorem rule_5fe796f193c5_6 (x : Record) :
    assess check_5fe796f193c5_6 x = .missing ↔
      x.inScope check_5fe796f193c5_6.office check_5fe796f193c5_6.matter = .yes ∧
      allocation check_5fe796f193c5_6 x = .yes ∧ x.performed check_5fe796f193c5_6.office check_5fe796f193c5_6.matter = .no :=
  missing_iff _ _
example : tests check_5fe796f193c5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第七条（节选）　网信、公安、民政、生态环境、住房和城乡建设、教育、交通运输、文化旅游、卫生健康、市场监管、城市管理等行政部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_6dfdd79723ff_7 : Rule := ⟨.allocated, "网信、公安、民政、生态环境、住房和城乡建设、教育、交通运输、文化旅游、卫生健康、市场监管、城市管理等行政部门", "做好文明行为促进工作"⟩
theorem rule_6dfdd79723ff_7 (x : Record) :
    assess check_6dfdd79723ff_7 x = .missing ↔
      x.inScope check_6dfdd79723ff_7.office check_6dfdd79723ff_7.matter = .yes ∧
      allocation check_6dfdd79723ff_7 x = .yes ∧ x.performed check_6dfdd79723ff_7.office check_6dfdd79723ff_7.matter = .no :=
  missing_iff _ _
example : tests check_6dfdd79723ff_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第五条（节选）　市、区（县）水行政部门负责本行政区域内水资源统一管理和监督工作。
直接负责事项
-/
def check_e74a124d20f1_5 : Rule := ⟨.direct, "市、区（县）水行政部门", "本行政区域内水资源统一管理和监督工作"⟩
theorem rule_e74a124d20f1_5 (x : Record) :
    assess check_e74a124d20f1_5 x = .missing ↔
      x.inScope check_e74a124d20f1_5.office check_e74a124d20f1_5.matter = .yes ∧
      allocation check_e74a124d20f1_5 x = .yes ∧ x.performed check_e74a124d20f1_5.office check_e74a124d20f1_5.matter = .no :=
  missing_iff _ _
example : tests check_e74a124d20f1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第五条（节选）　市、伊州区林业和草原主管部门负责湿地公园保护工作的组织、协调、指导和监督。
直接负责事项
-/
def check_593cb5228a2f_5 : Rule := ⟨.direct, "市、伊州区林业和草原主管部门", "湿地公园保护工作的组织、协调、指导和监督"⟩
theorem rule_593cb5228a2f_5 (x : Record) :
    assess check_593cb5228a2f_5 x = .missing ↔
      x.inScope check_593cb5228a2f_5.office check_593cb5228a2f_5.matter = .yes ∧
      allocation check_593cb5228a2f_5 x = .yes ∧ x.performed check_593cb5228a2f_5.office check_593cb5228a2f_5.matter = .no :=
  missing_iff _ _
example : tests check_593cb5228a2f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
