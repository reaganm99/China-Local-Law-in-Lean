import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第七条（节选）　市、县（区）人民政府应当成立红色资源保护传承专家委员会，对红色资源调查认定、保护管理、传承利用等提供咨询、论证、评审意见。
层级履行核对
-/
def check_4524668c2df9_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "成立红色资源保护传承专家委员会，对红色资源调查认定、保护管理、传承利用等提供咨询、论证、评审意见"⟩
theorem rule_4524668c2df9_7 (e : Evidence) :
    review check_4524668c2df9_7 e = .differentLevel ↔
    (e check_4524668c2df9_7).area = .yes ∧ ∃ k, (e check_4524668c2df9_7).category = some k ∧
      k ∉ check_4524668c2df9_7.named := other_level_iff check_4524668c2df9_7 e
example : tests check_4524668c2df9_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十六条（节选）　市、县（区）人民政府应当对本地相同类型红色资源进行整合规划，实施连片保护利用。
层级履行核对
-/
def check_4524668c2df9_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本地相同类型红色资源进行整合规划，实施连片保护利用"⟩
theorem rule_4524668c2df9_26 (e : Evidence) :
    review check_4524668c2df9_26 e = .differentLevel ↔
    (e check_4524668c2df9_26).area = .yes ∧ ∃ k, (e check_4524668c2df9_26).category = some k ∧
      k ∉ check_4524668c2df9_26.named := other_level_iff check_4524668c2df9_26 e
example : tests check_4524668c2df9_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第五条（节选）　市、县（区）人民政府应当将饮用水水源地保护纳入国民经济和社会发展规划、国土空间总体规划和生态环境保护规划，因地制宜推进集中式供水、减少分散式供水，统筹规划建设应急水源或者备用水源，保障饮用水供应安全，并将饮用水水源地保护经费纳入本级财政预算。
层级履行核对
-/
def check_a12d7e6b2700_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将饮用水水源地保护纳入国民经济和社会发展规划、国土空间总体规划和生态环境保护规划，因地制宜推进集中式供水、减少分散式供水，统筹规划建设应急水源或者备用水源，保障饮用水供应安全，并将饮用水水源地保护经费纳入本级财政预算"⟩
theorem rule_a12d7e6b2700_5 (e : Evidence) :
    review check_a12d7e6b2700_5 e = .differentLevel ↔
    (e check_a12d7e6b2700_5).area = .yes ∧ ∃ k, (e check_a12d7e6b2700_5).category = some k ∧
      k ∉ check_a12d7e6b2700_5.named := other_level_iff check_a12d7e6b2700_5 e
example : tests check_a12d7e6b2700_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十七条（节选）　市、县（区）人民政府应当根据情况及时启动应急预案，采取有效措施，保障供水安全。
层级履行核对
-/
def check_a12d7e6b2700_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据情况及时启动应急预案，采取有效措施，保障供水安全"⟩
theorem rule_a12d7e6b2700_27 (e : Evidence) :
    review check_a12d7e6b2700_27 e = .differentLevel ↔
    (e check_a12d7e6b2700_27).area = .yes ∧ ∃ k, (e check_a12d7e6b2700_27).category = some k ∧
      k ∉ check_a12d7e6b2700_27.named := other_level_iff check_a12d7e6b2700_27 e
example : tests check_a12d7e6b2700_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强饮用水水源保护区和分散式饮用水水源保护范围以及相关水源地汇水流域、区域的生态环境建设，采取相应的工程措施或者建设水源涵养林、护岸林以及与水源保护相关的植被等生态保护措施，防止水污染物直接排入饮用水水体，保障饮用水水源安全。
层级履行核对
-/
def check_a12d7e6b2700_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强饮用水水源保护区和分散式饮用水水源保护范围以及相关水源地汇水流域、区域的生态环境建设，采取相应的工程措施或者建设水源涵养林、护岸林以及与水源保护相关的植被等生态保护措施，防止水污染物直接排入饮用水水体，保障饮用水水源安全"⟩
theorem rule_a12d7e6b2700_28 (e : Evidence) :
    review check_a12d7e6b2700_28 e = .differentLevel ↔
    (e check_a12d7e6b2700_28).area = .yes ∧ ∃ k, (e check_a12d7e6b2700_28).category = some k ∧
      k ∉ check_a12d7e6b2700_28.named := other_level_iff check_a12d7e6b2700_28 e
example : tests check_a12d7e6b2700_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
