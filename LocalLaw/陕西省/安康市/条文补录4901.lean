import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第十三条（节选）　中小学校应当发挥在劳动教育中的主导作用，承担中小学劳动教育主体责任，建立健全中小学劳动教育工作制度，统筹资源配置，明确实施劳动教育的机构和人员，科学设置劳动教育课程，不得挤占、挪用劳动教育时间。
先义务后禁止分句核对
-/
def check_5861900f2674_13 : Rule :=
  ⟨⟨"中小学校", .must, "发挥在劳动教育中的主导作用，承担中小学劳动教育主体责任，建立健全中小学劳动教育工作制度，统筹资源配置，明确实施劳动教育的机构和人员，科学设置劳动教育课程"⟩, ⟨"中小学校", .mustNot, "挤占、挪用劳动教育时间"⟩⟩
theorem rule_5861900f2674_13 (e : Evidence) :
    review check_5861900f2674_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5861900f2674_13.first = .yes ∧ e.happened true check_5861900f2674_13.first = desired .must) ∧
      (e.applies false check_5861900f2674_13.second = .yes ∧ e.happened false check_5861900f2674_13.second = desired .mustNot) :=
  both_iff check_5861900f2674_13 e
example : tests check_5861900f2674_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第十七条（节选）　中小学校应当根据学生身心发展规律开展劳动教育，尊重学生人格，保障学生合法权益，不得利用劳动教育对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为。
先义务后禁止分句核对
-/
def check_5861900f2674_17 : Rule :=
  ⟨⟨"中小学校", .must, "根据学生身心发展规律开展劳动教育，尊重学生人格，保障学生合法权益"⟩, ⟨"中小学校", .mustNot, "利用劳动教育对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为"⟩⟩
theorem rule_5861900f2674_17 (e : Evidence) :
    review check_5861900f2674_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5861900f2674_17.first = .yes ∧ e.happened true check_5861900f2674_17.first = desired .must) ∧
      (e.applies false check_5861900f2674_17.second = .yes ∧ e.happened false check_5861900f2674_17.second = desired .mustNot) :=
  both_iff check_5861900f2674_17 e
example : tests check_5861900f2674_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当配合当地人民政府及其有关部门采取应急处置措施，根据工作地点、工作性质、防灾避险需要等情况调整工作人员上下班时间或者部分停工，提供必要的避险保障。有关单位和其他组织、个人应当主动关注本地暴雨天气动态和灾害预警信息，积极采取防灾避险和自救互救措施，服从应急抢险救援指挥。
两项义务分句核对
-/
def check_4936727d4114_16 : Rule :=
  ⟨⟨"国家机关、社会团体、企业事业单位和其他组织", .must, "配合当地人民政府及其有关部门采取应急处置措施，根据工作地点、工作性质、防灾避险需要等情况调整工作人员上下班时间或者部分停工，提供必要的避险保障"⟩, ⟨"有关单位和其他组织、个人", .must, "主动关注本地暴雨天气动态和灾害预警信息，积极采取防灾避险和自救互救措施，服从应急抢险救援指挥"⟩⟩
theorem rule_4936727d4114_16 (e : Evidence) :
    review check_4936727d4114_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4936727d4114_16.first = .yes ∧ e.happened true check_4936727d4114_16.first = desired .must) ∧
      (e.applies false check_4936727d4114_16.second = .yes ∧ e.happened false check_4936727d4114_16.second = desired .must) :=
  both_iff check_4936727d4114_16 e
example : tests check_4936727d4114_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
