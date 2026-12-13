import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十五条（节选）　违反本条例规定的其他行为，由有关行政主管部门依照相关法律法规的规定处理。
转引依据与办理记录
-/
def check_20a2868f4a04_25 : Rule :=
  ⟨"违反本条例规定的其他行为，由有关行政主管部门", "相关法律法规的规定", "处理", .direct⟩
theorem rule_20a2868f4a04_25 (e : Evidence) :
    documented check_20a2868f4a04_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_20a2868f4a04_25.matter = .yes ∧
      e.identified check_20a2868f4a04_25.basis = .yes ∧ e.fits check_20a2868f4a04_25.matter check_20a2868f4a04_25.basis = .yes ∧
      condition check_20a2868f4a04_25.mode e = true ∧ e.performed check_20a2868f4a04_25.basis check_20a2868f4a04_25.action = .yes :=
  documented_iff check_20a2868f4a04_25 e
example : tests check_20a2868f4a04_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十七条（节选）　自治州人民政府可以依照本条例制定实施办法。
转引依据与办理记录
-/
def check_20a2868f4a04_27 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_20a2868f4a04_27 (e : Evidence) :
    documented check_20a2868f4a04_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_20a2868f4a04_27.matter = .yes ∧
      e.identified check_20a2868f4a04_27.basis = .yes ∧ e.fits check_20a2868f4a04_27.matter check_20a2868f4a04_27.basis = .yes ∧
      condition check_20a2868f4a04_27.mode e = true ∧ e.performed check_20a2868f4a04_27.basis check_20a2868f4a04_27.action = .yes :=
  documented_iff check_20a2868f4a04_27 e
example : tests check_20a2868f4a04_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十九条（节选）　自治州人民政府可以根据本条例制定实施办法。
转引依据与办理记录
-/
def check_5ec0b2def8e8_39 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_5ec0b2def8e8_39 (e : Evidence) :
    documented check_5ec0b2def8e8_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_5ec0b2def8e8_39.matter = .yes ∧
      e.identified check_5ec0b2def8e8_39.basis = .yes ∧ e.fits check_5ec0b2def8e8_39.matter check_5ec0b2def8e8_39.basis = .yes ∧
      condition check_5ec0b2def8e8_39.mode e = true ∧ e.performed check_5ec0b2def8e8_39.basis check_5ec0b2def8e8_39.action = .yes :=
  documented_iff check_5ec0b2def8e8_39 e
example : tests check_5ec0b2def8e8_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
