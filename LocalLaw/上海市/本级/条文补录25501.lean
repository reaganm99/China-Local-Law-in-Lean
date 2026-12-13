import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十四条（节选）　供水企业或者供水设施权属单位应当按照各自职责
明示依据与义务适用事项
-/
def check_40a5d7374c2c_24 : Rule :=
  ⟨"供水企业或者供水设施权属单位", "各自职责", "应当按照", .direct⟩
theorem rule_40a5d7374c2c_24 (e : Evidence) :
    documented check_40a5d7374c2c_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_40a5d7374c2c_24.matter = .yes ∧
      e.identified check_40a5d7374c2c_24.basis = .yes ∧ e.fits check_40a5d7374c2c_24.matter check_40a5d7374c2c_24.basis = .yes ∧
      condition check_40a5d7374c2c_24.mode e = true ∧ e.performed check_40a5d7374c2c_24.basis check_40a5d7374c2c_24.action = .yes :=
  documented_iff check_40a5d7374c2c_24 e
example : tests check_40a5d7374c2c_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十五条（节选）　烟花爆竹零售点的设置应当符合国家和本市有关规定
明确适用的标准或规范
-/
def check_0ff6f9b14ffd_15 : Rule :=
  ⟨"烟花爆竹零售点的设置", "国家和本市有关规定", "应当符合", .direct⟩
theorem rule_0ff6f9b14ffd_15 (e : Evidence) :
    documented check_0ff6f9b14ffd_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ff6f9b14ffd_15.matter = .yes ∧
      e.identified check_0ff6f9b14ffd_15.basis = .yes ∧ e.fits check_0ff6f9b14ffd_15.matter check_0ff6f9b14ffd_15.basis = .yes ∧
      condition check_0ff6f9b14ffd_15.mode e = true ∧ e.performed check_0ff6f9b14ffd_15.basis check_0ff6f9b14ffd_15.action = .yes :=
  documented_iff check_0ff6f9b14ffd_15 e
example : tests check_0ff6f9b14ffd_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十条（节选）　从事职业病诊断的医疗卫生机构应当按照国家和本市规定
明示依据与义务适用事项
-/
def check_7e65e32e17f3_30 : Rule :=
  ⟨"从事职业病诊断的医疗卫生机构", "国家和本市规定", "应当按照", .direct⟩
theorem rule_7e65e32e17f3_30 (e : Evidence) :
    documented check_7e65e32e17f3_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_7e65e32e17f3_30.matter = .yes ∧
      e.identified check_7e65e32e17f3_30.basis = .yes ∧ e.fits check_7e65e32e17f3_30.matter check_7e65e32e17f3_30.basis = .yes ∧
      condition check_7e65e32e17f3_30.mode e = true ∧ e.performed check_7e65e32e17f3_30.basis check_7e65e32e17f3_30.action = .yes :=
  documented_iff check_7e65e32e17f3_30 e
example : tests check_7e65e32e17f3_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
