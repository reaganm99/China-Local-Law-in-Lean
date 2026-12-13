import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十八条（节选）　养犬人应当按照有关规定
明示依据与义务适用事项
-/
def check_34e6d804f432_18 : Rule :=
  ⟨"养犬人", "有关规定", "应当按照", .direct⟩
theorem rule_34e6d804f432_18 (e : Evidence) :
    documented check_34e6d804f432_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_34e6d804f432_18.matter = .yes ∧
      e.identified check_34e6d804f432_18.basis = .yes ∧ e.fits check_34e6d804f432_18.matter check_34e6d804f432_18.basis = .yes ∧
      condition check_34e6d804f432_18.mode e = true ∧ e.performed check_34e6d804f432_18.basis check_34e6d804f432_18.action = .yes :=
  documented_iff check_34e6d804f432_18 e
example : tests check_34e6d804f432_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十条（节选）　从事犬只经营活动的，应当符合国家规定
明确适用的标准或规范
-/
def check_34e6d804f432_20 : Rule :=
  ⟨"从事犬只经营活动的，", "国家规定", "应当符合", .direct⟩
theorem rule_34e6d804f432_20 (e : Evidence) :
    documented check_34e6d804f432_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_34e6d804f432_20.matter = .yes ∧
      e.identified check_34e6d804f432_20.basis = .yes ∧ e.fits check_34e6d804f432_20.matter check_34e6d804f432_20.basis = .yes ∧
      condition check_34e6d804f432_20.mode e = true ∧ e.performed check_34e6d804f432_20.basis check_34e6d804f432_20.action = .yes :=
  documented_iff check_34e6d804f432_20 e
example : tests check_34e6d804f432_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十条（节选）　生产经营单位使用的冲、剪、压、切设备和木加工机械等设备应当按照国家标准
明示依据与义务适用事项
-/
def check_622b7411ad0a_30 : Rule :=
  ⟨"生产经营单位使用的冲、剪、压、切设备和木加工机械等设备", "国家标准", "应当按照", .direct⟩
theorem rule_622b7411ad0a_30 (e : Evidence) :
    documented check_622b7411ad0a_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_622b7411ad0a_30.matter = .yes ∧
      e.identified check_622b7411ad0a_30.basis = .yes ∧ e.fits check_622b7411ad0a_30.matter check_622b7411ad0a_30.basis = .yes ∧
      condition check_622b7411ad0a_30.mode e = true ∧ e.performed check_622b7411ad0a_30.basis check_622b7411ad0a_30.action = .yes :=
  documented_iff check_622b7411ad0a_30 e
example : tests check_622b7411ad0a_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
