import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十五条（节选）　市、县（市）区住房和城乡建设、文物等主管部门应当组织开展与历史文化名城保护相关的传统技艺专业培训。市、县（市）区教育、人力资源和社会保障等部门应当支持、引导高校、职业学校、技工学校开设历史文化遗产保护技术相关专业或者课程，培养传统技艺人才。
两项义务分句核对
-/
def check_5a7a2972cd09_35 : Rule :=
  ⟨⟨"市、县（市）区住房和城乡建设、文物等主管部门", .must, "组织开展与历史文化名城保护相关的传统技艺专业培训"⟩, ⟨"市、县（市）区教育、人力资源和社会保障等部门", .must, "支持、引导高校、职业学校、技工学校开设历史文化遗产保护技术相关专业或者课程，培养传统技艺人才"⟩⟩
theorem rule_5a7a2972cd09_35 (e : Evidence) :
    review check_5a7a2972cd09_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5a7a2972cd09_35.first = .yes ∧ e.happened true check_5a7a2972cd09_35.first = desired .must) ∧
      (e.applies false check_5a7a2972cd09_35.second = .yes ∧ e.happened false check_5a7a2972cd09_35.second = desired .must) :=
  both_iff check_5a7a2972cd09_35 e
example : tests check_5a7a2972cd09_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十五条（节选）　公民应当培育、传承和弘扬良好家风，成年子女对父母履行赡养扶助义务；监护人应当关爱未成年人成长，教育引导其养成良好的文明行为习惯；
两项义务分句核对
-/
def check_7584c1216666_15 : Rule :=
  ⟨⟨"公民", .must, "培育、传承和弘扬良好家风，成年子女对父母履行赡养扶助义务"⟩, ⟨"监护人", .must, "关爱未成年人成长，教育引导其养成良好的文明行为习惯"⟩⟩
theorem rule_7584c1216666_15 (e : Evidence) :
    review check_7584c1216666_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7584c1216666_15.first = .yes ∧ e.happened true check_7584c1216666_15.first = desired .must) ∧
      (e.applies false check_7584c1216666_15.second = .yes ∧ e.happened false check_7584c1216666_15.second = desired .must) :=
  both_iff check_7584c1216666_15 e
example : tests check_7584c1216666_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
