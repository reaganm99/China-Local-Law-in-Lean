import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十六条（节选）　市、区人民政府应当根据老旧农贸市场的实际情况、改造需求等，支持和帮助管理单位配置符合标准的垃圾分类收集容器、公共卫生间等公共服务设施，提升城市文明程度。
层级履行核对
-/
def check_a2056ca709d1_16 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据老旧农贸市场的实际情况、改造需求等，支持和帮助管理单位配置符合标准的垃圾分类收集容器、公共卫生间等公共服务设施，提升城市文明程度"⟩
theorem rule_a2056ca709d1_16 (e : Evidence) :
    review check_a2056ca709d1_16 e = .differentLevel ↔
    (e check_a2056ca709d1_16).area = .yes ∧ ∃ k, (e check_a2056ca709d1_16).category = some k ∧
      k ∉ check_a2056ca709d1_16.named := other_level_iff check_a2056ca709d1_16 e
example : tests check_a2056ca709d1_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第四条（节选）　市、区人民政府应当科学规划和建设城市交通体系，推进城市道路智慧交通秩序管理体系建设，提升智能化交通秩序管理水平；
层级履行核对
-/
def check_d722b24661b9_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "科学规划和建设城市交通体系，推进城市道路智慧交通秩序管理体系建设，提升智能化交通秩序管理水平"⟩
theorem rule_d722b24661b9_4 (e : Evidence) :
    review check_d722b24661b9_4 e = .differentLevel ↔
    (e check_d722b24661b9_4).area = .yes ∧ ∃ k, (e check_d722b24661b9_4).category = some k ∧
      k ∉ check_d722b24661b9_4.named := other_level_iff check_d722b24661b9_4 e
example : tests check_d722b24661b9_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十四条（节选）　市、区人民政府应当转变经济发展方式，调整产业结构、能源结构、运输结构和用地结构，推进循环经济和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染。
层级履行核对
-/
def check_d3d6930a6fa9_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "转变经济发展方式，调整产业结构、能源结构、运输结构和用地结构，推进循环经济和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染"⟩
theorem rule_d3d6930a6fa9_14 (e : Evidence) :
    review check_d3d6930a6fa9_14 e = .differentLevel ↔
    (e check_d3d6930a6fa9_14).area = .yes ∧ ∃ k, (e check_d3d6930a6fa9_14).category = some k ∧
      k ∉ check_d3d6930a6fa9_14.named := other_level_iff check_d3d6930a6fa9_14 e
example : tests check_d3d6930a6fa9_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十一条（节选）　市、区人民政府应当围绕智慧城市建设目标，聚焦交通体系、生态环保、空间治理、执法普法、人文环境、商务服务、终身教育、卫生健康、就业社保、育儿养老、公共安全等应用领域，逐步实现领域间信息共享和业务协同，提升城市管理和服务的智慧化水平。
层级履行核对
-/
def check_5c48229f8231_21 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "围绕智慧城市建设目标，聚焦交通体系、生态环保、空间治理、执法普法、人文环境、商务服务、终身教育、卫生健康、就业社保、育儿养老、公共安全等应用领域，逐步实现领域间信息共享和业务协同，提升城市管理和服务的智慧化水平"⟩
theorem rule_5c48229f8231_21 (e : Evidence) :
    review check_5c48229f8231_21 e = .differentLevel ↔
    (e check_5c48229f8231_21).area = .yes ∧ ∃ k, (e check_5c48229f8231_21).category = some k ∧
      k ∉ check_5c48229f8231_21.named := other_level_iff check_5c48229f8231_21 e
example : tests check_5c48229f8231_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十六条（节选）　市、区人民政府应当在政务服务、财政、税收、金融、教育科技人才、知识产权，以及项目用地、电力接引、政府采购、市场拓展、设施保护等方面，完善相关配套措施，为促进智慧城市建设提供政策保障。
层级履行核对
-/
def check_5c48229f8231_26 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在政务服务、财政、税收、金融、教育科技人才、知识产权，以及项目用地、电力接引、政府采购、市场拓展、设施保护等方面，完善相关配套措施，为促进智慧城市建设提供政策保障"⟩
theorem rule_5c48229f8231_26 (e : Evidence) :
    review check_5c48229f8231_26 e = .differentLevel ↔
    (e check_5c48229f8231_26).area = .yes ∧ ∃ k, (e check_5c48229f8231_26).category = some k ∧
      k ∉ check_5c48229f8231_26.named := other_level_iff check_5c48229f8231_26 e
example : tests check_5c48229f8231_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
