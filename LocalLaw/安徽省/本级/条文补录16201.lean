import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第五条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，发展和改革、教育、科学技术、经济和信息化、财政、人力资源和社会保障、农业农村、商务、文化和旅游、市场监督管理、医疗保障等有关部门在各自职责范围内负责与中医药管理有关的工作。
分句明示机构与承办事项
-/
def check_bf5cddcf6d71_5 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "负责本行政区域内的中医药管理工作，发展和改革、教育、科学技术、经济和信息化、财政、人力资源和社会保障、农业农村、商务、文化和旅游、市场监督管理、医疗保障等有关部门在各自职责范围内负责与中医药管理有关的工作", .responsible⟩
theorem rule_bf5cddcf6d71_5 (e : Evidence) :
    review check_bf5cddcf6d71_5 e = finding check_bf5cddcf6d71_5.role true ↔ e.sameCase = true ∧
    e.identity check_bf5cddcf6d71_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf5cddcf6d71_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf5cddcf6d71_5.office check_bf5cddcf6d71_5.remit = .yes :=
  seen_iff check_bf5cddcf6d71_5 e
example : tests check_bf5cddcf6d71_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十五条（节选）　省人民政府中医药主管部门会同药品监督管理部门制定名老中医经验方目录，并加以应用、推广。
分句明示机构与承办事项
-/
def check_bf5cddcf6d71_35 : Rule :=
  ⟨"省人民政府中医药主管部门", "会同药品监督管理部门制定名老中医经验方目录，并加以应用、推广", .responsible⟩
theorem rule_bf5cddcf6d71_35 (e : Evidence) :
    review check_bf5cddcf6d71_35 e = finding check_bf5cddcf6d71_35.role true ↔ e.sameCase = true ∧
    e.identity check_bf5cddcf6d71_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf5cddcf6d71_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf5cddcf6d71_35.office check_bf5cddcf6d71_35.remit = .yes :=
  seen_iff check_bf5cddcf6d71_35 e
example : tests check_bf5cddcf6d71_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十七条（节选）　代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向主席团报告。
分句明示机构与承办事项
-/
def check_c2c6ff74b783_17 : Rule :=
  ⟨"代表资格审查委员会", "依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向主席团报告", .responsible⟩
theorem rule_c2c6ff74b783_17 (e : Evidence) :
    review check_c2c6ff74b783_17 e = finding check_c2c6ff74b783_17.role true ↔ e.sameCase = true ∧
    e.identity check_c2c6ff74b783_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2c6ff74b783_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2c6ff74b783_17.office check_c2c6ff74b783_17.remit = .yes :=
  seen_iff check_c2c6ff74b783_17 e
example : tests check_c2c6ff74b783_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第三十五条（节选）　省人民政府市场监督管理部门根据国务院反垄断执法机构授权，依照《中华人民共和国反垄断法》的规定，负责有关反价格垄断的执法工作。
分句明示机构与承办事项
-/
def check_5ab207dc2548_35 : Rule :=
  ⟨"省人民政府市场监督管理部门", "根据国务院反垄断执法机构授权，依照《中华人民共和国反垄断法》的规定，负责有关反价格垄断的执法工作", .responsible⟩
theorem rule_5ab207dc2548_35 (e : Evidence) :
    review check_5ab207dc2548_35 e = finding check_5ab207dc2548_35.role true ↔ e.sameCase = true ∧
    e.identity check_5ab207dc2548_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ab207dc2548_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ab207dc2548_35.office check_5ab207dc2548_35.remit = .yes :=
  seen_iff check_5ab207dc2548_35 e
example : tests check_5ab207dc2548_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四条（节选）　县级以上人民政府公安部门按照职责负责本行政区域内公路交通安全管理以及与公路安全保护相关的治安管理工作；
分句明示机构与承办事项
-/
def check_1546c9175fe3_4 : Rule :=
  ⟨"县级以上人民政府公安部门", "按照职责负责本行政区域内公路交通安全管理以及与公路安全保护相关的治安管理工作", .responsible⟩
