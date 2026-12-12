import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四条（节选）　县（区）数据行政主管部门负责协调、指导、监督本行政区域内数据管理具体工作。
直接负责事项
-/
def check_b7eb3b047e78_4 : Rule := ⟨.direct, "县（区）数据行政主管部门", "协调、指导、监督本行政区域内数据管理具体工作"⟩
theorem rule_b7eb3b047e78_4 (x : Record) :
    assess check_b7eb3b047e78_4 x = .missing ↔
      x.inScope check_b7eb3b047e78_4.office check_b7eb3b047e78_4.matter = .yes ∧
      allocation check_b7eb3b047e78_4 x = .yes ∧ x.performed check_b7eb3b047e78_4.office check_b7eb3b047e78_4.matter = .no :=
  missing_iff _ _
example : tests check_b7eb3b047e78_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第五条（节选）　网信部门负责统筹协调网络数据安全、个人信息保护、数据跨境流通以及相关监督管理工作。
直接负责事项
-/
def check_b7eb3b047e78_5 : Rule := ⟨.direct, "网信部门", "统筹协调网络数据安全、个人信息保护、数据跨境流通以及相关监督管理工作"⟩
theorem rule_b7eb3b047e78_5 (x : Record) :
    assess check_b7eb3b047e78_5 x = .missing ↔
      x.inScope check_b7eb3b047e78_5.office check_b7eb3b047e78_5.matter = .yes ∧
      allocation check_b7eb3b047e78_5 x = .yes ∧ x.performed check_b7eb3b047e78_5.office check_b7eb3b047e78_5.matter = .no :=
  missing_iff _ _
example : tests check_b7eb3b047e78_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第六条（节选）　公共管理和服务机构在各自职责范围内负责本机构公共数据资源采集、编目、汇聚、共享、开放、应用、安全等工作。
职责分工事项
-/
def check_b7eb3b047e78_6 : Rule := ⟨.allocated, "公共管理和服务机构", "负责本机构公共数据资源采集、编目、汇聚、共享、开放、应用、安全等工作"⟩
theorem rule_b7eb3b047e78_6 (x : Record) :
    assess check_b7eb3b047e78_6 x = .missing ↔
      x.inScope check_b7eb3b047e78_6.office check_b7eb3b047e78_6.matter = .yes ∧
      allocation check_b7eb3b047e78_6 x = .yes ∧ x.performed check_b7eb3b047e78_6.office check_b7eb3b047e78_6.matter = .no :=
  missing_iff _ _
example : tests check_b7eb3b047e78_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第六条（节选）　区城市管理部门负责辖区内机动车停车场的日常监督管理工作。
直接负责事项
-/
def check_ca3aba27e2bb_6 : Rule := ⟨.direct, "区城市管理部门", "辖区内机动车停车场的日常监督管理工作"⟩
theorem rule_ca3aba27e2bb_6 (x : Record) :
    assess check_ca3aba27e2bb_6 x = .missing ↔
      x.inScope check_ca3aba27e2bb_6.office check_ca3aba27e2bb_6.matter = .yes ∧
      allocation check_ca3aba27e2bb_6 x = .yes ∧ x.performed check_ca3aba27e2bb_6.office check_ca3aba27e2bb_6.matter = .no :=
  missing_iff _ _
example : tests check_ca3aba27e2bb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第七条（节选）　自然资源部门负责机动车停车场的规划管理工作。
直接负责事项
-/
def check_ca3aba27e2bb_7 : Rule := ⟨.direct, "自然资源部门", "机动车停车场的规划管理工作"⟩
theorem rule_ca3aba27e2bb_7 (x : Record) :
    assess check_ca3aba27e2bb_7 x = .missing ↔
      x.inScope check_ca3aba27e2bb_7.office check_ca3aba27e2bb_7.matter = .yes ∧
      allocation check_ca3aba27e2bb_7 x = .yes ∧ x.performed check_ca3aba27e2bb_7.office check_ca3aba27e2bb_7.matter = .no :=
  missing_iff _ _
