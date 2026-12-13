import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第四十条（节选）　使用禁用的渔具、小于最小网目尺寸的网具进行捕捞的，由孙水河流域县级以上人民政府农业农村主管部门没收渔获物、违法所得和渔具，并处二十万元以下的罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_eda45f650239_40 : Rule :=
  ⟨"使用禁用的渔具、小于最小网目尺寸的网具进行捕捞的", "由孙水河流域县级以上人民政府农业农村主管部门没收渔获物、违法所得和渔具，并处二十万元以下的罚款", .assignment⟩
theorem rule_eda45f650239_40 (e : Evidence) :
    applyRule check_eda45f650239_40 e = result check_eda45f650239_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eda45f650239_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eda45f650239_40.response = .yes :=
  triggered_iff check_eda45f650239_40 e
example : tests check_eda45f650239_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十九条（节选）　对不文明行为的劝阻人、投诉人、举报人进行侮辱、威胁、殴打，违反治安管理规定的，公安机关应当依法及时处理。
分句明示条件·完整前件与应办分支
-/
def check_b0d5e4261d63_29 : Rule :=
  ⟨"对不文明行为的劝阻人、投诉人、举报人进行侮辱、威胁、殴打，违反治安管理规定的", "公安机关应当依法及时处理", .duty⟩
theorem rule_b0d5e4261d63_29 (e : Evidence) :
    applyRule check_b0d5e4261d63_29 e = result check_b0d5e4261d63_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0d5e4261d63_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0d5e4261d63_29.response = .yes :=
  triggered_iff check_b0d5e4261d63_29 e
example : tests check_b0d5e4261d63_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十七条（节选）　在湄江风景名胜区核心景区内禁止新建、扩建居民住宅，已经建成的，应当按照湄江风景名胜区规划进行改造或者迁出；
分句明示条件·完整前件与应办分支
-/
def check_b65071f4cc50_17 : Rule :=
  ⟨"在湄江风景名胜区核心景区内禁止新建、扩建居民住宅，已经建成的", "应当按照湄江风景名胜区规划进行改造或者迁出", .duty⟩
theorem rule_b65071f4cc50_17 (e : Evidence) :
    applyRule check_b65071f4cc50_17 e = result check_b65071f4cc50_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b65071f4cc50_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b65071f4cc50_17.response = .yes :=
  triggered_iff check_b65071f4cc50_17 e
example : tests check_b65071f4cc50_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十七条（节选）　资江干流和主要支流的废弃船舶和浮动设施影响航行安全的，由所在地县（市）人民政府交通运输主管部门责令船舶和浮动设施所有人或者管理人限期运出；
分句明示条件·完整前件与指定办理分支
-/
def check_38abec50d712_27 : Rule :=
  ⟨"资江干流和主要支流的废弃船舶和浮动设施影响航行安全的", "由所在地县（市）人民政府交通运输主管部门责令船舶和浮动设施所有人或者管理人限期运出", .assignment⟩
theorem rule_38abec50d712_27 (e : Evidence) :
    applyRule check_38abec50d712_27 e = result check_38abec50d712_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_38abec50d712_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_38abec50d712_27.response = .yes :=
  triggered_iff check_38abec50d712_27 e
example : tests check_38abec50d712_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
