import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十五条（节选）　教师应当遵守职业行为准则，平等对待学生、学龄前儿童，尊重学生、学龄前儿童的人格，不对学生、学龄前儿童实施体罚、变相体罚、侮辱人格等行为，维护学生、学龄前儿童的合法权益。学生应当尊敬师长，遵守学生守则和所在教育机构的管理制度。
两项义务分句核对
-/
def check_144c768c5c3d_15 : Rule :=
  ⟨⟨"教师", .must, "遵守职业行为准则，平等对待学生、学龄前儿童，尊重学生、学龄前儿童的人格，不对学生、学龄前儿童实施体罚、变相体罚、侮辱人格等行为，维护学生、学龄前儿童的合法权益"⟩, ⟨"学生", .must, "尊敬师长，遵守学生守则和所在教育机构的管理制度"⟩⟩
theorem rule_144c768c5c3d_15 (e : Evidence) :
    review check_144c768c5c3d_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_144c768c5c3d_15.first = .yes ∧ e.happened true check_144c768c5c3d_15.first = desired .must) ∧
      (e.applies false check_144c768c5c3d_15.second = .yes ∧ e.happened false check_144c768c5c3d_15.second = desired .must) :=
  both_iff check_144c768c5c3d_15 e
example : tests check_144c768c5c3d_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
