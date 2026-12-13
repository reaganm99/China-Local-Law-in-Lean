import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十五条（节选）　乡镇民代表大会代表被暂时停止执行代表职务的，由乡镇人民代表大会代表资格审查委员会向本级人民代表大会报告。
明示前提的承办核对
-/
def check_337714c0de42_35 : Rule :=
  ⟨"乡镇民代表大会代表被暂时停止执行代表职务的", .ifCase, "乡镇人民代表大会代表资格审查委员会向本级人民代表大会报告"⟩
theorem rule_337714c0de42_35 (e : Evidence) :
    review check_337714c0de42_35 e = .recorded ↔ e.scope check_337714c0de42_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_337714c0de42_35 e = .yes ∧ e.office check_337714c0de42_35.handling = .yes ∧
      e.action check_337714c0de42_35.handling = .yes :=
  recorded_iff check_337714c0de42_35 e
example : tests check_337714c0de42_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第六十条（节选）　人参生产记录、人参产品质量档案的样式，由省人民政府农业农村主管部门、市场监督管理部门分别制定。
明列事项的承办核对
-/
def check_2e4d9cf7473b_60 : Rule :=
  ⟨"人参生产记录、人参产品质量档案的样式", .matter, "省人民政府农业农村主管部门、市场监督管理部门分别制定"⟩
theorem rule_2e4d9cf7473b_60 (e : Evidence) :
    review check_2e4d9cf7473b_60 e = .recorded ↔ e.scope check_2e4d9cf7473b_60.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2e4d9cf7473b_60 e = .yes ∧ e.office check_2e4d9cf7473b_60.handling = .yes ∧
      e.action check_2e4d9cf7473b_60.handling = .yes :=
  recorded_iff check_2e4d9cf7473b_60 e
example : tests check_2e4d9cf7473b_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第七条（节选）　专门委员会主任委员、副主任委员和委员的人选，由省人民代表大会主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_3f7a809d3a08_7 : Rule :=
  ⟨"专门委员会主任委员、副主任委员和委员的人选", .matter, "省人民代表大会主席团在代表中提名，大会通过"⟩
theorem rule_3f7a809d3a08_7 (e : Evidence) :
    review check_3f7a809d3a08_7 e = .recorded ↔ e.scope check_3f7a809d3a08_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3f7a809d3a08_7 e = .yes ∧ e.office check_3f7a809d3a08_7.handling = .yes ∧
      e.action check_3f7a809d3a08_7.handling = .yes :=
  recorded_iff check_3f7a809d3a08_7 e
example : tests check_3f7a809d3a08_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十六条（节选）　决定省人大常委会主任的代理人选，由主任会议在副职中提名。
明列事项的承办核对
-/
def check_9dd387639822_16 : Rule :=
  ⟨"决定省人大常委会主任的代理人选", .matter, "主任会议在副职中提名"⟩
theorem rule_9dd387639822_16 (e : Evidence) :
    review check_9dd387639822_16 e = .recorded ↔ e.scope check_9dd387639822_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9dd387639822_16 e = .yes ∧ e.office check_9dd387639822_16.handling = .yes ∧
      e.action check_9dd387639822_16.handling = .yes :=
  recorded_iff check_9dd387639822_16 e
example : tests check_9dd387639822_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十八条（节选）　任命省人大专门委员会的个别副主任委员和部分委员，由主任会议在省人大代表中提名。
明列事项的承办核对
-/
def check_9dd387639822_18 : Rule :=
  ⟨"任命省人大专门委员会的个别副主任委员和部分委员", .matter, "主任会议在省人大代表中提名"⟩
theorem rule_9dd387639822_18 (e : Evidence) :
    review check_9dd387639822_18 e = .recorded ↔ e.scope check_9dd387639822_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9dd387639822_18 e = .yes ∧ e.office check_9dd387639822_18.handling = .yes ∧
      e.action check_9dd387639822_18.handling = .yes :=
  recorded_iff check_9dd387639822_18 e
