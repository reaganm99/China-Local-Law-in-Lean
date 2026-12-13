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
第七十四条（节选）　阻碍市容和环境卫生管理等行政执法机关和人员依法执行职务，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_e4c724de63d9_74 : Rule :=
  ⟨"阻碍市容和环境卫生管理等行政执法机关和人员依法执行职务，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_e4c724de63d9_74 (e : Evidence) :
    applyRule check_e4c724de63d9_74 e = result check_e4c724de63d9_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4c724de63d9_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4c724de63d9_74.response = .yes :=
  triggered_iff check_e4c724de63d9_74 e
example : tests check_e4c724de63d9_74 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四十四条（节选）　违反本条例第三十五条第五项规定，在禁烟区域吸烟的，所在区域管理者应当予以劝阻；
分句明示条件·完整前件与应办分支
-/
def check_7271edafc76c_44 : Rule :=
  ⟨"违反本条例第三十五条第五项规定，在禁烟区域吸烟的", "所在区域管理者应当予以劝阻", .duty⟩
theorem rule_7271edafc76c_44 (e : Evidence) :
    applyRule check_7271edafc76c_44 e = result check_7271edafc76c_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7271edafc76c_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7271edafc76c_44.response = .yes :=
  triggered_iff check_7271edafc76c_44 e
example : tests check_7271edafc76c_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
