import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十六条（节选）　市、县（市）人民政府应当建立供热政策性补贴资金，专项用于补贴供热企业成本与价格倒挂亏损、延长采暖供热期限、供热系统节能和环保改造、旧住宅区供热经营设施改造等。
层级履行核对
-/
def check_baf467034e26_26 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "建立供热政策性补贴资金，专项用于补贴供热企业成本与价格倒挂亏损、延长采暖供热期限、供热系统节能和环保改造、旧住宅区供热经营设施改造等"⟩
theorem rule_baf467034e26_26 (e : Evidence) :
    review check_baf467034e26_26 e = .differentLevel ↔
    (e check_baf467034e26_26).area = .yes ∧ ∃ k, (e check_baf467034e26_26).category = some k ∧
      k ∉ check_baf467034e26_26.named := other_level_iff check_baf467034e26_26 e
example : tests check_baf467034e26_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当加强与周边区域相关市、县（市、区）人民政府及其有关部门的沟通、协调和合作，及时研究区域大气污染防治重大问题，强化协同管控，促进区域大气环境质量稳步改善。
层级履行核对
-/
def check_0e8a7e200f7a_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加强与周边区域相关市、县（市、区）人民政府及其有关部门的沟通、协调和合作，及时研究区域大气污染防治重大问题，强化协同管控，促进区域大气环境质量稳步改善"⟩
theorem rule_0e8a7e200f7a_10 (e : Evidence) :
    review check_0e8a7e200f7a_10 e = .differentLevel ↔
    (e check_0e8a7e200f7a_10).area = .yes ∧ ∃ k, (e check_0e8a7e200f7a_10).category = some k ∧
      k ∉ check_0e8a7e200f7a_10.named := other_level_iff check_0e8a7e200f7a_10 e
example : tests check_0e8a7e200f7a_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十七条（节选）　县（市、区）人民政府应当以乡镇、街道为单位，根据老年人口数量和分布、养老服务需求等情况，至少集中配置一处区域性综合养老服务设施。
层级履行核对
-/
def check_640fdb30557a_17 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "以乡镇、街道为单位，根据老年人口数量和分布、养老服务需求等情况，至少集中配置一处区域性综合养老服务设施"⟩
theorem rule_640fdb30557a_17 (e : Evidence) :
    review check_640fdb30557a_17 e = .differentLevel ↔
    (e check_640fdb30557a_17).area = .yes ∧ ∃ k, (e check_640fdb30557a_17).category = some k ∧
      k ∉ check_640fdb30557a_17.named := other_level_iff check_640fdb30557a_17 e
example : tests check_640fdb30557a_17 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十条（节选）　县（市、区）人民政府及其有关部门应当采取措施、创造条件，并发挥社区基层组织作用，推动既有多层住宅加装电梯或者楼梯扶手等其他无障碍设施。
层级履行核对
-/
def check_640fdb30557a_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "有关部门"), true, .duty, "采取措施、创造条件，并发挥社区基层组织作用，推动既有多层住宅加装电梯或者楼梯扶手等其他无障碍设施"⟩
theorem rule_640fdb30557a_20 (e : Evidence) :
    review check_640fdb30557a_20 e = .differentLevel ↔
    (e check_640fdb30557a_20).area = .yes ∧ ∃ k, (e check_640fdb30557a_20).category = some k ∧
      k ∉ check_640fdb30557a_20.named := other_level_iff check_640fdb30557a_20 e
example : tests check_640fdb30557a_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十三条（节选）　县（市、区）人民政府民政部门应当依托基层群众性自治组织以及社区网格化体系，做好辖区内老年人基本信息摸排调查工作，及时了解老年人生活状况和家庭赡养义务落实情况，建立健全特殊老年人巡访制度，定期组织巡访独居、空巢、留守、计划生育特殊家庭的老年人，开展生活照料、精神慰藉、安全防护、权益维护等服务，及时发现、防范和化解意外风险，制定并落实老年人应急救援措施。
层级履行核对
-/
def check_640fdb30557a_33 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "民政部门"), false, .duty, "依托基层群众性自治组织以及社区网格化体系，做好辖区内老年人基本信息摸排调查工作，及时了解老年人生活状况和家庭赡养义务落实情况，建立健全特殊老年人巡访制度，定期组织巡访独居、空巢、留守、计划生育特殊家庭的老年人，开展生活照料、精神慰藉、安全防护、权益维护等服务，及时发现、防范和化解意外风险，制定并落实老年人应急救援措施"⟩
theorem rule_640fdb30557a_33 (e : Evidence) :
    review check_640fdb30557a_33 e = .differentLevel ↔
    (e check_640fdb30557a_33).area = .yes ∧ ∃ k, (e check_640fdb30557a_33).category = some k ∧
      k ∉ check_640fdb30557a_33.named := other_level_iff check_640fdb30557a_33 e
