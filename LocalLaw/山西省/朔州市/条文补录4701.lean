import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第五条（节选）　乡（镇）人民政府负责农村自建房的宅基地审批和建房规划许可，为农村自建房建设活动提供相关指导和服务，并实施监督管理。
层级职责核对
-/
def check_32cec86be6e9_5 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .assignment, "农村自建房的宅基地审批和建房规划许可，为农村自建房建设活动提供相关指导和服务，并实施监督管理"⟩
theorem rule_32cec86be6e9_5 (e : Evidence) :
    review check_32cec86be6e9_5 e = .differentLevel ↔
    (e check_32cec86be6e9_5).area = .yes ∧ ∃ k, (e check_32cec86be6e9_5).category = some k ∧
      k ∉ check_32cec86be6e9_5.named := other_level_iff check_32cec86be6e9_5 e
example : tests check_32cec86be6e9_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十四条（节选）　乡（镇）人民政府应当实行宅基地审批和建房规划许可一并办理，一并发证，向县（市、区）农业农村和规划和自然资源等部门备案。
层级履行核对
-/
def check_32cec86be6e9_14 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "实行宅基地审批和建房规划许可一并办理，一并发证，向县（市、区）农业农村和规划和自然资源等部门备案"⟩
theorem rule_32cec86be6e9_14 (e : Evidence) :
    review check_32cec86be6e9_14 e = .differentLevel ↔
    (e check_32cec86be6e9_14).area = .yes ∧ ∃ k, (e check_32cec86be6e9_14).category = some k ∧
      k ∉ check_32cec86be6e9_14.named := other_level_iff check_32cec86be6e9_14 e
example : tests check_32cec86be6e9_14 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十五条（节选）　市、县（市、区）人民政府农业农村主管部门负责指导建设农业废弃物分类收集、贮存和无害化处置设施，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境。
层级职责核对
-/
def check_ed87aab0dcb2_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "指导建设农业废弃物分类收集、贮存和无害化处置设施，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境"⟩
theorem rule_ed87aab0dcb2_25 (e : Evidence) :
    review check_ed87aab0dcb2_25 e = .differentLevel ↔
    (e check_ed87aab0dcb2_25).area = .yes ∧ ∃ k, (e check_ed87aab0dcb2_25).category = some k ∧
      k ∉ check_ed87aab0dcb2_25.named := other_level_iff check_ed87aab0dcb2_25 e
example : tests check_ed87aab0dcb2_25 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第九条（节选）　县（市、区）人民政府可以根据本行政区域实际情况提前或者延长防火期，向社会公布，并报省、市森林防火指挥机构备案。
层级权限核对
-/
def check_dc6d3b0dbf17_9 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .power, "根据本行政区域实际情况提前或者延长防火期，向社会公布，并报省、市森林防火指挥机构备案"⟩
theorem rule_dc6d3b0dbf17_9 (e : Evidence) :
    review check_dc6d3b0dbf17_9 e = .differentLevel ↔
    (e check_dc6d3b0dbf17_9).area = .yes ∧ ∃ k, (e check_dc6d3b0dbf17_9).category = some k ∧
      k ∉ check_dc6d3b0dbf17_9.named := other_level_iff check_dc6d3b0dbf17_9 e
example : tests check_dc6d3b0dbf17_9 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十九条（节选）　市、县（市、区）人民政府应当组织有关部门、单位和个人，因地制宜采取人工造林、封山育林或者人工促进天然更新等措施，恢复和增加植被。
层级履行核对
-/
def check_dc6d3b0dbf17_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门、单位和个人，因地制宜采取人工造林、封山育林或者人工促进天然更新等措施，恢复和增加植被"⟩
theorem rule_dc6d3b0dbf17_19 (e : Evidence) :
    review check_dc6d3b0dbf17_19 e = .differentLevel ↔
    (e check_dc6d3b0dbf17_19).area = .yes ∧ ∃ k, (e check_dc6d3b0dbf17_19).category = some k ∧
      k ∉ check_dc6d3b0dbf17_19.named := other_level_iff check_dc6d3b0dbf17_19 e
example : tests check_dc6d3b0dbf17_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十三条（节选）　县（市、区）人民政府应当对长城及古堡保护范围和建设控制地带内危害长城及古堡安全的建筑物、构筑物依法予以拆除、拆迁。
层级履行核对
-/
def check_daef48505913_13 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对长城及古堡保护范围和建设控制地带内危害长城及古堡安全的建筑物、构筑物依法予以拆除、拆迁"⟩
theorem rule_daef48505913_13 (e : Evidence) :
    review check_daef48505913_13 e = .differentLevel ↔
    (e check_daef48505913_13).area = .yes ∧ ∃ k, (e check_daef48505913_13).category = some k ∧
      k ∉ check_daef48505913_13.named := other_level_iff check_daef48505913_13 e
example : tests check_daef48505913_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第九条（节选）　市、县（市、区）人民政府应当建设备用水源，加强对备用水源的维护和管理，保证居民生活饮用水供应安全。
层级履行核对
-/
def check_98f323d8612d_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设备用水源，加强对备用水源的维护和管理，保证居民生活饮用水供应安全"⟩
theorem rule_98f323d8612d_9 (e : Evidence) :
    review check_98f323d8612d_9 e = .differentLevel ↔
    (e check_98f323d8612d_9).area = .yes ∧ ∃ k, (e check_98f323d8612d_9).category = some k ∧
      k ∉ check_98f323d8612d_9.named := other_level_iff check_98f323d8612d_9 e
example : tests check_98f323d8612d_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