example : tests check_9dd387639822_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十一条（节选）　任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，长春铁路运输中级法院及其所辖基层法院的审判人员、长春林区中级法院和延边林区中级法院及其所辖基层法院的审判人员，由省高级人民法院院长提请。
明列事项的承办核对
-/
def check_9dd387639822_21 : Rule :=
  ⟨"任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，长春铁路运输中级法院及其所辖基层法院的审判人员、长春林区中级法院和延边林区中级法院及其所辖基层法院的审判人员", .matter, "省高级人民法院院长提请"⟩
theorem rule_9dd387639822_21 (e : Evidence) :
    review check_9dd387639822_21 e = .recorded ↔ e.scope check_9dd387639822_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9dd387639822_21 e = .yes ∧ e.office check_9dd387639822_21.handling = .yes ∧
      e.action check_9dd387639822_21.handling = .yes :=
  recorded_iff check_9dd387639822_21 e
example : tests check_9dd387639822_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十二条（节选）　任免省人民检察院副检察长、检察委员会委员、检察员，省人民检察院铁路运输分院及其所辖基层检察院的检察人员、省人民检察院长春林区分院和延边林区分院及其所辖基层检察院的检察人员，赉宁地区人民检察院的检察人员，由省人民检察院检察长提请。
明列事项的承办核对
-/
def check_9dd387639822_22 : Rule :=
  ⟨"任免省人民检察院副检察长、检察委员会委员、检察员，省人民检察院铁路运输分院及其所辖基层检察院的检察人员、省人民检察院长春林区分院和延边林区分院及其所辖基层检察院的检察人员，赉宁地区人民检察院的检察人员", .matter, "省人民检察院检察长提请"⟩
theorem rule_9dd387639822_22 (e : Evidence) :
    review check_9dd387639822_22 e = .recorded ↔ e.scope check_9dd387639822_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9dd387639822_22 e = .yes ∧ e.office check_9dd387639822_22.handling = .yes ∧
      e.action check_9dd387639822_22.handling = .yes :=
  recorded_iff check_9dd387639822_22 e
example : tests check_9dd387639822_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十五条（节选）　省人大常委会任命、批准任命的国家机关工作人员需撤销、批准撤销和批准罢免职务的，由原提请人或提请机关提请。
明示前提的承办核对
-/
def check_9dd387639822_25 : Rule :=
  ⟨"省人大常委会任命、批准任命的国家机关工作人员需撤销、批准撤销和批准罢免职务的", .ifCase, "原提请人或提请机关提请"⟩
theorem rule_9dd387639822_25 (e : Evidence) :
    review check_9dd387639822_25 e = .recorded ↔ e.scope check_9dd387639822_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9dd387639822_25 e = .yes ∧ e.office check_9dd387639822_25.handling = .yes ∧
      e.action check_9dd387639822_25.handling = .yes :=
  recorded_iff check_9dd387639822_25 e
example : tests check_9dd387639822_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第九条（节选）　省人大民族侨务外事委员会向省人大常委会主任会议汇报审议情况，由主任会议决定将报请批准的自治条例、单行条例列入常委会会议议程。
明列事项的承办核对
-/
def check_43fe1e81f13c_9 : Rule :=
  ⟨"省人大民族侨务外事委员会向省人大常委会主任会议汇报审议情况", .matter, "主任会议决定将报请批准的自治条例、单行条例列入常委会会议议程"⟩
theorem rule_43fe1e81f13c_9 (e : Evidence) :
    review check_43fe1e81f13c_9 e = .recorded ↔ e.scope check_43fe1e81f13c_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_43fe1e81f13c_9 e = .yes ∧ e.office check_43fe1e81f13c_9.handling = .yes ∧
      e.action check_43fe1e81f13c_9.handling = .yes :=
  recorded_iff check_43fe1e81f13c_9 e
example : tests check_43fe1e81f13c_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十一条（节选）　列入常委会会议议程报请批准的自治条例、单行条例，由省人大民族侨务外事委员会向省人大常委会会议提出审议意见的报告。
明列事项的承办核对
-/
def check_43fe1e81f13c_11 : Rule :=
  ⟨"列入常委会会议议程报请批准的自治条例、单行条例", .matter, "省人大民族侨务外事委员会向省人大常委会会议提出审议意见的报告"⟩
