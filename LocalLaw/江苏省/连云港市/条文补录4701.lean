import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十六条（节选）　市、县（区）人民政府及其有关部门应当大力弘扬社会主义核心价值观，加强对传统历史文化的保护和发掘力度，传承和弘扬非物质文化遗产，荟萃历史文化名人资源，推动优秀文化创造性转化、创新性发展，营造鼓励创新创业和亲商安商的氛围。
层级履行核对
-/
def check_ee3cb8939a94_46 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "大力弘扬社会主义核心价值观，加强对传统历史文化的保护和发掘力度，传承和弘扬非物质文化遗产，荟萃历史文化名人资源，推动优秀文化创造性转化、创新性发展，营造鼓励创新创业和亲商安商的氛围"⟩
theorem rule_ee3cb8939a94_46 (e : Evidence) :
    review check_ee3cb8939a94_46 e = .differentLevel ↔
    (e check_ee3cb8939a94_46).area = .yes ∧ ∃ k, (e check_ee3cb8939a94_46).category = some k ∧
      k ∉ check_ee3cb8939a94_46.named := other_level_iff check_ee3cb8939a94_46 e
example : tests check_ee3cb8939a94_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十一条（节选）　市、县（区）人民政府应当收集梳理和研究市场主体集中诉求，对影响营商环境优化提升的政策规定、管理要求、操作流程等提出合理化、可操作的建议方案，推动优化营商环境精准施策。
层级履行核对
-/
def check_ee3cb8939a94_51 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "收集梳理和研究市场主体集中诉求，对影响营商环境优化提升的政策规定、管理要求、操作流程等提出合理化、可操作的建议方案，推动优化营商环境精准施策"⟩
theorem rule_ee3cb8939a94_51 (e : Evidence) :
    review check_ee3cb8939a94_51 e = .differentLevel ↔
    (e check_ee3cb8939a94_51).area = .yes ∧ ∃ k, (e check_ee3cb8939a94_51).category = some k ∧
      k ∉ check_ee3cb8939a94_51.named := other_level_iff check_ee3cb8939a94_51 e
example : tests check_ee3cb8939a94_51 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第九条（节选）　市、县（区）人民政府应当对在养老服务工作中成绩显著的单位和个人给予表彰、奖励。
层级履行核对
-/
def check_fa42ff21b7f9_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在养老服务工作中成绩显著的单位和个人给予表彰、奖励"⟩
theorem rule_fa42ff21b7f9_9 (e : Evidence) :
    review check_fa42ff21b7f9_9 e = .differentLevel ↔
    (e check_fa42ff21b7f9_9).area = .yes ∧ ∃ k, (e check_fa42ff21b7f9_9).category = some k ∧
      k ∉ check_fa42ff21b7f9_9.named := other_level_iff check_fa42ff21b7f9_9 e
example : tests check_fa42ff21b7f9_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第八条（节选）　市、县（区）人民政府林业主管部门负责本行政区域内滨海湿地保护工作的组织、协调、指导和监督，负责组织拟定滨海湿地保护规划、名录、资源调查等保护和管理工作。
层级职责核对
-/
def check_d34e704fd617_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "林业主管部门"), false, .assignment, "本行政区域内滨海湿地保护工作的组织、协调、指导和监督，负责组织拟定滨海湿地保护规划、名录、资源调查等保护和管理工作"⟩
theorem rule_d34e704fd617_8 (e : Evidence) :
    review check_d34e704fd617_8 e = .differentLevel ↔
    (e check_d34e704fd617_8).area = .yes ∧ ∃ k, (e check_d34e704fd617_8).category = some k ∧
      k ∉ check_d34e704fd617_8.named := other_level_iff check_d34e704fd617_8 e
example : tests check_d34e704fd617_8 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第八条（节选）　市、县（区）人民政府应当综合运用法律、行政、经济、技术等措施，建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系。
层级履行核对
-/
def check_6a915530506b_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "综合运用法律、行政、经济、技术等措施，建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_6a915530506b_8 (e : Evidence) :
    review check_6a915530506b_8 e = .differentLevel ↔
    (e check_6a915530506b_8).area = .yes ∧ ∃ k, (e check_6a915530506b_8).category = some k ∧
      k ∉ check_6a915530506b_8.named := other_level_iff check_6a915530506b_8 e
example : tests check_6a915530506b_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
