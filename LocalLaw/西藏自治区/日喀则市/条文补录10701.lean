import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第九条（节选）　责任人按照垃圾分类管理要求，应当在规定的时间和地点投放垃圾。
主语或事项与履行记录
-/
def check_fc4cb7b49f83_9 : Rule :=
  ⟨"责任人按照垃圾分类管理要求，", .subject, "应当在规定的时间和地点投放垃圾"⟩
theorem rule_fc4cb7b49f83_9 (e : Evidence) :
    review check_fc4cb7b49f83_9 e = .supports ↔ e.scope check_fc4cb7b49f83_9.lead = .yes ∧
      e.subject check_fc4cb7b49f83_9.lead = .yes ∧ frameMatches check_fc4cb7b49f83_9 e = .yes ∧ e.excepted = .no ∧
      found check_fc4cb7b49f83_9 e true = true ∧ found check_fc4cb7b49f83_9 e false = false :=
  support_iff check_fc4cb7b49f83_9 e
example : tests check_fc4cb7b49f83_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第十四条（节选）　监督员履行职责时应当佩戴城市管理部门统一制发的标志。
办理场合与履行记录
-/
def check_fc4cb7b49f83_14 : Rule :=
  ⟨"监督员履行职责时", .event, "应当佩戴城市管理部门统一制发的标志"⟩
theorem rule_fc4cb7b49f83_14 (e : Evidence) :
    review check_fc4cb7b49f83_14 e = .supports ↔ e.scope check_fc4cb7b49f83_14.lead = .yes ∧
      e.subject check_fc4cb7b49f83_14.lead = .yes ∧ frameMatches check_fc4cb7b49f83_14 e = .yes ∧ e.excepted = .no ∧
      found check_fc4cb7b49f83_14 e true = true ∧ found check_fc4cb7b49f83_14 e false = false :=
  support_iff check_fc4cb7b49f83_14 e
example : tests check_fc4cb7b49f83_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十六条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_64f67de40245_56 : Rule :=
  ⟨"市人民代表大会代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_64f67de40245_56 (e : Evidence) :
    review check_64f67de40245_56 e = .supports ↔ e.scope check_64f67de40245_56.lead = .yes ∧
      e.subject check_64f67de40245_56.lead = .yes ∧ frameMatches check_64f67de40245_56 e = .yes ∧ e.excepted = .no ∧
      found check_64f67de40245_56 e true = true ∧ found check_64f67de40245_56 e false = false :=
  support_iff check_64f67de40245_56 e
example : tests check_64f67de40245_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五条（节选）　城市总体规划、镇总体规划以及乡规划和村庄规划的编制，应当依据国民经济和社会发展规划，按照下一层次规划服从上一层次规划、专业或者专项规划服从总体规划、规划之间协调一致的原则进行编制，体现主体功能区规划的要求，并与土地利用总体规划、生态环境保护规划等规划相衔接。
主语或事项与履行记录
-/
def check_0ad143170747_5 : Rule :=
  ⟨"城市总体规划、镇总体规划以及乡规划和村庄规划的编制，", .subject, "应当依据国民经济和社会发展规划，按照下一层次规划服从上一层次规划、专业或者专项规划服从总体规划、规划之间协调一致的原则进行编制，体现主体功能区规划的要求，并与土地利用总体规划、生态环境保护规划等规划相衔接"⟩
theorem rule_0ad143170747_5 (e : Evidence) :
    review check_0ad143170747_5 e = .supports ↔ e.scope check_0ad143170747_5.lead = .yes ∧
      e.subject check_0ad143170747_5.lead = .yes ∧ frameMatches check_0ad143170747_5 e = .yes ∧ e.excepted = .no ∧
      found check_0ad143170747_5 e true = true ∧ found check_0ad143170747_5 e false = false :=
  support_iff check_0ad143170747_5 e
example : tests check_0ad143170747_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十八条（节选）　单位和个人开发利用地下空间，应当办理规划审批和法律法规规定的其他审批事项。
主语或事项与履行记录
-/
def check_0ad143170747_18 : Rule :=
  ⟨"单位和个人开发利用地下空间，", .subject, "应当办理规划审批和法律法规规定的其他审批事项"⟩
