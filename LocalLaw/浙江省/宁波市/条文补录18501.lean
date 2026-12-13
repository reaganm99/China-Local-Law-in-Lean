import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第六十二条（节选）　违反本条例规定，企业事业单位和其他生产经营者发生管道泄漏不及时检测并修复的，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
按条内指引核对完整前件与可选分支
-/
def check_32273f68a95a_62 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者发生管道泄漏不及时检测并修复的，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .option⟩
theorem rule_32273f68a95a_62 (e : Evidence) :
    applyRule check_32273f68a95a_62 e = result check_32273f68a95a_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32273f68a95a_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32273f68a95a_62.response = .yes :=
  triggered_iff check_32273f68a95a_62 e
example : tests check_32273f68a95a_62 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十六条（节选）　用人单位及有关人员有下列行为之一的，有关行政管理部门应当依法做出相应处理；
按条内指引核对完整前件与应办分支
-/
def check_832f856add25_26 : Rule :=
  ⟨"用人单位及有关人员有下列行为之一的", "有关行政管理部门应当依法做出相应处理", .duty⟩
theorem rule_832f856add25_26 (e : Evidence) :
    applyRule check_832f856add25_26 e = result check_832f856add25_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_832f856add25_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_832f856add25_26.response = .yes :=
  triggered_iff check_832f856add25_26 e
example : tests check_832f856add25_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十七条（节选）　违反本条例，有下列情形的，由审批机关或者其他有关行政管理部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_3ee3c60b51c1_37 : Rule :=
  ⟨"违反本条例，有下列情形的", "由审批机关或者其他有关行政管理部门责令限期改正", .assignment⟩
theorem rule_3ee3c60b51c1_37 (e : Evidence) :
    applyRule check_3ee3c60b51c1_37 e = result check_3ee3c60b51c1_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ee3c60b51c1_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ee3c60b51c1_37.response = .yes :=
  triggered_iff check_3ee3c60b51c1_37 e
example : tests check_3ee3c60b51c1_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十六条（节选）　医疗机构应当根据精神障碍者的病情，为其提供积极、适当的治疗，需要住院治疗的，应当符合住院治疗标准。
按条内指引核对完整前件与应办分支
-/
def check_37398e1d1bef_26 : Rule :=
  ⟨"医疗机构应当根据精神障碍者的病情，为其提供积极、适当的治疗，需要住院治疗的", "应当符合住院治疗标准", .duty⟩
theorem rule_37398e1d1bef_26 (e : Evidence) :
    applyRule check_37398e1d1bef_26 e = result check_37398e1d1bef_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37398e1d1bef_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37398e1d1bef_26.response = .yes :=
  triggered_iff check_37398e1d1bef_26 e
example : tests check_37398e1d1bef_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
