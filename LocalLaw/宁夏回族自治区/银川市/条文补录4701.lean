import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第八条（节选）　市、县（市）区人民政府应当对全民健身活动依法给予政策支持，对在全民健身事业中作出突出贡献的单位和个人给予表彰奖励。
层级履行核对
-/
def check_4e84499d2e10_8 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对全民健身活动依法给予政策支持，对在全民健身事业中作出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_4e84499d2e10_8 (e : Evidence) :
    review check_4e84499d2e10_8 e = .differentLevel ↔
    (e check_4e84499d2e10_8).area = .yes ∧ ∃ k, (e check_4e84499d2e10_8).category = some k ∧
      k ∉ check_4e84499d2e10_8.named := other_level_iff check_4e84499d2e10_8 e
example : tests check_4e84499d2e10_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十一条（节选）　市、县（市）区人民政府应当将全民健身工作所需经费列入本级财政预算并随着国民经济的发展逐步增加对全民健身的投入，促进全民健身事业均衡发展。
层级履行核对
-/
def check_4e84499d2e10_31 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将全民健身工作所需经费列入本级财政预算并随着国民经济的发展逐步增加对全民健身的投入，促进全民健身事业均衡发展"⟩
theorem rule_4e84499d2e10_31 (e : Evidence) :
    review check_4e84499d2e10_31 e = .differentLevel ↔
    (e check_4e84499d2e10_31).area = .yes ∧ ∃ k, (e check_4e84499d2e10_31).category = some k ∧
      k ∉ check_4e84499d2e10_31.named := other_level_iff check_4e84499d2e10_31 e
example : tests check_4e84499d2e10_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十五条（节选）　市、县（市）区人民政府应当根据实际需要，按照合理布局、规范管理的原则，设立犬只留检（收容）所，负责收容流浪、遗弃、丢失以及没收的犬只。
层级履行核对
-/
def check_16373920787c_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据实际需要，按照合理布局、规范管理的原则，设立犬只留检（收容）所，负责收容流浪、遗弃、丢失以及没收的犬只"⟩
theorem rule_16373920787c_25 (e : Evidence) :
    review check_16373920787c_25 e = .differentLevel ↔
    (e check_16373920787c_25).area = .yes ∧ ∃ k, (e check_16373920787c_25).category = some k ∧
      k ∉ check_16373920787c_25.named := other_level_iff check_16373920787c_25 e
example : tests check_16373920787c_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第四条（节选）　市、县（市）区人民政府负责本行政区域内历史文化名城的保护和监督管理工作，将其纳入国民经济和社会发展规划、计划，并将历史文化名城保护资金列入本级财政预算。
层级职责核对
-/
def check_c0619fd4103b_4 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化名城的保护和监督管理工作，将其纳入国民经济和社会发展规划、计划，并将历史文化名城保护资金列入本级财政预算"⟩
theorem rule_c0619fd4103b_4 (e : Evidence) :
    review check_c0619fd4103b_4 e = .differentLevel ↔
    (e check_c0619fd4103b_4).area = .yes ∧ ∃ k, (e check_c0619fd4103b_4).category = some k ∧
      k ∉ check_c0619fd4103b_4.named := other_level_iff check_c0619fd4103b_4 e
example : tests check_c0619fd4103b_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三条（节选）　市人民政府负责市容环境卫生管理工作的部门（以下称市市容环境卫生行政主管部门），负责本市的城市市容和环境卫生监督管理工作。
层级职责核对
-/
def check_0375b653bad7_3 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "市容环境卫生管理工作的部门（以下称市市容环境卫生行政主管部门），负责本市的城市市容和环境卫生监督管理工作"⟩
theorem rule_0375b653bad7_3 (e : Evidence) :
    review check_0375b653bad7_3 e = .differentLevel ↔
    (e check_0375b653bad7_3).area = .yes ∧ ∃ k, (e check_0375b653bad7_3).category = some k ∧
      k ∉ check_0375b653bad7_3.named := other_level_iff check_0375b653bad7_3 e
example : tests check_0375b653bad7_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第六条（节选）　市、县（市）区人民政府应当加强城市市容和环境卫生科学知识的宣传教育，提高公民的环境卫生意识，养成良好的卫生习惯。
层级履行核对
-/
def check_0375b653bad7_6 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强城市市容和环境卫生科学知识的宣传教育，提高公民的环境卫生意识，养成良好的卫生习惯"⟩
theorem rule_0375b653bad7_6 (e : Evidence) :
    review check_0375b653bad7_6 e = .differentLevel ↔
    (e check_0375b653bad7_6).area = .yes ∧ ∃ k, (e check_0375b653bad7_6).category = some k ∧
      k ∉ check_0375b653bad7_6.named := other_level_iff check_0375b653bad7_6 e
