import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障行政部门负责本行政区域内人力资源市场的培育、服务、规范和监督管理工作。
直接负责事项
-/
def check_9384ca51bc0b_6 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障行政部门", "本行政区域内人力资源市场的培育、服务、规范和监督管理工作"⟩
theorem rule_9384ca51bc0b_6 (x : Record) :
    assess check_9384ca51bc0b_6 x = .missing ↔
      x.inScope check_9384ca51bc0b_6.office check_9384ca51bc0b_6.matter = .yes ∧
      allocation check_9384ca51bc0b_6 x = .yes ∧ x.performed check_9384ca51bc0b_6.office check_9384ca51bc0b_6.matter = .no :=
  missing_iff _ _
example : tests check_9384ca51bc0b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第四条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械化促进工作。
直接负责事项
-/
def check_b059cde410f3_4 : Rule := ⟨.direct, "县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械化促进工作"⟩
theorem rule_b059cde410f3_4 (x : Record) :
    assess check_b059cde410f3_4 x = .missing ↔
      x.inScope check_b059cde410f3_4.office check_b059cde410f3_4.matter = .yes ∧
      allocation check_b059cde410f3_4 x = .yes ∧ x.performed check_b059cde410f3_4.office check_b059cde410f3_4.matter = .no :=
  missing_iff _ _
example : tests check_b059cde410f3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四条（节选）　县级以上人民政府特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_aa9480b84d91_4 : Rule := ⟨.direct, "县级以上人民政府特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_aa9480b84d91_4 (x : Record) :
    assess check_aa9480b84d91_4 x = .missing ↔
      x.inScope check_aa9480b84d91_4.office check_aa9480b84d91_4.matter = .yes ∧
      allocation check_aa9480b84d91_4 x = .yes ∧ x.performed check_aa9480b84d91_4.office check_aa9480b84d91_4.matter = .no :=
  missing_iff _ _
example : tests check_aa9480b84d91_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内科技创新工作的统筹协调、服务保障以及监督实施工作。
直接负责事项
-/
def check_54b7a84fb807_6 : Rule := ⟨.direct, "县级以上人民政府科学技术行政部门", "本行政区域内科技创新工作的统筹协调、服务保障以及监督实施工作"⟩
theorem rule_54b7a84fb807_6 (x : Record) :
    assess check_54b7a84fb807_6 x = .missing ↔
      x.inScope check_54b7a84fb807_6.office check_54b7a84fb807_6.matter = .yes ∧
      allocation check_54b7a84fb807_6 x = .yes ∧ x.performed check_54b7a84fb807_6.office check_54b7a84fb807_6.matter = .no :=
  missing_iff _ _
example : tests check_54b7a84fb807_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
