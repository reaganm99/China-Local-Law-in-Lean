import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十六条（节选）　政府投融资建设的公园绿地，由市、区县人民政府指定的管理机构负责日常管理；
事项与原文指定办理方
-/
def check_4e77e667146b_36 : Rule :=
  ⟨"政府投融资建设的公园绿地，", "由市、区县人民政府指定的管理机构负责日常管理", .assignment⟩
theorem rule_4e77e667146b_36 (e : Evidence) :
    applyRule check_4e77e667146b_36 e = result check_4e77e667146b_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e77e667146b_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e77e667146b_36.response = .yes :=
  triggered_iff check_4e77e667146b_36 e
example : tests check_4e77e667146b_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十三条（节选）　城市桥梁安全保护范围由城市管理部门根据城市桥梁的结构安全条件、桥梁类型等因素划定，并向社会公布。
事项与原文指定办理方
-/
def check_a706f4520460_23 : Rule :=
  ⟨"城市桥梁安全保护范围", "由城市管理部门根据城市桥梁的结构安全条件、桥梁类型等因素划定，并向社会公布", .assignment⟩
theorem rule_a706f4520460_23 (e : Evidence) :
    applyRule check_a706f4520460_23 e = result check_a706f4520460_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a706f4520460_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a706f4520460_23.response = .yes :=
  triggered_iff check_a706f4520460_23 e
example : tests check_a706f4520460_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十二条（节选）　专职消防队的消防站建设、消防车辆和装备器材配备及专职消防员的劳动报酬、职业补贴、社会保险和福利待遇等由组建单位按照有关规定予以保障。
事项与原文指定办理方
-/
def check_7e20130375a1_42 : Rule :=
  ⟨"专职消防队的消防站建设、消防车辆和装备器材配备及专职消防员的劳动报酬、职业补贴、社会保险和福利待遇等", "由组建单位按照有关规定予以保障", .assignment⟩
theorem rule_7e20130375a1_42 (e : Evidence) :
    applyRule check_7e20130375a1_42 e = result check_7e20130375a1_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e20130375a1_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e20130375a1_42.response = .yes :=
  triggered_iff check_7e20130375a1_42 e
example : tests check_7e20130375a1_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十七条（节选）　处理过程中发生的费用由同级财政负担。
事项与原文指定办理方
-/
def check_6c90f1998add_17 : Rule :=
  ⟨"处理过程中发生的费用", "由同级财政负担", .assignment⟩
theorem rule_6c90f1998add_17 (e : Evidence) :
    applyRule check_6c90f1998add_17 e = result check_6c90f1998add_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c90f1998add_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c90f1998add_17.response = .yes :=
  triggered_iff check_6c90f1998add_17 e
example : tests check_6c90f1998add_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