theorem rule_43fe1e81f13c_11 (e : Evidence) :
    review check_43fe1e81f13c_11 e = .recorded ↔ e.scope check_43fe1e81f13c_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_43fe1e81f13c_11 e = .yes ∧ e.office check_43fe1e81f13c_11.handling = .yes ∧
      e.action check_43fe1e81f13c_11.handling = .yes :=
  recorded_iff check_43fe1e81f13c_11 e
example : tests check_43fe1e81f13c_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十六条（节选）　省人大常委会批准的自治条例、单行条例，由省人大民族侨务外事委员会代起草批复。
明列事项的承办核对
-/
def check_43fe1e81f13c_16 : Rule :=
  ⟨"省人大常委会批准的自治条例、单行条例", .matter, "省人大民族侨务外事委员会代起草批复"⟩
theorem rule_43fe1e81f13c_16 (e : Evidence) :
    review check_43fe1e81f13c_16 e = .recorded ↔ e.scope check_43fe1e81f13c_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_43fe1e81f13c_16 e = .yes ∧ e.office check_43fe1e81f13c_16.handling = .yes ∧
      e.action check_43fe1e81f13c_16.handling = .yes :=
  recorded_iff check_43fe1e81f13c_16 e
example : tests check_43fe1e81f13c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十八条（节选）　省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会全体会议通过。
明列事项的承办核对
-/
def check_d63fdf5fb53d_48 : Rule :=
  ⟨"省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会全体会议通过"⟩
theorem rule_d63fdf5fb53d_48 (e : Evidence) :
    review check_d63fdf5fb53d_48 e = .recorded ↔ e.scope check_d63fdf5fb53d_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d63fdf5fb53d_48 e = .yes ∧ e.office check_d63fdf5fb53d_48.handling = .yes ∧
      e.action check_d63fdf5fb53d_48.handling = .yes :=
  recorded_iff check_d63fdf5fb53d_48 e
example : tests check_d63fdf5fb53d_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二十条（节选）　对劳动合同的无效或者部分无效有争议的，由劳动争议仲裁机构或者人民法院确认。
明示前提的承办核对
-/
def check_3d8c3a79e706_20 : Rule :=
  ⟨"对劳动合同的无效或者部分无效有争议的", .ifCase, "劳动争议仲裁机构或者人民法院确认"⟩
theorem rule_3d8c3a79e706_20 (e : Evidence) :
    review check_3d8c3a79e706_20 e = .recorded ↔ e.scope check_3d8c3a79e706_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3d8c3a79e706_20 e = .yes ∧ e.office check_3d8c3a79e706_20.handling = .yes ∧
      e.action check_3d8c3a79e706_20.handling = .yes :=
  recorded_iff check_3d8c3a79e706_20 e
example : tests check_3d8c3a79e706_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十五条（节选）　用户有异议需要对窃电量或者窃电手段进行鉴定的，由电力行政管理部门委托的有资质的专业机构进行鉴定。
明示前提的承办核对
-/
def check_43d2f3050348_15 : Rule :=
  ⟨"用户有异议需要对窃电量或者窃电手段进行鉴定的", .ifCase, "电力行政管理部门委托的有资质的专业机构进行鉴定"⟩
theorem rule_43d2f3050348_15 (e : Evidence) :
    review check_43d2f3050348_15 e = .recorded ↔ e.scope check_43d2f3050348_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_43d2f3050348_15 e = .yes ∧ e.office check_43d2f3050348_15.handling = .yes ∧
      e.action check_43d2f3050348_15.handling = .yes :=
  recorded_iff check_43d2f3050348_15 e
example : tests check_43d2f3050348_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十四条（节选）　在古树名木资源普查、补充调查和认定等工作中，对树种、树龄、生长势以及重要价值、重要纪念意义等存在异议的，由县级以上人民政府古树名木主管部门组织相关专业人员或者机构，按照有关技术规范进行鉴定。
明示前提的承办核对
-/
def check_0a1b5ce57a17_14 : Rule :=
  ⟨"在古树名木资源普查、补充调查和认定等工作中，对树种、树龄、生长势以及重要价值、重要纪念意义等存在异议的", .ifCase, "县级以上人民政府古树名木主管部门组织相关专业人员或者机构，按照有关技术规范进行鉴定"⟩