example : tests check_0375b653bad7_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第十七条（节选）　市、县（市、区）人民政府应当在本行政区域内建设相应数量的建筑垃圾消纳场，统一消纳建筑垃圾。
层级履行核对
-/
def check_254ddd4837d0_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在本行政区域内建设相应数量的建筑垃圾消纳场，统一消纳建筑垃圾"⟩
theorem rule_254ddd4837d0_17 (e : Evidence) :
    review check_254ddd4837d0_17 e = .differentLevel ↔
    (e check_254ddd4837d0_17).area = .yes ∧ ∃ k, (e check_254ddd4837d0_17).category = some k ∧
      k ∉ check_254ddd4837d0_17.named := other_level_iff check_254ddd4837d0_17 e
example : tests check_254ddd4837d0_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第四条（节选）　市、县（区、市）人民政府应当安排建筑节能资金。
层级履行核对
-/
def check_7a9044e63150_4 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排建筑节能资金"⟩
theorem rule_7a9044e63150_4 (e : Evidence) :
    review check_7a9044e63150_4 e = .differentLevel ↔
    (e check_7a9044e63150_4).area = .yes ∧ ∃ k, (e check_7a9044e63150_4).category = some k ∧
      k ∉ check_7a9044e63150_4.named := other_level_iff check_7a9044e63150_4 e
example : tests check_7a9044e63150_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第七条（节选）　市、县（市）区人民政府应当在本级财政预算中安排专项资金，促进智慧城市建设和管理。
层级履行核对
-/
def check_92b08fe211a7_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在本级财政预算中安排专项资金，促进智慧城市建设和管理"⟩
theorem rule_92b08fe211a7_7 (e : Evidence) :
    review check_92b08fe211a7_7 e = .differentLevel ↔
    (e check_92b08fe211a7_7).area = .yes ∧ ∃ k, (e check_92b08fe211a7_7).category = some k ∧
      k ∉ check_92b08fe211a7_7.named := other_level_iff check_92b08fe211a7_7 e
example : tests check_92b08fe211a7_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十五条（节选）　市、县（市）区人民政府及其各部门应当根据智慧城市发展总体规划，部署、建设、购买智慧城市项目或者服务。
层级履行核对
-/
def check_92b08fe211a7_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "各部门"), true, .duty, "根据智慧城市发展总体规划，部署、建设、购买智慧城市项目或者服务"⟩
theorem rule_92b08fe211a7_25 (e : Evidence) :
    review check_92b08fe211a7_25 e = .differentLevel ↔
    (e check_92b08fe211a7_25).area = .yes ∧ ∃ k, (e check_92b08fe211a7_25).category = some k ∧
      k ∉ check_92b08fe211a7_25.named := other_level_iff check_92b08fe211a7_25 e
example : tests check_92b08fe211a7_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十九条（节选）　市、县（市）区人民政府应当将智慧交通建设所需要的交通感知采集系统、数据资源及其设备开放对接。
层级履行核对
-/
def check_92b08fe211a7_29 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将智慧交通建设所需要的交通感知采集系统、数据资源及其设备开放对接"⟩
theorem rule_92b08fe211a7_29 (e : Evidence) :
    review check_92b08fe211a7_29 e = .differentLevel ↔
    (e check_92b08fe211a7_29).area = .yes ∧ ∃ k, (e check_92b08fe211a7_29).category = some k ∧
      k ∉ check_92b08fe211a7_29.named := other_level_iff check_92b08fe211a7_29 e
example : tests check_92b08fe211a7_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十条（节选）　市、县（市）区人民政府应当建设城市宜居生活环境智慧应用平台，实现生态环境监测、环境信息智能分析、远程监测、环境质量管理公共服务的智慧化。
层级履行核对
-/
def check_92b08fe211a7_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设城市宜居生活环境智慧应用平台，实现生态环境监测、环境信息智能分析、远程监测、环境质量管理公共服务的智慧化"⟩
theorem rule_92b08fe211a7_30 (e : Evidence) :
    review check_92b08fe211a7_30 e = .differentLevel ↔
    (e check_92b08fe211a7_30).area = .yes ∧ ∃ k, (e check_92b08fe211a7_30).category = some k ∧
      k ∉ check_92b08fe211a7_30.named := other_level_iff check_92b08fe211a7_30 e
