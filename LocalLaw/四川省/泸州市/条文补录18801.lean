import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十六条（节选）　本条例规定的行政处罚以及与行政处罚相关的行政强制，除法律、法规和本条例有明确规定的以外，由市、县（区）人民政府市容环境卫生行政主管部门行使。
事项与原文指定办理方
-/
def check_e4c724de63d9_46 : Rule :=
  ⟨"本条例规定的行政处罚以及与行政处罚相关的行政强制，除法律、法规和本条例有明确规定的以外，", "由市、县（区）人民政府市容环境卫生行政主管部门行使", .assignment⟩
theorem rule_e4c724de63d9_46 (e : Evidence) :
    applyRule check_e4c724de63d9_46 e = result check_e4c724de63d9_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4c724de63d9_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4c724de63d9_46.response = .yes :=
  triggered_iff check_e4c724de63d9_46 e
example : tests check_e4c724de63d9_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第三十九条（节选）　本条例规定的行政处罚，除第十二条第四项有明确规定的以外，由查处机关实施。
事项与原文指定办理方
-/
def check_c33ddbb2cd12_39 : Rule :=
  ⟨"本条例规定的行政处罚，除第十二条第四项有明确规定的以外，", "由查处机关实施", .assignment⟩
theorem rule_c33ddbb2cd12_39 (e : Evidence) :
    applyRule check_c33ddbb2cd12_39 e = result check_c33ddbb2cd12_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c33ddbb2cd12_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c33ddbb2cd12_39.response = .yes :=
  triggered_iff check_c33ddbb2cd12_39 e
example : tests check_c33ddbb2cd12_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