theorem rule_0ad143170747_18 (e : Evidence) :
    review check_0ad143170747_18 e = .supports ↔ e.scope check_0ad143170747_18.lead = .yes ∧
      e.subject check_0ad143170747_18.lead = .yes ∧ frameMatches check_0ad143170747_18 e = .yes ∧ e.excepted = .no ∧
      found check_0ad143170747_18 e true = true ∧ found check_0ad143170747_18 e false = false :=
  support_iff check_0ad143170747_18 e
example : tests check_0ad143170747_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第四条（节选）　城镇供水用水，应当以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，遵循合理开发水源和计划用水、节约用水相结合，保障水质水压并重，优先保障生活用水、统筹兼顾生产以及其他用水的原则。
主语或事项与履行记录
-/
def check_ce05725505c1_4 : Rule :=
  ⟨"城镇供水用水，", .subject, "应当以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，遵循合理开发水源和计划用水、节约用水相结合，保障水质水压并重，优先保障生活用水、统筹兼顾生产以及其他用水的原则"⟩
theorem rule_ce05725505c1_4 (e : Evidence) :
    review check_ce05725505c1_4 e = .supports ↔ e.scope check_ce05725505c1_4.lead = .yes ∧
      e.subject check_ce05725505c1_4.lead = .yes ∧ frameMatches check_ce05725505c1_4 e = .yes ∧ e.excepted = .no ∧
      found check_ce05725505c1_4 e true = true ∧ found check_ce05725505c1_4 e false = false :=
  support_iff check_ce05725505c1_4 e
example : tests check_ce05725505c1_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十九条（节选）　从事洗浴、洗车、屠宰、加油、加气等活动的企业事业单位、个体工商户应当自行建设沉砂池、隔油池、化粪池或者检查井等污水处理设施，定期清疏，保证外排水质达到排入排水管网标准。
主语或事项与履行记录
-/
def check_923ae85274b8_19 : Rule :=
  ⟨"从事洗浴、洗车、屠宰、加油、加气等活动的企业事业单位、个体工商户", .subject, "应当自行建设沉砂池、隔油池、化粪池或者检查井等污水处理设施，定期清疏，保证外排水质达到排入排水管网标准"⟩
theorem rule_923ae85274b8_19 (e : Evidence) :
    review check_923ae85274b8_19 e = .supports ↔ e.scope check_923ae85274b8_19.lead = .yes ∧
      e.subject check_923ae85274b8_19.lead = .yes ∧ frameMatches check_923ae85274b8_19 e = .yes ∧ e.excepted = .no ∧
      found check_923ae85274b8_19 e true = true ∧ found check_923ae85274b8_19 e false = false :=
  support_iff check_923ae85274b8_19 e
example : tests check_923ae85274b8_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十五条（节选）　物业服务区域内规划用于停放车辆的车位、车库，应当首先满足业主的需要。
主语或事项与履行记录
-/
def check_b6f896f333dd_35 : Rule :=
  ⟨"物业服务区域内规划用于停放车辆的车位、车库，", .subject, "应当首先满足业主的需要"⟩
theorem rule_b6f896f333dd_35 (e : Evidence) :
    review check_b6f896f333dd_35 e = .supports ↔ e.scope check_b6f896f333dd_35.lead = .yes ∧
      e.subject check_b6f896f333dd_35.lead = .yes ∧ frameMatches check_b6f896f333dd_35 e = .yes ∧ e.excepted = .no ∧
      found check_b6f896f333dd_35 e true = true ∧ found check_b6f896f333dd_35 e false = false :=
  support_iff check_b6f896f333dd_35 e
example : tests check_b6f896f333dd_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十一条（节选）　市、雅鲁藏布江流域县（区）人民政府应当支持、引导绿色低碳技术研发推广，鼓励企业采用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用。
主语或事项与履行记录
-/
def check_9b3688ca4533_41 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", .subject, "应当支持、引导绿色低碳技术研发推广，鼓励企业采用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用"⟩
theorem rule_9b3688ca4533_41 (e : Evidence) :
    review check_9b3688ca4533_41 e = .supports ↔ e.scope check_9b3688ca4533_41.lead = .yes ∧
      e.subject check_9b3688ca4533_41.lead = .yes ∧ frameMatches check_9b3688ca4533_41 e = .yes ∧ e.excepted = .no ∧
      found check_9b3688ca4533_41 e true = true ∧ found check_9b3688ca4533_41 e false = false :=
  support_iff check_9b3688ca4533_41 e
example : tests check_9b3688ca4533_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