theorem rule_0a1b5ce57a17_14 (e : Evidence) :
    review check_0a1b5ce57a17_14 e = .recorded ↔ e.scope check_0a1b5ce57a17_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a1b5ce57a17_14 e = .yes ∧ e.office check_0a1b5ce57a17_14.handling = .yes ∧
      e.action check_0a1b5ce57a17_14.handling = .yes :=
  recorded_iff check_0a1b5ce57a17_14 e
example : tests check_0a1b5ce57a17_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十七条（节选）　地方性法规报经批准后，由报请批准的人民代表大会常务委员会发布公告予以公布。
所列节点之后的承办核对
-/
def check_cd18224d19e5_57 : Rule :=
  ⟨"地方性法规报经批准后", .later, "报请批准的人民代表大会常务委员会发布公告予以公布"⟩
theorem rule_cd18224d19e5_57 (e : Evidence) :
    review check_cd18224d19e5_57 e = .recorded ↔ e.scope check_cd18224d19e5_57.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cd18224d19e5_57 e = .yes ∧ e.office check_cd18224d19e5_57.handling = .yes ∧
      e.action check_cd18224d19e5_57.handling = .yes :=
  recorded_iff check_cd18224d19e5_57 e
example : tests check_cd18224d19e5_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十三条（节选）　其他镇的控制性详细规划，根据镇总体规划的要求，由镇人民政府组织编制，报市或者县人民政府审批。
明列事项的承办核对
-/
def check_65f2c8c814b3_23 : Rule :=
  ⟨"其他镇的控制性详细规划，根据镇总体规划的要求", .matter, "镇人民政府组织编制，报市或者县人民政府审批"⟩
theorem rule_65f2c8c814b3_23 (e : Evidence) :
    review check_65f2c8c814b3_23 e = .recorded ↔ e.scope check_65f2c8c814b3_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_65f2c8c814b3_23 e = .yes ∧ e.office check_65f2c8c814b3_23.handling = .yes ∧
      e.action check_65f2c8c814b3_23.handling = .yes :=
  recorded_iff check_65f2c8c814b3_23 e
example : tests check_65f2c8c814b3_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十六条（节选）　主任会议决定后，人民政府、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作撤职说明。
明示前提的承办核对
-/
def check_8c311be551e7_66 : Rule :=
  ⟨"主任会议决定后，人民政府、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作撤职说明"⟩
theorem rule_8c311be551e7_66 (e : Evidence) :
    review check_8c311be551e7_66 e = .recorded ↔ e.scope check_8c311be551e7_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c311be551e7_66 e = .yes ∧ e.office check_8c311be551e7_66.handling = .yes ∧
      e.action check_8c311be551e7_66.handling = .yes :=
  recorded_iff check_8c311be551e7_66 e
example : tests check_8c311be551e7_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第六条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处或乡、民族乡、镇的人民政府提出，报不设区的市、市辖区、县人民政府决定。
明列事项的承办核对
-/
def check_7c539404dc9a_6 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "街道办事处或乡、民族乡、镇的人民政府提出，报不设区的市、市辖区、县人民政府决定"⟩
theorem rule_7c539404dc9a_6 (e : Evidence) :
    review check_7c539404dc9a_6 e = .recorded ↔ e.scope check_7c539404dc9a_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c539404dc9a_6 e = .yes ∧ e.office check_7c539404dc9a_6.handling = .yes ∧
      e.action check_7c539404dc9a_6.handling = .yes :=
  recorded_iff check_7c539404dc9a_6 e
example : tests check_7c539404dc9a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十五条（节选）　居民委员会的换届选举工作，在城市街道办事处和乡、民族乡、镇人民政府的指导下，由居民委员会换届选举领导小组主持进行。
明列事项的承办核对
-/
def check_7c539404dc9a_15 : Rule :=
  ⟨"居民委员会的换届选举工作，在城市街道办事处和乡、民族乡、镇人民政府的指导下", .matter, "居民委员会换届选举领导小组主持进行"⟩
