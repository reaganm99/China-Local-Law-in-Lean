import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十四条（节选）　市、县（市、区）教育、卫生健康主管部门应当坚持政府主导、学校主体、医教协同、家校联动、学生参与，依据各自职责组织开展儿童近视、龋齿校园普查和综合防控，普及科学用眼护眼和口腔卫生保健知识，提升儿童视力和口腔健康水平。学校、幼儿园、托育机构应当营造良好的教学视觉环境，规范电子教学产品应用，引导儿童合理使用电子产品。
两项义务分句核对
-/
def check_004aaa24975e_14 : Rule :=
  ⟨⟨"市、县（市、区）教育、卫生健康主管部门", .must, "坚持政府主导、学校主体、医教协同、家校联动、学生参与，依据各自职责组织开展儿童近视、龋齿校园普查和综合防控，普及科学用眼护眼和口腔卫生保健知识，提升儿童视力和口腔健康水平"⟩, ⟨"学校、幼儿园、托育机构", .must, "营造良好的教学视觉环境，规范电子教学产品应用，引导儿童合理使用电子产品"⟩⟩
theorem rule_004aaa24975e_14 (e : Evidence) :
    review check_004aaa24975e_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_004aaa24975e_14.first = .yes ∧ e.happened true check_004aaa24975e_14.first = desired .must) ∧
      (e.applies false check_004aaa24975e_14.second = .yes ∧ e.happened false check_004aaa24975e_14.second = desired .must) :=
  both_iff check_004aaa24975e_14 e
example : tests check_004aaa24975e_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十二条（节选）　儿童的父母或者其他监护人应当承担家庭教育的主体责任，树立正确的家庭教育理念，加强亲情陪伴，关注儿童的生活、学习和心理健康状况，用客观、全面和发展的眼光评价儿童，用科学的方式方法鼓励引导儿童成长成才。儿童的父母或者其他监护人、学校应当协同配合，合理安排儿童的学习时间、强度，保障其休息、娱乐和体育锻炼的时间。
两项义务分句核对
-/
def check_004aaa24975e_22 : Rule :=
  ⟨⟨"儿童的父母或者其他监护人", .must, "承担家庭教育的主体责任，树立正确的家庭教育理念，加强亲情陪伴，关注儿童的生活、学习和心理健康状况，用客观、全面和发展的眼光评价儿童，用科学的方式方法鼓励引导儿童成长成才"⟩, ⟨"儿童的父母或者其他监护人、学校", .must, "协同配合，合理安排儿童的学习时间、强度，保障其休息、娱乐和体育锻炼的时间"⟩⟩
theorem rule_004aaa24975e_22 (e : Evidence) :
    review check_004aaa24975e_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_004aaa24975e_22.first = .yes ∧ e.happened true check_004aaa24975e_22.first = desired .must) ∧
      (e.applies false check_004aaa24975e_22.second = .yes ∧ e.happened false check_004aaa24975e_22.second = desired .must) :=
  both_iff check_004aaa24975e_22 e
example : tests check_004aaa24975e_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十九条（节选）　全民阅读设施设立主体和管理单位应当加强无障碍设施建设,并为残障人士提供便利服务。残疾人服务机构应当为残疾人提供阅读服务或者阅读便利。
两项义务分句核对
-/
def check_880459fb8959_29 : Rule :=
  ⟨⟨"全民阅读设施设立主体和管理单位", .must, "加强无障碍设施建设,并为残障人士提供便利服务"⟩, ⟨"残疾人服务机构", .must, "为残疾人提供阅读服务或者阅读便利"⟩⟩
theorem rule_880459fb8959_29 (e : Evidence) :
    review check_880459fb8959_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_880459fb8959_29.first = .yes ∧ e.happened true check_880459fb8959_29.first = desired .must) ∧
      (e.applies false check_880459fb8959_29.second = .yes ∧ e.happened false check_880459fb8959_29.second = desired .must) :=
  both_iff check_880459fb8959_29 e
example : tests check_880459fb8959_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十六条（节选）　居家养老服务机构应当规范服务，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等，不得利用居家养老服务设施从事与居家养老服务无关的活动。
先义务后禁止分句核对
-/
def check_bbae76bc49ab_26 : Rule :=
  ⟨⟨"居家养老服务机构", .must, "规范服务，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等"⟩, ⟨"居家养老服务机构", .mustNot, "利用居家养老服务设施从事与居家养老服务无关的活动"⟩⟩
theorem rule_bbae76bc49ab_26 (e : Evidence) :
    review check_bbae76bc49ab_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bbae76bc49ab_26.first = .yes ∧ e.happened true check_bbae76bc49ab_26.first = desired .must) ∧
      (e.applies false check_bbae76bc49ab_26.second = .yes ∧ e.happened false check_bbae76bc49ab_26.second = desired .mustNot) :=
  both_iff check_bbae76bc49ab_26 e
example : tests check_bbae76bc49ab_26 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
