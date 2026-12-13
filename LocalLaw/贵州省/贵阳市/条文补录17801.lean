import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第六条（节选）　禁止任何单位和个人侮辱、体罚、虐待或者纵容他人侮辱、体罚、虐待社区戒毒康复人员。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_454554ce01c4_6 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人侮辱、体罚、虐待或者纵容他人侮辱、体罚、虐待社区戒毒康复人员", .ban⟩
theorem rule_454554ce01c4_6 (e : Evidence) :
    review check_454554ce01c4_6 e = outcome check_454554ce01c4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_6.context = .yes ∧ e.party check_454554ce01c4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_6.action = .yes ∧ qualification check_454554ce01c4_6 e = .yes :=
  review_iff check_454554ce01c4_6 e
example : tests check_454554ce01c4_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十三条（节选）　患有严重疾病的社区戒毒人员可以由执行地的乡（镇）人民政府、街道办事处送医疗机构设置的收治病残吸毒人员的专门区域进行治疗，治疗1日折抵社区戒毒1日。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_454554ce01c4_33 : Rule :=
  ⟨"本条适用范围与共同条件", "患有严重疾病的社区戒毒人员", "", "由执行地的乡（镇）人民政府、街道办事处送医疗机构设置的收治病残吸毒人员的专门区域进行治疗，治疗1日折抵社区戒毒1日", .choice⟩
theorem rule_454554ce01c4_33 (e : Evidence) :
    review check_454554ce01c4_33 e = outcome check_454554ce01c4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_33.context = .yes ∧ e.party check_454554ce01c4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_33.action = .yes ∧ qualification check_454554ce01c4_33 e = .yes :=
  review_iff check_454554ce01c4_33 e
example : tests check_454554ce01c4_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十九条（节选）　乡（镇）人民政府、街道办事处根据本辖区社区戒毒康复人员分布情况，可以设立社会化戒毒康复站，通过部门联动配合、政府购买服务和引导社会服务机构、志愿服务组织、社区戒毒康复人员家属等共同参与，提供戒毒治疗、身心康复、技能培训、就业扶持、关怀救助、文化体育等服务。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_454554ce01c4_39 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处根据本辖区社区戒毒康复人员分布情况，", "本分句依上下文确定的适用主体", "", "设立社会化戒毒康复站，通过部门联动配合、政府购买服务和引导社会服务机构、志愿服务组织、社区戒毒康复人员家属等共同参与，提供戒毒治疗、身心康复、技能培训、就业扶持、关怀救助、文化体育等服务", .choice⟩
theorem rule_454554ce01c4_39 (e : Evidence) :
    review check_454554ce01c4_39 e = outcome check_454554ce01c4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_39.context = .yes ∧ e.party check_454554ce01c4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_39.action = .yes ∧ qualification check_454554ce01c4_39 e = .yes :=
  review_iff check_454554ce01c4_39 e
example : tests check_454554ce01c4_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
