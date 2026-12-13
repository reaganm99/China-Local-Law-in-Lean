import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十三条（节选）　如有重要发现，由市文物行政管理部门报省文物行政管理部门处理。
明列事项的承办核对
-/
def check_12c9344db151_23 : Rule :=
  ⟨"如有重要发现", .matter, "市文物行政管理部门报省文物行政管理部门处理"⟩
theorem rule_12c9344db151_23 (e : Evidence) :
    review check_12c9344db151_23 e = .recorded ↔ e.scope check_12c9344db151_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12c9344db151_23 e = .yes ∧ e.office check_12c9344db151_23.handling = .yes ∧
      e.action check_12c9344db151_23.handling = .yes :=
  recorded_iff check_12c9344db151_23 e
example : tests check_12c9344db151_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十五条（节选）　拣选文物中发现一、二级文物，应报告省、市文物行政管理部门，由省、市文物鉴定委员会鉴定确认并提出奖励建议。
明列事项的承办核对
-/
def check_12c9344db151_35 : Rule :=
  ⟨"拣选文物中发现一、二级文物，应报告省、市文物行政管理部门", .matter, "省、市文物鉴定委员会鉴定确认并提出奖励建议"⟩
theorem rule_12c9344db151_35 (e : Evidence) :
    review check_12c9344db151_35 e = .recorded ↔ e.scope check_12c9344db151_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12c9344db151_35 e = .yes ∧ e.office check_12c9344db151_35.handling = .yes ∧
      e.action check_12c9344db151_35.handling = .yes :=
  recorded_iff check_12c9344db151_35 e
example : tests check_12c9344db151_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十七条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会、常务委员会工作机构或办事机构的审议意见的报告，由分组会议对地方性法规草案进行初步审议。
明列事项的承办核对
-/
def check_16dfab14d359_27 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会、常务委员会工作机构或办事机构的审议意见的报告", .matter, "分组会议对地方性法规草案进行初步审议"⟩
theorem rule_16dfab14d359_27 (e : Evidence) :
    review check_16dfab14d359_27 e = .recorded ↔ e.scope check_16dfab14d359_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_16dfab14d359_27 e = .yes ∧ e.office check_16dfab14d359_27.handling = .yes ∧
      e.action check_16dfab14d359_27.handling = .yes :=
  recorded_iff check_16dfab14d359_27 e
example : tests check_16dfab14d359_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十四条（节选）　物业管理区域内利用业主的共有部分、共用设施设备进行汽车停放、设置广告、出租场地等经营产生的收入，由物业服务人与业主大会按照协商的比例，扣除合理成本之后所得收益为公共收益。
明列事项的承办核对
-/
def check_f5f9713e0230_44 : Rule :=
  ⟨"物业管理区域内利用业主的共有部分、共用设施设备进行汽车停放、设置广告、出租场地等经营产生的收入", .matter, "物业服务人与业主大会按照协商的比例，扣除合理成本之后所得收益为公共收益"⟩
theorem rule_f5f9713e0230_44 (e : Evidence) :
    review check_f5f9713e0230_44 e = .recorded ↔ e.scope check_f5f9713e0230_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f5f9713e0230_44 e = .yes ∧ e.office check_f5f9713e0230_44.handling = .yes ∧
      e.action check_f5f9713e0230_44.handling = .yes :=
  recorded_iff check_f5f9713e0230_44 e
example : tests check_f5f9713e0230_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十五条（节选）　历史文化名城价值受到严重影响的，自然资源和规划主管部门会同文物、住房和城乡建设等主管部门评估论证后，由本级人民政府责成有关部门采取补救措施，限期整改。
所列节点之后的承办核对
-/
def check_1729a8f7a203_35 : Rule :=
  ⟨"历史文化名城价值受到严重影响的，自然资源和规划主管部门会同文物、住房和城乡建设等主管部门评估论证后", .later, "本级人民政府责成有关部门采取补救措施，限期整改"⟩
theorem rule_1729a8f7a203_35 (e : Evidence) :
    review check_1729a8f7a203_35 e = .recorded ↔ e.scope check_1729a8f7a203_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1729a8f7a203_35 e = .yes ∧ e.office check_1729a8f7a203_35.handling = .yes ∧
      e.action check_1729a8f7a203_35.handling = .yes :=
  recorded_iff check_1729a8f7a203_35 e
example : tests check_1729a8f7a203_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十七条（节选）　单位或者个人因保护古树名木受到损失或者需要搬迁的，由县（市、区）人民政府给予补偿。
明示前提的承办核对
-/
def check_e841f9f58b3b_17 : Rule :=
  ⟨"单位或者个人因保护古树名木受到损失或者需要搬迁的", .ifCase, "县（市、区）人民政府给予补偿"⟩
theorem rule_e841f9f58b3b_17 (e : Evidence) :
    review check_e841f9f58b3b_17 e = .recorded ↔ e.scope check_e841f9f58b3b_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e841f9f58b3b_17 e = .yes ∧ e.office check_e841f9f58b3b_17.handling = .yes ∧
      e.action check_e841f9f58b3b_17.handling = .yes :=
  recorded_iff check_e841f9f58b3b_17 e
example : tests check_e841f9f58b3b_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第十三条（节选）　村级道路的绿化以及路树管理，由乡（镇）人民政府统一规划，并组织村民委员会具体实施。
明列事项的承办核对
-/
def check_51c67d151935_13 : Rule :=
  ⟨"村级道路的绿化以及路树管理", .matter, "乡（镇）人民政府统一规划，并组织村民委员会具体实施"⟩
theorem rule_51c67d151935_13 (e : Evidence) :
    review check_51c67d151935_13 e = .recorded ↔ e.scope check_51c67d151935_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_51c67d151935_13 e = .yes ∧ e.office check_51c67d151935_13.handling = .yes ∧
      e.action check_51c67d151935_13.handling = .yes :=
  recorded_iff check_51c67d151935_13 e
example : tests check_51c67d151935_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第四条（节选）　在开发、利用、节约、保护和管理水资源等方面成绩显著的单位和个人，由市、县（区）人民政府给予表彰。
明列事项的承办核对
-/
def check_a9d4d3f23301_4 : Rule :=
  ⟨"在开发、利用、节约、保护和管理水资源等方面成绩显著的单位和个人", .matter, "市、县（区）人民政府给予表彰"⟩
theorem rule_a9d4d3f23301_4 (e : Evidence) :
    review check_a9d4d3f23301_4 e = .recorded ↔ e.scope check_a9d4d3f23301_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9d4d3f23301_4 e = .yes ∧ e.office check_a9d4d3f23301_4.handling = .yes ∧
      e.action check_a9d4d3f23301_4.handling = .yes :=
  recorded_iff check_a9d4d3f23301_4 e
example : tests check_a9d4d3f23301_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