example : tests check_ca3aba27e2bb_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十二条（节选）　公安机关交通管理部门负责[施划]{.smallcaps}设置路内停车泊位；
直接负责事项
-/
def check_ca3aba27e2bb_22 : Rule := ⟨.direct, "公安机关交通管理部门", "[施划]{.smallcaps}设置路内停车泊位"⟩
theorem rule_ca3aba27e2bb_22 (x : Record) :
    assess check_ca3aba27e2bb_22 x = .missing ↔
      x.inScope check_ca3aba27e2bb_22.office check_ca3aba27e2bb_22.matter = .yes ∧
      allocation check_ca3aba27e2bb_22 x = .yes ∧ x.performed check_ca3aba27e2bb_22.office check_ca3aba27e2bb_22.matter = .no :=
  missing_iff _ _
example : tests check_ca3aba27e2bb_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十五条（节选）　公安机关交通管理部门负责非经营性路内停车泊位的维护和管理。
直接负责事项
-/
def check_ca3aba27e2bb_35 : Rule := ⟨.direct, "公安机关交通管理部门", "非经营性路内停车泊位的维护和管理"⟩
theorem rule_ca3aba27e2bb_35 (x : Record) :
    assess check_ca3aba27e2bb_35 x = .missing ↔
      x.inScope check_ca3aba27e2bb_35.office check_ca3aba27e2bb_35.matter = .yes ∧
      allocation check_ca3aba27e2bb_35 x = .yes ∧ x.performed check_ca3aba27e2bb_35.office check_ca3aba27e2bb_35.matter = .no :=
  missing_iff _ _
example : tests check_ca3aba27e2bb_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第四条（节选）　四县及大同区交通运输主管部门负责本行政区域内道路非法客运的查处工作。
直接负责事项
-/
def check_5c099da75f33_4 : Rule := ⟨.direct, "四县及大同区交通运输主管部门", "本行政区域内道路非法客运的查处工作"⟩
theorem rule_5c099da75f33_4 (x : Record) :
    assess check_5c099da75f33_4 x = .missing ↔
      x.inScope check_5c099da75f33_4.office check_5c099da75f33_4.matter = .yes ∧
      allocation check_5c099da75f33_4 x = .yes ∧ x.performed check_5c099da75f33_4.office check_5c099da75f33_4.matter = .no :=
  missing_iff _ _
example : tests check_5c099da75f33_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第五条（节选）　市、县（区）市场监督管理、城市管理、营商环境等有关主管部门按照各自职责，协同做好查处道路非法客运的相关工作。
职责分工事项
-/
def check_5c099da75f33_5 : Rule := ⟨.allocated, "市、县（区）市场监督管理、城市管理、营商环境等有关主管部门", "协同做好查处道路非法客运的相关工作"⟩
theorem rule_5c099da75f33_5 (x : Record) :
    assess check_5c099da75f33_5 x = .missing ↔
      x.inScope check_5c099da75f33_5.office check_5c099da75f33_5.matter = .yes ∧
      allocation check_5c099da75f33_5 x = .yes ∧ x.performed check_5c099da75f33_5.office check_5c099da75f33_5.matter = .no :=
  missing_iff _ _
example : tests check_5c099da75f33_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第十四条（节选）　交通运输主管部门负责将道路非法客运的相关信息记入本市信用信息系统。
直接负责事项
-/
def check_5c099da75f33_14 : Rule := ⟨.direct, "交通运输主管部门", "将道路非法客运的相关信息记入本市信用信息系统"⟩
theorem rule_5c099da75f33_14 (x : Record) :
    assess check_5c099da75f33_14 x = .missing ↔
      x.inScope check_5c099da75f33_14.office check_5c099da75f33_14.matter = .yes ∧
      allocation check_5c099da75f33_14 x = .yes ∧ x.performed check_5c099da75f33_14.office check_5c099da75f33_14.matter = .no :=
  missing_iff _ _
example : tests check_5c099da75f33_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
