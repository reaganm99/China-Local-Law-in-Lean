import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二条（节选）　产业园区的范围按照《国务院关于同意设立中国—马来西亚钦州产业园区的批复》和自治区人民政府批复的产业园区总体规划执行。
明示办理依据和办理记录
-/
def check_d28d182bb973_2 : Rule :=
  ⟨"产业园区的范围", .standard, "按照《国务院关于同意设立中国—马来西亚钦州产业园区的批复》和自治区人民政府批复的产业园区总体规划", "执行"⟩
theorem rule_d28d182bb973_2 (e : Evidence) :
    review check_d28d182bb973_2 e = .recorded ↔ e.scope check_d28d182bb973_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d28d182bb973_2 e = .yes ∧ e.record check_d28d182bb973_2.action = .yes ∧
      e.follows check_d28d182bb973_2.basis check_d28d182bb973_2.action = .yes :=
  recorded_iff check_d28d182bb973_2 e
example : tests check_d28d182bb973_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十四条（节选）　负面清单之外的领域，按照内外资一致的原则实施管理。
明示办理依据和办理记录
-/
def check_2448ebc1a6ee_24 : Rule :=
  ⟨"负面清单之外的领域，", .standard, "按照内外资一致的原则", "实施管理"⟩
theorem rule_2448ebc1a6ee_24 (e : Evidence) :
    review check_2448ebc1a6ee_24 e = .recorded ↔ e.scope check_2448ebc1a6ee_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2448ebc1a6ee_24 e = .yes ∧ e.record check_2448ebc1a6ee_24.action = .yes ∧
      e.follows check_2448ebc1a6ee_24.basis check_2448ebc1a6ee_24.action = .yes :=
  recorded_iff check_2448ebc1a6ee_24 e
example : tests check_2448ebc1a6ee_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十六条（节选）　乡、民族乡、镇人民代表大会代表根据主席团的安排听取本级人民政府情况通报，开展调研和视察。
所据情况和办理记录
-/
def check_d4a1151fe19d_46 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", .circumstance, "根据主席团的安排听取本级人民政府情况", "通报，开展调研和视察"⟩
theorem rule_d4a1151fe19d_46 (e : Evidence) :
    review check_d4a1151fe19d_46 e = .recorded ↔ e.scope check_d4a1151fe19d_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4a1151fe19d_46 e = .yes ∧ e.record check_d4a1151fe19d_46.action = .yes ∧
      e.follows check_d4a1151fe19d_46.basis check_d4a1151fe19d_46.action = .yes :=
  recorded_iff check_d4a1151fe19d_46 e
example : tests check_d4a1151fe19d_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十八条（节选）　乡、民族乡、镇人民代表大会代表出席人民代表大会会议和参加闭会期间代表活动，根据需要给予往返旅费和必要的物质上便利或者补贴。
所据情况和办理记录
-/
def check_d4a1151fe19d_48 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表出席人民代表大会会议和参加闭会期间代表活动，", .circumstance, "根据需要", "给予往返旅费和必要的物质上便利或者补贴"⟩
theorem rule_d4a1151fe19d_48 (e : Evidence) :
    review check_d4a1151fe19d_48 e = .recorded ↔ e.scope check_d4a1151fe19d_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4a1151fe19d_48 e = .yes ∧ e.record check_d4a1151fe19d_48.action = .yes ∧
      e.follows check_d4a1151fe19d_48.basis check_d4a1151fe19d_48.action = .yes :=
  recorded_iff check_d4a1151fe19d_48 e
example : tests check_d4a1151fe19d_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第七条（节选）　常委会根据需要召开代表座谈会，围绕人大工作、民主法治建设、经济社会发展、铸牢中华民族共同体意识等方面确定议题，听取代表的意见建议，并做好代表意见建议整理、交办和研究处理情况通报反馈等工作。
所据情况和办理记录
-/
def check_254c8ffc1a27_7 : Rule :=
  ⟨"常委会", .circumstance, "根据需要", "召开代表座谈会，围绕人大工作、民主法治建设、经济社会发展、铸牢中华民族共同体意识等方面确定议题，听取代表的意见建议，并做好代表意见建议整理、交办和研究处理情况通报反馈等工作"⟩
