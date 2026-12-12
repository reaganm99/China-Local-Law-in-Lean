import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第四条（节选）　市、县中医药产业主管部门负责本行政区域内岷县当归产业保护发展的协调指导工作。
直接负责事项
-/
def check_4ea9200a929a_4 : Rule := ⟨.direct, "市、县中医药产业主管部门", "本行政区域内岷县当归产业保护发展的协调指导工作"⟩
theorem rule_4ea9200a929a_4 (x : Record) :
    assess check_4ea9200a929a_4 x = .missing ↔
      x.inScope check_4ea9200a929a_4.office check_4ea9200a929a_4.matter = .yes ∧
      allocation check_4ea9200a929a_4 x = .yes ∧ x.performed check_4ea9200a929a_4.office check_4ea9200a929a_4.matter = .no :=
  missing_iff _ _
example : tests check_4ea9200a929a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四条（节选）　市房地产行政主管部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_a5538cdc7801_4 : Rule := ⟨.direct, "市房地产行政主管部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_a5538cdc7801_4 (x : Record) :
    assess check_a5538cdc7801_4 x = .missing ↔
      x.inScope check_a5538cdc7801_4.office check_a5538cdc7801_4.matter = .yes ∧
      allocation check_a5538cdc7801_4 x = .yes ∧ x.performed check_a5538cdc7801_4.office check_a5538cdc7801_4.matter = .no :=
  missing_iff _ _
example : tests check_a5538cdc7801_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
