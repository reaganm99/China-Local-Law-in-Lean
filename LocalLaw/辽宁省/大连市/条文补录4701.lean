import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第八条（节选）　市人民政府自然资源主管部门负责本市国土空间规划管理工作，其派出机构按照规定职责承担区域内的国土空间规划管理工作。
层级职责核对
-/
def check_a10de80f26eb_8 : Rule :=
  ⟨"市人民政府", [.city], (some "自然资源主管部门"), false, .assignment, "本市国土空间规划管理工作，其派出机构按照规定职责承担区域内的国土空间规划管理工作"⟩
theorem rule_a10de80f26eb_8 (e : Evidence) :
    review check_a10de80f26eb_8 e = .differentLevel ↔
    (e check_a10de80f26eb_8).area = .yes ∧ ∃ k, (e check_a10de80f26eb_8).category = some k ∧
      k ∉ check_a10de80f26eb_8.named := other_level_iff check_a10de80f26eb_8 e
example : tests check_a10de80f26eb_8 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第九条（节选）　市人民政府应当根据本市海洋环境保护规划以及本市生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求，依法明确本市禁止和限制发展的涉水涉海行业、生产工艺和产业目录，调整优化不符合海洋环境功能定位的产业布局。
层级履行核对
-/
def check_5dad91f0e2d5_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据本市海洋环境保护规划以及本市生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求，依法明确本市禁止和限制发展的涉水涉海行业、生产工艺和产业目录，调整优化不符合海洋环境功能定位的产业布局"⟩
theorem rule_5dad91f0e2d5_9 (e : Evidence) :
    review check_5dad91f0e2d5_9 e = .differentLevel ↔
    (e check_5dad91f0e2d5_9).area = .yes ∧ ∃ k, (e check_5dad91f0e2d5_9).category = some k ∧
      k ∉ check_5dad91f0e2d5_9.named := other_level_iff check_5dad91f0e2d5_9 e
example : tests check_5dad91f0e2d5_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三十四条（节选）　市、区（市）县人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等资源，以公共法律服务中心、公共法律服务热线等为载体，加强公共法律服务体系建设，提升公共法律服务质量，依法为经营主体提供法律服务。
层级履行核对
-/
def check_7ac28435bc4a_34 : Rule :=
  ⟨"市、区（市）县人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "整合律师、公证、司法鉴定、调解、仲裁等资源，以公共法律服务中心、公共法律服务热线等为载体，加强公共法律服务体系建设，提升公共法律服务质量，依法为经营主体提供法律服务"⟩
theorem rule_7ac28435bc4a_34 (e : Evidence) :
    review check_7ac28435bc4a_34 e = .differentLevel ↔
    (e check_7ac28435bc4a_34).area = .yes ∧ ∃ k, (e check_7ac28435bc4a_34).category = some k ∧
      k ∉ check_7ac28435bc4a_34.named := other_level_iff check_7ac28435bc4a_34 e
example : tests check_7ac28435bc4a_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
