import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第四十一条（节选）　本市行政区域内专用公路的养护管理参照本条例执行。
参照依据与可比性记录
-/
def check_fdc9dd0261d6_41 : Rule :=
  ⟨"本市行政区域内专用公路的养护管理", "本条例", "执行", .reference⟩
theorem rule_fdc9dd0261d6_41 (e : Evidence) :
    documented check_fdc9dd0261d6_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_fdc9dd0261d6_41.matter = .yes ∧
      e.identified check_fdc9dd0261d6_41.basis = .yes ∧ e.fits check_fdc9dd0261d6_41.matter check_fdc9dd0261d6_41.basis = .yes ∧
      condition check_fdc9dd0261d6_41.mode e = true ∧ e.performed check_fdc9dd0261d6_41.basis check_fdc9dd0261d6_41.action = .yes :=
  documented_iff check_fdc9dd0261d6_41 e
example : tests check_fdc9dd0261d6_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第五十五条（节选）　各县（区）的供热管理参照本条例规定执行。
参照依据与可比性记录
-/
def check_972a537b5bc5_55 : Rule :=
  ⟨"各县（区）的供热管理", "本条例规定", "执行", .reference⟩
theorem rule_972a537b5bc5_55 (e : Evidence) :
    documented check_972a537b5bc5_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_972a537b5bc5_55.matter = .yes ∧
      e.identified check_972a537b5bc5_55.basis = .yes ∧ e.fits check_972a537b5bc5_55.matter check_972a537b5bc5_55.basis = .yes ∧
      condition check_972a537b5bc5_55.mode e = true ∧ e.performed check_972a537b5bc5_55.basis check_972a537b5bc5_55.action = .yes :=
  documented_iff check_972a537b5bc5_55 e
example : tests check_972a537b5bc5_55 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第四十一条（节选）　城市规划区以外的各县城镇绿化建设、保护和管理，参照本条例执行。
参照依据与可比性记录
-/
def check_5b060620975d_41 : Rule :=
  ⟨"城市规划区以外的各县城镇绿化建设、保护和管理，", "本条例", "执行", .reference⟩
theorem rule_5b060620975d_41 (e : Evidence) :
    documented check_5b060620975d_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b060620975d_41.matter = .yes ∧
      e.identified check_5b060620975d_41.basis = .yes ∧ e.fits check_5b060620975d_41.matter check_5b060620975d_41.basis = .yes ∧
      condition check_5b060620975d_41.mode e = true ∧ e.performed check_5b060620975d_41.basis check_5b060620975d_41.action = .yes :=
  documented_iff check_5b060620975d_41 e
example : tests check_5b060620975d_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十九条（节选）　本市城市规划区以外的各县、区人民政府所在地的城镇和工矿区的节约用水管理工作，参照本条例执行。
参照依据与可比性记录
-/
def check_f0669015943f_39 : Rule :=
  ⟨"本市城市规划区以外的各县、区人民政府所在地的城镇和工矿区的节约用水管理工作，", "本条例", "执行", .reference⟩
theorem rule_f0669015943f_39 (e : Evidence) :
    documented check_f0669015943f_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_f0669015943f_39.matter = .yes ∧
      e.identified check_f0669015943f_39.basis = .yes ∧ e.fits check_f0669015943f_39.matter check_f0669015943f_39.basis = .yes ∧
      condition check_f0669015943f_39.mode e = true ∧ e.performed check_f0669015943f_39.basis check_f0669015943f_39.action = .yes :=
  documented_iff check_f0669015943f_39 e
example : tests check_f0669015943f_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
