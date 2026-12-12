import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十五条（节选）　县级以上人民政府应当利用广播、电视、报刊、网络等新闻媒体开展亚鲁王非物质文化遗产宣传活动，传播亚鲁王非物质文化遗产知识，提高全社会保护亚鲁王非物质文化遗产意识；
层级履行核对
-/
def check_4ffdf117a502_25 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "利用广播、电视、报刊、网络等新闻媒体开展亚鲁王非物质文化遗产宣传活动，传播亚鲁王非物质文化遗产知识，提高全社会保护亚鲁王非物质文化遗产意识"⟩
theorem rule_4ffdf117a502_25 (e : Evidence) :
    review check_4ffdf117a502_25 e = .differentLevel ↔
    (e check_4ffdf117a502_25).area = .yes ∧ ∃ k, (e check_4ffdf117a502_25).category = some k ∧
      k ∉ check_4ffdf117a502_25.named := other_level_iff check_4ffdf117a502_25 e
example : tests check_4ffdf117a502_25 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内城市节约用水工作，组织编制节约用水规划并监督实施。
层级职责核对
-/
def check_6a007f76af87_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内城市节约用水工作，组织编制节约用水规划并监督实施"⟩
theorem rule_6a007f76af87_5 (e : Evidence) :
    review check_6a007f76af87_5 e = .differentLevel ↔
    (e check_6a007f76af87_5).area = .yes ∧ ∃ k, (e check_6a007f76af87_5).category = some k ∧
      k ∉ check_6a007f76af87_5.named := other_level_iff check_6a007f76af87_5 e
example : tests check_6a007f76af87_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
