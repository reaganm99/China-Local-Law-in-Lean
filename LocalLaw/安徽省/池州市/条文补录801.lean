import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第五条（节选）　市场监督管理部门负责九华黄精加工和经营活动的监督管理服务以及知识产权保护等工作。
直接负责事项
-/
def check_0d26eba84595_5 : Rule := ⟨.direct, "市场监督管理部门", "九华黄精加工和经营活动的监督管理服务以及知识产权保护等工作"⟩
theorem rule_0d26eba84595_5 (x : Record) :
    assess check_0d26eba84595_5 x = .missing ↔
      x.inScope check_0d26eba84595_5.office check_0d26eba84595_5.matter = .yes ∧
      allocation check_0d26eba84595_5 x = .yes ∧ x.performed check_0d26eba84595_5.office check_0d26eba84595_5.matter = .no :=
  missing_iff _ _
example : tests check_0d26eba84595_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第三条（节选）　优化营商环境主管部门负责本行政区域内优化营商环境的组织指导、统筹协调、督促检查、考核评价等日常工作。
直接负责事项
-/
def check_61756dabb70e_3 : Rule := ⟨.direct, "优化营商环境主管部门", "本行政区域内优化营商环境的组织指导、统筹协调、督促检查、考核评价等日常工作"⟩
theorem rule_61756dabb70e_3 (x : Record) :
    assess check_61756dabb70e_3 x = .missing ↔
      x.inScope check_61756dabb70e_3.office check_61756dabb70e_3.matter = .yes ∧
      allocation check_61756dabb70e_3 x = .yes ∧ x.performed check_61756dabb70e_3.office check_61756dabb70e_3.matter = .no :=
  missing_iff _ _
example : tests check_61756dabb70e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第六条（节选）　司法行政、财政、应急管理、民政、经信、卫生健康等部门按照各自职责，做好有关监督管理工作。
职责分工事项
-/
def check_d5f2004d02a6_6 : Rule := ⟨.allocated, "司法行政、财政、应急管理、民政、经信、卫生健康等部门", "做好有关监督管理工作"⟩
theorem rule_d5f2004d02a6_6 (x : Record) :
    assess check_d5f2004d02a6_6 x = .missing ↔
      x.inScope check_d5f2004d02a6_6.office check_d5f2004d02a6_6.matter = .yes ∧
      allocation check_d5f2004d02a6_6 x = .yes ∧ x.performed check_d5f2004d02a6_6.office check_d5f2004d02a6_6.matter = .no :=
  missing_iff _ _
example : tests check_d5f2004d02a6_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第四条（节选）　市场监督管理部门负责住宅电梯安全监督管理工作。
直接负责事项
-/
def check_2f5904455293_4 : Rule := ⟨.direct, "市场监督管理部门", "住宅电梯安全监督管理工作"⟩
theorem rule_2f5904455293_4 (x : Record) :
    assess check_2f5904455293_4 x = .missing ↔
      x.inScope check_2f5904455293_4.office check_2f5904455293_4.matter = .yes ∧
      allocation check_2f5904455293_4 x = .yes ∧ x.performed check_2f5904455293_4.office check_2f5904455293_4.matter = .no :=
  missing_iff _ _
example : tests check_2f5904455293_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第五条（节选）　水行政主管部门负责农村供水工程的规划建设、供水的行业管理和业务指导等工作。
直接负责事项
-/
def check_6ff258f3d1be_5 : Rule := ⟨.direct, "水行政主管部门", "农村供水工程的规划建设、供水的行业管理和业务指导等工作"⟩
theorem rule_6ff258f3d1be_5 (x : Record) :
    assess check_6ff258f3d1be_5 x = .missing ↔
      x.inScope check_6ff258f3d1be_5.office check_6ff258f3d1be_5.matter = .yes ∧
      allocation check_6ff258f3d1be_5 x = .yes ∧ x.performed check_6ff258f3d1be_5.office check_6ff258f3d1be_5.matter = .no :=
  missing_iff _ _
example : tests check_6ff258f3d1be_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第五条（节选）　自然资源规划部门负责农村村民住房建设的规划、建筑风貌引导、不动产登记、依照职权办理农用地转用报批等有关工作。
直接负责事项
-/
def check_ae117bee136b_5 : Rule := ⟨.direct, "自然资源规划部门", "农村村民住房建设的规划、建筑风貌引导、不动产登记、依照职权办理农用地转用报批等有关工作"⟩
theorem rule_ae117bee136b_5 (x : Record) :
    assess check_ae117bee136b_5 x = .missing ↔
      x.inScope check_ae117bee136b_5.office check_ae117bee136b_5.matter = .yes ∧
      allocation check_ae117bee136b_5 x = .yes ∧ x.performed check_ae117bee136b_5.office check_ae117bee136b_5.matter = .no :=
  missing_iff _ _
example : tests check_ae117bee136b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第七条（节选）　市、县、区人民政府自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、市场监管、民政、水利、林业、文化和旅游、卫生健康等部门按照各自职责，做好城市管理工作。
职责分工事项
-/
def check_9ddf1a8e5ec8_7 : Rule := ⟨.allocated, "市、县、区人民政府自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、市场监管、民政、水利、林业、文化和旅游、卫生健康等部门", "做好城市管理工作"⟩
theorem rule_9ddf1a8e5ec8_7 (x : Record) :
    assess check_9ddf1a8e5ec8_7 x = .missing ↔
      x.inScope check_9ddf1a8e5ec8_7.office check_9ddf1a8e5ec8_7.matter = .yes ∧
      allocation check_9ddf1a8e5ec8_7 x = .yes ∧ x.performed check_9ddf1a8e5ec8_7.office check_9ddf1a8e5ec8_7.matter = .no :=
  missing_iff _ _
