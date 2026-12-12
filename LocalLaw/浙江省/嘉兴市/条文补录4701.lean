import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十七条（节选）　市、县（市、区）人民政府应当依托一体化智能化公共数据平台，创新数字化儿童友好服务应用场景，推进基础教育、卫生健康、文化体育等儿童相关服务在线集成办理。
层级履行核对
-/
def check_7c267787f2b9_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托一体化智能化公共数据平台，创新数字化儿童友好服务应用场景，推进基础教育、卫生健康、文化体育等儿童相关服务在线集成办理"⟩
theorem rule_7c267787f2b9_17 (e : Evidence) :
    review check_7c267787f2b9_17 e = .differentLevel ↔
    (e check_7c267787f2b9_17).area = .yes ∧ ∃ k, (e check_7c267787f2b9_17).category = some k ∧
      k ∉ check_7c267787f2b9_17.named := other_level_iff check_7c267787f2b9_17 e
example : tests check_7c267787f2b9_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当利用嘉兴地方特色文化资源，推进红色文化、历史文化等融入儿童教育，鼓励学校、幼儿园开设红色文化、历史文化等特色校本课程，提升儿童人文素养。
层级履行核对
-/
def check_7c267787f2b9_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用嘉兴地方特色文化资源，推进红色文化、历史文化等融入儿童教育，鼓励学校、幼儿园开设红色文化、历史文化等特色校本课程，提升儿童人文素养"⟩
theorem rule_7c267787f2b9_30 (e : Evidence) :
    review check_7c267787f2b9_30 e = .differentLevel ↔
    (e check_7c267787f2b9_30).area = .yes ∧ ∃ k, (e check_7c267787f2b9_30).category = some k ∧
      k ∉ check_7c267787f2b9_30.named := other_level_iff check_7c267787f2b9_30 e
example : tests check_7c267787f2b9_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当将儿童友好理念融入长三角一体化发展工作，加强长三角地区儿童友好城市之间的合作交流，推动儿童事业协调发展和公共服务便利共享。
层级履行核对
-/
def check_7c267787f2b9_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将儿童友好理念融入长三角一体化发展工作，加强长三角地区儿童友好城市之间的合作交流，推动儿童事业协调发展和公共服务便利共享"⟩
theorem rule_7c267787f2b9_32 (e : Evidence) :
    review check_7c267787f2b9_32 e = .differentLevel ↔
    (e check_7c267787f2b9_32).area = .yes ∧ ∃ k, (e check_7c267787f2b9_32).category = some k ∧
      k ∉ check_7c267787f2b9_32.named := other_level_iff check_7c267787f2b9_32 e
example : tests check_7c267787f2b9_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第七条（节选）　市、县两级人民政府应当对在大运河遗产保护工作中作出突出贡献的组织或者个人给予奖励。
层级履行核对
-/
def check_0731239c3c7e_7 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "对在大运河遗产保护工作中作出突出贡献的组织或者个人给予奖励"⟩
theorem rule_0731239c3c7e_7 (e : Evidence) :
    review check_0731239c3c7e_7 e = .differentLevel ↔
    (e check_0731239c3c7e_7).area = .yes ∧ ∃ k, (e check_0731239c3c7e_7).category = some k ∧
      k ∉ check_0731239c3c7e_7.named := other_level_iff check_0731239c3c7e_7 e
example : tests check_0731239c3c7e_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十四条（节选）　市、县两级人民政府应当在符合市大运河遗产保护规划的前提下，按照适度、合理、可持续的要求，充分发挥大运河遗产文化传播、水利航运、旅游休憩等功能。
层级履行核对
-/
def check_0731239c3c7e_14 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "在符合市大运河遗产保护规划的前提下，按照适度、合理、可持续的要求，充分发挥大运河遗产文化传播、水利航运、旅游休憩等功能"⟩
theorem rule_0731239c3c7e_14 (e : Evidence) :
    review check_0731239c3c7e_14 e = .differentLevel ↔
    (e check_0731239c3c7e_14).area = .yes ∧ ∃ k, (e check_0731239c3c7e_14).category = some k ∧
      k ∉ check_0731239c3c7e_14.named := other_level_iff check_0731239c3c7e_14 e
example : tests check_0731239c3c7e_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第十五条（节选）　市、县（市、区）人民政府应当对生活有困难的文明行为先进人物予以优先帮扶。
层级履行核对
-/
def check_93a09c89a283_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对生活有困难的文明行为先进人物予以优先帮扶"⟩
theorem rule_93a09c89a283_15 (e : Evidence) :
    review check_93a09c89a283_15 e = .differentLevel ↔
    (e check_93a09c89a283_15).area = .yes ∧ ∃ k, (e check_93a09c89a283_15).category = some k ∧
      k ∉ check_93a09c89a283_15.named := other_level_iff check_93a09c89a283_15 e
example : tests check_93a09c89a283_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当支持智能网联车辆创新发展，对智能网联车辆领域的新技术、新产品、新业态、新模式实行包容审慎监管。
层级履行核对
-/
def check_2a059e1b9798_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "支持智能网联车辆创新发展，对智能网联车辆领域的新技术、新产品、新业态、新模式实行包容审慎监管"⟩
theorem rule_2a059e1b9798_25 (e : Evidence) :
    review check_2a059e1b9798_25 e = .differentLevel ↔
    (e check_2a059e1b9798_25).area = .yes ∧ ∃ k, (e check_2a059e1b9798_25).category = some k ∧
      k ∉ check_2a059e1b9798_25.named := other_level_iff check_2a059e1b9798_25 e
example : tests check_2a059e1b9798_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强对科创企业的上市培育，鼓励科创企业通过首发上市、发行债券或者资产证券化等方式开展直接融资，支持科创企业在全国中小企业股份转让系统、区域性股权市场挂牌；
层级履行核对
-/
def check_5af9795e48ed_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强对科创企业的上市培育，鼓励科创企业通过首发上市、发行债券或者资产证券化等方式开展直接融资，支持科创企业在全国中小企业股份转让系统、区域性股权市场挂牌"⟩
theorem rule_5af9795e48ed_15 (e : Evidence) :
    review check_5af9795e48ed_15 e = .differentLevel ↔
    (e check_5af9795e48ed_15).area = .yes ∧ ∃ k, (e check_5af9795e48ed_15).category = some k ∧
      k ∉ check_5af9795e48ed_15.named := other_level_iff check_5af9795e48ed_15 e
example : tests check_5af9795e48ed_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
