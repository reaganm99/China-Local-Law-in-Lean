import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第十条（节选）　健全省人大代表履职档案（一）省人大代表在省人民代表大会会议或常委会会议期间出（列）席、发言、提出建议批评意见等情况，由省人大常委会代表工作部门会同大会会务人员汇总统计。
明列事项的承办核对
-/
def check_a595edca2ff9_10 : Rule :=
  ⟨"健全省人大代表履职档案（一）省人大代表在省人民代表大会会议或常委会会议期间出（列）席、发言、提出建议批评意见等情况", .matter, "省人大常委会代表工作部门会同大会会务人员汇总统计"⟩
theorem rule_a595edca2ff9_10 (e : Evidence) :
    review check_a595edca2ff9_10 e = .recorded ↔ e.scope check_a595edca2ff9_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a595edca2ff9_10 e = .yes ∧ e.office check_a595edca2ff9_10.handling = .yes ∧
      e.action check_a595edca2ff9_10.handling = .yes :=
  recorded_iff check_a595edca2ff9_10 e
example : tests check_a595edca2ff9_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十一条（节选）　经常务委员会批准的地方性法规和自治条例、单行条例，由报请机关分别予以公布。
明列事项的承办核对
-/
def check_e847b4816944_61 : Rule :=
  ⟨"经常务委员会批准的地方性法规和自治条例、单行条例", .matter, "报请机关分别予以公布"⟩
theorem rule_e847b4816944_61 (e : Evidence) :
    review check_e847b4816944_61 e = .recorded ↔ e.scope check_e847b4816944_61.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e847b4816944_61 e = .yes ∧ e.office check_e847b4816944_61.handling = .yes ∧
      e.action check_e847b4816944_61.handling = .yes :=
  recorded_iff check_e847b4816944_61 e
example : tests check_e847b4816944_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十五条（节选）　省人大常委会任命的国家机关工作人员，因其所在的工作机构撤销、合并、改变名称或者退休需要免职以及在任期内去世的，其职务自行终止，不办理免职手续，由原提请人或者提请机关报省人大常委会备案。
明列事项的承办核对
-/
def check_68dd06430c95_15 : Rule :=
  ⟨"省人大常委会任命的国家机关工作人员，因其所在的工作机构撤销、合并、改变名称或者退休需要免职以及在任期内去世的，其职务自行终止，不办理免职手续", .matter, "原提请人或者提请机关报省人大常委会备案"⟩
theorem rule_68dd06430c95_15 (e : Evidence) :
    review check_68dd06430c95_15 e = .recorded ↔ e.scope check_68dd06430c95_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_15 e = .yes ∧ e.office check_68dd06430c95_15.handling = .yes ∧
      e.action check_68dd06430c95_15.handling = .yes :=
  recorded_iff check_68dd06430c95_15 e
example : tests check_68dd06430c95_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十五条（节选）　区域性、行业性的人民调解委员会委员，由设立该人民调解委员会的组织聘任。
明列事项的承办核对
-/
def check_b40bb51e2733_15 : Rule :=
  ⟨"区域性、行业性的人民调解委员会委员", .matter, "设立该人民调解委员会的组织聘任"⟩
theorem rule_b40bb51e2733_15 (e : Evidence) :
    review check_b40bb51e2733_15 e = .recorded ↔ e.scope check_b40bb51e2733_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b40bb51e2733_15 e = .yes ∧ e.office check_b40bb51e2733_15.handling = .yes ∧
      e.action check_b40bb51e2733_15.handling = .yes :=
  recorded_iff check_b40bb51e2733_15 e
example : tests check_b40bb51e2733_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十四条（节选）　代表议案经主席团审议，决定作为代表建议处理的，由常务委员会办事机构交有关机关和组织研究处理并负责答复代表。
明示前提的承办核对
-/
def check_19b73bc83fbb_14 : Rule :=
  ⟨"代表议案经主席团审议，决定作为代表建议处理的", .ifCase, "常务委员会办事机构交有关机关和组织研究处理并负责答复代表"⟩
theorem rule_19b73bc83fbb_14 (e : Evidence) :
    review check_19b73bc83fbb_14 e = .recorded ↔ e.scope check_19b73bc83fbb_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_19b73bc83fbb_14 e = .yes ∧ e.office check_19b73bc83fbb_14.handling = .yes ∧
      e.action check_19b73bc83fbb_14.handling = .yes :=
  recorded_iff check_19b73bc83fbb_14 e
example : tests check_19b73bc83fbb_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十四条（节选）　全国人民代表大会专门委员会、常务委员会工作机构等其他备案审查工作机关提出的审查意见，由备案审查工作机构根据职责分工分送相关专工委研究处理。
明列事项的承办核对
-/
def check_b29b9a103b77_44 : Rule :=
  ⟨"全国人民代表大会专门委员会、常务委员会工作机构等其他备案审查工作机关提出的审查意见", .matter, "备案审查工作机构根据职责分工分送相关专工委研究处理"⟩
theorem rule_b29b9a103b77_44 (e : Evidence) :
    review check_b29b9a103b77_44 e = .recorded ↔ e.scope check_b29b9a103b77_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b29b9a103b77_44 e = .yes ∧ e.office check_b29b9a103b77_44.handling = .yes ∧
      e.action check_b29b9a103b77_44.handling = .yes :=
  recorded_iff check_b29b9a103b77_44 e
