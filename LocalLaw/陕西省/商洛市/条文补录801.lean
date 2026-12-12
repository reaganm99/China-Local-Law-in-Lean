import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第五条（节选）　发展改革、自然资源和规划、城市管理、市场监管、公安、水利、生态环境保护、民政、国防动员等相关行政管理部门在各自职责范围内，共同做好物业管理活动的监督管理工作。
职责分工事项
-/
def check_fce4f4cb8ec2_5 : Rule := ⟨.allocated, "发展改革、自然资源和规划、城市管理、市场监管、公安、水利、生态环境保护、民政、国防动员等相关行政管理部门", "共同做好物业管理活动的监督管理工作"⟩
theorem rule_fce4f4cb8ec2_5 (x : Record) :
    assess check_fce4f4cb8ec2_5 x = .missing ↔
      x.inScope check_fce4f4cb8ec2_5.office check_fce4f4cb8ec2_5.matter = .yes ∧
      allocation check_fce4f4cb8ec2_5 x = .yes ∧ x.performed check_fce4f4cb8ec2_5.office check_fce4f4cb8ec2_5.matter = .no :=
  missing_iff _ _
example : tests check_fce4f4cb8ec2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第七条（节选）　自然资源部门负责农村居民饮水安全工程建设项目的用地需求保障。
直接负责事项
-/
def check_fa45f9e20bd7_7 : Rule := ⟨.direct, "自然资源部门", "农村居民饮水安全工程建设项目的用地需求保障"⟩
theorem rule_fa45f9e20bd7_7 (x : Record) :
    assess check_fa45f9e20bd7_7 x = .missing ↔
      x.inScope check_fa45f9e20bd7_7.office check_fa45f9e20bd7_7.matter = .yes ∧
      allocation check_fa45f9e20bd7_7 x = .yes ∧ x.performed check_fa45f9e20bd7_7.office check_fa45f9e20bd7_7.matter = .no :=
  missing_iff _ _
example : tests check_fa45f9e20bd7_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第四条（节选）　市、县（区）精神文明建设办公室负责本行政区域内文明行为促进的组织规划、协调指导和监督检查等工作。
直接负责事项
-/
def check_230b6b215b5e_4 : Rule := ⟨.direct, "市、县（区）精神文明建设办公室", "本行政区域内文明行为促进的组织规划、协调指导和监督检查等工作"⟩
theorem rule_230b6b215b5e_4 (x : Record) :
    assess check_230b6b215b5e_4 x = .missing ↔
      x.inScope check_230b6b215b5e_4.office check_230b6b215b5e_4.matter = .yes ∧
      allocation check_230b6b215b5e_4 x = .yes ∧ x.performed check_230b6b215b5e_4.office check_230b6b215b5e_4.matter = .no :=
  missing_iff _ _
example : tests check_230b6b215b5e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源、生态环境、城市管理、交通运输、水利、应急管理、林业、国防动员、行政审批、气象等部门依照各自的职责分工，共同做好海绵城市建设管理工作。
职责分工事项
-/
def check_1b6df95c55ff_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源、生态环境、城市管理、交通运输、水利、应急管理、林业、国防动员、行政审批、气象等部门", "共同做好海绵城市建设管理工作"⟩
theorem rule_1b6df95c55ff_5 (x : Record) :
    assess check_1b6df95c55ff_5 x = .missing ↔
      x.inScope check_1b6df95c55ff_5.office check_1b6df95c55ff_5.matter = .yes ∧
      allocation check_1b6df95c55ff_5 x = .yes ∧ x.performed check_1b6df95c55ff_5.office check_1b6df95c55ff_5.matter = .no :=
  missing_iff _ _
example : tests check_1b6df95c55ff_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第六条（节选）　市、县（区）人民政府文化主管部门负责本行政区域内陕南民歌保护传承发展工作。
直接负责事项
-/
def check_b5ce8fb7e257_6 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "本行政区域内陕南民歌保护传承发展工作"⟩
theorem rule_b5ce8fb7e257_6 (x : Record) :
    assess check_b5ce8fb7e257_6 x = .missing ↔
      x.inScope check_b5ce8fb7e257_6.office check_b5ce8fb7e257_6.matter = .yes ∧
      allocation check_b5ce8fb7e257_6 x = .yes ∧ x.performed check_b5ce8fb7e257_6.office check_b5ce8fb7e257_6.matter = .no :=
  missing_iff _ _
example : tests check_b5ce8fb7e257_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
