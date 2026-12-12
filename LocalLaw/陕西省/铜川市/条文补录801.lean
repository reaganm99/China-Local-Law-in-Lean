import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第三条（节选）　卫生健康主管部门负责本行政区域的中医药管理工作。
直接负责事项
-/
def check_f2ddba0326f9_3 : Rule := ⟨.direct, "卫生健康主管部门", "本行政区域的中医药管理工作"⟩
theorem rule_f2ddba0326f9_3 (x : Record) :
    assess check_f2ddba0326f9_3 x = .missing ↔
      x.inScope check_f2ddba0326f9_3.office check_f2ddba0326f9_3.matter = .yes ∧
      allocation check_f2ddba0326f9_3 x = .yes ∧ x.performed check_f2ddba0326f9_3.office check_f2ddba0326f9_3.matter = .no :=
  missing_iff _ _
example : tests check_f2ddba0326f9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第四条（节选）　市城市供水主管部门负责二次供水的监督管理工作。
直接负责事项
-/
def check_08fe3243240e_4 : Rule := ⟨.direct, "市城市供水主管部门", "二次供水的监督管理工作"⟩
theorem rule_08fe3243240e_4 (x : Record) :
    assess check_08fe3243240e_4 x = .missing ↔
      x.inScope check_08fe3243240e_4.office check_08fe3243240e_4.matter = .yes ∧
      allocation check_08fe3243240e_4 x = .yes ∧ x.performed check_08fe3243240e_4.office check_08fe3243240e_4.matter = .no :=
  missing_iff _ _
example : tests check_08fe3243240e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第六条（节选）　生态环境、自然资源、城市管理执法、应急管理、住房和城乡建设、交通运输、农业农村、林业、行政审批等行政管理部门按照各自职责，做好河道管理相关工作。
职责分工事项
-/
def check_a8855950f0cf_6 : Rule := ⟨.allocated, "生态环境、自然资源、城市管理执法、应急管理、住房和城乡建设、交通运输、农业农村、林业、行政审批等行政管理部门", "做好河道管理相关工作"⟩
theorem rule_a8855950f0cf_6 (x : Record) :
    assess check_a8855950f0cf_6 x = .missing ↔
      x.inScope check_a8855950f0cf_6.office check_a8855950f0cf_6.matter = .yes ∧
      allocation check_a8855950f0cf_6 x = .yes ∧ x.performed check_a8855950f0cf_6.office check_a8855950f0cf_6.matter = .no :=
  missing_iff _ _
example : tests check_a8855950f0cf_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第八条（节选）　发展和改革、财政、自然资源、生态环境、交通运输、水行政、林业、城市管理、行政审批、气象、国防动员等部门在各自职责范围内负责有关的海绵城市建设管理和监督工作。
职责分工事项
-/
def check_68bf4bd9a833_8 : Rule := ⟨.allocated, "发展和改革、财政、自然资源、生态环境、交通运输、水行政、林业、城市管理、行政审批、气象、国防动员等部门", "负责有关的海绵城市建设管理和监督工作"⟩
theorem rule_68bf4bd9a833_8 (x : Record) :
    assess check_68bf4bd9a833_8 x = .missing ↔
      x.inScope check_68bf4bd9a833_8.office check_68bf4bd9a833_8.matter = .yes ∧
      allocation check_68bf4bd9a833_8 x = .yes ∧ x.performed check_68bf4bd9a833_8.office check_68bf4bd9a833_8.matter = .no :=
  missing_iff _ _
example : tests check_68bf4bd9a833_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第七条（节选）　市环境卫生主管部门负责全市生活垃圾分类工作的组织、协调、指导和监督检查；
直接负责事项
-/
def check_b3e9e3a88205_7 : Rule := ⟨.direct, "市环境卫生主管部门", "全市生活垃圾分类工作的组织、协调、指导和监督检查"⟩
theorem rule_b3e9e3a88205_7 (x : Record) :
    assess check_b3e9e3a88205_7 x = .missing ↔
      x.inScope check_b3e9e3a88205_7.office check_b3e9e3a88205_7.matter = .yes ∧
      allocation check_b3e9e3a88205_7 x = .yes ∧ x.performed check_b3e9e3a88205_7.office check_b3e9e3a88205_7.matter = .no :=
  missing_iff _ _
example : tests check_b3e9e3a88205_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第五条（节选）　区（县）人民政府负责本行政区域内照金革命旧址的保护、管理、利用工作。
直接负责事项
-/
def check_0b59817a509b_5 : Rule := ⟨.direct, "区（县）人民政府", "本行政区域内照金革命旧址的保护、管理、利用工作"⟩
theorem rule_0b59817a509b_5 (x : Record) :
    assess check_0b59817a509b_5 x = .missing ↔
      x.inScope check_0b59817a509b_5.office check_0b59817a509b_5.matter = .yes ∧
      allocation check_0b59817a509b_5 x = .yes ∧ x.performed check_0b59817a509b_5.office check_0b59817a509b_5.matter = .no :=
  missing_iff _ _
example : tests check_0b59817a509b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第八条（节选）　市、区（县）人民政府文物行政主管部门负责本行政区域内照金革命旧址保护、管理、利用的具体工作。
直接负责事项
-/
def check_0b59817a509b_8 : Rule := ⟨.direct, "市、区（县）人民政府文物行政主管部门", "本行政区域内照金革命旧址保护、管理、利用的具体工作"⟩
theorem rule_0b59817a509b_8 (x : Record) :
    assess check_0b59817a509b_8 x = .missing ↔
      x.inScope check_0b59817a509b_8.office check_0b59817a509b_8.matter = .yes ∧
      allocation check_0b59817a509b_8 x = .yes ∧ x.performed check_0b59817a509b_8.office check_0b59817a509b_8.matter = .no :=
  missing_iff _ _
example : tests check_0b59817a509b_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第四条（节选）　市人民政府文物主管部门负责魏长城保护工作的统筹协调和监督管理、指导。
直接负责事项
-/
def check_81a53972a5c9_4 : Rule := ⟨.direct, "市人民政府文物主管部门", "魏长城保护工作的统筹协调和监督管理、指导"⟩
theorem rule_81a53972a5c9_4 (x : Record) :
    assess check_81a53972a5c9_4 x = .missing ↔
      x.inScope check_81a53972a5c9_4.office check_81a53972a5c9_4.matter = .yes ∧
      allocation check_81a53972a5c9_4 x = .yes ∧ x.performed check_81a53972a5c9_4.office check_81a53972a5c9_4.matter = .no :=
  missing_iff _ _
example : tests check_81a53972a5c9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
