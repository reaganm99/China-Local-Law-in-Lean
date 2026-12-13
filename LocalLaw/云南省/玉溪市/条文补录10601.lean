import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十一条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_9585e9b28bbf_31 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_9585e9b28bbf_31 (e : Evidence) :
    review check_9585e9b28bbf_31 e = .recorded ↔ e.scope check_9585e9b28bbf_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9585e9b28bbf_31 e = .yes ∧ e.office check_9585e9b28bbf_31.handling = .yes ∧
      e.action check_9585e9b28bbf_31.handling = .yes :=
  recorded_iff check_9585e9b28bbf_31 e
example : tests check_9585e9b28bbf_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十五条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_9585e9b28bbf_35 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_9585e9b28bbf_35 (e : Evidence) :
    review check_9585e9b28bbf_35 e = .recorded ↔ e.scope check_9585e9b28bbf_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9585e9b28bbf_35 e = .yes ∧ e.office check_9585e9b28bbf_35.handling = .yes ∧
      e.action check_9585e9b28bbf_35.handling = .yes :=
  recorded_iff check_9585e9b28bbf_35 e
example : tests check_9585e9b28bbf_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十二条（节选）　利用老旧小区、国家机关、企业事业单位的空闲地或者建（构）筑物新建改建养老、托育、停车、电动自行车及汽车充电设施等配套服务设施的，由实施主体与物业权利人协商签订改造管理使用协议，明确各方权利义务。
明示前提的承办核对
-/
def check_bf961083adc0_22 : Rule :=
  ⟨"利用老旧小区、国家机关、企业事业单位的空闲地或者建（构）筑物新建改建养老、托育、停车、电动自行车及汽车充电设施等配套服务设施的", .ifCase, "实施主体与物业权利人协商签订改造管理使用协议，明确各方权利义务"⟩
theorem rule_bf961083adc0_22 (e : Evidence) :
    review check_bf961083adc0_22 e = .recorded ↔ e.scope check_bf961083adc0_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf961083adc0_22 e = .yes ∧ e.office check_bf961083adc0_22.handling = .yes ∧
      e.action check_bf961083adc0_22.handling = .yes :=
  recorded_iff check_bf961083adc0_22 e
example : tests check_bf961083adc0_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十一条（节选）　权属不明、管界不清的，由县（区）人民政府按照方便养护的原则确定养护责任主体。
明示前提的承办核对
-/
def check_841d63c6c2e1_21 : Rule :=
  ⟨"权属不明、管界不清的", .ifCase, "县（区）人民政府按照方便养护的原则确定养护责任主体"⟩
theorem rule_841d63c6c2e1_21 (e : Evidence) :
    review check_841d63c6c2e1_21 e = .recorded ↔ e.scope check_841d63c6c2e1_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_841d63c6c2e1_21 e = .yes ∧ e.office check_841d63c6c2e1_21.handling = .yes ∧
      e.action check_841d63c6c2e1_21.handling = .yes :=
  recorded_iff check_841d63c6c2e1_21 e
example : tests check_841d63c6c2e1_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十二条（节选）　迁移异地所需费用，由建设单位列入建设工程预算。
明列事项的承办核对
-/
def check_5db6512e4cd0_22 : Rule :=
  ⟨"迁移异地所需费用", .matter, "建设单位列入建设工程预算"⟩
theorem rule_5db6512e4cd0_22 (e : Evidence) :
    review check_5db6512e4cd0_22 e = .recorded ↔ e.scope check_5db6512e4cd0_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5db6512e4cd0_22 e = .yes ∧ e.office check_5db6512e4cd0_22.handling = .yes ∧
      e.action check_5db6512e4cd0_22.handling = .yes :=
  recorded_iff check_5db6512e4cd0_22 e
example : tests check_5db6512e4cd0_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