theorem rule_254c8ffc1a27_7 (e : Evidence) :
    review check_254c8ffc1a27_7 e = .recorded ↔ e.scope check_254c8ffc1a27_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_254c8ffc1a27_7 e = .yes ∧ e.record check_254c8ffc1a27_7.action = .yes ∧
      e.follows check_254c8ffc1a27_7.basis check_254c8ffc1a27_7.action = .yes :=
  recorded_iff check_254c8ffc1a27_7 e
example : tests check_254c8ffc1a27_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第八条（节选）　县级以上人民政府及人力资源和社会保障等有关部门依照各自法定职责，对企业民主管理工作进行指导、检查和监督。
授权范围和办理记录
-/
def check_b25e711425e5_8 : Rule :=
  ⟨"县级以上人民政府及人力资源和社会保障等有关部门", .authorization, "依照各自法定职责", "对企业民主管理工作进行指导、检查和监督"⟩
theorem rule_b25e711425e5_8 (e : Evidence) :
    review check_b25e711425e5_8 e = .recorded ↔ e.scope check_b25e711425e5_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b25e711425e5_8 e = .yes ∧ e.record check_b25e711425e5_8.action = .yes ∧
      e.follows check_b25e711425e5_8.basis check_b25e711425e5_8.action = .yes :=
  recorded_iff check_b25e711425e5_8 e
example : tests check_b25e711425e5_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第七条（节选）　县级以上人民政府农业、林业、畜牧业、渔业、土地、水利等有关行政主管部门，依照各自法定职责对本行政区域的农业环境保护工作实施监督管理。
授权范围和办理记录
-/
def check_38c2bb4ab0e1_7 : Rule :=
  ⟨"县级以上人民政府农业、林业、畜牧业、渔业、土地、水利等有关行政主管部门，", .authorization, "依照各自法定职责", "对本行政区域的农业环境保护工作实施监督管理"⟩
theorem rule_38c2bb4ab0e1_7 (e : Evidence) :
    review check_38c2bb4ab0e1_7 e = .recorded ↔ e.scope check_38c2bb4ab0e1_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_38c2bb4ab0e1_7 e = .yes ∧ e.record check_38c2bb4ab0e1_7.action = .yes ∧
      e.follows check_38c2bb4ab0e1_7.basis check_38c2bb4ab0e1_7.action = .yes :=
  recorded_iff check_38c2bb4ab0e1_7 e
example : tests check_38c2bb4ab0e1_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第五条（节选）　县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下简称相关专工委），按照各自职责，负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_e2d3e0481cbb_5 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下简称相关专工委），", .authorization, "按照各自职责", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_e2d3e0481cbb_5 (e : Evidence) :
    review check_e2d3e0481cbb_5 e = .recorded ↔ e.scope check_e2d3e0481cbb_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e2d3e0481cbb_5 e = .yes ∧ e.record check_e2d3e0481cbb_5.action = .yes ∧
      e.follows check_e2d3e0481cbb_5.basis check_e2d3e0481cbb_5.action = .yes :=
  recorded_iff check_e2d3e0481cbb_5 e
example : tests check_e2d3e0481cbb_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十五条（节选）　人民代表大会常务委员会对提请讨论、决定的重大事项，根据具体情况作出决议、决定或者提出审议意见。
所据情况和办理记录
-/
def check_d16c39584e59_15 : Rule :=
  ⟨"人民代表大会常务委员会对提请讨论、决定的重大事项，", .circumstance, "根据具体情况", "作出决议、决定或者提出审议意见"⟩
theorem rule_d16c39584e59_15 (e : Evidence) :
    review check_d16c39584e59_15 e = .recorded ↔ e.scope check_d16c39584e59_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d16c39584e59_15 e = .yes ∧ e.record check_d16c39584e59_15.action = .yes ∧
      e.follows check_d16c39584e59_15.basis check_d16c39584e59_15.action = .yes :=
  recorded_iff check_d16c39584e59_15 e
