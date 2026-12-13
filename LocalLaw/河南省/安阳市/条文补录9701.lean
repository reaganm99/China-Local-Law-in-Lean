import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三条（节选）　城市市容和环境卫生管理工作应当坚持以人民为中心，遵循统一领导、分级负责、属地管理、部门联动、公众参与、社会监督的原则，实现城市共治共管、共建共享。
应为事项正反记录核对
-/
def check_9c84fe52b9f0_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作", .duty, "坚持以人民为中心，遵循统一领导、分级负责、属地管理、部门联动、公众参与、社会监督的原则，实现城市共治共管、共建共享"⟩
theorem rule_9c84fe52b9f0_3 (e : Evidence) :
    (review check_9c84fe52b9f0_3 e = present check_9c84fe52b9f0_3.mode ↔ eligible check_9c84fe52b9f0_3 e ∧
      e.confirms check_9c84fe52b9f0_3.conduct = .yes ∧ e.refutes check_9c84fe52b9f0_3.conduct = .no) ∧
    (review check_9c84fe52b9f0_3 e = absent check_9c84fe52b9f0_3.mode ↔ eligible check_9c84fe52b9f0_3 e ∧
      e.confirms check_9c84fe52b9f0_3.conduct = .no ∧ e.refutes check_9c84fe52b9f0_3.conduct = .yes) ∧
    (review check_9c84fe52b9f0_3 e = .conflict ↔ eligible check_9c84fe52b9f0_3 e ∧
      e.confirms check_9c84fe52b9f0_3.conduct = .yes ∧ e.refutes check_9c84fe52b9f0_3.conduct = .yes) :=
  outcomes check_9c84fe52b9f0_3 e
example : tests check_9c84fe52b9f0_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十四条（节选）　从事车辆清洗、维修、装饰的经营者，应当在室内或者院内等专门场地作业，并对作业场所进出口进行硬化，设置排污设施，保持场所以及周边路面整洁、无污水，地砖无松动。
应为事项正反记录核对
-/
def check_9c84fe52b9f0_24 : Rule :=
  ⟨"从事车辆清洗、维修、装饰的经营者，", .duty, "在室内或者院内等专门场地作业，并对作业场所进出口进行硬化，设置排污设施，保持场所以及周边路面整洁、无污水，地砖无松动"⟩
theorem rule_9c84fe52b9f0_24 (e : Evidence) :
    (review check_9c84fe52b9f0_24 e = present check_9c84fe52b9f0_24.mode ↔ eligible check_9c84fe52b9f0_24 e ∧
      e.confirms check_9c84fe52b9f0_24.conduct = .yes ∧ e.refutes check_9c84fe52b9f0_24.conduct = .no) ∧
    (review check_9c84fe52b9f0_24 e = absent check_9c84fe52b9f0_24.mode ↔ eligible check_9c84fe52b9f0_24 e ∧
      e.confirms check_9c84fe52b9f0_24.conduct = .no ∧ e.refutes check_9c84fe52b9f0_24.conduct = .yes) ∧
    (review check_9c84fe52b9f0_24 e = .conflict ↔ eligible check_9c84fe52b9f0_24 e ∧
      e.confirms check_9c84fe52b9f0_24.conduct = .yes ∧ e.refutes check_9c84fe52b9f0_24.conduct = .yes) :=
  outcomes check_9c84fe52b9f0_24 e
example : tests check_9c84fe52b9f0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十四条（节选）　实施老旧低效楼宇更新的，应当优化业态结构，完善建筑物安全和使用功能，满足现代商务办公需求。
应为事项正反记录核对
-/
def check_5c2b80da91fe_24 : Rule :=
  ⟨"实施老旧低效楼宇更新的，", .duty, "优化业态结构，完善建筑物安全和使用功能，满足现代商务办公需求"⟩
theorem rule_5c2b80da91fe_24 (e : Evidence) :
    (review check_5c2b80da91fe_24 e = present check_5c2b80da91fe_24.mode ↔ eligible check_5c2b80da91fe_24 e ∧
      e.confirms check_5c2b80da91fe_24.conduct = .yes ∧ e.refutes check_5c2b80da91fe_24.conduct = .no) ∧
    (review check_5c2b80da91fe_24 e = absent check_5c2b80da91fe_24.mode ↔ eligible check_5c2b80da91fe_24 e ∧
      e.confirms check_5c2b80da91fe_24.conduct = .no ∧ e.refutes check_5c2b80da91fe_24.conduct = .yes) ∧
    (review check_5c2b80da91fe_24 e = .conflict ↔ eligible check_5c2b80da91fe_24 e ∧
      e.confirms check_5c2b80da91fe_24.conduct = .yes ∧ e.refutes check_5c2b80da91fe_24.conduct = .yes) :=
  outcomes check_5c2b80da91fe_24 e
example : tests check_5c2b80da91fe_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十六条（节选）　城市更新项目应当权属清晰、界址明确、面积准确，实施更新后依法申请不动产登记。
应为事项正反记录核对
-/
def check_5c2b80da91fe_36 : Rule :=
  ⟨"城市更新项目", .duty, "权属清晰、界址明确、面积准确，实施更新后依法申请不动产登记"⟩
