import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十七条（节选）　日常养护责任人应当按照养护技术规范
明示依据与义务适用事项
-/
def check_5a1d8e80f35b_17 : Rule :=
  ⟨"日常养护责任人", "养护技术规范", "应当按照", .direct⟩
theorem rule_5a1d8e80f35b_17 (e : Evidence) :
    documented check_5a1d8e80f35b_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_5a1d8e80f35b_17.matter = .yes ∧
      e.identified check_5a1d8e80f35b_17.basis = .yes ∧ e.fits check_5a1d8e80f35b_17.matter check_5a1d8e80f35b_17.basis = .yes ∧
      condition check_5a1d8e80f35b_17.mode e = true ∧ e.performed check_5a1d8e80f35b_17.basis check_5a1d8e80f35b_17.action = .yes :=
  documented_iff check_5a1d8e80f35b_17 e
example : tests check_5a1d8e80f35b_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十六条（节选）　工业固体废弃物、医疗废弃物以及其他有毒有害废弃物应当按照国家有关规定
明示依据与义务适用事项
-/
def check_b29cbe1416e3_36 : Rule :=
  ⟨"工业固体废弃物、医疗废弃物以及其他有毒有害废弃物", "国家有关规定", "应当按照", .direct⟩
theorem rule_b29cbe1416e3_36 (e : Evidence) :
    documented check_b29cbe1416e3_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_b29cbe1416e3_36.matter = .yes ∧
      e.identified check_b29cbe1416e3_36.basis = .yes ∧ e.fits check_b29cbe1416e3_36.matter check_b29cbe1416e3_36.basis = .yes ∧
      condition check_b29cbe1416e3_36.mode e = true ∧ e.performed check_b29cbe1416e3_36.basis check_b29cbe1416e3_36.action = .yes :=
  documented_iff check_b29cbe1416e3_36 e
example : tests check_b29cbe1416e3_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第七条（节选）　应急管理、市场监管、行政审批、城市管理、生态环境、气象、教育、供销等部门应当依照各自职责
明示依据与义务适用事项
-/
def check_2e91f1077eee_7 : Rule :=
  ⟨"应急管理、市场监管、行政审批、城市管理、生态环境、气象、教育、供销等部门", "各自职责", "应当依照", .direct⟩
theorem rule_2e91f1077eee_7 (e : Evidence) :
    documented check_2e91f1077eee_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_2e91f1077eee_7.matter = .yes ∧
      e.identified check_2e91f1077eee_7.basis = .yes ∧ e.fits check_2e91f1077eee_7.matter check_2e91f1077eee_7.basis = .yes ∧
      condition check_2e91f1077eee_7.mode e = true ∧ e.performed check_2e91f1077eee_7.basis check_2e91f1077eee_7.action = .yes :=
  documented_iff check_2e91f1077eee_7 e
example : tests check_2e91f1077eee_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