example : tests check_640fdb30557a_33 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三条（节选）　市、县（市、区）人民政府应当将经济发展的着力点放在实体经济上，大力推动新型工业化，支撑和保障三次产业融合发展。
层级履行核对
-/
def check_54774c10cd03_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将经济发展的着力点放在实体经济上，大力推动新型工业化，支撑和保障三次产业融合发展"⟩
theorem rule_54774c10cd03_3 (e : Evidence) :
    review check_54774c10cd03_3 e = .differentLevel ↔
    (e check_54774c10cd03_3).area = .yes ∧ ∃ k, (e check_54774c10cd03_3).category = some k ∧
      k ∉ check_54774c10cd03_3.named := other_level_iff check_54774c10cd03_3 e
example : tests check_54774c10cd03_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第八条（节选）　市、县（市、区）人民政府应当持续优化新型工业化发展营商环境。
层级履行核对
-/
def check_54774c10cd03_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "持续优化新型工业化发展营商环境"⟩
theorem rule_54774c10cd03_8 (e : Evidence) :
    review check_54774c10cd03_8 e = .differentLevel ↔
    (e check_54774c10cd03_8).area = .yes ∧ ∃ k, (e check_54774c10cd03_8).category = some k ∧
      k ∉ check_54774c10cd03_8.named := other_level_iff check_54774c10cd03_8 e
example : tests check_54774c10cd03_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十条（节选）　市、县（市、区）人民政府应当坚持绿色低碳高质量发展，实施全面节约战略，协同推进降碳、减污、扩绿、增长，推动重化工业转型、低碳技术研发推广、绿色发展机制创新，推动实现碳达峰、碳中和。
层级履行核对
-/
def check_54774c10cd03_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持绿色低碳高质量发展，实施全面节约战略，协同推进降碳、减污、扩绿、增长，推动重化工业转型、低碳技术研发推广、绿色发展机制创新，推动实现碳达峰、碳中和"⟩
theorem rule_54774c10cd03_10 (e : Evidence) :
    review check_54774c10cd03_10 e = .differentLevel ↔
    (e check_54774c10cd03_10).area = .yes ∧ ∃ k, (e check_54774c10cd03_10).category = some k ∧
      k ∉ check_54774c10cd03_10.named := other_level_iff check_54774c10cd03_10 e
example : tests check_54774c10cd03_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十六条（节选）　县（市、区）人民政府应当推广汶阳田耕作和经营模式创新，在尊重农民意愿的基础上，引导农民以土地出租、入股、托管、代耕、合作经营等多种方式与新型农业经营主体和农业社会化服务组织开展合作，发展适度规模经营，推动农产品品质提升、品牌打造和标准化生产，提高汶阳田产出效益。
层级履行核对
-/
def check_cc68abffa4dd_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "推广汶阳田耕作和经营模式创新，在尊重农民意愿的基础上，引导农民以土地出租、入股、托管、代耕、合作经营等多种方式与新型农业经营主体和农业社会化服务组织开展合作，发展适度规模经营，推动农产品品质提升、品牌打造和标准化生产，提高汶阳田产出效益"⟩
theorem rule_cc68abffa4dd_16 (e : Evidence) :
    review check_cc68abffa4dd_16 e = .differentLevel ↔
    (e check_cc68abffa4dd_16).area = .yes ∧ ∃ k, (e check_cc68abffa4dd_16).category = some k ∧
      k ∉ check_cc68abffa4dd_16.named := other_level_iff check_cc68abffa4dd_16 e
example : tests check_cc68abffa4dd_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四条（节选）　市、县（市、区）人民政府应当对生活垃圾分类管理工作实行统一领导，将生活垃圾分类管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，明确部门职责，建立协调机制，加强宣传引导，研究制定实施目标和政策措施，加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统。
层级履行核对
-/
def check_0b36fc171dda_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对生活垃圾分类管理工作实行统一领导，将生活垃圾分类管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，明确部门职责，建立协调机制，加强宣传引导，研究制定实施目标和政策措施，加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统"⟩
theorem rule_0b36fc171dda_4 (e : Evidence) :
    review check_0b36fc171dda_4 e = .differentLevel ↔
    (e check_0b36fc171dda_4).area = .yes ∧ ∃ k, (e check_0b36fc171dda_4).category = some k ∧
      k ∉ check_0b36fc171dda_4.named := other_level_iff check_0b36fc171dda_4 e
example : tests check_0b36fc171dda_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第九条（节选）　市人民政府及相关部门应当对保护泰山景区生态做出突出贡献的单位和个人给予奖励。
层级履行核对
-/
def check_5d28ef99fd9b_9 : Rule :=
  ⟨"市人民政府", [.city], (some "相关部门"), true, .duty, "对保护泰山景区生态做出突出贡献的单位和个人给予奖励"⟩
theorem rule_5d28ef99fd9b_9 (e : Evidence) :
    review check_5d28ef99fd9b_9 e = .differentLevel ↔
    (e check_5d28ef99fd9b_9).area = .yes ∧ ∃ k, (e check_5d28ef99fd9b_9).category = some k ∧
      k ∉ check_5d28ef99fd9b_9.named := other_level_iff check_5d28ef99fd9b_9 e
example : tests check_5d28ef99fd9b_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
