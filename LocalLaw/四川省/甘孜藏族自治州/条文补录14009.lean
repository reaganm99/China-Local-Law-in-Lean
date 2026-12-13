import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二条（节选）　法律、法规对传统村落保护范围内涉及文物、红色资源、非物质文化遗产和历史建筑保护等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_1a9fd1a0ccfc_2 : Rule :=
  ⟨"法律、法规对传统村落保护范围内涉及文物、红色资源、非物质文化遗产和历史建筑保护等有规定的", "从其规定", .referral⟩
theorem rule_1a9fd1a0ccfc_2 (e : Evidence) :
    applyRule check_1a9fd1a0ccfc_2 e = result check_1a9fd1a0ccfc_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a9fd1a0ccfc_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a9fd1a0ccfc_2.response = .yes :=
  triggered_iff check_1a9fd1a0ccfc_2 e
example : tests check_1a9fd1a0ccfc_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十四条（节选）　保护责任人不具备修缮能力、所有权人不明或者权属不清的，由乡（镇）人民政府负责，所需经费由县(市)人民政府统筹安排。
完整前件与指定办理分支
-/
def check_1a9fd1a0ccfc_24 : Rule :=
  ⟨"保护责任人不具备修缮能力、所有权人不明或者权属不清的", "由乡（镇）人民政府负责，所需经费由县(市)人民政府统筹安排", .assignment⟩
theorem rule_1a9fd1a0ccfc_24 (e : Evidence) :
    applyRule check_1a9fd1a0ccfc_24 e = result check_1a9fd1a0ccfc_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a9fd1a0ccfc_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a9fd1a0ccfc_24.response = .yes :=
  triggered_iff check_1a9fd1a0ccfc_24 e
example : tests check_1a9fd1a0ccfc_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十五条（节选）　在传统村落保护范围内，因生态移民安置、易地扶贫搬迁等政策原因而迁移的，农村集体经济组织可以依法收回土地使用权，并对该土地上具有保护价值的传统建（构）筑物、房屋等进行保护。
完整前件与可选分支
-/
def check_1a9fd1a0ccfc_35 : Rule :=
  ⟨"在传统村落保护范围内，因生态移民安置、易地扶贫搬迁等政策原因而迁移的", "农村集体经济组织可以依法收回土地使用权，并对该土地上具有保护价值的传统建（构）筑物、房屋等进行保护", .option⟩
theorem rule_1a9fd1a0ccfc_35 (e : Evidence) :
    applyRule check_1a9fd1a0ccfc_35 e = result check_1a9fd1a0ccfc_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a9fd1a0ccfc_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a9fd1a0ccfc_35.response = .yes :=
  triggered_iff check_1a9fd1a0ccfc_35 e
example : tests check_1a9fd1a0ccfc_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十三条（节选）　草原防火期内，因生产活动或者煨桑、祭祀等确需在草原上野外用火的，应当经县（市）人民政府或者其委托的林业和草原行政主管部门、乡（镇）人民政府批准。
完整前件与应办分支
-/
def check_e735523eaed2_23 : Rule :=
  ⟨"草原防火期内，因生产活动或者煨桑、祭祀等确需在草原上野外用火的", "应当经县（市）人民政府或者其委托的林业和草原行政主管部门、乡（镇）人民政府批准", .duty⟩
theorem rule_e735523eaed2_23 (e : Evidence) :
    applyRule check_e735523eaed2_23 e = result check_e735523eaed2_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e735523eaed2_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e735523eaed2_23.response = .yes :=
  triggered_iff check_e735523eaed2_23 e
example : tests check_e735523eaed2_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十七条（节选）　现有取水口不能满足国家标准，或者取水水源未达到水功能区和饮用水水源水质要求的，应当及时整治或者替换。
完整前件与应办分支
-/
def check_723ccc214c44_17 : Rule :=
  ⟨"现有取水口不能满足国家标准，或者取水水源未达到水功能区和饮用水水源水质要求的", "应当及时整治或者替换", .duty⟩
theorem rule_723ccc214c44_17 (e : Evidence) :
    applyRule check_723ccc214c44_17 e = result check_723ccc214c44_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_723ccc214c44_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_723ccc214c44_17.response = .yes :=
  triggered_iff check_723ccc214c44_17 e
example : tests check_723ccc214c44_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
