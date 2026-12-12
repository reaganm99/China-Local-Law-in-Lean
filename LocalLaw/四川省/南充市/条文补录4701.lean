import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十六条（节选）　市、县（市、区）人民政府应当统筹利用水资源，因地制宜规划建设区域联网供水或者乡村联片供水工程。
层级履行核对
-/
def check_ca9bca9bef45_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹利用水资源，因地制宜规划建设区域联网供水或者乡村联片供水工程"⟩
theorem rule_ca9bca9bef45_16 (e : Evidence) :
    review check_ca9bca9bef45_16 e = .differentLevel ↔
    (e check_ca9bca9bef45_16).area = .yes ∧ ∃ k, (e check_ca9bca9bef45_16).category = some k ∧
      k ∉ check_ca9bca9bef45_16.named := other_level_iff check_ca9bca9bef45_16 e
example : tests check_ca9bca9bef45_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第六条（节选）　市、县（市、区）人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入本级国民经济和社会发展规划、国土空间规划和乡村振兴、旅游发展等有关专项规划，将红色资源保护传承工作经费列入本级预算，建立与经济社会发展相适应的经费保障机制，设立红色资源保护传承专项资金。
层级职责核对
-/
def check_fc50e20508c1_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承工作，将红色资源保护传承纳入本级国民经济和社会发展规划、国土空间规划和乡村振兴、旅游发展等有关专项规划，将红色资源保护传承工作经费列入本级预算，建立与经济社会发展相适应的经费保障机制，设立红色资源保护传承专项资金"⟩
theorem rule_fc50e20508c1_6 (e : Evidence) :
    review check_fc50e20508c1_6 e = .differentLevel ↔
    (e check_fc50e20508c1_6).area = .yes ∧ ∃ k, (e check_fc50e20508c1_6).category = some k ∧
      k ∉ check_fc50e20508c1_6.named := other_level_iff check_fc50e20508c1_6 e
example : tests check_fc50e20508c1_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第十三条（节选）　市、县（市、区）人民政府应当遵循保护为主、抢救第一、尊重原貌、最小干预的原则，编制本行政区域内红色资源保护实施方案，明确分类、分级、分期、分批保护，以及维修维护、环境整治、安全防护等内容。
层级履行核对
-/
def check_fc50e20508c1_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "遵循保护为主、抢救第一、尊重原貌、最小干预的原则，编制本行政区域内红色资源保护实施方案，明确分类、分级、分期、分批保护，以及维修维护、环境整治、安全防护等内容"⟩
theorem rule_fc50e20508c1_13 (e : Evidence) :
    review check_fc50e20508c1_13 e = .differentLevel ↔
    (e check_fc50e20508c1_13).area = .yes ∧ ∃ k, (e check_fc50e20508c1_13).category = some k ∧
      k ∉ check_fc50e20508c1_13.named := other_level_iff check_fc50e20508c1_13 e
example : tests check_fc50e20508c1_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将红色资源传承弘扬融入南充国际木偶艺术周、地方戏剧艺术节、南充嘉陵江合唱艺术节等本行政区域内的公共文化活动和公共文化服务体系，利用机场、车站、港口以及行业窗口、办公楼宇等公共空间，拓展红色资源宣传阵地。
层级履行核对
-/
def check_fc50e20508c1_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将红色资源传承弘扬融入南充国际木偶艺术周、地方戏剧艺术节、南充嘉陵江合唱艺术节等本行政区域内的公共文化活动和公共文化服务体系，利用机场、车站、港口以及行业窗口、办公楼宇等公共空间，拓展红色资源宣传阵地"⟩
theorem rule_fc50e20508c1_24 (e : Evidence) :
    review check_fc50e20508c1_24 e = .differentLevel ↔
    (e check_fc50e20508c1_24).area = .yes ∧ ∃ k, (e check_fc50e20508c1_24).category = some k ∧
      k ∉ check_fc50e20508c1_24.named := other_level_iff check_fc50e20508c1_24 e
example : tests check_fc50e20508c1_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