example : tests check_92b08fe211a7_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十三条（节选）　市、县（市）区人民政府应当加快社会征信体系建设，推进各类信用信息平台对接，利用互联网积累的信用数据，为市场监管、社会管理和公共服务提供支持。
层级履行核对
-/
def check_92b08fe211a7_33 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快社会征信体系建设，推进各类信用信息平台对接，利用互联网积累的信用数据，为市场监管、社会管理和公共服务提供支持"⟩
theorem rule_92b08fe211a7_33 (e : Evidence) :
    review check_92b08fe211a7_33 e = .differentLevel ↔
    (e check_92b08fe211a7_33).area = .yes ∧ ∃ k, (e check_92b08fe211a7_33).category = some k ∧
      k ∉ check_92b08fe211a7_33.named := other_level_iff check_92b08fe211a7_33 e
example : tests check_92b08fe211a7_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十五条（节选）　县（市、区）人民政府应当配备安全防护设施和检测设备，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，保障饮用水水源安全。
层级履行核对
-/
def check_7a952116babf_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "配备安全防护设施和检测设备，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，保障饮用水水源安全"⟩
theorem rule_7a952116babf_15 (e : Evidence) :
    review check_7a952116babf_15 e = .differentLevel ↔
    (e check_7a952116babf_15).area = .yes ∧ ∃ k, (e check_7a952116babf_15).category = some k ∧
      k ∉ check_7a952116babf_15.named := other_level_iff check_7a952116babf_15 e
example : tests check_7a952116babf_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加快海绵城市建设，涵养水源，修复城市水生态。
层级履行核对
-/
def check_7a952116babf_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快海绵城市建设，涵养水源，修复城市水生态"⟩
theorem rule_7a952116babf_26 (e : Evidence) :
    review check_7a952116babf_26 e = .differentLevel ↔
    (e check_7a952116babf_26).area = .yes ∧ ∃ k, (e check_7a952116babf_26).category = some k ∧
      k ∉ check_7a952116babf_26.named := other_level_iff check_7a952116babf_26 e
example : tests check_7a952116babf_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当按照水资源规划，结合本地区实际，优化产业结构，强化用水强度约束，对耗水量大的工业、农业和服务业项目予以限制。
层级履行核对
-/
def check_7a952116babf_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照水资源规划，结合本地区实际，优化产业结构，强化用水强度约束，对耗水量大的工业、农业和服务业项目予以限制"⟩
theorem rule_7a952116babf_28 (e : Evidence) :
    review check_7a952116babf_28 e = .differentLevel ↔
    (e check_7a952116babf_28).area = .yes ∧ ∃ k, (e check_7a952116babf_28).category = some k ∧
      k ∉ check_7a952116babf_28.named := other_level_iff check_7a952116babf_28 e
example : tests check_7a952116babf_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十六条（节选）　县（市、区）人民政府水行政主管部门负责年取地下水一百万立方米以下，年取地表水三百万立方米以下的取水许可审批。
层级职责核对
-/
def check_7a952116babf_36 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "年取地下水一百万立方米以下，年取地表水三百万立方米以下的取水许可审批"⟩
theorem rule_7a952116babf_36 (e : Evidence) :
    review check_7a952116babf_36 e = .differentLevel ↔
    (e check_7a952116babf_36).area = .yes ∧ ∃ k, (e check_7a952116babf_36).category = some k ∧
      k ∉ check_7a952116babf_36.named := other_level_iff check_7a952116babf_36 e
example : tests check_7a952116babf_36 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十五条（节选）　市、县（市）区人民政府应当保障政府投资建设项目中海绵城市设施的运行维护管理费用。
层级履行核对
-/
def check_3d73bede9706_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保障政府投资建设项目中海绵城市设施的运行维护管理费用"⟩
theorem rule_3d73bede9706_25 (e : Evidence) :
    review check_3d73bede9706_25 e = .differentLevel ↔
    (e check_3d73bede9706_25).area = .yes ∧ ∃ k, (e check_3d73bede9706_25).category = some k ∧
      k ∉ check_3d73bede9706_25.named := other_level_iff check_3d73bede9706_25 e
example : tests check_3d73bede9706_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四十三条（节选）　市、县（市）区人民政府应当运用智能化信息技术手段，完善燃气信息共享机制，对燃气安全实行全过程监管。
层级履行核对
-/
def check_874ad26f884a_43 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "运用智能化信息技术手段，完善燃气信息共享机制，对燃气安全实行全过程监管"⟩
theorem rule_874ad26f884a_43 (e : Evidence) :
    review check_874ad26f884a_43 e = .differentLevel ↔
    (e check_874ad26f884a_43).area = .yes ∧ ∃ k, (e check_874ad26f884a_43).category = some k ∧
      k ∉ check_874ad26f884a_43.named := other_level_iff check_874ad26f884a_43 e
example : tests check_874ad26f884a_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
