import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十条（节选）　市容环卫主管部门应当建立和规范市容环境卫生巡查制度、投诉和举报的受理制度，及时发现和查处违反市容环境卫生管理规定的行为。市容环卫主管部门应当通过设立专线电话等形式，方便公民、法人或者其他组织投诉、举报，并依法及时处理。
两项义务分句核对
-/
def check_9cd7a1ce2d4c_40 : Rule :=
  ⟨⟨"市容环卫主管部门", .must, "建立和规范市容环境卫生巡查制度、投诉和举报的受理制度，及时发现和查处违反市容环境卫生管理规定的行为"⟩, ⟨"市容环卫主管部门", .must, "通过设立专线电话等形式，方便公民、法人或者其他组织投诉、举报，并依法及时处理"⟩⟩
theorem rule_9cd7a1ce2d4c_40 (e : Evidence) :
    review check_9cd7a1ce2d4c_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9cd7a1ce2d4c_40.first = .yes ∧ e.happened true check_9cd7a1ce2d4c_40.first = desired .must) ∧
      (e.applies false check_9cd7a1ce2d4c_40.second = .yes ∧ e.happened false check_9cd7a1ce2d4c_40.second = desired .must) :=
  both_iff check_9cd7a1ce2d4c_40 e
example : tests check_9cd7a1ce2d4c_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第七条（节选）　父母或者其他监护人应当为未成年人创造良好、和睦的家庭环境，关注未成年人的生理、心理状况和行为习惯，以健康、良好的品行教育影响未成年人。父母或者其他监护人应当学习、掌握科学的教育和监护方法，配合学校做好未成年人的教育工作。
两项义务分句核对
-/
def check_e363feb4d1f9_7 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "为未成年人创造良好、和睦的家庭环境，关注未成年人的生理、心理状况和行为习惯，以健康、良好的品行教育影响未成年人"⟩, ⟨"父母或者其他监护人", .must, "学习、掌握科学的教育和监护方法，配合学校做好未成年人的教育工作"⟩⟩
theorem rule_e363feb4d1f9_7 (e : Evidence) :
    review check_e363feb4d1f9_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e363feb4d1f9_7.first = .yes ∧ e.happened true check_e363feb4d1f9_7.first = desired .must) ∧
      (e.applies false check_e363feb4d1f9_7.second = .yes ∧ e.happened false check_e363feb4d1f9_7.second = desired .must) :=
  both_iff check_e363feb4d1f9_7 e
example : tests check_e363feb4d1f9_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二十九条（节选）　家政服务业经营者应当向消费者明示营业执照、资质等法定证件，与消费者约定服务项目、收费标准、安全责任、违约责任等内容，并如实提供家政服务人员的身份、健康状况、技能、从业记录等信息，不得擅自更换家政服务人员或者降低服务标准。
先义务后禁止分句核对
-/
def check_95bd2cc527c3_29 : Rule :=
  ⟨⟨"家政服务业经营者", .must, "向消费者明示营业执照、资质等法定证件，与消费者约定服务项目、收费标准、安全责任、违约责任等内容，并如实提供家政服务人员的身份、健康状况、技能、从业记录等信息"⟩, ⟨"家政服务业经营者", .mustNot, "擅自更换家政服务人员或者降低服务标准"⟩⟩
theorem rule_95bd2cc527c3_29 (e : Evidence) :
    review check_95bd2cc527c3_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_95bd2cc527c3_29.first = .yes ∧ e.happened true check_95bd2cc527c3_29.first = desired .must) ∧
      (e.applies false check_95bd2cc527c3_29.second = .yes ∧ e.happened false check_95bd2cc527c3_29.second = desired .mustNot) :=
  both_iff check_95bd2cc527c3_29 e
example : tests check_95bd2cc527c3_29 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第八条（节选）　政府统计部门、有关部门应当对统计人员开展专业培训和职业道德教育，提高其综合素质；统计人员所在单位应当支持和保障统计人员定期接受统计继续教育，参加统计专业培训和职业道德教育。
两项义务分句核对
-/
def check_a92d71086f35_8 : Rule :=
  ⟨⟨"政府统计部门、有关部门", .must, "对统计人员开展专业培训和职业道德教育，提高其综合素质"⟩, ⟨"统计人员所在单位", .must, "支持和保障统计人员定期接受统计继续教育，参加统计专业培训和职业道德教育"⟩⟩
theorem rule_a92d71086f35_8 (e : Evidence) :
    review check_a92d71086f35_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a92d71086f35_8.first = .yes ∧ e.happened true check_a92d71086f35_8.first = desired .must) ∧
      (e.applies false check_a92d71086f35_8.second = .yes ∧ e.happened false check_a92d71086f35_8.second = desired .must) :=
  both_iff check_a92d71086f35_8 e
example : tests check_a92d71086f35_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
