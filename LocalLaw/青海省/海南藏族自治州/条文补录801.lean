import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第五条（节选）　自治州、县人民政府发展和改革部门负责本行政区域内不可降解塑料制品管理的统筹协调工作。
直接负责事项
-/
def check_91f41f89ee51_5 : Rule := ⟨.direct, "自治州、县人民政府发展和改革部门", "本行政区域内不可降解塑料制品管理的统筹协调工作"⟩
theorem rule_91f41f89ee51_5 (x : Record) :
    assess check_91f41f89ee51_5 x = .missing ↔
      x.inScope check_91f41f89ee51_5.office check_91f41f89ee51_5.matter = .yes ∧
      allocation check_91f41f89ee51_5 x = .yes ∧ x.performed check_91f41f89ee51_5.office check_91f41f89ee51_5.matter = .no :=
  missing_iff _ _
example : tests check_91f41f89ee51_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第六条（节选）　自治州、县人民政府能源主管部门负责本行政区域内清洁能源产业发展工作。
直接负责事项
-/
def check_aa407425dced_6 : Rule := ⟨.direct, "自治州、县人民政府能源主管部门", "本行政区域内清洁能源产业发展工作"⟩
theorem rule_aa407425dced_6 (x : Record) :
    assess check_aa407425dced_6 x = .missing ↔
      x.inScope check_aa407425dced_6.office check_aa407425dced_6.matter = .yes ∧
      allocation check_aa407425dced_6 x = .yes ∧ x.performed check_aa407425dced_6.office check_aa407425dced_6.matter = .no :=
  missing_iff _ _
example : tests check_aa407425dced_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第五条（节选）　自治州人民政府住房城乡建设主管部门负责指导、协调和监督各县集中供热管理工作。
直接负责事项
-/
def check_9c863a61df97_5 : Rule := ⟨.direct, "自治州人民政府住房城乡建设主管部门", "指导、协调和监督各县集中供热管理工作"⟩
theorem rule_9c863a61df97_5 (x : Record) :
    assess check_9c863a61df97_5 x = .missing ↔
      x.inScope check_9c863a61df97_5.office check_9c863a61df97_5.matter = .yes ∧
      allocation check_9c863a61df97_5 x = .yes ∧ x.performed check_9c863a61df97_5.office check_9c863a61df97_5.matter = .no :=
  missing_iff _ _
example : tests check_9c863a61df97_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第五条（节选）　自治州邮政管理部门负责本行政区域内快递市场的监督管理工作。
直接负责事项
-/
def check_8bb3989fbee3_5 : Rule := ⟨.direct, "自治州邮政管理部门", "本行政区域内快递市场的监督管理工作"⟩
theorem rule_8bb3989fbee3_5 (x : Record) :
    assess check_8bb3989fbee3_5 x = .missing ↔
      x.inScope check_8bb3989fbee3_5.office check_8bb3989fbee3_5.matter = .yes ∧
      allocation check_8bb3989fbee3_5 x = .yes ∧ x.performed check_8bb3989fbee3_5.office check_8bb3989fbee3_5.matter = .no :=
  missing_iff _ _
example : tests check_8bb3989fbee3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第四条（节选）　自治州、县人民政府水行政主管部门负责本行政区域内库区的监督管理工作。
直接负责事项
-/
def check_cc3f7da3c0f6_4 : Rule := ⟨.direct, "自治州、县人民政府水行政主管部门", "本行政区域内库区的监督管理工作"⟩
theorem rule_cc3f7da3c0f6_4 (x : Record) :
    assess check_cc3f7da3c0f6_4 x = .missing ↔
      x.inScope check_cc3f7da3c0f6_4.office check_cc3f7da3c0f6_4.matter = .yes ∧
      allocation check_cc3f7da3c0f6_4 x = .yes ∧ x.performed check_cc3f7da3c0f6_4.office check_cc3f7da3c0f6_4.matter = .no :=
  missing_iff _ _
example : tests check_cc3f7da3c0f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
