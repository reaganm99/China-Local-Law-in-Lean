import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十条（节选）　县级以上人民政府医疗保障部门应当按照国家和自治区有关规定
明示依据与义务适用事项
-/
def check_76a53ed93c63_50 : Rule :=
  ⟨"县级以上人民政府医疗保障部门", "国家和自治区有关规定", "应当按照", .direct⟩
theorem rule_76a53ed93c63_50 (e : Evidence) :
    documented check_76a53ed93c63_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_76a53ed93c63_50.matter = .yes ∧
      e.identified check_76a53ed93c63_50.basis = .yes ∧ e.fits check_76a53ed93c63_50.matter check_76a53ed93c63_50.basis = .yes ∧
      condition check_76a53ed93c63_50.mode e = true ∧ e.performed check_76a53ed93c63_50.basis check_76a53ed93c63_50.action = .yes :=
  documented_iff check_76a53ed93c63_50 e
example : tests check_76a53ed93c63_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十三条（节选）　跨省收购、调运动物，应当符合国家和自治区规定
明确适用的标准或规范
-/
def check_4a2c796ccf81_33 : Rule :=
  ⟨"跨省收购、调运动物，", "国家和自治区规定", "应当符合", .direct⟩
theorem rule_4a2c796ccf81_33 (e : Evidence) :
    documented check_4a2c796ccf81_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a2c796ccf81_33.matter = .yes ∧
      e.identified check_4a2c796ccf81_33.basis = .yes ∧ e.fits check_4a2c796ccf81_33.matter check_4a2c796ccf81_33.basis = .yes ∧
      condition check_4a2c796ccf81_33.mode e = true ∧ e.performed check_4a2c796ccf81_33.basis check_4a2c796ccf81_33.action = .yes :=
  documented_iff check_4a2c796ccf81_33 e
example : tests check_4a2c796ccf81_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十七条（节选）　在河道、灌溉渠道、排水沟道管理范围内修建桥梁、码头或者其他建筑物、构筑物，铺设管道、电缆，应当符合国家规定
明确适用的标准或规范
-/
def check_1c7120a31bcb_17 : Rule :=
  ⟨"在河道、灌溉渠道、排水沟道管理范围内修建桥梁、码头或者其他建筑物、构筑物，铺设管道、电缆，", "国家规定", "应当符合", .direct⟩
theorem rule_1c7120a31bcb_17 (e : Evidence) :
    documented check_1c7120a31bcb_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_1c7120a31bcb_17.matter = .yes ∧
      e.identified check_1c7120a31bcb_17.basis = .yes ∧ e.fits check_1c7120a31bcb_17.matter check_1c7120a31bcb_17.basis = .yes ∧
      condition check_1c7120a31bcb_17.mode e = true ∧ e.performed check_1c7120a31bcb_17.basis check_1c7120a31bcb_17.action = .yes :=
  documented_iff check_1c7120a31bcb_17 e
example : tests check_1c7120a31bcb_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十条（节选）　生产、经营的烟花爆竹应当符合国家规定的标准
明确适用的标准或规范
-/
def check_26f009961dfc_10 : Rule :=
  ⟨"生产、经营的烟花爆竹", "国家规定的标准", "应当符合", .direct⟩
theorem rule_26f009961dfc_10 (e : Evidence) :
    documented check_26f009961dfc_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_26f009961dfc_10.matter = .yes ∧
      e.identified check_26f009961dfc_10.basis = .yes ∧ e.fits check_26f009961dfc_10.matter check_26f009961dfc_10.basis = .yes ∧
      condition check_26f009961dfc_10.mode e = true ∧ e.performed check_26f009961dfc_10.basis check_26f009961dfc_10.action = .yes :=
  documented_iff check_26f009961dfc_10 e
example : tests check_26f009961dfc_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二条（节选）　在自治区境内从事野生动物保护、驯养繁殖、开发利用活动，必须遵守野生动物保护法和本实施办法
明示的遵守事项与依据
-/
def check_0df778fd1941_2 : Rule :=
  ⟨"在自治区境内从事野生动物保护、驯养繁殖、开发利用活动，", "野生动物保护法和本实施办法", "必须遵守", .direct⟩
theorem rule_0df778fd1941_2 (e : Evidence) :
    documented check_0df778fd1941_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_0df778fd1941_2.matter = .yes ∧
      e.identified check_0df778fd1941_2.basis = .yes ∧ e.fits check_0df778fd1941_2.matter check_0df778fd1941_2.basis = .yes ∧
      condition check_0df778fd1941_2.mode e = true ∧ e.performed check_0df778fd1941_2.basis check_0df778fd1941_2.action = .yes :=
  documented_iff check_0df778fd1941_2 e
example : tests check_0df778fd1941_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
