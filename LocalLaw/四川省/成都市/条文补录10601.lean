import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第八条（节选）　区（市）县的人民检察院检察长在本级人民代表大会选出或者辞去、罢免职务后，由市人民检察院检察长提请市人大常委会批准任免。
所列节点之后的承办核对
-/
def check_fd803b1c39d5_8 : Rule :=
  ⟨"区（市）县的人民检察院检察长在本级人民代表大会选出或者辞去、罢免职务后", .later, "市人民检察院检察长提请市人大常委会批准任免"⟩
theorem rule_fd803b1c39d5_8 (e : Evidence) :
    review check_fd803b1c39d5_8 e = .recorded ↔ e.scope check_fd803b1c39d5_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fd803b1c39d5_8 e = .yes ∧ e.office check_fd803b1c39d5_8.handling = .yes ∧
      e.action check_fd803b1c39d5_8.handling = .yes :=
  recorded_iff check_fd803b1c39d5_8 e
example : tests check_fd803b1c39d5_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第二十九条（节选）　提供虚假信息骗取会展业发展专项资金的，由会展业主管部门依法追回，记入本市失信企业名单并依法实施失信惩戒。
明示前提的承办核对
-/
def check_4043a63a668d_29 : Rule :=
  ⟨"提供虚假信息骗取会展业发展专项资金的", .ifCase, "会展业主管部门依法追回，记入本市失信企业名单并依法实施失信惩戒"⟩
theorem rule_4043a63a668d_29 (e : Evidence) :
    review check_4043a63a668d_29 e = .recorded ↔ e.scope check_4043a63a668d_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4043a63a668d_29 e = .yes ∧ e.office check_4043a63a668d_29.handling = .yes ∧
      e.action check_4043a63a668d_29.handling = .yes :=
  recorded_iff check_4043a63a668d_29 e
example : tests check_4043a63a668d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十七条（节选）　居家养老服务是指以家庭为基础，由政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，为居家生活的老年人提供的服务。
明列事项的承办核对
-/
def check_f429f881d0e9_17 : Rule :=
  ⟨"居家养老服务是指以家庭为基础", .matter, "政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，为居家生活的老年人提供的服务"⟩
theorem rule_f429f881d0e9_17 (e : Evidence) :
    review check_f429f881d0e9_17 e = .recorded ↔ e.scope check_f429f881d0e9_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f429f881d0e9_17 e = .yes ∧ e.office check_f429f881d0e9_17.handling = .yes ∧
      e.action check_f429f881d0e9_17.handling = .yes :=
  recorded_iff check_f429f881d0e9_17 e
example : tests check_f429f881d0e9_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十八条（节选）　经批准公布的历史建筑，由市、区（市）县规划主管部门纳入控制性详细规划管理。
明列事项的承办核对
-/
def check_25e98c4a04dc_18 : Rule :=
  ⟨"经批准公布的历史建筑", .matter, "市、区（市）县规划主管部门纳入控制性详细规划管理"⟩
theorem rule_25e98c4a04dc_18 (e : Evidence) :
    review check_25e98c4a04dc_18 e = .recorded ↔ e.scope check_25e98c4a04dc_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_25e98c4a04dc_18 e = .yes ∧ e.office check_25e98c4a04dc_18.handling = .yes ∧
      e.action check_25e98c4a04dc_18.handling = .yes :=
  recorded_iff check_25e98c4a04dc_18 e
example : tests check_25e98c4a04dc_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十七条（节选）　日常养护责任人不明确或者有异议的，由古树名木所在地区（市）县人民政府确定。
明示前提的承办核对
-/
def check_986f4c53a5f9_17 : Rule :=
  ⟨"日常养护责任人不明确或者有异议的", .ifCase, "古树名木所在地区（市）县人民政府确定"⟩
theorem rule_986f4c53a5f9_17 (e : Evidence) :
    review check_986f4c53a5f9_17 e = .recorded ↔ e.scope check_986f4c53a5f9_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_986f4c53a5f9_17 e = .yes ∧ e.office check_986f4c53a5f9_17.handling = .yes ∧
      e.action check_986f4c53a5f9_17.handling = .yes :=
  recorded_iff check_986f4c53a5f9_17 e
example : tests check_986f4c53a5f9_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第八条（节选）　对在市政工程设施管理维护工作中成绩显著的单位和个人，由市和区（市）县人民政府、市政工程设施主管部门给予表扬或者奖励。
明列事项的承办核对
-/
def check_9d62371b0773_8 : Rule :=
  ⟨"对在市政工程设施管理维护工作中成绩显著的单位和个人", .matter, "市和区（市）县人民政府、市政工程设施主管部门给予表扬或者奖励"⟩
theorem rule_9d62371b0773_8 (e : Evidence) :
    review check_9d62371b0773_8 e = .recorded ↔ e.scope check_9d62371b0773_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9d62371b0773_8 e = .yes ∧ e.office check_9d62371b0773_8.handling = .yes ∧
      e.action check_9d62371b0773_8.handling = .yes :=
  recorded_iff check_9d62371b0773_8 e
example : tests check_9d62371b0773_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五十六条（节选）　本条例规定的执法事项，纳入城市管理综合行政执法范围的，由市、区（市）县城市管理综合行政执法部门实施。
明示前提的承办核对
-/
def check_fdf4e9e1e583_56 : Rule :=
  ⟨"本条例规定的执法事项，纳入城市管理综合行政执法范围的", .ifCase, "市、区（市）县城市管理综合行政执法部门实施"⟩
theorem rule_fdf4e9e1e583_56 (e : Evidence) :
    review check_fdf4e9e1e583_56 e = .recorded ↔ e.scope check_fdf4e9e1e583_56.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fdf4e9e1e583_56 e = .yes ∧ e.office check_fdf4e9e1e583_56.handling = .yes ∧
      e.action check_fdf4e9e1e583_56.handling = .yes :=
  recorded_iff check_fdf4e9e1e583_56 e
example : tests check_fdf4e9e1e583_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
