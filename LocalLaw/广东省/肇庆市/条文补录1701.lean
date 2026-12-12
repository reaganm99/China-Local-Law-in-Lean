import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_6712f5221ae7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_6712f5221ae7_4 (e : Evidence) :
    review check_6712f5221ae7_4 e = .missing ↔ gap check_6712f5221ae7_4 e :=
  gap_iff check_6712f5221ae7_4 e
example : tests check_6712f5221ae7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内供电设施建设和保护工作的领导，
加强工作
-/
def check_0ce5bdf6fc37_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内供电设施建设和保护工作的领导"⟩
theorem rule_0ce5bdf6fc37_3 (e : Evidence) :
    review check_0ce5bdf6fc37_3 e = .missing ↔ gap check_0ce5bdf6fc37_3 e :=
  gap_iff check_0ce5bdf6fc37_3 e
example : tests check_0ce5bdf6fc37_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第五条（节选）　市、县（市、区）人民政府及其电力管理部门和其他有关部门应当加强电力行政执法机构和队伍建设，
加强工作
-/
def check_0ce5bdf6fc37_5 : Rule := ⟨"市、县（市、区）人民政府及其电力管理部门和其他有关部门", .strengthen, "电力行政执法机构和队伍建设"⟩
theorem rule_0ce5bdf6fc37_5 (e : Evidence) :
    review check_0ce5bdf6fc37_5 e = .missing ↔ gap check_0ce5bdf6fc37_5 e :=
  gap_iff check_0ce5bdf6fc37_5 e
example : tests check_0ce5bdf6fc37_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织开展老年人能力评估工作，
组织开展活动
-/
def check_f491f052fffd_20 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "老年人能力评估工作"⟩
theorem rule_f491f052fffd_20 (e : Evidence) :
    review check_f491f052fffd_20 e = .missing ↔ gap check_f491f052fffd_20 e :=
  gap_iff check_f491f052fffd_20 e
example : tests check_f491f052fffd_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十七条（节选）　县（市、区）人民政府农业农村主管部门应当加强对农业生产经营者科学、安全使用农业投入品和合理回收、利用、处置废弃物的指导，
加强工作
-/
def check_9a6424013e15_17 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .strengthen, "对农业生产经营者科学、安全使用农业投入品和合理回收、利用、处置废弃物的指导"⟩
theorem rule_9a6424013e15_17 (e : Evidence) :
    review check_9a6424013e15_17 e = .missing ↔ gap check_9a6424013e15_17 e :=
  gap_iff check_9a6424013e15_17 e
example : tests check_9a6424013e15_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十七条（节选）　县（市、区）人民政府农业农村、自然资源等部门、乡镇人民政府应当加强对农村用地建房动态巡查，
加强工作
-/
def check_2049b3595901_17 : Rule := ⟨"县（市、区）人民政府农业农村、自然资源等部门、乡镇人民政府", .strengthen, "对农村用地建房动态巡查"⟩
theorem rule_2049b3595901_17 (e : Evidence) :
    review check_2049b3595901_17 e = .missing ↔ gap check_2049b3595901_17 e :=
  gap_iff check_2049b3595901_17 e
example : tests check_2049b3595901_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强对城乡生活垃圾分类管理工作的统一领导，
加强工作
-/
def check_72aa8655c830_36 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城乡生活垃圾分类管理工作的统一领导"⟩
theorem rule_72aa8655c830_36 (e : Evidence) :
    review check_72aa8655c830_36 e = .missing ↔ gap check_72aa8655c830_36 e :=
  gap_iff check_72aa8655c830_36 e
example : tests check_72aa8655c830_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十八条（节选）　星湖风景名胜区管理机构应当加强日常管理，
加强工作
-/
def check_ee056cda4e03_18 : Rule := ⟨"星湖风景名胜区管理机构", .strengthen, "日常管理"⟩
theorem rule_ee056cda4e03_18 (e : Evidence) :
    review check_ee056cda4e03_18 e = .missing ↔ gap check_ee056cda4e03_18 e :=
  gap_iff check_ee056cda4e03_18 e
example : tests check_ee056cda4e03_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十条（节选）　市文物主管部门应当加强对七星岩景区文物保护单位的执法巡查工作，
加强工作
-/
def check_ee056cda4e03_20 : Rule := ⟨"市文物主管部门", .strengthen, "对七星岩景区文物保护单位的执法巡查工作"⟩
theorem rule_ee056cda4e03_20 (e : Evidence) :
    review check_ee056cda4e03_20 e = .missing ↔ gap check_ee056cda4e03_20 e :=
  gap_iff check_ee056cda4e03_20 e
example : tests check_ee056cda4e03_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十四条（节选）　星湖风景名胜区管理机构应当加强七星岩景区安全管理，
加强工作
-/
def check_ee056cda4e03_24 : Rule := ⟨"星湖风景名胜区管理机构", .strengthen, "七星岩景区安全管理"⟩
theorem rule_ee056cda4e03_24 (e : Evidence) :
    review check_ee056cda4e03_24 e = .missing ↔ gap check_ee056cda4e03_24 e :=
  gap_iff check_ee056cda4e03_24 e
example : tests check_ee056cda4e03_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织气象、水文、自然资源、水利、农业农村、应急管理等有关部门，
组织活动
-/
def check_05738ec084b0_12 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象、水文、自然资源、水利、农业农村、应急管理等有关部门"⟩
theorem rule_05738ec084b0_12 (e : Evidence) :
    review check_05738ec084b0_12 e = .missing ↔ gap check_05738ec084b0_12 e :=
  gap_iff check_05738ec084b0_12 e
example : tests check_05738ec084b0_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十七条（节选）　市、县（市、区）水利部门应当加强对河道行洪能力监测，
加强工作
-/
def check_05738ec084b0_17 : Rule := ⟨"市、县（市、区）水利部门", .strengthen, "对河道行洪能力监测"⟩
theorem rule_05738ec084b0_17 (e : Evidence) :
    review check_05738ec084b0_17 e = .missing ↔ gap check_05738ec084b0_17 e :=
  gap_iff check_05738ec084b0_17 e
example : tests check_05738ec084b0_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十条（节选）　市、县（市、区）人民政府应当组织开展城市燃气管道及设施普查工作，
组织开展活动
-/
def check_bffdb70d1a41_40 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "城市燃气管道及设施普查工作"⟩
theorem rule_bffdb70d1a41_40 (e : Evidence) :
    review check_bffdb70d1a41_40 e = .missing ↔ gap check_bffdb70d1a41_40 e :=
  gap_iff check_bffdb70d1a41_40 e
example : tests check_bffdb70d1a41_40 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
