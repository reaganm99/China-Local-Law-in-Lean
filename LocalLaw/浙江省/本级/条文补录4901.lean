import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第三十八条（节选）　学生父母或者其他法定监护人应当创造良好、和睦的家庭环境，依法履行监护职责，保障学生在非学校教育教学活动期间的人身安全，并配合学校落实有关安全管理制度和安全保护措施。学生父母或者其他法定监护人应当学习家庭教育知识，正确履行家庭教育职责，配合学校实施素质教育，促进学生全面、健康发展。
两项义务分句核对
-/
def check_741d521c1464_38 : Rule :=
  ⟨⟨"学生父母或者其他法定监护人", .must, "创造良好、和睦的家庭环境，依法履行监护职责，保障学生在非学校教育教学活动期间的人身安全，并配合学校落实有关安全管理制度和安全保护措施"⟩, ⟨"学生父母或者其他法定监护人", .must, "学习家庭教育知识，正确履行家庭教育职责，配合学校实施素质教育，促进学生全面、健康发展"⟩⟩
theorem rule_741d521c1464_38 (e : Evidence) :
    review check_741d521c1464_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_741d521c1464_38.first = .yes ∧ e.happened true check_741d521c1464_38.first = desired .must) ∧
      (e.applies false check_741d521c1464_38.second = .yes ∧ e.happened false check_741d521c1464_38.second = desired .must) :=
  both_iff check_741d521c1464_38 e
example : tests check_741d521c1464_38 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第六条（节选）　省和设区的市、县（市、区）人民代表大会常务委员会应当为代表建议、批评和意见工作提供必要条件。全省各级机关、组织和企业事业单位应当为代表建议、批评和意见工作提供便利。
两项义务分句核对
-/
def check_79caa0aa885c_6 : Rule :=
  ⟨⟨"省和设区的市、县（市、区）人民代表大会常务委员会", .must, "为代表建议、批评和意见工作提供必要条件"⟩, ⟨"全省各级机关、组织和企业事业单位", .must, "为代表建议、批评和意见工作提供便利"⟩⟩
theorem rule_79caa0aa885c_6 (e : Evidence) :
    review check_79caa0aa885c_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_79caa0aa885c_6.first = .yes ∧ e.happened true check_79caa0aa885c_6.first = desired .must) ∧
      (e.applies false check_79caa0aa885c_6.second = .yes ∧ e.happened false check_79caa0aa885c_6.second = desired .must) :=
  both_iff check_79caa0aa885c_6 e
example : tests check_79caa0aa885c_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体应当根据各自工作对象的特点，结合工作实际，组织开展红色资源保护传承工作。行业协会、商会等社会组织应当支持、指导会员参与红色资源保护传承工作。
两项义务分句核对
-/
def check_a0a93f3d2fce_11 : Rule :=
  ⟨⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体", .must, "根据各自工作对象的特点，结合工作实际，组织开展红色资源保护传承工作"⟩, ⟨"行业协会、商会等社会组织", .must, "支持、指导会员参与红色资源保护传承工作"⟩⟩
theorem rule_a0a93f3d2fce_11 (e : Evidence) :
    review check_a0a93f3d2fce_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a0a93f3d2fce_11.first = .yes ∧ e.happened true check_a0a93f3d2fce_11.first = desired .must) ∧
      (e.applies false check_a0a93f3d2fce_11.second = .yes ∧ e.happened false check_a0a93f3d2fce_11.second = desired .must) :=
  both_iff check_a0a93f3d2fce_11 e
example : tests check_a0a93f3d2fce_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十六条（节选）　教育主管部门应当将红色资源传承融入思想道德、文化知识、社会实践等教育教学内容。学校应当利用红色资源有针对性地开展教育教学活动，组织学生参观重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所，开展革命传统教育和爱国主义教育。
两项义务分句核对
-/
def check_a0a93f3d2fce_36 : Rule :=
  ⟨⟨"教育主管部门", .must, "将红色资源传承融入思想道德、文化知识、社会实践等教育教学内容"⟩, ⟨"学校", .must, "利用红色资源有针对性地开展教育教学活动，组织学生参观重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所，开展革命传统教育和爱国主义教育"⟩⟩
theorem rule_a0a93f3d2fce_36 (e : Evidence) :
    review check_a0a93f3d2fce_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a0a93f3d2fce_36.first = .yes ∧ e.happened true check_a0a93f3d2fce_36.first = desired .must) ∧
      (e.applies false check_a0a93f3d2fce_36.second = .yes ∧ e.happened false check_a0a93f3d2fce_36.second = desired .must) :=
  both_iff check_a0a93f3d2fce_36 e
example : tests check_a0a93f3d2fce_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第九条（节选）　包车客运（包括非定线旅游客运,下同）经营者应当持包车合同，按照约定的车辆、时间、起讫地和线路营运，不得招揽包车合同以外的旅客乘车。
先义务后禁止分句核对
-/
def check_d5b278273081_9 : Rule :=
  ⟨⟨"包车客运（包括非定线旅游客运,下同）经营者", .must, "持包车合同，按照约定的车辆、时间、起讫地和线路营运"⟩, ⟨"包车客运（包括非定线旅游客运,下同）经营者", .mustNot, "招揽包车合同以外的旅客乘车"⟩⟩
theorem rule_d5b278273081_9 (e : Evidence) :
    review check_d5b278273081_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d5b278273081_9.first = .yes ∧ e.happened true check_d5b278273081_9.first = desired .must) ∧
      (e.applies false check_d5b278273081_9.second = .yes ∧ e.happened false check_d5b278273081_9.second = desired .mustNot) :=
  both_iff check_d5b278273081_9 e
example : tests check_d5b278273081_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
