import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第五条（节选）　市、县（市、区）人民政府负责组织领导辖区内农贸市场规划建设和监督管理工作，建立农贸市场管理协调机制，统筹协调解决农贸市场建设和管理中的重大问题。
层级职责核对
-/
def check_e89975e9bbcb_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织领导辖区内农贸市场规划建设和监督管理工作，建立农贸市场管理协调机制，统筹协调解决农贸市场建设和管理中的重大问题"⟩
theorem rule_e89975e9bbcb_5 (e : Evidence) :
    review check_e89975e9bbcb_5 e = .differentLevel ↔
    (e check_e89975e9bbcb_5).area = .yes ∧ ∃ k, (e check_e89975e9bbcb_5).category = some k ∧
      k ∉ check_e89975e9bbcb_5.named := other_level_iff check_e89975e9bbcb_5 e
example : tests check_e89975e9bbcb_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六条（节选）　市、县（区）人民政府应当推行数字化城市管理，建立数字化管理平台，实现公共数据资源的互联互通。
层级履行核对
-/
def check_7a4e2b8569ae_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推行数字化城市管理，建立数字化管理平台，实现公共数据资源的互联互通"⟩
theorem rule_7a4e2b8569ae_6 (e : Evidence) :
    review check_7a4e2b8569ae_6 e = .differentLevel ↔
    (e check_7a4e2b8569ae_6).area = .yes ∧ ∃ k, (e check_7a4e2b8569ae_6).category = some k ∧
      k ∉ check_7a4e2b8569ae_6.named := other_level_iff check_7a4e2b8569ae_6 e
example : tests check_7a4e2b8569ae_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动全过程。
层级履行核对
-/
def check_5414b83900be_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动全过程"⟩
theorem rule_5414b83900be_21 (e : Evidence) :
    review check_5414b83900be_21 e = .differentLevel ↔
    (e check_5414b83900be_21).area = .yes ∧ ∃ k, (e check_5414b83900be_21).category = some k ∧
      k ∉ check_5414b83900be_21.named := other_level_iff check_5414b83900be_21 e
example : tests check_5414b83900be_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十二条（节选）　市、县（市、区）人民政府及有关部门应当完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为践行文明行为提供保障。
层级履行核对
-/
def check_5414b83900be_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为践行文明行为提供保障"⟩
theorem rule_5414b83900be_22 (e : Evidence) :
    review check_5414b83900be_22 e = .differentLevel ↔
    (e check_5414b83900be_22).area = .yes ∧ ∃ k, (e check_5414b83900be_22).category = some k ∧
      k ∉ check_5414b83900be_22.named := other_level_iff check_5414b83900be_22 e
example : tests check_5414b83900be_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第八条（节选）　市、县（市、区）人民政府应当综合平衡集中式饮用水水源使用、保护等各方利益，建立对饮用水水源保护区域的生态补偿机制，促进水源保护区和其他地区的协调发展。
层级履行核对
-/
def check_8b097fe53623_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合平衡集中式饮用水水源使用、保护等各方利益，建立对饮用水水源保护区域的生态补偿机制，促进水源保护区和其他地区的协调发展"⟩
theorem rule_8b097fe53623_8 (e : Evidence) :
    review check_8b097fe53623_8 e = .differentLevel ↔
    (e check_8b097fe53623_8).area = .yes ∧ ∃ k, (e check_8b097fe53623_8).category = some k ∧
      k ∉ check_8b097fe53623_8.named := other_level_iff check_8b097fe53623_8 e
example : tests check_8b097fe53623_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
