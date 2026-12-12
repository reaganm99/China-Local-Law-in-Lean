import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第六条（节选）　市商务主管部门负责统筹推进中山特色菜产业发展促进工作。
直接负责事项
-/
def check_684f81028ada_6 : Rule := ⟨.direct, "市商务主管部门", "统筹推进中山特色菜产业发展促进工作"⟩
theorem rule_684f81028ada_6 (x : Record) :
    assess check_684f81028ada_6 x = .missing ↔
      x.inScope check_684f81028ada_6.office check_684f81028ada_6.matter = .yes ∧
      allocation check_684f81028ada_6 x = .yes ∧ x.performed check_684f81028ada_6.office check_684f81028ada_6.matter = .no :=
  missing_iff _ _
example : tests check_684f81028ada_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四条（节选）　市市场监管、政务数据、人力资源社会保障、工业和信息化、财政、司法行政、科技、金融等有关部门按照各自职责开展优化营商环境的相关工作。
职责分工事项
-/
def check_29b4573f3cc0_4 : Rule := ⟨.allocated, "市市场监管、政务数据、人力资源社会保障、工业和信息化、财政、司法行政、科技、金融等有关部门", "开展优化营商环境的相关工作"⟩
theorem rule_29b4573f3cc0_4 (x : Record) :
    assess check_29b4573f3cc0_4 x = .missing ↔
      x.inScope check_29b4573f3cc0_4.office check_29b4573f3cc0_4.matter = .yes ∧
      allocation check_29b4573f3cc0_4 x = .yes ∧ x.performed check_29b4573f3cc0_4.office check_29b4573f3cc0_4.matter = .no :=
  missing_iff _ _
example : tests check_29b4573f3cc0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第四条（节选）　水行政主管部门负责供水水源开发、利用和保护的监督管理工作；
直接负责事项
-/
def check_16538e860a12_4 : Rule := ⟨.direct, "水行政主管部门", "供水水源开发、利用和保护的监督管理工作"⟩
theorem rule_16538e860a12_4 (x : Record) :
    assess check_16538e860a12_4 x = .missing ↔
      x.inScope check_16538e860a12_4.office check_16538e860a12_4.matter = .yes ∧
      allocation check_16538e860a12_4 x = .yes ∧ x.performed check_16538e860a12_4.office check_16538e860a12_4.matter = .no :=
  missing_iff _ _
example : tests check_16538e860a12_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第三条（节选）　镇人民政府负责协调落实本行政区域内停车场规划、建设和管理工作。
直接负责事项
-/
def check_f0c272dc9683_3 : Rule := ⟨.direct, "镇人民政府", "协调落实本行政区域内停车场规划、建设和管理工作"⟩
theorem rule_f0c272dc9683_3 (x : Record) :
    assess check_f0c272dc9683_3 x = .missing ↔
      x.inScope check_f0c272dc9683_3.office check_f0c272dc9683_3.matter = .yes ∧
      allocation check_f0c272dc9683_3 x = .yes ∧ x.performed check_f0c272dc9683_3.office check_f0c272dc9683_3.matter = .no :=
  missing_iff _ _
example : tests check_f0c272dc9683_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第四条（节选）　市公安机关交通管理部门负责本市行政区域内停车场的备案和管理、道路临时停车泊位的划设和调整、停车信息综合服务平台的建设和管理等工作。
直接负责事项
-/
def check_f0c272dc9683_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "本市行政区域内停车场的备案和管理、道路临时停车泊位的划设和调整、停车信息综合服务平台的建设和管理等工作"⟩
theorem rule_f0c272dc9683_4 (x : Record) :
    assess check_f0c272dc9683_4 x = .missing ↔
      x.inScope check_f0c272dc9683_4.office check_f0c272dc9683_4.matter = .yes ∧
      allocation check_f0c272dc9683_4 x = .yes ∧ x.performed check_f0c272dc9683_4.office check_f0c272dc9683_4.matter = .no :=
  missing_iff _ _
example : tests check_f0c272dc9683_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构在各自职责范围内具体组织实施。
职责分工事项
-/
def check_b88b5d80b6ad_13 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关的工作机构", "具体组织实施"⟩
theorem rule_b88b5d80b6ad_13 (x : Record) :
    assess check_b88b5d80b6ad_13 x = .missing ↔
      x.inScope check_b88b5d80b6ad_13.office check_b88b5d80b6ad_13.matter = .yes ∧
      allocation check_b88b5d80b6ad_13 x = .yes ∧ x.performed check_b88b5d80b6ad_13.office check_b88b5d80b6ad_13.matter = .no :=
  missing_iff _ _
