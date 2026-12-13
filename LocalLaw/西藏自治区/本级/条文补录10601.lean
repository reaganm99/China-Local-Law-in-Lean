import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十一条（节选）　自治区人民代表大会各专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_e0f536742ce6_41 : Rule :=
  ⟨"自治区人民代表大会各专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_e0f536742ce6_41 (e : Evidence) :
    review check_e0f536742ce6_41 e = .recorded ↔ e.scope check_e0f536742ce6_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e0f536742ce6_41 e = .yes ∧ e.office check_e0f536742ce6_41.handling = .yes ∧
      e.action check_e0f536742ce6_41.handling = .yes :=
  recorded_iff check_e0f536742ce6_41 e
example : tests check_e0f536742ce6_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二十一条（节选）　因公路建设造成通信、电力、管道、水利等设施损坏的，由建设单位按照不低于该设施原有的技术标准予以修复，或者给予相应的修复费用。
明示前提的承办核对
-/
def check_e82a8b2dd0b1_21 : Rule :=
  ⟨"因公路建设造成通信、电力、管道、水利等设施损坏的", .ifCase, "建设单位按照不低于该设施原有的技术标准予以修复，或者给予相应的修复费用"⟩
theorem rule_e82a8b2dd0b1_21 (e : Evidence) :
    review check_e82a8b2dd0b1_21 e = .recorded ↔ e.scope check_e82a8b2dd0b1_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e82a8b2dd0b1_21 e = .yes ∧ e.office check_e82a8b2dd0b1_21.handling = .yes ∧
      e.action check_e82a8b2dd0b1_21.handling = .yes :=
  recorded_iff check_e82a8b2dd0b1_21 e
example : tests check_e82a8b2dd0b1_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十三条（节选）　补选结果，由补选代表工作的组织者当即予以宣布。
明列事项的承办核对
-/
def check_41dd7a62095c_13 : Rule :=
  ⟨"补选结果", .matter, "补选代表工作的组织者当即予以宣布"⟩
theorem rule_41dd7a62095c_13 (e : Evidence) :
    review check_41dd7a62095c_13 e = .recorded ↔ e.scope check_41dd7a62095c_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_41dd7a62095c_13 e = .yes ∧ e.office check_41dd7a62095c_13.handling = .yes ∧
      e.action check_41dd7a62095c_13.handling = .yes :=
  recorded_iff check_41dd7a62095c_13 e
example : tests check_41dd7a62095c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十五条（节选）　补选各地区出缺的自治区人民代表大会代表时，由自治区人民代表大会常务委员会地区工作委员会协助组织。
所列场合的承办核对
-/
def check_41dd7a62095c_15 : Rule :=
  ⟨"补选各地区出缺的自治区人民代表大会代表时", .atOccasion, "自治区人民代表大会常务委员会地区工作委员会协助组织"⟩
theorem rule_41dd7a62095c_15 (e : Evidence) :
    review check_41dd7a62095c_15 e = .recorded ↔ e.scope check_41dd7a62095c_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_41dd7a62095c_15 e = .yes ∧ e.office check_41dd7a62095c_15.handling = .yes ∧
      e.action check_41dd7a62095c_15.handling = .yes :=
  recorded_iff check_41dd7a62095c_15 e
example : tests check_41dd7a62095c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十五条（节选）　自治区各级人民代表大会代表的名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_758e72528b0c_15 : Rule :=
  ⟨"自治区各级人民代表大会代表的名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_758e72528b0c_15 (e : Evidence) :
    review check_758e72528b0c_15 e = .recorded ↔ e.scope check_758e72528b0c_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_758e72528b0c_15 e = .yes ∧ e.office check_758e72528b0c_15.handling = .yes ∧
      e.action check_758e72528b0c_15.handling = .yes :=
  recorded_iff check_758e72528b0c_15 e
example : tests check_758e72528b0c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十七条（节选）　补选各地区出缺的自治区人民代表大会的代表时，由自治区人民代表大会常务委员会地区工作委员会协助组织。
所列场合的承办核对
-/
def check_758e72528b0c_67 : Rule :=
  ⟨"补选各地区出缺的自治区人民代表大会的代表时", .atOccasion, "自治区人民代表大会常务委员会地区工作委员会协助组织"⟩
theorem rule_758e72528b0c_67 (e : Evidence) :
    review check_758e72528b0c_67 e = .recorded ↔ e.scope check_758e72528b0c_67.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_758e72528b0c_67 e = .yes ∧ e.office check_758e72528b0c_67.handling = .yes ∧
      e.action check_758e72528b0c_67.handling = .yes :=
  recorded_iff check_758e72528b0c_67 e
example : tests check_758e72528b0c_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第六条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处或镇人民政府提出，报不设区的市、市辖区或所在地县人民政府决定，并向自治区民政厅备案。
明列事项的承办核对
-/
def check_67c994c5df06_6 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "街道办事处或镇人民政府提出，报不设区的市、市辖区或所在地县人民政府决定，并向自治区民政厅备案"⟩
theorem rule_67c994c5df06_6 (e : Evidence) :
    review check_67c994c5df06_6 e = .recorded ↔ e.scope check_67c994c5df06_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_67c994c5df06_6 e = .yes ∧ e.office check_67c994c5df06_6.handling = .yes ∧
      e.action check_67c994c5df06_6.handling = .yes :=
  recorded_iff check_67c994c5df06_6 e
