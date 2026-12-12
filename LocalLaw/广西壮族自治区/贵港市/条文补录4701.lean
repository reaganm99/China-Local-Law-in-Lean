import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第二十条（节选）　市、县（市、区）人民政府住房城乡建设部门应当引导住宅小区制定管理规约，对车辆停放进行约定，明确对占用他人停车位、公共停车设施等违反管理规约停放车辆的处置方式，规范停车秩序。
层级履行核对
-/
def check_7701f799edc0_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房城乡建设部门"), false, .duty, "引导住宅小区制定管理规约，对车辆停放进行约定，明确对占用他人停车位、公共停车设施等违反管理规约停放车辆的处置方式，规范停车秩序"⟩
theorem rule_7701f799edc0_20 (e : Evidence) :
    review check_7701f799edc0_20 e = .differentLevel ↔
    (e check_7701f799edc0_20).area = .yes ∧ ∃ k, (e check_7701f799edc0_20).category = some k ∧
      k ∉ check_7701f799edc0_20.named := other_level_iff check_7701f799edc0_20 e
example : tests check_7701f799edc0_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第八条（节选）　市、县（市、区）人民政府应当将古码头保护所需经费纳入本级预算。
层级履行核对
-/
def check_1956de628438_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将古码头保护所需经费纳入本级预算"⟩
theorem rule_1956de628438_8 (e : Evidence) :
    review check_1956de628438_8 e = .differentLevel ↔
    (e check_1956de628438_8).area = .yes ∧ ∃ k, (e check_1956de628438_8).category = some k ∧
      k ∉ check_1956de628438_8.named := other_level_iff check_1956de628438_8 e
example : tests check_1956de628438_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十二条（节选）　县人民政府相关部门应当对鹏山保护范围内的单位和个人的生产经营提供技术和信息服务，鼓励和引导发展生态农业、旅游康养等与保护相适应的产业，提高生态综合效益和居民生活水平。
层级履行核对
-/
def check_9010004980d3_22 : Rule :=
  ⟨"县人民政府", [.county], (some "相关部门"), false, .duty, "对鹏山保护范围内的单位和个人的生产经营提供技术和信息服务，鼓励和引导发展生态农业、旅游康养等与保护相适应的产业，提高生态综合效益和居民生活水平"⟩
theorem rule_9010004980d3_22 (e : Evidence) :
    review check_9010004980d3_22 e = .differentLevel ↔
    (e check_9010004980d3_22).area = .yes ∧ ∃ k, (e check_9010004980d3_22).category = some k ∧
      k ∉ check_9010004980d3_22.named := other_level_iff check_9010004980d3_22 e
example : tests check_9010004980d3_22 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
