import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十四条（节选）　农村自建房确需改变使用用途的，房屋所有权人应当对房屋质量安全是否符合用途改变后的要求进行技术鉴定，报乡(镇)人民政府规划建设办公室审核后,依法提出申请并经有权机关审核办理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c6a002628e8d_24 : Rule :=
  ⟨"农村自建房确需改变使用用途的", "房屋所有权人", "", "对房屋质量安全是否符合用途改变后的要求进行技术鉴定，报乡(镇)人民政府规划建设办公室审核后,依法提出申请并经有权机关审核办理", .duty⟩
theorem rule_c6a002628e8d_24 (e : Evidence) :
    review check_c6a002628e8d_24 e = outcome check_c6a002628e8d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6a002628e8d_24.context = .yes ∧ e.party check_c6a002628e8d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6a002628e8d_24.action = .yes ∧ qualification check_c6a002628e8d_24 e = .yes :=
  review_iff check_c6a002628e8d_24 e
example : tests check_c6a002628e8d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十三条（节选）　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff67299ea24b_33 : Rule :=
  ⟨"法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究", .choice⟩
theorem rule_ff67299ea24b_33 (e : Evidence) :
    review check_ff67299ea24b_33 e = outcome check_ff67299ea24b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff67299ea24b_33.context = .yes ∧ e.party check_ff67299ea24b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff67299ea24b_33.action = .yes ∧ qualification check_ff67299ea24b_33 e = .yes :=
  review_iff check_ff67299ea24b_33 e
example : tests check_ff67299ea24b_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十九条（节选）　保护珍稀、濒危的野生动植物，革除滥食野生动物陋习，禁止食用、非法买卖野生动物及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44829883b391_39 : Rule :=
  ⟨"保护珍稀、濒危的野生动植物，革除滥食野生动物陋习，", "本分句依上下文确定的适用主体", "", "食用、非法买卖野生动物及其制品", .ban⟩
theorem rule_44829883b391_39 (e : Evidence) :
    review check_44829883b391_39 e = outcome check_44829883b391_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_44829883b391_39.context = .yes ∧ e.party check_44829883b391_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44829883b391_39.action = .yes ∧ qualification check_44829883b391_39 e = .yes :=
  review_iff check_44829883b391_39 e
example : tests check_44829883b391_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十八条（节选）　位于居住区内的，村（居）民委员会、业主委员会和物业服务企业应当采取措施，保障收集、运输车辆作业道路通畅。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_49cfae28f287_38 : Rule :=
  ⟨"位于居住区内的", "村（居）民委员会、业主委员会和物业服务企业", "", "采取措施，保障收集、运输车辆作业道路通畅", .duty⟩
theorem rule_49cfae28f287_38 (e : Evidence) :
    review check_49cfae28f287_38 e = outcome check_49cfae28f287_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_49cfae28f287_38.context = .yes ∧ e.party check_49cfae28f287_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49cfae28f287_38.action = .yes ∧ qualification check_49cfae28f287_38 e = .yes :=
  review_iff check_49cfae28f287_38 e
example : tests check_49cfae28f287_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