example : tests check_b88b5d80b6ad_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第四条（节选）　市生态环境主管部门负责对全市工业固体废物污染防治工作实施统一监督管理。
直接负责事项
-/
def check_1d254aee1dd1_4 : Rule := ⟨.direct, "市生态环境主管部门", "对全市工业固体废物污染防治工作实施统一监督管理"⟩
theorem rule_1d254aee1dd1_4 (x : Record) :
    assess check_1d254aee1dd1_4 x = .missing ↔
      x.inScope check_1d254aee1dd1_4.office check_1d254aee1dd1_4.matter = .yes ∧
      allocation check_1d254aee1dd1_4 x = .yes ∧ x.performed check_1d254aee1dd1_4.office check_1d254aee1dd1_4.matter = .no :=
  missing_iff _ _
example : tests check_1d254aee1dd1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第六条（节选）　市生态环境主管部门负责统筹推进本市工业固体废物利用处置设施建设。
直接负责事项
-/
def check_1d254aee1dd1_6 : Rule := ⟨.direct, "市生态环境主管部门", "统筹推进本市工业固体废物利用处置设施建设"⟩
theorem rule_1d254aee1dd1_6 (x : Record) :
    assess check_1d254aee1dd1_6 x = .missing ↔
      x.inScope check_1d254aee1dd1_6.office check_1d254aee1dd1_6.matter = .yes ∧
      allocation check_1d254aee1dd1_6 x = .yes ∧ x.performed check_1d254aee1dd1_6.office check_1d254aee1dd1_6.matter = .no :=
  missing_iff _ _
example : tests check_1d254aee1dd1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第六条（节选）　市精神文明建设委员会办事机构和镇、街精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的组织协调、督促检查等工作。
直接负责事项
-/
def check_26b1e29f03cf_6 : Rule := ⟨.direct, "市精神文明建设委员会办事机构和镇、街精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的组织协调、督促检查等工作"⟩
theorem rule_26b1e29f03cf_6 (x : Record) :
    assess check_26b1e29f03cf_6 x = .missing ↔
      x.inScope check_26b1e29f03cf_6.office check_26b1e29f03cf_6.matter = .yes ∧
      allocation check_26b1e29f03cf_6 x = .yes ∧ x.performed check_26b1e29f03cf_6.office check_26b1e29f03cf_6.matter = .no :=
  missing_iff _ _
example : tests check_26b1e29f03cf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第六条（节选）　市水行政主管部门负责全市水资源保护、河道综合治理、水量调度、城镇排水、生活污水处理、城市生活污泥处理处置、重点排水户排入市政污水管网的污水的水质和水量监测等监督管理工作。
直接负责事项
-/
def check_a0789d8a85d8_6 : Rule := ⟨.direct, "市水行政主管部门", "全市水资源保护、河道综合治理、水量调度、城镇排水、生活污水处理、城市生活污泥处理处置、重点排水户排入市政污水管网的污水的水质和水量监测等监督管理工作"⟩
theorem rule_a0789d8a85d8_6 (x : Record) :
    assess check_a0789d8a85d8_6 x = .missing ↔
      x.inScope check_a0789d8a85d8_6.office check_a0789d8a85d8_6.matter = .yes ∧
      allocation check_a0789d8a85d8_6 x = .yes ∧ x.performed check_a0789d8a85d8_6.office check_a0789d8a85d8_6.matter = .no :=
  missing_iff _ _
example : tests check_a0789d8a85d8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第五条（节选）　市住房和城乡建设主管部门负责海绵城市建设管理统筹推进、督促落实、跟踪评估等工作；
直接负责事项
-/
def check_946b43d36635_5 : Rule := ⟨.direct, "市住房和城乡建设主管部门", "海绵城市建设管理统筹推进、督促落实、跟踪评估等工作"⟩
theorem rule_946b43d36635_5 (x : Record) :
    assess check_946b43d36635_5 x = .missing ↔
      x.inScope check_946b43d36635_5.office check_946b43d36635_5.matter = .yes ∧
      allocation check_946b43d36635_5 x = .yes ∧ x.performed check_946b43d36635_5.office check_946b43d36635_5.matter = .no :=
  missing_iff _ _
example : tests check_946b43d36635_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