example : tests check_b29b9a103b77_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十二条（节选）　人民政府、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_29cdf146ee94_52 : Rule :=
  ⟨"人民政府、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_29cdf146ee94_52 (e : Evidence) :
    review check_29cdf146ee94_52 e = .recorded ↔ e.scope check_29cdf146ee94_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_29cdf146ee94_52 e = .yes ∧ e.office check_29cdf146ee94_52.handling = .yes ∧
      e.action check_29cdf146ee94_52.handling = .yes :=
  recorded_iff check_29cdf146ee94_52 e
example : tests check_29cdf146ee94_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十六条（节选）　村务监督委员会成员因资格终止或者其他原因出缺的，由村民会议或者村民代表会议推选。
明示前提的承办核对
-/
def check_655de84c6799_36 : Rule :=
  ⟨"村务监督委员会成员因资格终止或者其他原因出缺的", .ifCase, "村民会议或者村民代表会议推选"⟩
theorem rule_655de84c6799_36 (e : Evidence) :
    review check_655de84c6799_36 e = .recorded ↔ e.scope check_655de84c6799_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_655de84c6799_36 e = .yes ∧ e.office check_655de84c6799_36.handling = .yes ∧
      e.action check_655de84c6799_36.handling = .yes :=
  recorded_iff check_655de84c6799_36 e
example : tests check_655de84c6799_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十六条（节选）　用人单位损害女职工在孕期、产期、哺乳期的合法权益的，由有关部门依照有关法律、法规处理。
明示前提的承办核对
-/
def check_6fb228e6e27c_36 : Rule :=
  ⟨"用人单位损害女职工在孕期、产期、哺乳期的合法权益的", .ifCase, "有关部门依照有关法律、法规处理"⟩
theorem rule_6fb228e6e27c_36 (e : Evidence) :
    review check_6fb228e6e27c_36 e = .recorded ↔ e.scope check_6fb228e6e27c_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6fb228e6e27c_36 e = .yes ∧ e.office check_6fb228e6e27c_36.handling = .yes ∧
      e.action check_6fb228e6e27c_36.handling = .yes :=
  recorded_iff check_6fb228e6e27c_36 e
example : tests check_6fb228e6e27c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十五条（节选）　特大用水单位和有特殊需要的用水单位的年度用水指标，由省或者州（市）人民政府水行政管理部门核定。
明列事项的承办核对
-/
def check_df3cae04d503_35 : Rule :=
  ⟨"特大用水单位和有特殊需要的用水单位的年度用水指标", .matter, "省或者州（市）人民政府水行政管理部门核定"⟩
theorem rule_df3cae04d503_35 (e : Evidence) :
    review check_df3cae04d503_35 e = .recorded ↔ e.scope check_df3cae04d503_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_df3cae04d503_35 e = .yes ∧ e.office check_df3cae04d503_35.handling = .yes ∧
      e.action check_df3cae04d503_35.handling = .yes :=
  recorded_iff check_df3cae04d503_35 e
example : tests check_df3cae04d503_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十条（节选）　尚未划分或者需要调整物业管理区域的，由县级人民政府房地产行政管理部门会同街道办事处、乡（镇）人民政府征求业主、社区居（村）民委员会的意见，结合社区居（村）民委员会的布局划分物业管理区域。
明示前提的承办核对
-/
def check_e5747f0801cf_10 : Rule :=
  ⟨"尚未划分或者需要调整物业管理区域的", .ifCase, "县级人民政府房地产行政管理部门会同街道办事处、乡（镇）人民政府征求业主、社区居（村）民委员会的意见，结合社区居（村）民委员会的布局划分物业管理区域"⟩
theorem rule_e5747f0801cf_10 (e : Evidence) :
    review check_e5747f0801cf_10 e = .recorded ↔ e.scope check_e5747f0801cf_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e5747f0801cf_10 e = .yes ∧ e.office check_e5747f0801cf_10.handling = .yes ∧
      e.action check_e5747f0801cf_10.handling = .yes :=
  recorded_iff check_e5747f0801cf_10 e
example : tests check_e5747f0801cf_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二十六条（节选）　矿产储量规模为小型和零星分散的矿产资源的划分标准，由省矿产储量审批管理机构根据有关规定，结合本省实际确定并公布。
明列事项的承办核对
-/
def check_06a1ef19c08b_26 : Rule :=
  ⟨"矿产储量规模为小型和零星分散的矿产资源的划分标准", .matter, "省矿产储量审批管理机构根据有关规定，结合本省实际确定并公布"⟩
theorem rule_06a1ef19c08b_26 (e : Evidence) :
    review check_06a1ef19c08b_26 e = .recorded ↔ e.scope check_06a1ef19c08b_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_06a1ef19c08b_26 e = .yes ∧ e.office check_06a1ef19c08b_26.handling = .yes ∧
      e.action check_06a1ef19c08b_26.handling = .yes :=
  recorded_iff check_06a1ef19c08b_26 e
example : tests check_06a1ef19c08b_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十九条（节选）　采取欺骗手段获取的采矿许可证无效，由原审批发证机关予以撤销。
明列事项的承办核对
-/
def check_06a1ef19c08b_39 : Rule :=
  ⟨"采取欺骗手段获取的采矿许可证无效", .matter, "原审批发证机关予以撤销"⟩
theorem rule_06a1ef19c08b_39 (e : Evidence) :
    review check_06a1ef19c08b_39 e = .recorded ↔ e.scope check_06a1ef19c08b_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_06a1ef19c08b_39 e = .yes ∧ e.office check_06a1ef19c08b_39.handling = .yes ∧
      e.action check_06a1ef19c08b_39.handling = .yes :=
  recorded_iff check_06a1ef19c08b_39 e
example : tests check_06a1ef19c08b_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
