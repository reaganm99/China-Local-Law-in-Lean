import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第二十二条（节选）　违反道路停车泊位管理的其他违法行为，由市公安机关交通管理部门及其他有关部门依照相关法律法规予以处罚。
事项与原文指定办理方
-/
def check_cad4bcf4d01a_22 : Rule :=
  ⟨"违反道路停车泊位管理的其他违法行为，", "由市公安机关交通管理部门及其他有关部门依照相关法律法规予以处罚", .assignment⟩
theorem rule_cad4bcf4d01a_22 (e : Evidence) :
    applyRule check_cad4bcf4d01a_22 e = result check_cad4bcf4d01a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cad4bcf4d01a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cad4bcf4d01a_22.response = .yes :=
  triggered_iff check_cad4bcf4d01a_22 e
example : tests check_cad4bcf4d01a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第十条（节选）　违反本规定的其他违法行为，由公安交管部门及其他有关部门依照相关法律法规予以处罚。
事项与原文指定办理方
-/
def check_f3464ab0702f_10 : Rule :=
  ⟨"违反本规定的其他违法行为，", "由公安交管部门及其他有关部门依照相关法律法规予以处罚", .assignment⟩
theorem rule_f3464ab0702f_10 (e : Evidence) :
    applyRule check_f3464ab0702f_10 e = result check_f3464ab0702f_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3464ab0702f_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3464ab0702f_10.response = .yes :=
  triggered_iff check_f3464ab0702f_10 e
example : tests check_f3464ab0702f_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十三条（节选）　对已建成排放污染物的建设项目，由市人民政府依法责令拆除或者关闭。
事项与原文指定办理方
-/
def check_11efe21df3fe_13 : Rule :=
  ⟨"对已建成排放污染物的建设项目，", "由市人民政府依法责令拆除或者关闭", .assignment⟩
theorem rule_11efe21df3fe_13 (e : Evidence) :
    applyRule check_11efe21df3fe_13 e = result check_11efe21df3fe_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11efe21df3fe_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11efe21df3fe_13.response = .yes :=
  triggered_iff check_11efe21df3fe_13 e
example : tests check_11efe21df3fe_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
