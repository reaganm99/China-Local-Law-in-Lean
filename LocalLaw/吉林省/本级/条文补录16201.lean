import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门依据国家有关规定，对发展中医药事业做出显著成绩的单位和个人给予表彰、奖励。
分句明示机构与承办事项
-/
def check_e13ee705a9d1_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依据国家有关规定，对发展中医药事业做出显著成绩的单位和个人给予表彰、奖励", .responsible⟩
theorem rule_e13ee705a9d1_47 (e : Evidence) :
    review check_e13ee705a9d1_47 e = finding check_e13ee705a9d1_47.role true ↔ e.sameCase = true ∧
    e.identity check_e13ee705a9d1_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e13ee705a9d1_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e13ee705a9d1_47.office check_e13ee705a9d1_47.remit = .yes :=
  seen_iff check_e13ee705a9d1_47 e
example : tests check_e13ee705a9d1_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十四条（节选）　乡镇人民代表大会代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向本级人民代表大会主席团报告。
分句明示机构与承办事项
-/
def check_337714c0de42_34 : Rule :=
  ⟨"乡镇人民代表大会代表资格审查委员会", "依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向本级人民代表大会主席团报告", .responsible⟩
theorem rule_337714c0de42_34 (e : Evidence) :
    review check_337714c0de42_34 e = finding check_337714c0de42_34.role true ↔ e.sameCase = true ∧
    e.identity check_337714c0de42_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_337714c0de42_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_337714c0de42_34.office check_337714c0de42_34.remit = .yes :=
  seen_iff check_337714c0de42_34 e
example : tests check_337714c0de42_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十四条（节选）　交通运输主管部门负责养护资金支出的监督。
分句明示机构与承办事项
-/
def check_7a7bb120f123_54 : Rule :=
  ⟨"交通运输主管部门", "负责养护资金支出的监督", .responsible⟩
theorem rule_7a7bb120f123_54 (e : Evidence) :
    review check_7a7bb120f123_54 e = finding check_7a7bb120f123_54.role true ↔ e.sameCase = true ∧
    e.identity check_7a7bb120f123_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a7bb120f123_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a7bb120f123_54.office check_7a7bb120f123_54.remit = .yes :=
  seen_iff check_7a7bb120f123_54 e
example : tests check_7a7bb120f123_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第八条（节选）　县级以上人民政府水行政主管部门统一管理本行政区域内的农村水利工作。
分句明示机构与承办事项
-/
def check_0499cfb75e65_8 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "统一管理本行政区域内的农村水利工作", .responsible⟩
theorem rule_0499cfb75e65_8 (e : Evidence) :
    review check_0499cfb75e65_8 e = finding check_0499cfb75e65_8.role true ↔ e.sameCase = true ∧
    e.identity check_0499cfb75e65_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0499cfb75e65_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0499cfb75e65_8.office check_0499cfb75e65_8.remit = .yes :=
  seen_iff check_0499cfb75e65_8 e
example : tests check_0499cfb75e65_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第六条（节选）　村民委员会协助乡、民族乡、镇的人民政府开展工作。
分句明示机构与承办事项
-/
def check_0b03233960e6_6 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇的人民政府开展工作", .responsible⟩
theorem rule_0b03233960e6_6 (e : Evidence) :
    review check_0b03233960e6_6 e = finding check_0b03233960e6_6.role true ↔ e.sameCase = true ∧
    e.identity check_0b03233960e6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b03233960e6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b03233960e6_6.office check_0b03233960e6_6.remit = .yes :=
  seen_iff check_0b03233960e6_6 e
example : tests check_0b03233960e6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十四条（节选）　省人民政府设立民族乡（镇）补助费，每个民族乡（镇）补助费每年不低于二十五万元，用于民族文化、教育、医疗等社会事业的发展，并随着经济发展和财政收入的增长逐步增加。
分句明示机构与承办事项
-/
def check_a412bed22c86_14 : Rule :=
  ⟨"省人民政府", "设立民族乡（镇）补助费，每个民族乡（镇）补助费每年不低于二十五万元，用于民族文化、教育、医疗等社会事业的发展，并随着经济发展和财政收入的增长逐步增加", .responsible⟩
theorem rule_a412bed22c86_14 (e : Evidence) :
    review check_a412bed22c86_14 e = finding check_a412bed22c86_14.role true ↔ e.sameCase = true ∧
    e.identity check_a412bed22c86_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a412bed22c86_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a412bed22c86_14.office check_a412bed22c86_14.remit = .yes :=
  seen_iff check_a412bed22c86_14 e
