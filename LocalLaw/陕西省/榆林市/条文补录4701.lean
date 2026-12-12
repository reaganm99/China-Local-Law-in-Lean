import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内扬尘污染防治工作，根据大气环境保护目标和治理任务，制定本行政区域扬尘污染防治工作方案，建立健全扬尘污染防治统筹协调、信息共享、资金保障机制，协调跨区域扬尘污染防治，并将扬尘污染防治工作纳入年度目标责任考核。
层级职责核对
-/
def check_c17c298c4dee_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内扬尘污染防治工作，根据大气环境保护目标和治理任务，制定本行政区域扬尘污染防治工作方案，建立健全扬尘污染防治统筹协调、信息共享、资金保障机制，协调跨区域扬尘污染防治，并将扬尘污染防治工作纳入年度目标责任考核"⟩
theorem rule_c17c298c4dee_4 (e : Evidence) :
    review check_c17c298c4dee_4 e = .differentLevel ↔
    (e check_c17c298c4dee_4).area = .yes ∧ ∃ k, (e check_c17c298c4dee_4).category = some k ∧
      k ∉ check_c17c298c4dee_4.named := other_level_iff check_c17c298c4dee_4 e
example : tests check_c17c298c4dee_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十六条（节选）　市、县（市、区）人民政府审计部门应当将无定河流域自然资源资产管理和生态环境保护责任情况列为对乡（镇）人民政府主要负责人和市、县（市、区）人民政府相关部门主要负责人离任审计的重要内容。
层级履行核对
-/
def check_4454751c6179_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "审计部门"), false, .duty, "将无定河流域自然资源资产管理和生态环境保护责任情况列为对乡（镇）人民政府主要负责人和市、县（市、区）人民政府相关部门主要负责人离任审计的重要内容"⟩
theorem rule_4454751c6179_16 (e : Evidence) :
    review check_4454751c6179_16 e = .differentLevel ↔
    (e check_4454751c6179_16).area = .yes ∧ ∃ k, (e check_4454751c6179_16).category = some k ∧
      k ∉ check_4454751c6179_16.named := other_level_iff check_4454751c6179_16 e
example : tests check_4454751c6179_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第八条（节选）　市、县（市、区）人民政府应当逐步加大公共交通设施建设，提高公共交通运力、效率和服务水平，构建以公共交通为主体的城市出行服务体系。
层级履行核对
-/
def check_1e93dbdc540a_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "逐步加大公共交通设施建设，提高公共交通运力、效率和服务水平，构建以公共交通为主体的城市出行服务体系"⟩
theorem rule_1e93dbdc540a_8 (e : Evidence) :
    review check_1e93dbdc540a_8 e = .differentLevel ↔
    (e check_1e93dbdc540a_8).area = .yes ∧ ∃ k, (e check_1e93dbdc540a_8).category = some k ∧
      k ∉ check_1e93dbdc540a_8.named := other_level_iff check_1e93dbdc540a_8 e
example : tests check_1e93dbdc540a_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第五条（节选）　市、县（市、区）人民政府应当组织气象主管机构和有关部门，每五年至少开展一次气象灾害普查，及时更新气象灾害基础数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域，确定气象灾害风险等级，依法向社会公布。
层级履行核对
-/
def check_bfac67d6177d_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织气象主管机构和有关部门，每五年至少开展一次气象灾害普查，及时更新气象灾害基础数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域，确定气象灾害风险等级，依法向社会公布"⟩
theorem rule_bfac67d6177d_5 (e : Evidence) :
    review check_bfac67d6177d_5 e = .differentLevel ↔
    (e check_bfac67d6177d_5).area = .yes ∧ ∃ k, (e check_bfac67d6177d_5).category = some k ∧
      k ∉ check_bfac67d6177d_5.named := other_level_iff check_bfac67d6177d_5 e
example : tests check_bfac67d6177d_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