example : tests check_d16c39584e59_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第八条（节选）　自治区按照国家规定建立国土空间规划体系，不另设其他空间规划。
明示办理依据和办理记录
-/
def check_0cca74435909_8 : Rule :=
  ⟨"自治区", .standard, "按照国家规定", "建立国土空间规划体系，不另设其他空间规划"⟩
theorem rule_0cca74435909_8 (e : Evidence) :
    review check_0cca74435909_8 e = .recorded ↔ e.scope check_0cca74435909_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0cca74435909_8 e = .yes ∧ e.record check_0cca74435909_8.action = .yes ∧
      e.follows check_0cca74435909_8.basis check_0cca74435909_8.action = .yes :=
  recorded_iff check_0cca74435909_8 e
example : tests check_0cca74435909_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第七条（节选）　县级以上人民政府发展改革、自然资源、市场监督管理等有关部门按照各自的职责分工，做好房地产开发经营的管理工作。
授权范围和办理记录
-/
def check_9dd09d1d19e5_7 : Rule :=
  ⟨"县级以上人民政府发展改革、自然资源、市场监督管理等有关部门", .authorization, "按照各自的职责分工", "做好房地产开发经营的管理工作"⟩
theorem rule_9dd09d1d19e5_7 (e : Evidence) :
    review check_9dd09d1d19e5_7 e = .recorded ↔ e.scope check_9dd09d1d19e5_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9dd09d1d19e5_7 e = .yes ∧ e.record check_9dd09d1d19e5_7.action = .yes ∧
      e.follows check_9dd09d1d19e5_7.basis check_9dd09d1d19e5_7.action = .yes :=
  recorded_iff check_9dd09d1d19e5_7 e
example : tests check_9dd09d1d19e5_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十九条（节选）　对易腐烂、变质或者不易保管的物品，城市管理综合执法部门按照本条例第二十七条第二款的规定处理。
明示办理依据和办理记录
-/
def check_168518b7c9d2_29 : Rule :=
  ⟨"对易腐烂、变质或者不易保管的物品，城市管理综合执法部门", .standard, "按照本条例第二十七条第二款的规定", "处理"⟩
theorem rule_168518b7c9d2_29 (e : Evidence) :
    review check_168518b7c9d2_29 e = .recorded ↔ e.scope check_168518b7c9d2_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_168518b7c9d2_29 e = .yes ∧ e.record check_168518b7c9d2_29.action = .yes ∧
      e.follows check_168518b7c9d2_29.basis check_168518b7c9d2_29.action = .yes :=
  recorded_iff check_168518b7c9d2_29 e
example : tests check_168518b7c9d2_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第八条（节选）　对符合条件的人才，按照规定给予奖励，并在资金支持、薪酬福利、子女教育、配偶安置、住房保障、岗位聘用、职称评定、社会保险等方面提供便利。
明示办理依据和办理记录
-/
def check_78b8edc354ce_8 : Rule :=
  ⟨"对符合条件的人才，", .standard, "按照规定", "给予奖励，并在资金支持、薪酬福利、子女教育、配偶安置、住房保障、岗位聘用、职称评定、社会保险等方面提供便利"⟩
theorem rule_78b8edc354ce_8 (e : Evidence) :
    review check_78b8edc354ce_8 e = .recorded ↔ e.scope check_78b8edc354ce_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_78b8edc354ce_8 e = .yes ∧ e.record check_78b8edc354ce_8.action = .yes ∧
      e.follows check_78b8edc354ce_8.basis check_78b8edc354ce_8.action = .yes :=
  recorded_iff check_78b8edc354ce_8 e
example : tests check_78b8edc354ce_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十六条（节选）　建设单位或者个人委托具有相应资质等级的设计单位依据法律、法规、规章、建设用地或者建设工程规划条件编制建设工程设计方案。
明示办理依据和办理记录
-/
def check_eb01f3285929_36 : Rule :=
  ⟨"建设单位或者个人委托具有相应资质等级的设计单位", .standard, "依据法律、法规、规章、建设用地或者建设工程规划条件", "编制建设工程设计方案"⟩