example : tests check_a412bed22c86_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第五条（节选）　县级以上人民政府林业主管部门负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_016e878c4211_5 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_016e878c4211_5 (e : Evidence) :
    review check_016e878c4211_5 e = finding check_016e878c4211_5.role true ↔ e.sameCase = true ∧
    e.identity check_016e878c4211_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_016e878c4211_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_016e878c4211_5.office check_016e878c4211_5.remit = .yes :=
  seen_iff check_016e878c4211_5 e
example : tests check_016e878c4211_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第十四条（节选）　省人民政府测绘地理信息主管部门负责统筹全省使用财政资金购置卫星遥感资料、进行航空摄影工作，编制全省卫星遥感资料购置与航空摄影计划，并组织实施和提供公共服务。
分句明示机构与承办事项
-/
def check_6d08c8f9923f_14 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门", "负责统筹全省使用财政资金购置卫星遥感资料、进行航空摄影工作，编制全省卫星遥感资料购置与航空摄影计划，并组织实施和提供公共服务", .responsible⟩
theorem rule_6d08c8f9923f_14 (e : Evidence) :
    review check_6d08c8f9923f_14 e = finding check_6d08c8f9923f_14.role true ↔ e.sameCase = true ∧
    e.identity check_6d08c8f9923f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d08c8f9923f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d08c8f9923f_14.office check_6d08c8f9923f_14.remit = .yes :=
  seen_iff check_6d08c8f9923f_14 e
example : tests check_6d08c8f9923f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十三条（节选）　县级以上人民政府统计机构负责对本行政区域内实施统计法律、法规和统计制度的监督检查，依法查处本行政区域内统计造假、弄虚作假等统计违法行为。
分句明示机构与承办事项
-/
def check_b0296096f321_33 : Rule :=
  ⟨"县级以上人民政府统计机构", "负责对本行政区域内实施统计法律、法规和统计制度的监督检查，依法查处本行政区域内统计造假、弄虚作假等统计违法行为", .responsible⟩
theorem rule_b0296096f321_33 (e : Evidence) :
    review check_b0296096f321_33 e = finding check_b0296096f321_33.role true ↔ e.sameCase = true ∧
    e.identity check_b0296096f321_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0296096f321_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0296096f321_33.office check_b0296096f321_33.remit = .yes :=
  seen_iff check_b0296096f321_33 e
example : tests check_b0296096f321_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第四十二条（节选）　省人民政府根据本行政区域的艾滋病防治工作需要和艾滋病流行趋势，确定与艾滋病防治相关的项目，并保障项目的实施经费；
分句明示机构与承办事项
-/
def check_5bf8b144e547_42 : Rule :=
  ⟨"省人民政府", "根据本行政区域的艾滋病防治工作需要和艾滋病流行趋势，确定与艾滋病防治相关的项目，并保障项目的实施经费", .responsible⟩
theorem rule_5bf8b144e547_42 (e : Evidence) :
    review check_5bf8b144e547_42 e = finding check_5bf8b144e547_42.role true ↔ e.sameCase = true ∧
    e.identity check_5bf8b144e547_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5bf8b144e547_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5bf8b144e547_42.office check_5bf8b144e547_42.remit = .yes :=
  seen_iff check_5bf8b144e547_42 e
example : tests check_5bf8b144e547_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的药品监督管理工作负责，统一领导、组织、协调本行政区域内的药品监督管理工作以及药品安全突发事件应对工作，建立健全药品监督管理工作机制和信息共享机制。
分句明示机构与承办事项
-/
def check_2ec210b2fe84_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的药品监督管理工作负责，统一领导、组织、协调本行政区域内的药品监督管理工作以及药品安全突发事件应对工作，建立健全药品监督管理工作机制和信息共享机制", .responsible⟩
theorem rule_2ec210b2fe84_4 (e : Evidence) :
    review check_2ec210b2fe84_4 e = finding check_2ec210b2fe84_4.role true ↔ e.sameCase = true ∧
    e.identity check_2ec210b2fe84_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ec210b2fe84_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ec210b2fe84_4.office check_2ec210b2fe84_4.remit = .yes :=
  seen_iff check_2ec210b2fe84_4 e
example : tests check_2ec210b2fe84_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第四条（节选）　县级以上人民政府对本行政区域内陆生野生动物保护工作负责。
分句明示机构与承办事项
-/
def check_47e0ed5558c2_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内陆生野生动物保护工作负责", .responsible⟩
theorem rule_47e0ed5558c2_4 (e : Evidence) :
    review check_47e0ed5558c2_4 e = finding check_47e0ed5558c2_4.role true ↔ e.sameCase = true ∧
    e.identity check_47e0ed5558c2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47e0ed5558c2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47e0ed5558c2_4.office check_47e0ed5558c2_4.remit = .yes :=
  seen_iff check_47e0ed5558c2_4 e
example : tests check_47e0ed5558c2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
