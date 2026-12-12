import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十二条（节选）　市、县（市、区）人民政府可以规定禁止遛犬的区域和时间，并设立标识，向社会公布。
层级权限核对
-/
def check_12861f829f4b_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "规定禁止遛犬的区域和时间，并设立标识，向社会公布"⟩
theorem rule_12861f829f4b_22 (e : Evidence) :
    review check_12861f829f4b_22 e = .differentLevel ↔
    (e check_12861f829f4b_22).area = .yes ∧ ∃ k, (e check_12861f829f4b_22).category = some k ∧
      k ∉ check_12861f829f4b_22.named := other_level_iff check_12861f829f4b_22 e
example : tests check_12861f829f4b_22 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十八条（节选）　市、县级人民政府应当在养老服务机构和社区开发养老服务相关工作岗位，吸纳大中专毕业生、城镇就业困难人员和农村富余劳动力从事养老服务。
层级履行核对
-/
def check_43f60a68e5f4_38 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在养老服务机构和社区开发养老服务相关工作岗位，吸纳大中专毕业生、城镇就业困难人员和农村富余劳动力从事养老服务"⟩
theorem rule_43f60a68e5f4_38 (e : Evidence) :
    review check_43f60a68e5f4_38 e = .differentLevel ↔
    (e check_43f60a68e5f4_38).area = .yes ∧ ∃ k, (e check_43f60a68e5f4_38).category = some k ∧
      k ∉ check_43f60a68e5f4_38.named := other_level_iff check_43f60a68e5f4_38 e
example : tests check_43f60a68e5f4_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十条（节选）　市、县级人民政府应当调整优化农业种植结构，大力发展节水农业，鼓励和支持通过季节性休耕、旱作雨养、高效节水灌溉、农艺节水等措施控制和减少地下水取用量。
层级履行核对
-/
def check_c03a27a1bde6_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "调整优化农业种植结构，大力发展节水农业，鼓励和支持通过季节性休耕、旱作雨养、高效节水灌溉、农艺节水等措施控制和减少地下水取用量"⟩
theorem rule_c03a27a1bde6_30 (e : Evidence) :
    review check_c03a27a1bde6_30 e = .differentLevel ↔
    (e check_c03a27a1bde6_30).area = .yes ∧ ∃ k, (e check_c03a27a1bde6_30).category = some k ∧
      k ∉ check_c03a27a1bde6_30.named := other_level_iff check_c03a27a1bde6_30 e
example : tests check_c03a27a1bde6_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第五条（节选）　市、县级人民政府及其有关部门应当将生态保护红线、环境质量底线、资源利用上线和生态环境准入清单作为资源开发、产业布局和结构调整、城镇建设、重大项目选址的重要依据。
层级履行核对
-/
def check_30e576357e9a_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "将生态保护红线、环境质量底线、资源利用上线和生态环境准入清单作为资源开发、产业布局和结构调整、城镇建设、重大项目选址的重要依据"⟩
theorem rule_30e576357e9a_5 (e : Evidence) :
    review check_30e576357e9a_5 e = .differentLevel ↔
    (e check_30e576357e9a_5).area = .yes ∧ ∃ k, (e check_30e576357e9a_5).category = some k ∧
      k ∉ check_30e576357e9a_5.named := other_level_iff check_30e576357e9a_5 e
example : tests check_30e576357e9a_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第十三条（节选）　市、县级人民政府应当根据重污染天气的预警等级，及时启动应急预案，向社会发布重污染天气预警信息和应急响应措施。
层级履行核对
-/
def check_30e576357e9a_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据重污染天气的预警等级，及时启动应急预案，向社会发布重污染天气预警信息和应急响应措施"⟩
theorem rule_30e576357e9a_13 (e : Evidence) :
    review check_30e576357e9a_13 e = .differentLevel ↔
    (e check_30e576357e9a_13).area = .yes ∧ ∃ k, (e check_30e576357e9a_13).category = some k ∧
      k ∉ check_30e576357e9a_13.named := other_level_iff check_30e576357e9a_13 e
example : tests check_30e576357e9a_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十四条（节选）　市、县级人民政府水行政主管部门应当逐步推行水资源预算管理，建立取水许可、计划用水和定额管理相结合的统一预算管理机制。
层级履行核对
-/
def check_3c866d3e024b_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "逐步推行水资源预算管理，建立取水许可、计划用水和定额管理相结合的统一预算管理机制"⟩
theorem rule_3c866d3e024b_14 (e : Evidence) :
    review check_3c866d3e024b_14 e = .differentLevel ↔
    (e check_3c866d3e024b_14).area = .yes ∧ ∃ k, (e check_3c866d3e024b_14).category = some k ∧
      k ∉ check_3c866d3e024b_14.named := other_level_iff check_3c866d3e024b_14 e
example : tests check_3c866d3e024b_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十七条（节选）　市、县级人民政府水行政主管部门应当对年取水量一万立方米以上的用水单位以及公共供水范围内达到国家规定取水量的用水单位实行重点监控，逐级建立重点监控用水单位名录，并向社会公布。
层级履行核对
-/
def check_3c866d3e024b_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "对年取水量一万立方米以上的用水单位以及公共供水范围内达到国家规定取水量的用水单位实行重点监控，逐级建立重点监控用水单位名录，并向社会公布"⟩
theorem rule_3c866d3e024b_17 (e : Evidence) :
    review check_3c866d3e024b_17 e = .differentLevel ↔
    (e check_3c866d3e024b_17).area = .yes ∧ ∃ k, (e check_3c866d3e024b_17).category = some k ∧
      k ∉ check_3c866d3e024b_17.named := other_level_iff check_3c866d3e024b_17 e
example : tests check_3c866d3e024b_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十三条（节选）　市、县级人民政府水行政主管部门应当会同农业农村等有关部门，加强农业用水的计划与定额管理，推进农业用水计量设施安装，同步实施信息化建设，严格实施农业用水计量管理。
层级履行核对
-/
def check_3c866d3e024b_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "会同农业农村等有关部门，加强农业用水的计划与定额管理，推进农业用水计量设施安装，同步实施信息化建设，严格实施农业用水计量管理"⟩
theorem rule_3c866d3e024b_23 (e : Evidence) :
    review check_3c866d3e024b_23 e = .differentLevel ↔
    (e check_3c866d3e024b_23).area = .yes ∧ ∃ k, (e check_3c866d3e024b_23).category = some k ∧
      k ∉ check_3c866d3e024b_23.named := other_level_iff check_3c866d3e024b_23 e
example : tests check_3c866d3e024b_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
