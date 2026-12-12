import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十五条（节选）　市和县（市、区）人民政府应当将农村养老服务纳入乡村振兴战略，全面推进以区域性养老机构为中心、以互助性养老服务设施为网点的农村养老服务体系建设，促进城乡养老服务均等化。
层级履行核对
-/
def check_2fd93f15a258_25 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将农村养老服务纳入乡村振兴战略，全面推进以区域性养老机构为中心、以互助性养老服务设施为网点的农村养老服务体系建设，促进城乡养老服务均等化"⟩
theorem rule_2fd93f15a258_25 (e : Evidence) :
    review check_2fd93f15a258_25 e = .differentLevel ↔
    (e check_2fd93f15a258_25).area = .yes ∧ ∃ k, (e check_2fd93f15a258_25).category = some k ∧
      k ∉ check_2fd93f15a258_25.named := other_level_iff check_2fd93f15a258_25 e
example : tests check_2fd93f15a258_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第八条（节选）　市、县（市、区）人民政府应当积极探索古树名木信息化、智能化保护管理模式，建立保护工作定期通报、信息共享、专家咨询、社会监督等机制，提高保护管理水平。
层级履行核对
-/
def check_0a9fe1ffa936_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极探索古树名木信息化、智能化保护管理模式，建立保护工作定期通报、信息共享、专家咨询、社会监督等机制，提高保护管理水平"⟩
theorem rule_0a9fe1ffa936_8 (e : Evidence) :
    review check_0a9fe1ffa936_8 e = .differentLevel ↔
    (e check_0a9fe1ffa936_8).area = .yes ∧ ∃ k, (e check_0a9fe1ffa936_8).category = some k ∧
      k ∉ check_0a9fe1ffa936_8.named := other_level_iff check_0a9fe1ffa936_8 e
example : tests check_0a9fe1ffa936_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第四条（节选）　市、县（市、区）人民政府负责统筹推进本行政区域内既有住宅加装电梯工作，将所需财政补贴资金以及工作经费纳入本级财政预算，合理确定补贴标准，并根据经济社会发展状况逐步提高。
层级职责核对
-/
def check_9b64ef0f7cd7_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "统筹推进本行政区域内既有住宅加装电梯工作，将所需财政补贴资金以及工作经费纳入本级财政预算，合理确定补贴标准，并根据经济社会发展状况逐步提高"⟩
theorem rule_9b64ef0f7cd7_4 (e : Evidence) :
    review check_9b64ef0f7cd7_4 e = .differentLevel ↔
    (e check_9b64ef0f7cd7_4).area = .yes ∧ ∃ k, (e check_9b64ef0f7cd7_4).category = some k ∧
      k ∉ check_9b64ef0f7cd7_4.named := other_level_iff check_9b64ef0f7cd7_4 e
example : tests check_9b64ef0f7cd7_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当利用广播、电视、报刊、网络等媒体，开展既有住宅加装电梯的宣传工作。
层级履行核对
-/
def check_9b64ef0f7cd7_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用广播、电视、报刊、网络等媒体，开展既有住宅加装电梯的宣传工作"⟩
theorem rule_9b64ef0f7cd7_6 (e : Evidence) :
    review check_9b64ef0f7cd7_6 e = .differentLevel ↔
    (e check_9b64ef0f7cd7_6).area = .yes ∧ ∃ k, (e check_9b64ef0f7cd7_6).category = some k ∧
      k ∉ check_9b64ef0f7cd7_6.named := other_level_iff check_9b64ef0f7cd7_6 e
example : tests check_9b64ef0f7cd7_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十五条（节选）　县（市、区）人民政府应当建立基层党组织领导下村（居）民委员会、基层调解组织、物业服务人等多方参与的矛盾纠纷调解机制，实行基层和部门的协调联动，多元化解矛盾纠纷。
层级履行核对
-/
def check_9b64ef0f7cd7_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "建立基层党组织领导下村（居）民委员会、基层调解组织、物业服务人等多方参与的矛盾纠纷调解机制，实行基层和部门的协调联动，多元化解矛盾纠纷"⟩
theorem rule_9b64ef0f7cd7_15 (e : Evidence) :
    review check_9b64ef0f7cd7_15 e = .differentLevel ↔
    (e check_9b64ef0f7cd7_15).area = .yes ∧ ∃ k, (e check_9b64ef0f7cd7_15).category = some k ∧
      k ∉ check_9b64ef0f7cd7_15.named := other_level_iff check_9b64ef0f7cd7_15 e
example : tests check_9b64ef0f7cd7_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第九条（节选）　市、县（市、区）人民政府应当成立革命遗址遗迹专家委员会，负责本行政区域内革命遗址遗迹的调查、审核与论证。
层级履行核对
-/
def check_4b8fcd4debff_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "成立革命遗址遗迹专家委员会，负责本行政区域内革命遗址遗迹的调查、审核与论证"⟩
theorem rule_4b8fcd4debff_9 (e : Evidence) :
    review check_4b8fcd4debff_9 e = .differentLevel ↔
    (e check_4b8fcd4debff_9).area = .yes ∧ ∃ k, (e check_4b8fcd4debff_9).category = some k ∧
      k ∉ check_4b8fcd4debff_9.named := other_level_iff check_4b8fcd4debff_9 e
example : tests check_4b8fcd4debff_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