theorem rule_7c539404dc9a_15 (e : Evidence) :
    review check_7c539404dc9a_15 e = .recorded ↔ e.scope check_7c539404dc9a_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c539404dc9a_15 e = .yes ∧ e.office check_7c539404dc9a_15.handling = .yes ∧
      e.action check_7c539404dc9a_15.handling = .yes :=
  recorded_iff check_7c539404dc9a_15 e
example : tests check_7c539404dc9a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十二条（节选）　民族乡（镇）的乡（镇）长，由建立民族乡（镇）的少数民族公民担任。
明列事项的承办核对
-/
def check_510bd08061f5_22 : Rule :=
  ⟨"民族乡（镇）的乡（镇）长", .matter, "建立民族乡（镇）的少数民族公民担任"⟩
theorem rule_510bd08061f5_22 (e : Evidence) :
    review check_510bd08061f5_22 e = .recorded ↔ e.scope check_510bd08061f5_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_510bd08061f5_22 e = .yes ∧ e.office check_510bd08061f5_22.handling = .yes ∧
      e.action check_510bd08061f5_22.handling = .yes :=
  recorded_iff check_510bd08061f5_22 e
example : tests check_510bd08061f5_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十四条（节选）　选举村民委员会成员，由村民选举委员会主持召开选举大会，以无记名投票的方式进行。
明列事项的承办核对
-/
def check_7844bf58a150_24 : Rule :=
  ⟨"选举村民委员会成员", .matter, "村民选举委员会主持召开选举大会，以无记名投票的方式进行"⟩
theorem rule_7844bf58a150_24 (e : Evidence) :
    review check_7844bf58a150_24 e = .recorded ↔ e.scope check_7844bf58a150_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7844bf58a150_24 e = .yes ∧ e.office check_7844bf58a150_24.handling = .yes ∧
      e.action check_7844bf58a150_24.handling = .yes :=
  recorded_iff check_7844bf58a150_24 e
example : tests check_7844bf58a150_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十八条（节选）　机场所在地县级以上人民政府及其有关部门、机场管理机构的工作人员，在机场管理工作中玩忽职守、徇私舞弊、滥用职权的，由其所在单位、上级机关或者有关部门依法处理。
明示前提的承办核对
-/
def check_91b31d7a41ce_48 : Rule :=
  ⟨"机场所在地县级以上人民政府及其有关部门、机场管理机构的工作人员，在机场管理工作中玩忽职守、徇私舞弊、滥用职权的", .ifCase, "其所在单位、上级机关或者有关部门依法处理"⟩
theorem rule_91b31d7a41ce_48 (e : Evidence) :
    review check_91b31d7a41ce_48 e = .recorded ↔ e.scope check_91b31d7a41ce_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_91b31d7a41ce_48 e = .yes ∧ e.office check_91b31d7a41ce_48.handling = .yes ∧
      e.action check_91b31d7a41ce_48.handling = .yes :=
  recorded_iff check_91b31d7a41ce_48 e
example : tests check_91b31d7a41ce_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十二条（节选）　单独设立的无人值守的气象设施，由设立该气象设施的气象主管机构委托当地人民政府、社会团体、企事业单位、街道办事处、村（居）民委员会或者个人负责保护，并签订委托管理协议，明确各自的权利和义务。
明列事项的承办核对
-/
def check_0821c50c221d_12 : Rule :=
  ⟨"单独设立的无人值守的气象设施", .matter, "设立该气象设施的气象主管机构委托当地人民政府、社会团体、企事业单位、街道办事处、村（居）民委员会或者个人负责保护，并签订委托管理协议，明确各自的权利和义务"⟩
theorem rule_0821c50c221d_12 (e : Evidence) :
    review check_0821c50c221d_12 e = .recorded ↔ e.scope check_0821c50c221d_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0821c50c221d_12 e = .yes ∧ e.office check_0821c50c221d_12.handling = .yes ∧
      e.action check_0821c50c221d_12.handling = .yes :=
  recorded_iff check_0821c50c221d_12 e
