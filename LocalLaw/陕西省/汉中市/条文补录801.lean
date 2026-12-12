import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内农村供水监督管理工作。
直接负责事项
-/
def check_30ee02ec2b22_6 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内农村供水监督管理工作"⟩
theorem rule_30ee02ec2b22_6 (x : Record) :
    assess check_30ee02ec2b22_6 x = .missing ↔
      x.inScope check_30ee02ec2b22_6.office check_30ee02ec2b22_6.matter = .yes ∧
      allocation check_30ee02ec2b22_6 x = .yes ∧ x.performed check_30ee02ec2b22_6.office check_30ee02ec2b22_6.matter = .no :=
  missing_iff _ _
example : tests check_30ee02ec2b22_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第六条（节选）　公安机关交通管理部门负责道路机动车停车管理、道沿石以下停车泊位的施划以及停车场设置的交通影响评价等工作。
直接负责事项
-/
def check_81c89f070323_6 : Rule := ⟨.direct, "公安机关交通管理部门", "道路机动车停车管理、道沿石以下停车泊位的施划以及停车场设置的交通影响评价等工作"⟩
theorem rule_81c89f070323_6 (x : Record) :
    assess check_81c89f070323_6 x = .missing ↔
      x.inScope check_81c89f070323_6.office check_81c89f070323_6.matter = .yes ∧
      allocation check_81c89f070323_6 x = .yes ∧ x.performed check_81c89f070323_6.office check_81c89f070323_6.matter = .no :=
  missing_iff _ _
example : tests check_81c89f070323_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第四条（节选）　公安机关交通管理部门负责电动车的登记和道路通行、秩序、事故处理等工作。
直接负责事项
-/
def check_9a52990f049d_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动车的登记和道路通行、秩序、事故处理等工作"⟩
theorem rule_9a52990f049d_4 (x : Record) :
    assess check_9a52990f049d_4 x = .missing ↔
      x.inScope check_9a52990f049d_4.office check_9a52990f049d_4.matter = .yes ∧
      allocation check_9a52990f049d_4 x = .yes ∧ x.performed check_9a52990f049d_4.office check_9a52990f049d_4.matter = .no :=
  missing_iff _ _
example : tests check_9a52990f049d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第六条（节选）　市、县（区）人民政府文化主管部门负责本行政区域内陕南民歌保护传承发展工作。
直接负责事项
-/
def check_9d6f774e93e3_6 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "本行政区域内陕南民歌保护传承发展工作"⟩
theorem rule_9d6f774e93e3_6 (x : Record) :
    assess check_9d6f774e93e3_6 x = .missing ↔
      x.inScope check_9d6f774e93e3_6.office check_9d6f774e93e3_6.matter = .yes ∧
      allocation check_9d6f774e93e3_6 x = .yes ∧ x.performed check_9d6f774e93e3_6.office check_9d6f774e93e3_6.matter = .no :=
  missing_iff _ _
example : tests check_9d6f774e93e3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第六条（节选）　市、县（区）人民政府文化主管部门负责统筹协调和组织推进本行政区域内汉中藤编保护发展工作。
直接负责事项
-/
def check_b990a0f55b61_6 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "统筹协调和组织推进本行政区域内汉中藤编保护发展工作"⟩
theorem rule_b990a0f55b61_6 (x : Record) :
    assess check_b990a0f55b61_6 x = .missing ↔
      x.inScope check_b990a0f55b61_6.office check_b990a0f55b61_6.matter = .yes ∧
      allocation check_b990a0f55b61_6 x = .yes ∧ x.performed check_b990a0f55b61_6.office check_b990a0f55b61_6.matter = .no :=
  missing_iff _ _
example : tests check_b990a0f55b61_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
