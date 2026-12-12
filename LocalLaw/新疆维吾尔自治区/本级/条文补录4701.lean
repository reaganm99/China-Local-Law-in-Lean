import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三十七条（节选）　县级以上人民政府应当建立完善青年科学技术人员全链条培养制度，加强青年科技人才队伍建设，建立人才发现、遴选和符合人才成长规律的长期稳定支持、接力培养机制，支持青年科学技术人员主持或者参与国家和自治区重大科研项目，提高担任重大科技专项、重点研发专项、科技创新平台基地等负责人和骨干的比例，为青年科学技术人员加快成长创造条件。
层级履行核对
-/
def check_a983a44f3999_37 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "建立完善青年科学技术人员全链条培养制度，加强青年科技人才队伍建设，建立人才发现、遴选和符合人才成长规律的长期稳定支持、接力培养机制，支持青年科学技术人员主持或者参与国家和自治区重大科研项目，提高担任重大科技专项、重点研发专项、科技创新平台基地等负责人和骨干的比例，为青年科学技术人员加快成长创造条件"⟩
theorem rule_a983a44f3999_37 (e : Evidence) :
    review check_a983a44f3999_37 e = .differentLevel ↔
    (e check_a983a44f3999_37).area = .yes ∧ ∃ k, (e check_a983a44f3999_37).category = some k ∧
      k ∉ check_a983a44f3999_37.named := other_level_iff check_a983a44f3999_37 e
example : tests check_a983a44f3999_37 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