example : tests check_67c994c5df06_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第八条（节选）　居民小组的划分，由居民委员会提出，报街道办事处或镇人民政府决定。
明列事项的承办核对
-/
def check_67c994c5df06_8 : Rule :=
  ⟨"居民小组的划分", .matter, "居民委员会提出，报街道办事处或镇人民政府决定"⟩
theorem rule_67c994c5df06_8 (e : Evidence) :
    review check_67c994c5df06_8 e = .recorded ↔ e.scope check_67c994c5df06_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_67c994c5df06_8 e = .yes ∧ e.office check_67c994c5df06_8.handling = .yes ∧
      e.action check_67c994c5df06_8.handling = .yes :=
  recorded_iff check_67c994c5df06_8 e
example : tests check_67c994c5df06_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十八条（节选）　会议的决定，由出席会议人的过半数通过，才能有效。
明列事项的承办核对
-/
def check_67c994c5df06_18 : Rule :=
  ⟨"会议的决定", .matter, "出席会议人的过半数通过，才能有效"⟩
theorem rule_67c994c5df06_18 (e : Evidence) :
    review check_67c994c5df06_18 e = .recorded ↔ e.scope check_67c994c5df06_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_67c994c5df06_18 e = .yes ∧ e.office check_67c994c5df06_18.handling = .yes ∧
      e.action check_67c994c5df06_18.handling = .yes :=
  recorded_iff check_67c994c5df06_18 e
example : tests check_67c994c5df06_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十六条（节选）　高等学校、中等专业学校、技工学校的教师培训经费，由自治区教育行政部门或其主管部门从教育事业费中按不少于教师工资总额的1%提取培训专项经费。
明列事项的承办核对
-/
def check_6ebbc5830e5a_16 : Rule :=
  ⟨"高等学校、中等专业学校、技工学校的教师培训经费", .matter, "自治区教育行政部门或其主管部门从教育事业费中按不少于教师工资总额的1%提取培训专项经费"⟩
theorem rule_6ebbc5830e5a_16 (e : Evidence) :
    review check_6ebbc5830e5a_16 e = .recorded ↔ e.scope check_6ebbc5830e5a_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6ebbc5830e5a_16 e = .yes ∧ e.office check_6ebbc5830e5a_16.handling = .yes ∧
      e.action check_6ebbc5830e5a_16.handling = .yes :=
  recorded_iff check_6ebbc5830e5a_16 e
example : tests check_6ebbc5830e5a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第七条（节选）　拉萨市、日喀则市、八一镇等防洪规划，由拉萨市、日喀则市人民政府、林芝地区行署组织水行政主管部门和其他有关部门依据流域防洪规划与区域防洪规划编制，防洪规划审批后纳入城镇总体规划。
明列事项的承办核对
-/
def check_ccf0a55f88fc_7 : Rule :=
  ⟨"拉萨市、日喀则市、八一镇等防洪规划", .matter, "拉萨市、日喀则市人民政府、林芝地区行署组织水行政主管部门和其他有关部门依据流域防洪规划与区域防洪规划编制，防洪规划审批后纳入城镇总体规划"⟩
theorem rule_ccf0a55f88fc_7 (e : Evidence) :
    review check_ccf0a55f88fc_7 e = .recorded ↔ e.scope check_ccf0a55f88fc_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ccf0a55f88fc_7 e = .yes ∧ e.office check_ccf0a55f88fc_7.handling = .yes ∧
      e.action check_ccf0a55f88fc_7.handling = .yes :=
  recorded_iff check_ccf0a55f88fc_7 e
example : tests check_ccf0a55f88fc_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十七条（节选）　工程建设项目建设过程中涉及多项测绘业务的，鼓励实行综合测绘，由建设单位委托具有相应资质的测绘单位按照国家和自治区有关标准一并进行测绘。
明列事项的承办核对
-/
def check_b60c080c7ac0_27 : Rule :=
  ⟨"工程建设项目建设过程中涉及多项测绘业务的，鼓励实行综合测绘", .matter, "建设单位委托具有相应资质的测绘单位按照国家和自治区有关标准一并进行测绘"⟩
theorem rule_b60c080c7ac0_27 (e : Evidence) :
    review check_b60c080c7ac0_27 e = .recorded ↔ e.scope check_b60c080c7ac0_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b60c080c7ac0_27 e = .yes ∧ e.office check_b60c080c7ac0_27.handling = .yes ∧
      e.action check_b60c080c7ac0_27.handling = .yes :=
  recorded_iff check_b60c080c7ac0_27 e
example : tests check_b60c080c7ac0_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十六条（节选）　立法规划、立法计划在执行过程中需要作适当调整的，由自治区人民代表大会常务委员会法制工作委员会根据专门委员会和有关方面的建议，提出方案，报主任会议审定。
明示前提的承办核对
-/
def check_53969ad9ee78_16 : Rule :=
  ⟨"立法规划、立法计划在执行过程中需要作适当调整的", .ifCase, "自治区人民代表大会常务委员会法制工作委员会根据专门委员会和有关方面的建议，提出方案，报主任会议审定"⟩
theorem rule_53969ad9ee78_16 (e : Evidence) :
    review check_53969ad9ee78_16 e = .recorded ↔ e.scope check_53969ad9ee78_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_53969ad9ee78_16 e = .yes ∧ e.office check_53969ad9ee78_16.handling = .yes ∧
      e.action check_53969ad9ee78_16.handling = .yes :=
  recorded_iff check_53969ad9ee78_16 e
example : tests check_53969ad9ee78_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
