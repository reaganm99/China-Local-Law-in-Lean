import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十四条（节选）　军山湖的水质按照不低于国家《地表水环境质量标准》(GB3838-2002)规定的Ⅲ类地表水标准保护，并定期抽检。
转引依据与办理记录
-/
def check_ec0337586ab5_14 : Rule :=
  ⟨"军山湖的水质", "不低于国家《地表水环境质量标准》(GB3838-2002)规定的Ⅲ类地表水标准", "保护，并定期抽检", .direct⟩
theorem rule_ec0337586ab5_14 (e : Evidence) :
    documented check_ec0337586ab5_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_ec0337586ab5_14.matter = .yes ∧
      e.identified check_ec0337586ab5_14.basis = .yes ∧ e.fits check_ec0337586ab5_14.matter check_ec0337586ab5_14.basis = .yes ∧
      condition check_ec0337586ab5_14.mode e = true ∧ e.performed check_ec0337586ab5_14.basis check_ec0337586ab5_14.action = .yes :=
  documented_iff check_ec0337586ab5_14 e
example : tests check_ec0337586ab5_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第四十三条（节选）　沙石、粉煤灰、种植土和其他散装物料运输车辆的管理参照本条例第十三条第（九）项、第十七条、第三十六条、第三十七条第（一）项的规定执行。
参照依据与可比性记录
-/
def check_d6e0ab594e11_43 : Rule :=
  ⟨"沙石、粉煤灰、种植土和其他散装物料运输车辆的管理", "本条例第十三条第（九）项、第十七条、第三十六条、第三十七条第（一）项的规定", "执行", .reference⟩
theorem rule_d6e0ab594e11_43 (e : Evidence) :
    documented check_d6e0ab594e11_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_d6e0ab594e11_43.matter = .yes ∧
      e.identified check_d6e0ab594e11_43.basis = .yes ∧ e.fits check_d6e0ab594e11_43.matter check_d6e0ab594e11_43.basis = .yes ∧
      condition check_d6e0ab594e11_43.mode e = true ∧ e.performed check_d6e0ab594e11_43.basis check_d6e0ab594e11_43.action = .yes :=
  documented_iff check_d6e0ab594e11_43 e
example : tests check_d6e0ab594e11_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