theorem rule_eb01f3285929_36 (e : Evidence) :
    review check_eb01f3285929_36 e = .recorded ↔ e.scope check_eb01f3285929_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb01f3285929_36 e = .yes ∧ e.record check_eb01f3285929_36.action = .yes ∧
      e.follows check_eb01f3285929_36.basis check_eb01f3285929_36.action = .yes :=
  recorded_iff check_eb01f3285929_36 e
example : tests check_eb01f3285929_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十八条（节选）　工会根据经费独立原则，对工会经费和财产进行清查登记，实行自主管理。
明示办理依据和办理记录
-/
def check_2b85398524fc_28 : Rule :=
  ⟨"工会", .standard, "根据经费独立原则", "对工会经费和财产进行清查登记，实行自主管理"⟩
theorem rule_2b85398524fc_28 (e : Evidence) :
    review check_2b85398524fc_28 e = .recorded ↔ e.scope check_2b85398524fc_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b85398524fc_28 e = .yes ∧ e.record check_2b85398524fc_28.action = .yes ∧
      e.follows check_2b85398524fc_28.basis check_2b85398524fc_28.action = .yes :=
  recorded_iff check_2b85398524fc_28 e
example : tests check_2b85398524fc_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十八条（节选）　经认定的科技企业孵化器、大学科技园等按照规定享受国家和自治区的有关优惠政策以及当地配套的优惠政策。
明示办理依据和办理记录
-/
def check_be749c895b3d_48 : Rule :=
  ⟨"经认定的科技企业孵化器、大学科技园等", .standard, "按照规定", "享受国家和自治区的有关优惠政策以及当地配套的优惠政策"⟩
theorem rule_be749c895b3d_48 (e : Evidence) :
    review check_be749c895b3d_48 e = .recorded ↔ e.scope check_be749c895b3d_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_be749c895b3d_48 e = .yes ∧ e.record check_be749c895b3d_48.action = .yes ∧
      e.follows check_be749c895b3d_48.basis check_be749c895b3d_48.action = .yes :=
  recorded_iff check_be749c895b3d_48 e
example : tests check_be749c895b3d_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十二条（节选）　尊崇英雄烈士、尊敬道德模范，机关、团体、乡村、社区、学校、企业事业单位和其他有关单位根据实际情况，组织开展纪念学习宣传活动。
所据情况和办理记录
-/
def check_641e3d33b94c_42 : Rule :=
  ⟨"尊崇英雄烈士、尊敬道德模范，机关、团体、乡村、社区、学校、企业事业单位和其他有关单位", .circumstance, "根据实际情况", "组织开展纪念学习宣传活动"⟩
theorem rule_641e3d33b94c_42 (e : Evidence) :
    review check_641e3d33b94c_42 e = .recorded ↔ e.scope check_641e3d33b94c_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_641e3d33b94c_42 e = .yes ∧ e.record check_641e3d33b94c_42.action = .yes ∧
      e.follows check_641e3d33b94c_42.basis check_641e3d33b94c_42.action = .yes :=
  recorded_iff check_641e3d33b94c_42 e
example : tests check_641e3d33b94c_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十八条（节选）　县级以上气象主管机构所属气象台站根据用户需求提供专门加工的气象服务项目，实行有偿使用制度。
所据情况和办理记录
-/
def check_9444dac13ef7_28 : Rule :=
  ⟨"县级以上气象主管机构所属气象台站", .circumstance, "根据用户需求", "提供专门加工的气象服务项目，实行有偿使用制度"⟩
theorem rule_9444dac13ef7_28 (e : Evidence) :
    review check_9444dac13ef7_28 e = .recorded ↔ e.scope check_9444dac13ef7_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9444dac13ef7_28 e = .yes ∧ e.record check_9444dac13ef7_28.action = .yes ∧
      e.follows check_9444dac13ef7_28.basis check_9444dac13ef7_28.action = .yes :=
  recorded_iff check_9444dac13ef7_28 e
example : tests check_9444dac13ef7_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第六条（节选）　县级以上人民政府根据湿地保护需要建立湿地生态补偿制度。
所据情况和办理记录
-/
def check_36065208b626_6 : Rule :=
  ⟨"县级以上人民政府", .circumstance, "根据湿地保护需要", "建立湿地生态补偿制度"⟩