theorem rule_1546c9175fe3_4 (e : Evidence) :
    review check_1546c9175fe3_4 e = finding check_1546c9175fe3_4.role true ↔ e.sameCase = true ∧
    e.identity check_1546c9175fe3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1546c9175fe3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1546c9175fe3_4.office check_1546c9175fe3_4.remit = .yes :=
  seen_iff check_1546c9175fe3_4 e
example : tests check_1546c9175fe3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第五条（节选）　县级以上人民政府标准化主管部门统一管理本行政区域内的标准化工作。
分句明示机构与承办事项
-/
def check_bf4738d333a2_5 : Rule :=
  ⟨"县级以上人民政府标准化主管部门", "统一管理本行政区域内的标准化工作", .responsible⟩
theorem rule_bf4738d333a2_5 (e : Evidence) :
    review check_bf4738d333a2_5 e = finding check_bf4738d333a2_5.role true ↔ e.sameCase = true ∧
    e.identity check_bf4738d333a2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf4738d333a2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf4738d333a2_5.office check_bf4738d333a2_5.remit = .yes :=
  seen_iff check_bf4738d333a2_5 e
example : tests check_bf4738d333a2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第三条（节选）　县级以上人民政府统计机构依法管理、开展统计工作，实施统计调查。
分句明示机构与承办事项
-/
def check_dcaaf31cb32e_3 : Rule :=
  ⟨"县级以上人民政府统计机构", "依法管理、开展统计工作，实施统计调查", .responsible⟩
theorem rule_dcaaf31cb32e_3 (e : Evidence) :
    review check_dcaaf31cb32e_3 e = finding check_dcaaf31cb32e_3.role true ↔ e.sameCase = true ∧
    e.identity check_dcaaf31cb32e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcaaf31cb32e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcaaf31cb32e_3.office check_dcaaf31cb32e_3.remit = .yes :=
  seen_iff check_dcaaf31cb32e_3 e
example : tests check_dcaaf31cb32e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十八条（节选）　县级以上人民政府公安、卫生健康、医疗保障、教育等部门按照职责分工，对应征公民的思想政治、健康状况、病史和文化程度等信息进行初步核查。
分句明示机构与承办事项
-/
def check_57076d6f3e8a_18 : Rule :=
  ⟨"县级以上人民政府公安、卫生健康、医疗保障、教育等部门", "按照职责分工，对应征公民的思想政治、健康状况、病史和文化程度等信息进行初步核查", .responsible⟩
theorem rule_57076d6f3e8a_18 (e : Evidence) :
    review check_57076d6f3e8a_18 e = finding check_57076d6f3e8a_18.role true ↔ e.sameCase = true ∧
    e.identity check_57076d6f3e8a_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57076d6f3e8a_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57076d6f3e8a_18.office check_57076d6f3e8a_18.remit = .yes :=
  seen_iff check_57076d6f3e8a_18 e
example : tests check_57076d6f3e8a_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十条（节选）　公安消防部门负责防雷设施的消防安全管理，履行质量技术监督、工商管理职责的部门负责生产、流通领域防雷设备器材产品质量的监督管理。
分句明示机构与承办事项
-/
def check_76b96af48ee4_20 : Rule :=
  ⟨"公安消防部门", "负责防雷设施的消防安全管理，履行质量技术监督、工商管理职责的部门负责生产、流通领域防雷设备器材产品质量的监督管理", .responsible⟩
theorem rule_76b96af48ee4_20 (e : Evidence) :
    review check_76b96af48ee4_20 e = finding check_76b96af48ee4_20.role true ↔ e.sameCase = true ∧
    e.identity check_76b96af48ee4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76b96af48ee4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76b96af48ee4_20.office check_76b96af48ee4_20.remit = .yes :=
  seen_iff check_76b96af48ee4_20 e
example : tests check_76b96af48ee4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十二条（节选）　省气象主管机构统筹组织全省气候资源的综合调查和区划工作，提出保护和合理开发利用气候资源的方案和建议，监督检查气候资源保护工作；
分句明示机构与承办事项
-/
def check_76b96af48ee4_22 : Rule :=
  ⟨"省气象主管机构", "统筹组织全省气候资源的综合调查和区划工作，提出保护和合理开发利用气候资源的方案和建议，监督检查气候资源保护工作", .responsible⟩
