import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第五条（节选）　电梯的安装、改造、修理单位应当对施工质量负责；电梯维护保养单位应当对其维护保养的电梯安全性能负责；
两项义务分句核对
-/
def check_f9bdb0fbea7b_5 : Rule :=
  ⟨⟨"电梯的安装、改造、修理单位", .must, "对施工质量负责"⟩, ⟨"电梯维护保养单位", .must, "对其维护保养的电梯安全性能负责"⟩⟩
theorem rule_f9bdb0fbea7b_5 (e : Evidence) :
    review check_f9bdb0fbea7b_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9bdb0fbea7b_5.first = .yes ∧ e.happened true check_f9bdb0fbea7b_5.first = desired .must) ∧
      (e.applies false check_f9bdb0fbea7b_5.second = .yes ∧ e.happened false check_f9bdb0fbea7b_5.second = desired .must) :=
  both_iff check_f9bdb0fbea7b_5 e
example : tests check_f9bdb0fbea7b_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十七条（节选）　国家机关、企事业单位和社会组织应当利用红色文化资源开展爱国主义、红色文化教育活动。各类学校、教育培训机构应当利用红色文化资源开展现场教学、主题教育等教学活动。
两项义务分句核对
-/
def check_1215724c5a0a_27 : Rule :=
  ⟨⟨"国家机关、企事业单位和社会组织", .must, "利用红色文化资源开展爱国主义、红色文化教育活动"⟩, ⟨"各类学校、教育培训机构", .must, "利用红色文化资源开展现场教学、主题教育等教学活动"⟩⟩
theorem rule_1215724c5a0a_27 (e : Evidence) :
    review check_1215724c5a0a_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1215724c5a0a_27.first = .yes ∧ e.happened true check_1215724c5a0a_27.first = desired .must) ∧
      (e.applies false check_1215724c5a0a_27.second = .yes ∧ e.happened false check_1215724c5a0a_27.second = desired .must) :=
  both_iff check_1215724c5a0a_27 e
example : tests check_1215724c5a0a_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
