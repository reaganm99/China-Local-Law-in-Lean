import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十九条（节选）　在森林防火期、禁火期、禁火区内进行实弹演习的，组织演习单位应当按照国家有关规定
明示依据与义务适用事项
-/
def check_d5c92af4539d_19 : Rule :=
  ⟨"在森林防火期、禁火期、禁火区内进行实弹演习的，组织演习单位", "国家有关规定", "应当按照", .direct⟩
theorem rule_d5c92af4539d_19 (e : Evidence) :
    documented check_d5c92af4539d_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5c92af4539d_19.matter = .yes ∧
      e.identified check_d5c92af4539d_19.basis = .yes ∧ e.fits check_d5c92af4539d_19.matter check_d5c92af4539d_19.basis = .yes ∧
      condition check_d5c92af4539d_19.mode e = true ∧ e.performed check_d5c92af4539d_19.basis check_d5c92af4539d_19.action = .yes :=
  documented_iff check_d5c92af4539d_19 e
example : tests check_d5c92af4539d_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二条（节选）　在本省境内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，应当遵守本条例
明示的遵守事项与依据
-/
def check_1c112990b7c6_2 : Rule :=
  ⟨"在本省境内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，", "本条例", "应当遵守", .direct⟩
theorem rule_1c112990b7c6_2 (e : Evidence) :
    documented check_1c112990b7c6_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_1c112990b7c6_2.matter = .yes ∧
      e.identified check_1c112990b7c6_2.basis = .yes ∧ e.fits check_1c112990b7c6_2.matter check_1c112990b7c6_2.basis = .yes ∧
      condition check_1c112990b7c6_2.mode e = true ∧ e.performed check_1c112990b7c6_2.basis check_1c112990b7c6_2.action = .yes :=
  documented_iff check_1c112990b7c6_2 e
example : tests check_1c112990b7c6_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十四条（节选）　在渔港水域内装卸易燃、易爆、有毒等危险物品的，应当遵守国家有关危险物品的管理规定
明示的遵守事项与依据
-/
def check_2b02537c1054_14 : Rule :=
  ⟨"在渔港水域内装卸易燃、易爆、有毒等危险物品的，", "国家有关危险物品的管理规定", "应当遵守", .direct⟩
theorem rule_2b02537c1054_14 (e : Evidence) :
    documented check_2b02537c1054_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b02537c1054_14.matter = .yes ∧
      e.identified check_2b02537c1054_14.basis = .yes ∧ e.fits check_2b02537c1054_14.matter check_2b02537c1054_14.basis = .yes ∧
      condition check_2b02537c1054_14.mode e = true ∧ e.performed check_2b02537c1054_14.basis check_2b02537c1054_14.action = .yes :=
  documented_iff check_2b02537c1054_14 e
example : tests check_2b02537c1054_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十二条（节选）　医疗卫生机构必须严格遵守国家和省规定
明示的遵守事项与依据
-/
def check_c27d52a2c860_32 : Rule :=
  ⟨"医疗卫生机构", "国家和省规定", "必须严格遵守", .direct⟩
theorem rule_c27d52a2c860_32 (e : Evidence) :
    documented check_c27d52a2c860_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_c27d52a2c860_32.matter = .yes ∧
      e.identified check_c27d52a2c860_32.basis = .yes ∧ e.fits check_c27d52a2c860_32.matter check_c27d52a2c860_32.basis = .yes ∧
      condition check_c27d52a2c860_32.mode e = true ∧ e.performed check_c27d52a2c860_32.basis check_c27d52a2c860_32.action = .yes :=
  documented_iff check_c27d52a2c860_32 e
example : tests check_c27d52a2c860_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