theorem rule_76b96af48ee4_22 (e : Evidence) :
    review check_76b96af48ee4_22 e = finding check_76b96af48ee4_22.role true ↔ e.sameCase = true ∧
    e.identity check_76b96af48ee4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76b96af48ee4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76b96af48ee4_22.office check_76b96af48ee4_22.remit = .yes :=
  seen_iff check_76b96af48ee4_22 e
example : tests check_76b96af48ee4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十六条（节选）　消防救援机构统一组织和指挥火灾现场扑救。
分句明示机构与承办事项
-/
def check_797aea3f5e44_56 : Rule :=
  ⟨"消防救援机构", "统一组织和指挥火灾现场扑救", .responsible⟩
theorem rule_797aea3f5e44_56 (e : Evidence) :
    review check_797aea3f5e44_56 e = finding check_797aea3f5e44_56.role true ↔ e.sameCase = true ∧
    e.identity check_797aea3f5e44_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_797aea3f5e44_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_797aea3f5e44_56.office check_797aea3f5e44_56.remit = .yes :=
  seen_iff check_797aea3f5e44_56 e
example : tests check_797aea3f5e44_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责畜产品市场经营的监督管理活动。
分句明示机构与承办事项
-/
def check_5bf7acbd44e9_5 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "负责畜产品市场经营的监督管理活动", .responsible⟩
theorem rule_5bf7acbd44e9_5 (e : Evidence) :
    review check_5bf7acbd44e9_5 e = finding check_5bf7acbd44e9_5.role true ↔ e.sameCase = true ∧
    e.identity check_5bf7acbd44e9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5bf7acbd44e9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5bf7acbd44e9_5.office check_5bf7acbd44e9_5.remit = .yes :=
  seen_iff check_5bf7acbd44e9_5 e
example : tests check_5bf7acbd44e9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第五条（节选）　财政部门按照行政区域对会计事项实施监督；
分句明示机构与承办事项
-/
def check_76ddd516d4d6_5 : Rule :=
  ⟨"财政部门", "按照行政区域对会计事项实施监督", .responsible⟩
theorem rule_76ddd516d4d6_5 (e : Evidence) :
    review check_76ddd516d4d6_5 e = finding check_76ddd516d4d6_5.role true ↔ e.sameCase = true ∧
    e.identity check_76ddd516d4d6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76ddd516d4d6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76ddd516d4d6_5.office check_76ddd516d4d6_5.remit = .yes :=
  seen_iff check_76ddd516d4d6_5 e
example : tests check_76ddd516d4d6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十八条（节选）　省人民政府交通运输主管部门在本级人民政府领导下，负责指导全省出租汽车管理工作。
分句明示机构与承办事项
-/
def check_36842c2a0965_18 : Rule :=
  ⟨"省人民政府交通运输主管部门在本级人民政府", "领导下，负责指导全省出租汽车管理工作", .responsible⟩
theorem rule_36842c2a0965_18 (e : Evidence) :
    review check_36842c2a0965_18 e = finding check_36842c2a0965_18.role true ↔ e.sameCase = true ∧
    e.identity check_36842c2a0965_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36842c2a0965_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36842c2a0965_18.office check_36842c2a0965_18.remit = .yes :=
  seen_iff check_36842c2a0965_18 e
example : tests check_36842c2a0965_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四条（节选）　各级人民代表大会审查本级总预算草案和本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_b59635758246_4 : Rule :=
  ⟨"各级人民代表大会", "审查本级总预算草案和本级总预算执行情况的报告", .responsible⟩
theorem rule_b59635758246_4 (e : Evidence) :
    review check_b59635758246_4 e = finding check_b59635758246_4.role true ↔ e.sameCase = true ∧
    e.identity check_b59635758246_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b59635758246_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b59635758246_4.office check_b59635758246_4.remit = .yes :=
  seen_iff check_b59635758246_4 e
example : tests check_b59635758246_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