theorem rule_36065208b626_6 (e : Evidence) :
    review check_36065208b626_6 e = .recorded ↔ e.scope check_36065208b626_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_36065208b626_6 e = .yes ∧ e.record check_36065208b626_6.action = .yes ∧
      e.follows check_36065208b626_6.basis check_36065208b626_6.action = .yes :=
  recorded_iff check_36065208b626_6 e
example : tests check_36065208b626_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十六条（节选）　鼓励和引导高等学校、科研机构将职务成果知识产权按照先使用后付费方式实施转化，支持把职务成果知识产权许可给中小企业使用。
明示办理依据和办理记录
-/
def check_ce6ed26cd901_16 : Rule :=
  ⟨"鼓励和引导高等学校、科研机构将职务成果知识产权", .standard, "按照先使用后付费方式", "实施转化，支持把职务成果知识产权许可给中小企业使用"⟩
theorem rule_ce6ed26cd901_16 (e : Evidence) :
    review check_ce6ed26cd901_16 e = .recorded ↔ e.scope check_ce6ed26cd901_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce6ed26cd901_16 e = .yes ∧ e.record check_ce6ed26cd901_16.action = .yes ∧
      e.follows check_ce6ed26cd901_16.basis check_ce6ed26cd901_16.action = .yes :=
  recorded_iff check_ce6ed26cd901_16 e
example : tests check_ce6ed26cd901_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，根据职责或者章程，依法开展精神卫生工作。
明示办理依据和办理记录
-/
def check_84890e31113d_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，", .standard, "根据职责或者章程", "依法开展精神卫生工作"⟩
theorem rule_84890e31113d_6 (e : Evidence) :
    review check_84890e31113d_6 e = .recorded ↔ e.scope check_84890e31113d_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84890e31113d_6 e = .yes ∧ e.record check_84890e31113d_6.action = .yes ∧
      e.follows check_84890e31113d_6.basis check_84890e31113d_6.action = .yes :=
  recorded_iff check_84890e31113d_6 e
example : tests check_84890e31113d_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十条（节选）　窃电的电价按照国家或者自治区物价部门核定的当地当时的分类电价标准确定。
明示办理依据和办理记录
-/
def check_e38e2c5daf31_10 : Rule :=
  ⟨"窃电的电价", .standard, "按照国家或者自治区物价部门核定的当地当时的分类电价标准", "确定"⟩
theorem rule_e38e2c5daf31_10 (e : Evidence) :
    review check_e38e2c5daf31_10 e = .recorded ↔ e.scope check_e38e2c5daf31_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e38e2c5daf31_10 e = .yes ∧ e.record check_e38e2c5daf31_10.action = .yes ∧
      e.follows check_e38e2c5daf31_10.basis check_e38e2c5daf31_10.action = .yes :=
  recorded_iff check_e38e2c5daf31_10 e
example : tests check_e38e2c5daf31_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十三条（节选）　高新区所在地的市人民政府设立高新区管理委员会，作为管理高新区具体事务的派出机构，根据市人民政府的授权，对高新区的发展规划、科技创新、城市建设、土地、财政、外事、项目审批、劳动人事等事项进行统一管理。
授权范围和办理记录
-/
def check_11b5f0992d8d_13 : Rule :=
  ⟨"高新区所在地的市人民政府设立高新区管理委员会，作为管理高新区具体事务的派出机构，", .authorization, "根据市人民政府的授权", "对高新区的发展规划、科技创新、城市建设、土地、财政、外事、项目审批、劳动人事等事项进行统一管理"⟩
theorem rule_11b5f0992d8d_13 (e : Evidence) :
    review check_11b5f0992d8d_13 e = .recorded ↔ e.scope check_11b5f0992d8d_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11b5f0992d8d_13 e = .yes ∧ e.record check_11b5f0992d8d_13.action = .yes ∧
      e.follows check_11b5f0992d8d_13.basis check_11b5f0992d8d_13.action = .yes :=
  recorded_iff check_11b5f0992d8d_13 e
example : tests check_11b5f0992d8d_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
