import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十三条（节选）　教育行政部门、学校应当将预防犯罪教育纳入学校教学计划和评估体系。教育行政部门应当将预防犯罪教育的工作效果纳入学校年度考核内容。
两项义务分句核对
-/
def check_7fb4ee274020_13 : Rule :=
  ⟨⟨"教育行政部门、学校", .must, "将预防犯罪教育纳入学校教学计划和评估体系"⟩, ⟨"教育行政部门", .must, "将预防犯罪教育的工作效果纳入学校年度考核内容"⟩⟩
theorem rule_7fb4ee274020_13 (e : Evidence) :
    review check_7fb4ee274020_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7fb4ee274020_13.first = .yes ∧ e.happened true check_7fb4ee274020_13.first = desired .must) ∧
      (e.applies false check_7fb4ee274020_13.second = .yes ∧ e.happened false check_7fb4ee274020_13.second = desired .must) :=
  both_iff check_7fb4ee274020_13 e
example : tests check_7fb4ee274020_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十七条（节选）　教育行政部门、学校应当通过举办讲座、座谈、培训等活动，指导教职员工、未成年学生的父母或者其他监护人学习家庭教育和预防未成年人犯罪的相关知识。学校应当建立和完善与未成年人父母或者其他监护人的联系制度，通过家长委员会、家长学校、家长会等家校联系渠道，及时了解、沟通未成年学生的情况；
两项义务分句核对
-/
def check_7fb4ee274020_17 : Rule :=
  ⟨⟨"教育行政部门、学校", .must, "通过举办讲座、座谈、培训等活动，指导教职员工、未成年学生的父母或者其他监护人学习家庭教育和预防未成年人犯罪的相关知识"⟩, ⟨"学校", .must, "建立和完善与未成年人父母或者其他监护人的联系制度，通过家长委员会、家长学校、家长会等家校联系渠道，及时了解、沟通未成年学生的情况"⟩⟩
theorem rule_7fb4ee274020_17 (e : Evidence) :
    review check_7fb4ee274020_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7fb4ee274020_17.first = .yes ∧ e.happened true check_7fb4ee274020_17.first = desired .must) ∧
      (e.applies false check_7fb4ee274020_17.second = .yes ∧ e.happened false check_7fb4ee274020_17.second = desired .must) :=
  both_iff check_7fb4ee274020_17 e
example : tests check_7fb4ee274020_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