example : tests check_9ddf1a8e5ec8_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第六条（节选）　自然资源和规划部门负责居家养老服务设施的规划、用地保障。
直接负责事项
-/
def check_a25ae08e6792_6 : Rule := ⟨.direct, "自然资源和规划部门", "居家养老服务设施的规划、用地保障"⟩
theorem rule_a25ae08e6792_6 (x : Record) :
    assess check_a25ae08e6792_6 x = .missing ↔
      x.inScope check_a25ae08e6792_6.office check_a25ae08e6792_6.matter = .yes ∧
      allocation check_a25ae08e6792_6 x = .yes ∧ x.performed check_a25ae08e6792_6.office check_a25ae08e6792_6.matter = .no :=
  missing_iff _ _
example : tests check_a25ae08e6792_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第五条（节选）　市和县、区人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_13d2d2e04aa2_5 : Rule := ⟨.allocated, "市和县、区人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_13d2d2e04aa2_5 (x : Record) :
    assess check_13d2d2e04aa2_5 x = .missing ↔
      x.inScope check_13d2d2e04aa2_5.office check_13d2d2e04aa2_5.matter = .yes ∧
      allocation check_13d2d2e04aa2_5 x = .yes ∧ x.performed check_13d2d2e04aa2_5.office check_13d2d2e04aa2_5.matter = .no :=
  missing_iff _ _
example : tests check_13d2d2e04aa2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第四条（节选）　住房和城乡建设、农业农村、发展改革、生态环境保护、市场监管、林业、交通运输、水利、卫生健康等部门按照各自职责，做好旅游垃圾监督管理工作。
职责分工事项
-/
def check_258bd5866c6b_4 : Rule := ⟨.allocated, "住房和城乡建设、农业农村、发展改革、生态环境保护、市场监管、林业、交通运输、水利、卫生健康等部门", "做好旅游垃圾监督管理工作"⟩
theorem rule_258bd5866c6b_4 (x : Record) :
    assess check_258bd5866c6b_4 x = .missing ↔
      x.inScope check_258bd5866c6b_4.office check_258bd5866c6b_4.matter = .yes ∧
      allocation check_258bd5866c6b_4 x = .yes ∧ x.performed check_258bd5866c6b_4.office check_258bd5866c6b_4.matter = .no :=
  missing_iff _ _
example : tests check_258bd5866c6b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第六条（节选）　自然资源、农业农村、林业、生态环境保护、文化和旅游等部门按照各自职责，做好河道采砂监督管理工作。
职责分工事项
-/
def check_5d04df693b27_6 : Rule := ⟨.allocated, "自然资源、农业农村、林业、生态环境保护、文化和旅游等部门", "做好河道采砂监督管理工作"⟩
theorem rule_5d04df693b27_6 (x : Record) :
    assess check_5d04df693b27_6 x = .missing ↔
      x.inScope check_5d04df693b27_6.office check_5d04df693b27_6.matter = .yes ∧
      allocation check_5d04df693b27_6 x = .yes ∧ x.performed check_5d04df693b27_6.office check_5d04df693b27_6.matter = .no :=
  missing_iff _ _
example : tests check_5d04df693b27_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第五条（节选）　市和县、区人民政府自然资源和规划、发展改革、财政、生态环境、城市管理行政执法、水利、审计、气象等部门按照各自职责，做好海绵城市建设和管理的相关工作。
职责分工事项
-/
def check_6f9b970f7a58_5 : Rule := ⟨.allocated, "市和县、区人民政府自然资源和规划、发展改革、财政、生态环境、城市管理行政执法、水利、审计、气象等部门", "做好海绵城市建设和管理的相关工作"⟩
theorem rule_6f9b970f7a58_5 (x : Record) :
    assess check_6f9b970f7a58_5 x = .missing ↔
      x.inScope check_6f9b970f7a58_5.office check_6f9b970f7a58_5.matter = .yes ∧
      allocation check_6f9b970f7a58_5 x = .yes ∧ x.performed check_6f9b970f7a58_5.office check_6f9b970f7a58_5.matter = .no :=
  missing_iff _ _
example : tests check_6f9b970f7a58_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文节选
第四条（节选）　环境保护、林业、交通运输、市场监管、城市管理、教育、旅游、宗教、气象等部门按照各自职责，做好燃放经营烟花爆竹管理工作。
职责分工事项
-/
def check_1295ef560f3e_4 : Rule := ⟨.allocated, "环境保护、林业、交通运输、市场监管、城市管理、教育、旅游、宗教、气象等部门", "做好燃放经营烟花爆竹管理工作"⟩
theorem rule_1295ef560f3e_4 (x : Record) :
    assess check_1295ef560f3e_4 x = .missing ↔
      x.inScope check_1295ef560f3e_4.office check_1295ef560f3e_4.matter = .yes ∧
      allocation check_1295ef560f3e_4 x = .yes ∧ x.performed check_1295ef560f3e_4.office check_1295ef560f3e_4.matter = .no :=
  missing_iff _ _
example : tests check_1295ef560f3e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
