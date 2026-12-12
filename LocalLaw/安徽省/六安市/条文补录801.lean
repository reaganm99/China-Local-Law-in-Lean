import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第五条（节选）　卫生健康、住房和城乡建设等相关部门按照各自职责，共同做好养犬管理工作。
职责分工事项
-/
def check_eca105f5abf1_5 : Rule := ⟨.allocated, "卫生健康、住房和城乡建设等相关部门", "共同做好养犬管理工作"⟩
theorem rule_eca105f5abf1_5 (x : Record) :
    assess check_eca105f5abf1_5 x = .missing ↔
      x.inScope check_eca105f5abf1_5.office check_eca105f5abf1_5.matter = .yes ∧
      allocation check_eca105f5abf1_5 x = .yes ∧ x.performed check_eca105f5abf1_5.office check_eca105f5abf1_5.matter = .no :=
  missing_iff _ _
example : tests check_eca105f5abf1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第四条（节选）　县（区）城市管理行政执法部门负责本辖区内的城市管理行政执法工作。
直接负责事项
-/
def check_dd412df72c76_4 : Rule := ⟨.direct, "县（区）城市管理行政执法部门", "本辖区内的城市管理行政执法工作"⟩
theorem rule_dd412df72c76_4 (x : Record) :
    assess check_dd412df72c76_4 x = .missing ↔
      x.inScope check_dd412df72c76_4.office check_dd412df72c76_4.matter = .yes ∧
      allocation check_dd412df72c76_4 x = .yes ∧ x.performed check_dd412df72c76_4.office check_dd412df72c76_4.matter = .no :=
  missing_iff _ _
example : tests check_dd412df72c76_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第五条（节选）　县（区）城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_82f56865cb01_5 : Rule := ⟨.direct, "县（区）城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_82f56865cb01_5 (x : Record) :
    assess check_82f56865cb01_5 x = .missing ↔
      x.inScope check_82f56865cb01_5.office check_82f56865cb01_5.matter = .yes ∧
      allocation check_82f56865cb01_5 x = .yes ∧ x.performed check_82f56865cb01_5.office check_82f56865cb01_5.matter = .no :=
  missing_iff _ _
example : tests check_82f56865cb01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第五条（节选）　住房和城乡建设部门负责海绵城市建设专项规划编制、统筹协调、技术指导、监督管理等工作。
直接负责事项
-/
def check_f5a665315370_5 : Rule := ⟨.direct, "住房和城乡建设部门", "海绵城市建设专项规划编制、统筹协调、技术指导、监督管理等工作"⟩
theorem rule_f5a665315370_5 (x : Record) :
    assess check_f5a665315370_5 x = .missing ↔
      x.inScope check_f5a665315370_5.office check_f5a665315370_5.matter = .yes ∧
      allocation check_f5a665315370_5 x = .yes ∧ x.performed check_f5a665315370_5.office check_f5a665315370_5.matter = .no :=
  missing_iff _ _
example : tests check_f5a665315370_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文节选
第四条（节选）　住房和城乡建设部门负责督促建设、施工等单位遵守燃放烟花爆竹管理的相关规定。
直接负责事项
-/
def check_3dffe9e86d10_4 : Rule := ⟨.direct, "住房和城乡建设部门", "督促建设、施工等单位遵守燃放烟花爆竹管理的相关规定"⟩
theorem rule_3dffe9e86d10_4 (x : Record) :
    assess check_3dffe9e86d10_4 x = .missing ↔
      x.inScope check_3dffe9e86d10_4.office check_3dffe9e86d10_4.matter = .yes ∧
      allocation check_3dffe9e86d10_4 x = .yes ∧ x.performed check_3dffe9e86d10_4.office check_3dffe9e86d10_4.matter = .no :=
  missing_iff _ _
example : tests check_3dffe9e86d10_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第四条（节选）　市住房和城乡建设部门负责指导农村生活垃圾分类收运处理体系的建设管理工作。
直接负责事项
-/
def check_fd6373e643ed_4 : Rule := ⟨.direct, "市住房和城乡建设部门", "指导农村生活垃圾分类收运处理体系的建设管理工作"⟩
theorem rule_fd6373e643ed_4 (x : Record) :
    assess check_fd6373e643ed_4 x = .missing ↔
      x.inScope check_fd6373e643ed_4.office check_fd6373e643ed_4.matter = .yes ∧
      allocation check_fd6373e643ed_4 x = .yes ∧ x.performed check_fd6373e643ed_4.office check_fd6373e643ed_4.matter = .no :=
  missing_iff _ _
example : tests check_fd6373e643ed_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第四条（节选）　住房和城乡建设部门负责建设工程中电梯选型配置和电梯机房、井道、底坑等土建工程质量的监督管理。
直接负责事项
-/
def check_20a50979c7ae_4 : Rule := ⟨.direct, "住房和城乡建设部门", "建设工程中电梯选型配置和电梯机房、井道、底坑等土建工程质量的监督管理"⟩
theorem rule_20a50979c7ae_4 (x : Record) :
    assess check_20a50979c7ae_4 x = .missing ↔
      x.inScope check_20a50979c7ae_4.office check_20a50979c7ae_4.matter = .yes ∧
      allocation check_20a50979c7ae_4 x = .yes ∧ x.performed check_20a50979c7ae_4.office check_20a50979c7ae_4.matter = .no :=
  missing_iff _ _
example : tests check_20a50979c7ae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第六条（节选）　市、县（区）退役军人事务部门负责革命遗址遗迹中烈士纪念设施的保护和管理。
直接负责事项
-/
def check_11cf1ac2f1c6_6 : Rule := ⟨.direct, "市、县（区）退役军人事务部门", "革命遗址遗迹中烈士纪念设施的保护和管理"⟩
theorem rule_11cf1ac2f1c6_6 (x : Record) :
    assess check_11cf1ac2f1c6_6 x = .missing ↔
      x.inScope check_11cf1ac2f1c6_6.office check_11cf1ac2f1c6_6.matter = .yes ∧
      allocation check_11cf1ac2f1c6_6 x = .yes ∧ x.performed check_11cf1ac2f1c6_6.office check_11cf1ac2f1c6_6.matter = .no :=
  missing_iff _ _
example : tests check_11cf1ac2f1c6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
