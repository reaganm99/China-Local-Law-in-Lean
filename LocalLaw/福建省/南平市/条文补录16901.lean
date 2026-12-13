import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十七条（节选）　市、县（市、区）防汛指挥机构应当加强对城市防洪排涝工作的指导和监督：（一）指导有关部门制定城市防洪排涝应急预案；（二）指导和监督有关部门开展城市洪涝灾害隐患排查和整治除险活动，疏通城市排水管网，清除河道、湖泊管理和保护范围内阻碍行洪的障碍物，排除城市防洪排涝工程设施存在的各种安全隐患；
按共同前提逐项核对前两项归属
-/
def check_1d6a08926a99_27 : Rule :=
  ⟨"市、县（市、区）防汛指挥机构应当加强对城市防洪排涝工作的指导和监督", .member, "指导有关部门制定城市防洪排涝应急预案", "指导和监督有关部门开展城市洪涝灾害隐患排查和整治除险活动，疏通城市排水管网，清除河道、湖泊管理和保护范围内阻碍行洪的障碍物，排除城市防洪排涝工程设施存在的各种安全隐患"⟩
theorem rule_1d6a08926a99_27 (e : Evidence) (i : Position) :
    review check_1d6a08926a99_27 e i = .listed ↔
    e.applies check_1d6a08926a99_27 i (words check_1d6a08926a99_27 i) = .yes ∧
    e.fact check_1d6a08926a99_27 i (words check_1d6a08926a99_27 i) = .yes :=
  positive_iff check_1d6a08926a99_27 e i
example : tests check_1d6a08926a99_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当采取措施，推动廊桥文化传播和传统营造技艺传承：（一）鼓励以多种形式做好廊桥文化遗产的挖掘、整理、阐释和传播，鼓励开展廊桥文化对外交流，支持与周边地区联合申报世界文化遗产；（二）支持与廊桥保护相关的传统工匠的培养、传统工艺的传承、传统材料的生产，加强传统工匠专业培训和职业技能认定；
按共同前提逐项核对前两项归属
-/
def check_9abaa1212eef_21 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取措施，推动廊桥文化传播和传统营造技艺传承", .member, "鼓励以多种形式做好廊桥文化遗产的挖掘、整理、阐释和传播，鼓励开展廊桥文化对外交流，支持与周边地区联合申报世界文化遗产", "支持与廊桥保护相关的传统工匠的培养、传统工艺的传承、传统材料的生产，加强传统工匠专业培训和职业技能认定"⟩
theorem rule_9abaa1212eef_21 (e : Evidence) (i : Position) :
    review check_9abaa1212eef_21 e i = .listed ↔
    e.applies check_9abaa1212eef_21 i (words check_9abaa1212eef_21 i) = .yes ∧
    e.fact check_9abaa1212eef_21 i (words check_9abaa1212eef_21 i) = .yes :=
  positive_iff check_9abaa1212eef_21 e i
example : tests check_9abaa1212eef_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对海绵城市建设管理工作的支持和保障：（一）加强人才队伍建设，开展业务培训、技术交流等活动；（二）统筹安排海绵城市建设资金和海绵城市设施运营维护费用，鼓励引导社会资本参与海绵城市项目建设及运营管理；
按共同前提逐项核对前两项归属
-/
def check_fe51e9f285c0_6 : Rule :=
  ⟨"市、县（市、区）人民政府应当加强对海绵城市建设管理工作的支持和保障", .member, "加强人才队伍建设，开展业务培训、技术交流等活动", "统筹安排海绵城市建设资金和海绵城市设施运营维护费用，鼓励引导社会资本参与海绵城市项目建设及运营管理"⟩
theorem rule_fe51e9f285c0_6 (e : Evidence) (i : Position) :
    review check_fe51e9f285c0_6 e i = .listed ↔
    e.applies check_fe51e9f285c0_6 i (words check_fe51e9f285c0_6 i) = .yes ∧
    e.fact check_fe51e9f285c0_6 i (words check_fe51e9f285c0_6 i) = .yes :=
  positive_iff check_fe51e9f285c0_6 e i
example : tests check_fe51e9f285c0_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