theorem rule_5c2b80da91fe_36 (e : Evidence) :
    (review check_5c2b80da91fe_36 e = present check_5c2b80da91fe_36.mode ↔ eligible check_5c2b80da91fe_36 e ∧
      e.confirms check_5c2b80da91fe_36.conduct = .yes ∧ e.refutes check_5c2b80da91fe_36.conduct = .no) ∧
    (review check_5c2b80da91fe_36 e = absent check_5c2b80da91fe_36.mode ↔ eligible check_5c2b80da91fe_36 e ∧
      e.confirms check_5c2b80da91fe_36.conduct = .no ∧ e.refutes check_5c2b80da91fe_36.conduct = .yes) ∧
    (review check_5c2b80da91fe_36 e = .conflict ↔ eligible check_5c2b80da91fe_36 e ∧
      e.confirms check_5c2b80da91fe_36.conduct = .yes ∧ e.refutes check_5c2b80da91fe_36.conduct = .yes) :=
  outcomes check_5c2b80da91fe_36 e
example : tests check_5c2b80da91fe_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十四条（节选）　确需更换行道树树种的，市园林绿化行政主管部门应当组织专家进行论证，提出论证意见和调整方案，并向社会公开征求意见。
应为事项正反记录核对
-/
def check_8fc54c951ed8_14 : Rule :=
  ⟨"确需更换行道树树种的，市园林绿化行政主管部门", .duty, "组织专家进行论证，提出论证意见和调整方案，并向社会公开征求意见"⟩
theorem rule_8fc54c951ed8_14 (e : Evidence) :
    (review check_8fc54c951ed8_14 e = present check_8fc54c951ed8_14.mode ↔ eligible check_8fc54c951ed8_14 e ∧
      e.confirms check_8fc54c951ed8_14.conduct = .yes ∧ e.refutes check_8fc54c951ed8_14.conduct = .no) ∧
    (review check_8fc54c951ed8_14 e = absent check_8fc54c951ed8_14.mode ↔ eligible check_8fc54c951ed8_14 e ∧
      e.confirms check_8fc54c951ed8_14.conduct = .no ∧ e.refutes check_8fc54c951ed8_14.conduct = .yes) ∧
    (review check_8fc54c951ed8_14 e = .conflict ↔ eligible check_8fc54c951ed8_14 e ∧
      e.confirms check_8fc54c951ed8_14.conduct = .yes ∧ e.refutes check_8fc54c951ed8_14.conduct = .yes) :=
  outcomes check_8fc54c951ed8_14 e
example : tests check_8fc54c951ed8_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_69e1f0ff1adc_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_69e1f0ff1adc_3 (e : Evidence) :
    (review check_69e1f0ff1adc_3 e = present check_69e1f0ff1adc_3.mode ↔ eligible check_69e1f0ff1adc_3 e ∧
      e.confirms check_69e1f0ff1adc_3.conduct = .yes ∧ e.refutes check_69e1f0ff1adc_3.conduct = .no) ∧
    (review check_69e1f0ff1adc_3 e = absent check_69e1f0ff1adc_3.mode ↔ eligible check_69e1f0ff1adc_3 e ∧
      e.confirms check_69e1f0ff1adc_3.conduct = .no ∧ e.refutes check_69e1f0ff1adc_3.conduct = .yes) ∧
    (review check_69e1f0ff1adc_3 e = .conflict ↔ eligible check_69e1f0ff1adc_3 e ∧
      e.confirms check_69e1f0ff1adc_3.conduct = .yes ∧ e.refutes check_69e1f0ff1adc_3.conduct = .yes) :=
  outcomes check_69e1f0ff1adc_3 e
example : tests check_69e1f0ff1adc_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十条（节选）　在城市建成区及其周边地区和环境脆弱敏感区周边建设的钢铁、水泥、煤化工、平板玻璃、建筑陶瓷等重点污染企业应当按照规定期限搬迁、升级改造或者转型、退出。
应为事项正反记录核对
-/
def check_69e1f0ff1adc_20 : Rule :=
  ⟨"在城市建成区及其周边地区和环境脆弱敏感区周边建设的钢铁、水泥、煤化工、平板玻璃、建筑陶瓷等重点污染企业", .duty, "按照规定期限搬迁、升级改造或者转型、退出"⟩
theorem rule_69e1f0ff1adc_20 (e : Evidence) :
    (review check_69e1f0ff1adc_20 e = present check_69e1f0ff1adc_20.mode ↔ eligible check_69e1f0ff1adc_20 e ∧
      e.confirms check_69e1f0ff1adc_20.conduct = .yes ∧ e.refutes check_69e1f0ff1adc_20.conduct = .no) ∧
    (review check_69e1f0ff1adc_20 e = absent check_69e1f0ff1adc_20.mode ↔ eligible check_69e1f0ff1adc_20 e ∧
      e.confirms check_69e1f0ff1adc_20.conduct = .no ∧ e.refutes check_69e1f0ff1adc_20.conduct = .yes) ∧
    (review check_69e1f0ff1adc_20 e = .conflict ↔ eligible check_69e1f0ff1adc_20 e ∧
      e.confirms check_69e1f0ff1adc_20.conduct = .yes ∧ e.refutes check_69e1f0ff1adc_20.conduct = .yes) :=
  outcomes check_69e1f0ff1adc_20 e
example : tests check_69e1f0ff1adc_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