example : tests check_0821c50c221d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第五十八条（节选）　县级以上人民政府水行政主管部门工作人员有滥用职权、玩忽职守、徇私舞弊等行为的，由其所在单位、主管部门、上级机关或者监察机关依法给予处理。
明示前提的承办核对
-/
def check_01dab53e3469_58 : Rule :=
  ⟨"县级以上人民政府水行政主管部门工作人员有滥用职权、玩忽职守、徇私舞弊等行为的", .ifCase, "其所在单位、主管部门、上级机关或者监察机关依法给予处理"⟩
theorem rule_01dab53e3469_58 (e : Evidence) :
    review check_01dab53e3469_58 e = .recorded ↔ e.scope check_01dab53e3469_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_01dab53e3469_58 e = .yes ∧ e.office check_01dab53e3469_58.handling = .yes ∧
      e.action check_01dab53e3469_58.handling = .yes :=
  recorded_iff check_01dab53e3469_58 e
example : tests check_01dab53e3469_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第十四条（节选）　设立燃气经营企业，由所在地市、县级人民政府燃气管理部门核发《燃气经营许可证》。
明列事项的承办核对
-/
def check_9211ee88d043_14 : Rule :=
  ⟨"设立燃气经营企业", .matter, "所在地市、县级人民政府燃气管理部门核发《燃气经营许可证》"⟩
theorem rule_9211ee88d043_14 (e : Evidence) :
    review check_9211ee88d043_14 e = .recorded ↔ e.scope check_9211ee88d043_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9211ee88d043_14 e = .yes ∧ e.office check_9211ee88d043_14.handling = .yes ∧
      e.action check_9211ee88d043_14.handling = .yes :=
  recorded_iff check_9211ee88d043_14 e
example : tests check_9211ee88d043_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第二十三条（节选）　只有一个业主，或者业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_98bb4f2a7df6_23 : Rule :=
  ⟨"只有一个业主，或者业主人数较少且经全体业主一致同意决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_98bb4f2a7df6_23 (e : Evidence) :
    review check_98bb4f2a7df6_23 e = .recorded ↔ e.scope check_98bb4f2a7df6_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_98bb4f2a7df6_23 e = .yes ∧ e.office check_98bb4f2a7df6_23.handling = .yes ∧
      e.action check_98bb4f2a7df6_23.handling = .yes :=
  recorded_iff check_98bb4f2a7df6_23 e
example : tests check_98bb4f2a7df6_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十九条（节选）　地区之间在防汛抗洪方面发生的水事纠纷，由其共同的上一级人民政府或者其授权的主管部门处理。
明列事项的承办核对
-/
def check_b7f3355d82a7_19 : Rule :=
  ⟨"地区之间在防汛抗洪方面发生的水事纠纷", .matter, "其共同的上一级人民政府或者其授权的主管部门处理"⟩
theorem rule_b7f3355d82a7_19 (e : Evidence) :
    review check_b7f3355d82a7_19 e = .recorded ↔ e.scope check_b7f3355d82a7_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b7f3355d82a7_19 e = .yes ∧ e.office check_b7f3355d82a7_19.handling = .yes ∧
      e.action check_b7f3355d82a7_19.handling = .yes :=
  recorded_iff check_b7f3355d82a7_19 e
example : tests check_b7f3355d82a7_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十九条（节选）　合作区内企业的机构设置和人员编制，由企业自行确定。
明列事项的承办核对
-/
def check_5f28983519d0_19 : Rule :=
  ⟨"合作区内企业的机构设置和人员编制", .matter, "企业自行确定"⟩
theorem rule_5f28983519d0_19 (e : Evidence) :
    review check_5f28983519d0_19 e = .recorded ↔ e.scope check_5f28983519d0_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5f28983519d0_19 e = .yes ∧ e.office check_5f28983519d0_19.handling = .yes ∧
      e.action check_5f28983519d0_19.handling = .yes :=
  recorded_iff check_5f28983519d0_19 e
example : tests check_5f28983519d0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
